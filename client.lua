-- Resource name: talking

local talkingPlayers = {}

-- Detect when local player is talking (RedM FIX)
Citizen.CreateThread(function()
    while true do
        Citizen.Wait(100)

        local isTalking = MumbleIsPlayerTalking(PlayerId())
        TriggerServerEvent("vorp_voice:playerTalking", isTalking)
    end
end)

-- Receive talking players list from server
RegisterNetEvent("vorp_voice:updateTalking")
AddEventHandler("vorp_voice:updateTalking", function(players)
    talkingPlayers = players
end)

-- Draw 3D Speaker above head only when close
Citizen.CreateThread(function()
    while true do
        Citizen.Wait(0)

        local localPed = PlayerPedId()
        local localCoords = GetEntityCoords(localPed)

        for _, player in ipairs(GetActivePlayers()) do
            local serverId = GetPlayerServerId(player)

            if talkingPlayers[serverId] then
                local ped = GetPlayerPed(player)
                local coords = GetEntityCoords(ped)

                local distance = Vdist(localCoords.x, localCoords.y, localCoords.z, coords.x, coords.y, coords.z)

                -- Show symbol only if within 5 meters
                if distance <= 5.0 then
                    -- vendos simbolin pak më poshtë kokës (1.0 -> 1.0 + offset)
                    DrawText3D(coords.x, coords.y, coords.z + 1.0, "*") 
                end
            end
        end
    end
end)

-- 3D Text function with red color
function DrawText3D(x, y, z, text)
    local onScreen, _x, _y = GetScreenCoordFromWorldCoord(x, y, z)
    if onScreen then
        SetTextScale(0.35, 0.35)
        SetTextFontForCurrentCommand(1)
        SetTextColor(255, 0, 0, 215) -- ngjyra e kuqe
        SetTextCentre(1)
        DisplayText(CreateVarString(10, "LITERAL_STRING", text), _x, _y)
    end
end