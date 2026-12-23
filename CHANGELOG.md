# Changelog

## 2.19.4 - 2026-12-23

### Other Changes

- Update ruRU.lua

## 2.19.3 - 2026-12-04

### Bugfixes

- Baggins integration
- Item buttons no longer react to item data loaded by other addons

### Improvements

- Replace wide mode with a resizable window

### Other Changes

- Update data files

## 2.19.2 - 2026-12-01

### Other Changes

- Update data files and TOC version

## 2.19.1 - 2026-10-29

### Other Changes

- Blizzard broke the bonus roll tooltip, so past rolls can no longer be detecte

## 2.19.0 - 2026-10-18

### Bugfixes

- Missing equip effects on item tooltips (#74)

## 2.18.4 - 2026-10-14

### Other Changes

- Update to 12.1.5

## 2.18.3 - 2026-10-03

### Improvements

- Loot specialization is restored after leaving the dungeon

## 2.18.2 - 2026-09-28

### Improvements

- Chat message when a role check is confirmed automatically

### Other Changes

- Update enchant mapping
- Support faction-dependent teleport spell
- Update data

## 2.18.1 - 2026-09-24

### Bugfixes

- Catalyst items now get the special bonus ID of their marked base item

### Improvements

- Teleport notification can be set separately for joining and full group
- Favorite icon on item icons can be placed in any corner #71

## 2.18.0 - 2026-09-19

### New Features

- Window scale option under accessibility
- Re-added owned items checkmark, now with a track threshold

### Bugfixes

- Teleport notification when the group signs up again
- Automatic role check confirmation for Mythic+

### Other Changes

- Update data

## 2.17.0 - 2026-09-16

### New Features

- Automatic role check confirmation

## 2.16.1 - 2026-09-11

### Bugfixes

- Update function calls to include missing parameters for item updates

### Improvements

- Bag icon in the top left corner for owned items

## 2.16.0 - 2026-09-07

### New Features

- Loot reminder for group favorites #47
- Show which favorited items you already own

### Bugfixes

- Venomcursed items now display the effect.

### Improvements

- Keybinding to toggle the window
- Rename the Mythic+ notification option to Teleport notification (Mythic+)
- Option to disable sharing your favorites with the group
- Friendlier default whisper message
- Show owned items regardless of favorite status

## 2.15.1 - 2026-09-05

### Bugfixes

- Adjust Baganator favorite icon position to bottom left corner
- Update slot dropdown text after import
- Switch to the imported spec after an import

### Improvements

- Show favorite tier per spec in item tooltips
- Reset all favorites of a character
- Weapon type submenu for main hand when a spec can use several types
- Group the settings menu into submenus and add tooltips

### Other Changes

- Update KeystoneLoot.toc
- Update ruRU.lua
- Merge pull request [#64](https://github.com/Wolkenschutz/KeystoneLoot/pull/64) by [Hollicsh](https://github.com/Hollicsh) from Hollicsh/main
- Merge branch 'main' of https://github.com/Wolkenschutz/KeystoneLoot

## 2.15.0 - 2026-09-02

### New Features

- Mythic+ group notification with teleport button

### Bugfixes

- Teleport button stayed disabled when it was set up during combat
- Add additional excluded items to the voidcore table
- Update item validation to include cosmetic items in upgrade checks

### Improvements

- Show the favorite icon in Baud Bag

### Other Changes

- Add Addon label to popup frames
- Update data

## 2.14.0 - 2026-08-29

### New Features

- Show the equipment slot on item icons, can be turned off in the settings

### Other Changes

- Update data

## 2.13.1 - 2026-08-27

### Bugfixes

- Catalyst tooltips keep Blizzard's token values and list the catalyst result separately

### Improvements

- Show the favorite icon in EllesmereUI Bags
- Optional EllesmereUI skin when the addon is installed

## 2.13.0 - 2026-08-25

### New Features

- Copy enchant and gem names from the context menu and the URL from the footer

### Bugfixes

- Fixed item socket slots for necks and rings
- Catalyst tooltips now show the secondary stats of the base item instead of Blizzard's values

## 2.12.1 - 2026-08-18

### Improvements

- Added Baganator for the icon buttons. All credit for this goes to @WanderingFox - Thanks!
- Update the favorite icon right away when a favorite changes

## 2.12.0 - 2026-08-17

### New Features

- Show the favorite icon on item buttons in bags, bank, character sheet and loot

### Improvements

- Add Catalyst favorite tier and expose the ordered tier list via the API (see README)

### Other Changes

- Update data

## 2.11.2 - 2026-08-14

### Bugfixes

- Allow unlimited characters in export and import dialogs

## 2.11.1 - 2026-08-12

### Other Changes

- Update raids, dungeons, items and voidcore databases for Midnight Season 2
- Merge branch 'main' of https://github.com/Wolkenschutz/KeystoneLoot
- Fix DamageMeter taint from XML frame creation
- Merge pull request [#61](https://github.com/Wolkenschutz/KeystoneLoot/pull/61) by [WidgetA](https://github.com/WidgetA) from WidgetA/agent/fix-damage-meter-xml-taint
- Update catalyst and item levels for Midnight Season 2

## 2.11.0 - 2026-08-09

### New Features

- Add a public favorites API (KeystoneLootAPI see README) #60

### Bugfixes

- Dropdowns no longer break Blizzard's menus

## 2.10.4 - 2026-07-19

### Other Changes

- Update ruRU.lua
- Merge pull request [#59](https://github.com/Wolkenschutz/KeystoneLoot/pull/59) by [Hollicsh](https://github.com/Hollicsh) from Hollicsh/main

## 2.10.3 - 2026-07-11

### Other Changes

- Update locales
- Add Rotmire to Voidcore Database

## 2.10.2 - 2026-06-24

### Other Changes

- Update README and localization references for the Catalyst

### Refactor

- Clean up whitespace and formatting in multiple files

## 2.10.1 - 2026-06-17

### Other Changes

- Update interface version to 120007
- Add new raid and items

## 2.10.0 - 2026-06-14

### New Features

- added !keys chat command to auto response your keystone in chat.

### Improvements

- Detect when bonus rolls become available again

### Other Changes

- Refactoring automatic Keystone response
- Merge pull request [#58](https://github.com/Wolkenschutz/KeystoneLoot/pull/58) by [rustynail1984](https://github.com/rustynail1984) from rustynail1984/main
- Remove automatic keystone response message from localization files

## 2.9.1 - 2026-06-10

### Bugfixes

- Observer for Custom Items

### Improvements

- Detect previously used Void Core bonus rolls
- Add an option to rescan for past bonus rolls

### Other Changes

- Update export format to v3 and enhance item handling with optional gems and enchantments
- Enhance favorites handling: add support for spec-specific bonus IDs, gems, and enchantments; update import feedback for existing favorites
- Update RU locale
- Merge pull request [#57](https://github.com/Wolkenschutz/KeystoneLoot/pull/57) by [Hollicsh](https://github.com/Hollicsh) from Hollicsh/main
- Simplify mirror item filtering

## 2.8.0 - 2026-06-07

### New Features

- Import from external sources like www.keystoneloot.io

### Bugfixes

- If specId == 0 use current spec in BuildItemLink function

### Improvements

- Highlight logic for combo mode

### Other Changes

- Update data

## 2.7.0 - 2026-05-28

### Bugfixes

- Add multi-slot filter observer to catalyst, dungeons, and raids frames

### Improvements

- Add Transmog as 4th favorite tier

### Other Changes

- Add multi-slot loot filtering
- Add setting for multi-slot filtering
- Merge pull request [#55](https://github.com/Wolkenschutz/KeystoneLoot/pull/55) by [shex1627](https://github.com/shex1627) from shex1627/multi-slot-loot-filtering
- Update ruRU.lua
- Merge pull request [#56](https://github.com/Wolkenschutz/KeystoneLoot/pull/56) by [Hollicsh](https://github.com/Hollicsh) from Hollicsh/main

## 2.6.0 - 2026-05-25

### New Features

- Drop notification with whisper button for favorited items

### Other Changes

- Merge branch 'main' of https://github.com/Wolkenschutz/KeystoneLoot

## 2.5.1 - 2026-05-15

### Bugfixes

- Switch to all spec after login

### Other Changes

- Merge branch 'main' of https://github.com/Wolkenschutz/KeystoneLoot

## 2.5.0 - 2026-05-12

### New Features

- Option to hide Other items in All Slots view

### Bugfixes

- Replace dropdown with custom context menu to fix taint
- Rings and amulets now have socket slots #54
- Add check for loot reminder settings before displaying reminder

### Other Changes

- Merge branch 'main' of https://github.com/Wolkenschutz/KeystoneLoot

## 2.4.4 - 2026-05-10

### Improvements

- Combination mode for stat highlighting

## 2.4.3 - 2026-05-07

### Improvements

- Preserve All Specs filter on login

## 2.4.2 - 2026-05-05

### Bugfixes

- Loot spec reminder correctly handles loot spec ineligible for favorited items
- Remove redundant call to UpdateVoidcoreIcon in OnClick function

### Other Changes

- Merge branch 'main' of https://github.com/Wolkenschutz/KeystoneLoot

## 2.4.1 - 2026-05-01

### Bugfixes

- Attempt to index a nil value in voidcore.lua:21

### Other Changes

- Update ruRU.lua
- Merge pull request [#53](https://github.com/Wolkenschutz/KeystoneLoot/pull/53) by [Hollicsh](https://github.com/Hollicsh) from Hollicsh/main

## 2.4.0 - 2026-05-01

### New Features

- Added bonus roll tracking for Voidcore items

## 2.3.0 - 2026-04-30

### New Features

- Wide mode setting (12 item slots instead of 6)

### Bugfixes

- Loot spec reminder no longer shows efficiency arrow when loot pools are equal

### Improvements

- Enhance tooltip display for teleport button during combat lockdown

## 2.2.5 - 2026-04-28

### Bugfixes

- Loot spec reminder no longer suggests switch when loot pools are equal

### Other Changes

- Update ruRU.lua
- Merge branch 'main' of https://github.com/Wolkenschutz/KeystoneLoot
- Merge pull request [#51](https://github.com/Wolkenschutz/KeystoneLoot/pull/51) by [Hollicsh](https://github.com/Hollicsh) from Hollicsh/main

## 2.2.4 - 2026-04-28

### Improvements

- Loot spec reminder now also recommends the spec with the highest drop chance based on loot pool size

## 2.2.3 - 2026-04-25

### Bugfixes

- Fix tier changes affecting all specs instead of selected spec
- Update tooltip to use tier texture instead of icon for better visual representation

### Other Changes

- Update ruRU.lua
- Update ruRU.lua
- Merge pull request [#49](https://github.com/Wolkenschutz/KeystoneLoot/pull/49) by [Hollicsh](https://github.com/Hollicsh) from Hollicsh/main

## 2.2.2 - 2026-04-22

### Bugfixes

- Add socket bonus IDs for 250247 and 249920
- Update item validation logic in tooltip to check classId before specId
- Sort favorite items in favorites
- Enhance item addition logic to validate classId from character key

### Improvements

- Add tiered priority system to favorites

### Other Changes

- Bump TOC version to 120005
- Update localization for "Set Priority" to "Set Favorite" in multiple languages

## 2.2.1 - 2026-04-12

### Bugfixes

- auto-sync spec filter with current character spec on login and spec change
  The class/spec filter was only initialized once on first install via DB
  migration. If the player changed specs in-game or logged in after having
  previously selected a different spec in the addon, the filter would remain
  stale and items exclusive to the current spec would not appear.
  For example, item 193718 (Restoration Druid trinket from Algeth'ar Academy)
  was not visible when the stored specId did not match 105, even though the
  item data was correct.
  Changes:
- Register ACTIVE_TALENT_GROUP_CHANGED event to detect in-game spec changes
- Add SyncSpecFilter() that updates filters.classId and filters.specId to
  match the player's current class/spec at login and on every spec change
- Only syncs when the saved classId matches the current character's class,
  so manually browsing another class's loot is not disrupted
- Also fix item 193718 missing Balance/Feral/Guardian Druid specs

### Other Changes

- Merge pull request [#48](https://github.com/Wolkenschutz/KeystoneLoot/pull/48) by [Edulynch](https://github.com/Edulynch) from Edulynch/fix/auto-sync-spec-filter

### Other Changes

- Update data files

## 2.2.0 - 2026-04-10

### New Features

- manage characters (hide/delete) from settings dropdown

### Improvements

- trigger loot reminder on entering dungeon

## 2.1.6 - 2026-03-25

### Bugfixes

- Update teleport SpellID for Skyreach
- Change Keystone tooltip to old format with rank

### Other Changes

- Merge branch 'main' of https://github.com/Wolkenschutz/KeystoneLoot

## 2.1.5 - 2026-03-25

### Bugfixes

- Removed duplicate item level from Keystone tooltip

## 2.1.4 - 2026-03-20

### Bugfixes

- Update loot data with latest wow patch

### Other Changes

- Merge branch 'main' of https://github.com/Wolkenschutz/KeystoneLoot

## 2.1.3 - 2026-03-17

### Other Changes

- Enhance character dropdown setup with scroll mode configuration
- Merge branch 'main' of https://github.com/Wolkenschutz/KeystoneLoot

## 2.1.2 - 2026-03-15

### Other Changes

- Show all raids stacked when total bosses \<= 10
- Sort item by favorite, slot, id

## 2.1.1 - 2026-03-13

### Other Changes

- Bump DB version and migrate favoriteTooltip setting
- Merge branch 'main' of https://github.com/Wolkenschutz/KeystoneLoot

## 2.1.0 - 2026-03-13

### New Features

- Show favorite status and source in item tooltips

### Bugfixes

- Update observer for specId in KeystoneLootCatalystFrameMixin
- Update item upgrade values in UpgradeTracks and remove unused Favorites variable
- item_tooltip.lua:124: bad argument [#3](https://github.com/Wolkenschutz/KeystoneLoot/pull/3) by [Hollicsh](https://github.com/Hollicsh) to 'format' (string expected, got nil)

### Other Changes

- Merge branch 'main' of https://github.com/Wolkenschutz/KeystoneLoot
- Update README files
- Retrieve current class ID using Character module in tooltip logic
- Reduce code
- Please ask before modifying this addon

## 2.0.2 - 2026-03-04

### Bugfixes

- KeystoneLootCharDB

### Other Changes

- Merge branch 'main' of https://github.com/Wolkenschutz/KeystoneLoot

## 2.0.1 - 2026-03-04

### Bugfixes

- Message: Interface/AddOns/KeystoneLoot/modules/db.lua:21: attempt to index global 'KeystoneLootDB' (a nil value)

### Other Changes

- Merge branch 'main' of https://github.com/Wolkenschutz/KeystoneLoot

## 2.0.0 - 2026-03-04

### New Features

- KeystoneLoot V2

* Midnight Season 1 ready
* "All Specializations" in class filter
* "All Slots" in slot filter
* Multi-character favorites support
* Brand new design
  Thank you all for your continued support!

## 1.10.13 - 2026-02-11

### Other Changes

- Bump TOC version

## 1.10.12 - 2026-01-26

### Other Changes

- Update ruRU.lua
- Remove raid loot reminder functionality and related options - thanks patch 12.0 restrictions
- Merge branch 'main' of https://github.com/Wolkenschutz/KeystoneLoot
- Merge pull request [#45](https://github.com/Wolkenschutz/KeystoneLoot/pull/45) by [Hollicsh](https://github.com/Hollicsh) from Hollicsh/main
- Merge branch 'main' of https://github.com/Wolkenschutz/KeystoneLoot

## 1.10.11 - 2026-01-21

### Other Changes

- Update interface version to 120000

## 1.10.10 - 2025-12-03

### Other Changes

- Bump TOC Version

## 1.10.9 - 2025-10-16

### Bugfixes

- Turboboost item levels added to the dropdown #44

## 1.10.8 - 2025-10-12

### Other Changes

- Update KeystoneLoot.toc
- Merge pull request [#43](https://github.com/Wolkenschutz/KeystoneLoot/pull/43) by [Hollicsh](https://github.com/Hollicsh) from Hollicsh/main

## 1.10.7 - 2025-09-23

### Bugfixes

- Add new special bonus ID for item 243308

### Other Changes

- Update zhCN.lua
- Update zhCN.lua
- Merge pull request [#40](https://github.com/Wolkenschutz/KeystoneLoot/pull/40) by [nanjuekaien1](https://github.com/nanjuekaien1) from nanjuekaien1/patch-1

## 1.10.6 - 2025-08-18

### Other Changes

- Update deDE.lua
- Update esES.lua
- Update deDE.lua
- Update frFR.lua
- Update itIT.lua
- Update koKR.lua
- Update ptBR.lua
- Update ruRU.lua
- Update zhCN.lua
- Update zhTW.lua
- Merge pull request [#39](https://github.com/Wolkenschutz/KeystoneLoot/pull/39) by [rustynail1984](https://github.com/rustynail1984) from rustynail1984/main
- Add the cloak cosmetic from the raid to the blacklist for upgrading
- Merge branch 'main' of https://github.com/Wolkenschutz/KeystoneLoot
- Change the default naming for the Catalyst

## 1.10.5 - 2025-08-10

### Bugfixes

- Raid boss order
- TWW season 3 catalyst non-set items
- Raid boss npc ids

## 1.10.4 - 2025-08-06

### Bugfixes

- Season 3 dungeon data

## 1.10.3 - 2025-08-06

### Bugfixes

- Dialogue temporarily fixed
- Season 3 bonus ids

### Other Changes

- Dump toc version
- Update for season 3

## 1.10.2 - 2025-06-28

### Other Changes

- Update KeystoneLoot.toc
- Merge pull request [#36](https://github.com/Wolkenschutz/KeystoneLoot/pull/36) by [rustynail1984](https://github.com/rustynail1984) from rustynail1984/main

## 1.10.1 - 2025-05-14

### Other Changes

- New item levels added to the item level dropdown.

## 1.10.0 - 2025-05-03

### New Features

- Favorites can now be shared with other players. #34

### Other Changes

- Merge branch 'main' of https://github.com/Wolkenschutz/KeystoneLoot
- Update ruRU.lua
- Merge pull request [#35](https://github.com/Wolkenschutz/KeystoneLoot/pull/35) by [Hollicsh](https://github.com/Hollicsh) from Hollicsh/main
- Bump TOC version

## 1.9.11 - 2025-04-15

### Improvements

- Optimize Loot Reminder logic

## 1.9.10 - 2025-03-14

### Bugfixes

- Gallywix's NPC ID fixed
- Fixed incorrect item level in raid dropdown

### Other Changes

- Merge branch 'main' of https://github.com/Wolkenschutz/KeystoneLoot

## 1.9.9 - 2025-03-04

### Bugfixes

- Added Tier Set Tokens to upgrade blacklist

### Other Changes

- Updated item level dropdown menu for TWW Season 2
- Title updated for TWW Season 2
- M+ dungeons and raid updated for TWW Season 2 (items coming in step 2)
- Dump TOC Version for WoW Patch 11.1.0
- Catalyst items updated for TWW Season 2
- Catalyst items updated for TWW Season 2
- Raid loot updated for TWW Season 2
- Added NPC IDs for the raid loot reminder
- Dungeon loot updated for TWW Season 2

## 1.9.8 - 2024-12-18

### Other Changes

- Update KeystoneLoot.toc
- Merge pull request [#33](https://github.com/Wolkenschutz/KeystoneLoot/pull/33) by [rustynail1984](https://github.com/rustynail1984) from rustynail1984/main

## 1.9.7 - 2024-12-15

### Improvements

- Minimap button is now a DataBroker if the requirements are right

## 1.9.6 - 2024-10-27

### Other Changes

- TOC interface version updated.

## 1.9.5 - 2024-10-12

### Bugfixes

- Item 'Mistcaller Ocarina' now shows the use effect.

## 1.9.4 - 2024-09-27

### Bugfixes

- Favorite Catalyst items will appear again.
- Tooltip for Veteran, Champion and Heroic items has been fixed

## 1.9.3 - 2024-09-19

### Improvements

- TWW Season 1 Catalyst non-set items added.

## 1.9.2 - 2024-09-16

### Bugfixes

- Fixed incorrect raid NPC IDs

## 1.9.1 - 2024-09-11

### Bugfixes

- Fresh update for TWW Season 1

### Other Changes

- Update ruRU.lua
- Merge pull request [#28](https://github.com/Wolkenschutz/KeystoneLoot/pull/28) by [Hollicsh](https://github.com/Hollicsh) from Hollicsh/patch-5

## 1.9.0 - 2024-09-09

### New Features

- Highlighting items by stats

### Bugfixes

- Added missing npc ids
- Dungeon title now automatically scales so it isn't truncated
- Raid boss title now automatically scales so it isn't truncated

### Improvements

- Added class sets for the Catalyst

### Other Changes

- Merge branch 'main' of https://github.com/Wolkenschutz/KeystoneLoot
- Language files updated

## 1.8.7 - 2024-09-04

### Other Changes

- M+ dungeon update for TWW Season 1

## 1.8.6 - 2024-08-29

### Other Changes

- Raid update for TWW Season 1 (M+ dungeons coming later)

## 1.8.5 - 2024-08-14

### Bugfixes

- Cooldown error with the teleport buttons has been fixed #26

### Other Changes

- Update zhTW.lua
- Update zhTW.lua
- Merge pull request [#25](https://github.com/Wolkenschutz/KeystoneLoot/pull/25) by [EKE00372](https://github.com/EKE00372) from EKE00372/patch-2

### Other Changes

- Bump TOC version

## 1.8.4 - 2024-08-03

### Bugfixes

- Translation fixed

### Other Changes

- "New" lettering removed
- Texture no longer necessary as it is now implemented in the game
- DF Season 3 removed
- Bump interface version

## 1.8.3 - 2024-06-28

### Other Changes

- Update zhTW.lua
- Update zhCN.lua
- Update zhTW.lua
- Update zhTW/zhCN from EKE00372

## 1.8.2 - 2024-06-11

### Bugfixes

- Catalyst items for Monk and Evoker now display the correct tooltip. #22

### Other Changes

- Update ruRU.lua

## 1.8.1 - 2024-06-05

### Improvements

- The dropdown menu now has the new design from TWW.
- The options icon has the new design from TWW.

## 1.8.0 - 2024-05-27

### New Features

- Show item level in keystone tooltip

## 1.7.2 - 2024-05-13

### Bugfixes

- Fixed an error that caused a Taint error "CastSpellById".
- Allow the frame to be opened and closed while in combat.

## 1.7.1

## Bugfixes

- Fixed missing texture for Glimmeron.
- Fixed a bug in loot reminder where the same item was shown multiple times.
- Fixed a bug that displayed the loot reminder when it wasn't necessary.

### Improvements

- Loot reminder enabled for raids.

### Other Changes

- TOC version updated.

## 1.7.0

### New Feature

- KeystoneLoot now includes raids. \\o/

### Bugfixes

- Items from 'Miscellaneous' now have the correct tooltip.

### Improvements

- M+0 has been added to the item levels for Champion for completeness.
- Now, a small exclamation mark appears on the item icons in the favorites when it drops for a different specialization.

### Other Changes

- English is now always loaded as the default language and can be overridden by other languages.

## 1.6.1

### Improvements

- Added Dragonflight Season 4 Catalyst items

### Other Changes

- Season 4 activated

## 1.6.0

### New Features

- Dungeon teleports added. A small button next to the title.
- The window now closes with the ESC key.

### Bugfixes

- The season is no longer automatically detected. There were too many errors.
- The minimap button is now displayed correctly.

### Improvements

- Some parts of the code have been completely reworked.

### Other Changes

- Season 4 information added.
- All settings have been reset due to the rework.
- TOC version updated.

## 1.5.3

### Other Changes

- Update ruRU by Hollicsh

## 1.5.2

### Improvements

- Renew Options, now directly in KeystoneLoot
- New Option, Favorites across all specializations

### Bugfixes

- Bump DB Version
- Fixed Catalyst items for new favorites option
- Fixed Catalyst items for people who had never favorited a Catalyst item (Thanks Kuuhaku@WoW)

## 1.5.1

* If no specialization name was present, there was a nil error.
* Update ruRU. (Thanks Valdemar@Github)

## 1.5.0

* New feature! You will now be notified that you could change your loot specialization because you have favorited items for a different specialization.
* "All Specializations" has been removed due to the new feature.
* The first steps for raids are done. (not finished yet)

## 1.4.4

* An error with the 'PeriodicTable' library has been fixed.
* TOC bump.

## 1.4.3

* Another bug has been fixed that caused items from "Rise" to appear in "Fall".
* Fixed a minor issue when it was a new character.

## 1.4.2

* A bug has been fixed that caused items from "Rise" to appear in "Fall".

## 1.4.1

* The last selection will now be saved.

## 1.4.0

* "Dawn of the Infinite" is now displayed as 2 dungeons! Unfortunately, this requires resetting the favorites for this dungeon...

## 1.3.6

* An issue has been fixed where the item level of some items was not displayed correctly, and Divergent items now have their bonus effect!
* Added a small text for the mega dungeon to better understand from which section you obtain this item. Previously favorited items must be favored again for the text to be displayed.

## 1.3.5

* An issue has been resolved where Season 3 Catalyst items were not visible.

## 1.3.4

* Old Season 2 removed. (Addon is automatically ready for Season 3 as soon as it starts)

## 1.3.3

* Preparations for Patch 10.2.0 (New Dropdown Entries, New Catalyst Items)

## 1.3.2

* TOC bump for Patch 10.1.7

## 1.3.1

* Favorites are now saved based on the selected specialization.

## 1.3.0

* Revival Catalyst items are now also displayed if the selected slot has one.
* Minor adjustments in the code.

## 1.2.1

* Restructured item level dropdown menu.
* Update ruRU. (Thanks Valdemar@Github)

## 1.2.0

* Completely rebuilt the dropdown menu. (Patch 10.1.5 Taint error, thanks Blizzard...)
* If no information is available for the tooltip, it updates automatically once information becomes available.
* Dress-up cursor is displayed when a modifier key is pressed.
* Update zhTW/zhCN. (Thanks EKE00372@Github)
* Added a new item subtitle for Patch 10.1.5. (Myth: x/3)

## 1.1.0

* Added dropdown menu to change the item level.

## 1.0.2

* Added text if no season is active.
* Title now displays the current season.
* Minor adjustments in the code.

## 1.0.1

* Bug fix for zhTW clients.
