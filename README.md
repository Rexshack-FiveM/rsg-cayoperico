# rsg-cayoperico

> **For FiveM for GTA V Enhanced only.** Not tested on a live server.

Cayo Perico for your server: loads the island IPLs, switches the island on when a player is near it (map, paths, peds, audio) and shows the island minimap.

- Start it with `ensure rsg-cayoperico`. There is nothing for players to do; they can fly or sail to the island.
- It is client side only: no database, no locale, no server side, so nothing is logged to Discord.
- If the game crashes, set one of `Config.Features` (`ipls`, `island`, `radar`) to `false` at a time in `shared/config.lua` to find the cause.

## Install
1. Add `ensure rsg-cayoperico` to server.cfg (the txAdminRecipe does this).
2. Do not run another resource that loads the Cayo Perico IPLs or sets the island radar at the same time.

See DOCS.md for details.

## Credits
Ported from the rex-cayoperico QBCore resource of RexshackGaming.

## Support
- https://buymeacoffee.com/rexshack
- https://rexshack.tebex.store

## State and extras (1.1.0)
Found in the game's own island script (`fm_deathmatch_controler`): it switches island IPL variants on and off. `Config.State` exposes these:
`mansionGate` (closed or broken), `airstripDoors` (closed or open), `underwaterGate`, `beachParty`, `fences`, `seaMines`, `padlocks`, `hatches`, `boatBlockers`, and `strandedDisc` (whale, shark, random or none).
These IPLs are managed by the state table and skipped when loading `Config.Ipls`.
Change one live from another resource: `exports['rsg-cayoperico']:SetState('beachParty', false)`; read with `GetState(key)`. The change is client side and only for that player, so call it on every client that should see it (for example from a server event).
The game also removes wanted level on the island; that is not copied here. Not tested in game.
