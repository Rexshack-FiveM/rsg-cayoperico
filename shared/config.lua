Config = {}

-- Cayo Perico is client side only: every player loads the island IPLs and turns the island on while near it.
-- If the game crashes, turn the Features off one at a time (ipls, island, radar) to find which one causes it.
Config.Features = {
    ipls = true,    -- request the island IPLs (the island itself)
    island = true,  -- turn the island on near it and off again away from it (map, paths, peds, audio)
    radar = true,   -- the island minimap
}

Config.Debug = false -- prints island on/off and IPL loading to the F8 console

-- The island is switched on within Radius metres of Center and off again beyond it. Checked every CheckSeconds.
Config.Island = {
    center = vector3(4840.571, -5174.425, 2.0),
    radius = 2000.0,
    checkSeconds = 5,
    startDelay = 2500,   -- ms to wait after the resource starts before the first check
    disableZone = 'PrLog',   -- the prologue zone is turned off, as the game does for the island
    deepOceanScaler = 0.0,
}

-- The island minimap: the game's fake interior for the island, placed at the island, set every frame.
-- onlyNearIsland = true runs it only while the island is on (less work, but not the original behaviour).
Config.Radar = {
    interior = 'h4_fake_islandx',
    center = { x = 4700.0, y = -5145.0 },
    onlyNearIsland = false,
}

-- Island state, taken from the game's own island script (fm_deathmatch_controler). These IPLs are managed here
-- instead of in Config.Ipls. true = shown, false = removed. Change live with exports['rsg-cayoperico']:SetState(key, value).
Config.State = {
    mansionGate = 'closed',  -- 'closed' or 'broken' (h4_mansion_gate_closed / h4_Mansion_Gate_Broken)
    airstripDoors = 'closed',-- 'closed' or 'open' (h4_islandairstrip_doorsclosed / _doorsopen)
    underwaterGate = true,   -- h4_Underwater_Gate_Closed
    beachParty = true,       -- h4_beach_party + h4_beach_props_party
    fences = true,           -- the three mansion fence IPLs
    seaMines = true,         -- h4_islandx_sea_mines
    padlocks = true,         -- h4_island_padlock_props
    hatches = true,          -- dock water hatch + barrack hatch
    boatBlockers = true,     -- h4_BoatBlockers
    strandedDisc = 'random', -- 'whale', 'shark', 'random' or 'none' (h4_islandx_disc_Stranded*)
}

Config.Ipls = {
    'h4_islandairstrip', 'h4_islandairstrip_props', 'h4_islandx_mansion', 'h4_islandx_mansion_props',
    'h4_islandx_props', 'h4_islandxdock', 'h4_islandxdock_props', 'h4_islandxdock_props_2',
    'h4_islandxtower', 'h4_islandx_maindock', 'h4_islandx_maindock_props', 'h4_islandx_maindock_props_2',
    'h4_IslandX_Mansion_Vault', 'h4_islandairstrip_propsb', 'h4_beach', 'h4_beach_props',
    'h4_beach_bar_props', 'h4_islandx_barrack_props', 'h4_islandx_checkpoint', 'h4_islandx_checkpoint_props',
    'h4_islandx_Mansion_Office', 'h4_islandx_Mansion_LockUp_01', 'h4_islandx_Mansion_LockUp_02', 'h4_islandx_Mansion_LockUp_03',
    'h4_islandairstrip_hangar_props', 'h4_IslandX_Mansion_B', 'h4_islandairstrip_doorsclosed', 'h4_Underwater_Gate_Closed',
    'h4_mansion_gate_closed', 'h4_aa_guns', 'h4_IslandX_Mansion_GuardFence', 'h4_IslandX_Mansion_Entrance_Fence',
    'h4_IslandX_Mansion_B_Side_Fence', 'h4_IslandX_Mansion_Lights', 'h4_islandxcanal_props', 'h4_beach_props_party',
    'h4_islandX_Terrain_props_06_a', 'h4_islandX_Terrain_props_06_b', 'h4_islandX_Terrain_props_06_c', 'h4_islandX_Terrain_props_05_a',
    'h4_islandX_Terrain_props_05_b', 'h4_islandX_Terrain_props_05_c', 'h4_islandX_Terrain_props_05_d', 'h4_islandX_Terrain_props_05_e',
    'h4_islandX_Terrain_props_05_f', 'H4_islandx_terrain_01', 'H4_islandx_terrain_02', 'H4_islandx_terrain_03',
    'H4_islandx_terrain_04', 'H4_islandx_terrain_05', 'H4_islandx_terrain_06', 'h4_ne_ipl_00',
    'h4_ne_ipl_01', 'h4_ne_ipl_02', 'h4_ne_ipl_03', 'h4_ne_ipl_04',
    'h4_ne_ipl_05', 'h4_ne_ipl_06', 'h4_ne_ipl_07', 'h4_ne_ipl_08',
    'h4_ne_ipl_09', 'h4_nw_ipl_00', 'h4_nw_ipl_01', 'h4_nw_ipl_02',
    'h4_nw_ipl_03', 'h4_nw_ipl_04', 'h4_nw_ipl_05', 'h4_nw_ipl_06',
    'h4_nw_ipl_07', 'h4_nw_ipl_08', 'h4_nw_ipl_09', 'h4_se_ipl_00',
    'h4_se_ipl_01', 'h4_se_ipl_02', 'h4_se_ipl_03', 'h4_se_ipl_04',
    'h4_se_ipl_05', 'h4_se_ipl_06', 'h4_se_ipl_07', 'h4_se_ipl_08',
    'h4_se_ipl_09', 'h4_sw_ipl_00', 'h4_sw_ipl_01', 'h4_sw_ipl_02',
    'h4_sw_ipl_03', 'h4_sw_ipl_04', 'h4_sw_ipl_05', 'h4_sw_ipl_06',
    'h4_sw_ipl_07', 'h4_sw_ipl_08', 'h4_sw_ipl_09', 'h4_islandxtower_veg',
    'h4_islandx_sea_mines', 'h4_islandx', 'h4_islandx_barrack_hatch', 'h4_islandxdock_water_hatch',
    'h4_beach_party',
}
