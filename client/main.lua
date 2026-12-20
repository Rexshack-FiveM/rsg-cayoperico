local islandOn = false
local running = true
local requested = {}

local function debug(msg)
    if Config.Debug then print(('[rsg-cayoperico] %s'):format(msg)) end
end

---------------------------------------------------------------- IPLs
-- IPLs the state table controls; they are never loaded from Config.Ipls
local managed = {}
for _, n in ipairs({ 'h4_mansion_gate_closed', 'h4_mansion_gate_broken', 'h4_islandairstrip_doorsclosed', 'h4_islandairstrip_doorsopen',
    'h4_underwater_gate_closed', 'h4_beach_party', 'h4_beach_props_party', 'h4_islandx_mansion_guardfence',
    'h4_islandx_mansion_entrance_fence', 'h4_islandx_mansion_b_side_fence', 'h4_islandx_sea_mines', 'h4_island_padlock_props',
    'h4_islandxdock_water_hatch', 'h4_islandx_barrack_hatch', 'h4_boatblockers' }) do managed[n] = true end

local function setIpl(name, on)
    if on then
        RequestIpl(name)
        requested[#requested + 1] = name
    else
        RemoveIpl(name)
    end
end

local function applyState(key)
    local s = Config.State
    local v = s[key]
    if key == 'mansionGate' then
        setIpl('h4_mansion_gate_closed', v ~= 'broken'); setIpl('h4_Mansion_Gate_Broken', v == 'broken')
    elseif key == 'airstripDoors' then
        setIpl('h4_islandairstrip_doorsclosed', v ~= 'open'); setIpl('h4_islandairstrip_doorsopen', v == 'open')
    elseif key == 'underwaterGate' then setIpl('h4_Underwater_Gate_Closed', v and true or false)
    elseif key == 'beachParty' then setIpl('h4_beach_party', v and true or false); setIpl('h4_beach_props_party', v and true or false)
    elseif key == 'fences' then
        for _, n in ipairs({ 'h4_IslandX_Mansion_GuardFence', 'h4_IslandX_Mansion_Entrance_Fence', 'h4_IslandX_Mansion_B_Side_Fence' }) do setIpl(n, v and true or false) end
    elseif key == 'seaMines' then setIpl('h4_islandx_sea_mines', v and true or false)
    elseif key == 'padlocks' then setIpl('h4_island_padlock_props', v and true or false)
    elseif key == 'hatches' then setIpl('h4_islandxdock_water_hatch', v and true or false); setIpl('h4_islandx_barrack_hatch', v and true or false)
    elseif key == 'boatBlockers' then setIpl('h4_BoatBlockers', v and true or false)
    elseif key == 'strandedDisc' then
        if v == 'random' then v = (math.random(2) == 1) and 'whale' or 'shark'; s.strandedDisc = v end
        setIpl('h4_islandx_disc_StrandedWhale', v == 'whale'); setIpl('h4_islandx_disc_StrandedShark', v == 'shark')
    end
end

local stateKeys = { 'mansionGate', 'airstripDoors', 'underwaterGate', 'beachParty', 'fences', 'seaMines', 'padlocks', 'hatches', 'boatBlockers', 'strandedDisc' }

if Config.Features.ipls then
    CreateThread(function()
        for _, name in ipairs(Config.Ipls) do
            if not managed[name:lower()] then
                RequestIpl(name)
                requested[#requested + 1] = name
            end
        end
        for _, k in ipairs(stateKeys) do applyState(k) end
        debug(('requested %d IPLs'):format(#requested))
    end)
end

-- Change one state value at run time, e.g. exports['rsg-cayoperico']:SetState('beachParty', false)
exports('SetState', function(key, value)
    if Config.State[key] == nil then return false end
    Config.State[key] = value
    applyState(key)
    return true
end)
exports('GetState', function(key) if key then return Config.State[key] end return Config.State end)

---------------------------------------------------------------- island on and off
local function setIsland(on)
    SetIslandEnabled('HeistIsland', on)
    SetUseIslandMap(on)
    SetAiGlobalPathNodesType(on)
    SetScenarioGroupEnabled('Heist_Island_Peds', on)
    SetAudioFlag('PlayerOnDLCHeist4Island', on)
    SetAmbientZoneListStatePersistent('AZL_DLC_Hei4_Island_Zones', on, on)
    SetAmbientZoneListStatePersistent('AZL_DLC_Hei4_Island_Disabled_Zones', not on, true)
    SetToggleMinimapHeistIsland(on)
    islandOn = on
    debug(on and 'island on' or 'island off')
end

if Config.Features.island then
    CreateThread(function()
        local isl = Config.Island
        Wait(isl.startDelay)
        SetZoneEnabled(GetZoneFromNameId(isl.disableZone), false)
        SetDeepOceanScaler(isl.deepOceanScaler)
        while running do
            local near = #(GetEntityCoords(PlayerPedId()) - isl.center) < isl.radius
            if near ~= islandOn then setIsland(near) end
            Wait(isl.checkSeconds * 1000)
        end
    end)
end

---------------------------------------------------------------- minimap
if Config.Features.radar then
    CreateThread(function()
        local r = Config.Radar
        local interior = GetHashKey(r.interior)
        while running do
            if not r.onlyNearIsland or islandOn then
                SetRadarAsExteriorThisFrame()
                SetRadarAsInteriorThisFrame(interior, r.center.x, r.center.y, 0, 0)
                Wait(0)
            else
                Wait(1000)
            end
        end
    end)
end

---------------------------------------------------------------- stop
AddEventHandler('onResourceStop', function(res)
    if res ~= GetCurrentResourceName() then return end
    running = false
    if islandOn then setIsland(false) end
    for _, name in ipairs(requested) do RemoveIpl(name) end
    for _, n in ipairs({ 'h4_islandx_disc_StrandedWhale', 'h4_islandx_disc_StrandedShark', 'h4_Mansion_Gate_Broken', 'h4_islandairstrip_doorsopen' }) do RemoveIpl(n) end
end)
