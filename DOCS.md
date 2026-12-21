# rsg-cayoperico documentation

> **For FiveM for GTA V Enhanced only.** Nothing here has been tested in game, and it is not known whether every call behaves the same on FiveM Enhanced.

## Overview
Client side only (`client/main.lua`, `shared/config.lua`). Three independent parts, each with a switch in `Config.Features`.

## IPLs (`Config.Features.ipls`)
On start every name in `Config.Ipls` (97 IPLs: airstrip, mansion, docks, beach, tower, checkpoint, barracks, terrain and the `ne`, `nw`, `se`, `sw` island blocks) is requested. They are removed again when the resource stops. The list is the one of the original resource with one duplicate entry removed.

## Island on and off (`Config.Features.island`)
Every `Config.Island.checkSeconds` the player's distance to `Config.Island.center` is checked. Within `radius` metres (2000) the island is switched on, beyond it off again:
- `SetIslandEnabled('HeistIsland')`, `SetUseIslandMap`, `SetAiGlobalPathNodesType` (the island's path nodes).
- `SetScenarioGroupEnabled('Heist_Island_Peds')` and the ambient zone lists `AZL_DLC_Hei4_Island_Zones` and `AZL_DLC_Hei4_Island_Disabled_Zones`, plus the audio flag `PlayerOnDLCHeist4Island`.
- `SetToggleMinimapHeistIsland`.
After `startDelay` the prologue zone (`disableZone`) is disabled and the deep ocean scaler is set to `deepOceanScaler`. The island is switched off when the resource stops.

## Minimap (`Config.Features.radar`)
Every frame the radar is set to the island's fake interior (`Config.Radar.interior`) at `Config.Radar.center`, as in the original. `Config.Radar.onlyNearIsland = true` does this only while the island is on, which is less work but not the original behaviour.

## Debugging
`Config.Debug = true` prints the number of IPLs requested and each island on or off change to the F8 console. If the game crashes, turn the three features off one by one.

## Known limitations
- Untested in game and on FiveM Enhanced.
- Other resources that load the Cayo Perico IPLs, switch the island or set the radar interior will conflict. Searched in rsg-framework-fivem: none does.
- `rsg-ipl` (ex bob74_ipl) only requests the Cayo mansion IPL and the nightclub and submarine interiors, so it does not clash with this resource; check in game.

## Support
- https://buymeacoffee.com/rexshack
- https://rexshack.tebex.store

## State and extras (1.1.0)
Found in the game's own island script (`fm_deathmatch_controler`): it switches island IPL variants on and off. `Config.State` exposes these:
`mansionGate` (closed or broken), `airstripDoors` (closed or open), `underwaterGate`, `beachParty`, `fences`, `seaMines`, `padlocks`, `hatches`, `boatBlockers`, and `strandedDisc` (whale, shark, random or none).
These IPLs are managed by the state table and skipped when loading `Config.Ipls`.
Change one live from another resource: `exports['rsg-cayoperico']:SetState('beachParty', false)`; read with `GetState(key)`. The change is client side and only for that player, so call it on every client that should see it (for example from a server event).
The game also removes wanted level on the island; that is not copied here. Not tested in game.
