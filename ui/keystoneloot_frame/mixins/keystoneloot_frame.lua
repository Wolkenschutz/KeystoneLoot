local AddonName, KeystoneLoot = ...;

local DB = KeystoneLoot.DB;
local Favorites = KeystoneLoot.Favorites;
local Character = KeystoneLoot.Character;
local Voidcore = KeystoneLoot.Voidcore;
local RoleCheck = KeystoneLoot.RoleCheck;
local Keystone = KeystoneLoot.Keystone;
local Owned = KeystoneLoot.Owned;
local CopyPopup = KeystoneLoot.CopyPopup;
local L = KeystoneLoot.L;

local WEBSITE_URL = "keystoneloot.io";

local MIN_WIDTH = 500;
local MAX_WIDTH = 880;
local SLOT_STEP = 38;

local isResponsePaused = false;

KeystoneLootFrameMixin = {};

function KeystoneLootFrameMixin:OnLoad()
    self:RegisterEvent("PLAYER_ENTERING_WORLD");
    self:RegisterEvent("BONUS_ROLL_RESULT");
    self:RegisterEvent("LFG_ROLE_CHECK_SHOW");
    self:RegisterForDrag("LeftButton");

    CallbackRegistryMixin.OnLoad(self);
    TabSystemOwnerMixin.OnLoad(self);

    self:SetPortraitToAsset("Interface\\Icons\\INV_Relics_Hourglass_02");
    self:SetTitle(string.format(L['%s (%s Season %d)'], AddonName, KeystoneLoot.Config.expansionName, KeystoneLoot.Config.seasonNumber));

    local website = string.format(L["Import BIS items from %s"], ACCOUNT_WIDE_FONT_COLOR:WrapTextInColorCode(WEBSITE_URL));

    self.FooterText:SetText("Made with LOVE in Germany - " .. website);

    self.FooterButton:SetScript("OnClick", function()
        CopyPopup:Show("https://" .. WEBSITE_URL);
    end);

    self.ResizeButton:SetScript("OnMouseDown", function()
        self:StartWidthResize();
    end);
    self.ResizeButton:SetScript("OnMouseUp", function()
        self:SetScript("OnUpdate", nil);
    end);

    table.insert(UISpecialFrames, self:GetName());
end

function KeystoneLootFrameMixin:InitializeTabSystem()
    self:SetTabSystem(self.TabSystem);

    self.DungeonsFrame = CreateFrame("Frame", nil, self, "KeystoneLootDungeonsFrameTemplate");
    self.DungeonsFrame:Init();
    self.dungeonsTabId = self:AddNamedTab(DUNGEONS, self.DungeonsFrame);

    self.RaidsFrame = CreateFrame("Frame", nil, self, "KeystoneLootRaidsFrameTemplate");
    self.RaidsFrame:Init();
    self.raidsTabId = self:AddNamedTab(RAIDS, self.RaidsFrame);

    self:SetTab(self.dungeonsTabId);
end

function KeystoneLootFrameMixin:OnEvent(event, ...)
    if (event == "ACTIVE_TALENT_GROUP_CHANGED") then
        self:SyncSpecFilter();
        return;
    elseif (event == "BAG_UPDATE_DELAYED" or event == "PLAYER_EQUIPMENT_CHANGED") then
        self:RefreshOwnedIcons();
        return;
    elseif (event == "ITEM_DATA_LOAD_RESULT") then
        local itemId, success = ...;
        if (Owned:OnItemDataLoaded(itemId, success)) then
            self:RefreshOwnedIcons();
        end
        return;
    elseif (event == "BONUS_ROLL_RESULT") then
        local rewardType, rewardLink = ...;
        if (rewardType ~= "item" or not rewardLink) then
            return;
        end

        local itemId = tonumber(string.match(rewardLink, "item:(%d+)"));
        if (not itemId) then
            return;
        end

        Voidcore:OnBonusRoll(itemId);
        return;
    elseif (event == "BANKFRAME_OPENED" or event == "BANKFRAME_CLOSED") then
        Owned:ScanBank();
        self:RefreshOwnedIcons();
        return;
    elseif (event == "LFG_ROLE_CHECK_SHOW") then
        RoleCheck:OnRoleCheckShow();
        return;
    elseif (event == "CHAT_MSG_PARTY" or event == "CHAT_MSG_PARTY_LEADER" or event == "CHAT_MSG_GUILD") then
        if (not DB:Get("settings.keyCommand." .. event) or isResponsePaused) then
            return;
        end

        local msg = ...;
        if (not issecretvalue(msg) and string.match(string.lower(msg), "^!key")) then
            local link = Keystone:GetKeystoneItemLink();
            if (not link) then
                return;
            end

            local channel = event == "CHAT_MSG_GUILD" and "GUILD" or "PARTY";
            C_ChatInfo.SendChatMessage("[KeystoneLoot]: " .. link, channel);

            isResponsePaused = true;
            C_Timer.After(2, function()
                isResponsePaused = false;
            end);
        end
        return;
    end

    self:UnregisterEvent("PLAYER_ENTERING_WORLD");
    self:RegisterEvent("ACTIVE_TALENT_GROUP_CHANGED");
    self:RegisterEvent("CHAT_MSG_PARTY");
    self:RegisterEvent("CHAT_MSG_PARTY_LEADER");
    self:RegisterEvent("CHAT_MSG_GUILD");
    self:RegisterEvent("BANKFRAME_OPENED");
    self:RegisterEvent("BANKFRAME_CLOSED");

    DB:Init();
    Favorites:Init();

    self:InitSpecFilter();
    self:InitScale();
    self:InitOwnedCheck();

    self:InitializeTabSystem();

    self.ClassDropdown:Init();
    self.SlotDropdown:Init();
    self.ItemLevelDropdown:Init();
    self.CharacterDropdown:Init();
    self.SettingsDropdown:Init();
    self.CatalystFrame:Init();
    self.CustomItemFrame:Init();
    KeystoneLootMinimapButton:Init();

    KeystoneLoot.APIInternal.SetReady();
end

function KeystoneLootFrameMixin:SyncSpecFilter()
    local currentClassId = Character:GetCurrentClassId();

    if (DB:Get("filters.classId") == currentClassId) then
        DB:Set("filters.classId", currentClassId);
        DB:Set("filters.specId", Character:GetCurrentSpecId());
    end
end

function KeystoneLootFrameMixin:InitOwnedCheck()
    DB:AddObserver("settings.ownedCheck", function()
        self:RefreshOwnedIcons();
    end);
end

function KeystoneLootFrameMixin:InitScale()
    self:SetScale(DB:Get("settings.windowScale") / 100);

    DB:AddObserver("settings.windowScale", function(percent)
        self:SetScale(percent / 100);
    end);
end

function KeystoneLootFrameMixin:InitSpecFilter()
    local currentClassId = Character:GetCurrentClassId();
    local currentSpecId = Character:GetCurrentSpecId();

    if (DB:Get("filters.classId") ~= currentClassId) then
        DB:Set("filters.classId", currentClassId);
        DB:Set("filters.specId", currentSpecId);
    elseif (DB:Get("filters.specId") ~= 0) then
        DB:Set("filters.specId", currentSpecId);
    end
end

function KeystoneLootFrameMixin:SetTab(tabId)
    TabSystemOwnerMixin.SetTab(self, tabId);

    local tabName = self:GetTabName(tabId);
    DB:Set("ui.selectedTab", tabName);

    self:RefreshSize(tabId);
end

function KeystoneLootFrameMixin:RefreshOwnedIcons()
    Owned:RefreshTracks();

    for _, Frame in ipairs({ self.DungeonsFrame, self.RaidsFrame, self.CatalystFrame, self.CustomItemFrame }) do
        Frame:RefreshOwnedIcons();
    end
end

function KeystoneLootFrameMixin:OnShow()
    PlaySound(SOUNDKIT.IG_QUEST_LIST_OPEN);

    self:RegisterEvent("BAG_UPDATE_DELAYED");
    self:RegisterEvent("PLAYER_EQUIPMENT_CHANGED");
    self:RegisterEvent("ITEM_DATA_LOAD_RESULT");

    if (SimulationCraftDB and not DB:Get("simcImported")) then
        Voidcore:ImportSimc();
        DB:Set("simcImported", true);
    end

    self:RefreshOwnedIcons();
end

function KeystoneLootFrameMixin:OnHide()
    PlaySound(SOUNDKIT.IG_QUEST_LOG_CLOSE);

    self:UnregisterEvent("BAG_UPDATE_DELAYED");
    self:UnregisterEvent("PLAYER_EQUIPMENT_CHANGED");
    self:UnregisterEvent("ITEM_DATA_LOAD_RESULT");
end

function KeystoneLootFrameMixin:OnDragStart()
    self:StartMoving();
    self:SetUserPlaced(true);
end

function KeystoneLootFrameMixin:OnDragStop()
    self:StopMovingOrSizing();
end

function KeystoneLootFrameMixin:StartWidthResize()
    local left, top = self:GetLeft(), self:GetTop();
    self:ClearAllPoints();
    self:SetPoint("TOPLEFT", UIParent, "BOTTOMLEFT", left, top);
    self:SetUserPlaced(true);

    local startCursorX = GetCursorPosition() / self:GetEffectiveScale();
    local startWidth = DB:Get("settings.windowWidth");
    local currentWidth = startWidth;

    self:SetScript("OnUpdate", function()
        local cursorX = GetCursorPosition() / self:GetEffectiveScale();
        local width = startWidth + cursorX - startCursorX;
        local snappedWidth = MIN_WIDTH + math.floor((width - MIN_WIDTH) / SLOT_STEP + 0.5) * SLOT_STEP;
        snappedWidth = Clamp(snappedWidth, MIN_WIDTH, MAX_WIDTH);

        if (snappedWidth ~= currentWidth) then
            currentWidth = snappedWidth;
            DB:Set("settings.windowWidth", snappedWidth);
        end
    end);
end

function KeystoneLootFrameMixin:RefreshSize(tabId)
    local Frame = self:GetElementsForTab(tabId)[1];
    self:SetSize(Frame:GetSize());
end

function KeystoneLootFrameMixin:GetTabName(tabId)
    if (tabId == self.dungeonsTabId) then
        return "dungeons";
    elseif (tabId == self.raidsTabId) then
        return "raids";
    end

    return "dungeons"; -- Fallback
end
