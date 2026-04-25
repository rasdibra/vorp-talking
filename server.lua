local talkingPlayers = {}

RegisterServerEvent("vorp_voice:playerTalking")
AddEventHandler("vorp_voice:playerTalking", function(isTalking)
    local src = source

    if isTalking then
        talkingPlayers[src] = true
    else
        talkingPlayers[src] = nil
    end

    TriggerClientEvent("vorp_voice:updateTalking", -1, talkingPlayers)
end)

-- Clean on disconnect
AddEventHandler("playerDropped", function()
    local src = source
    talkingPlayers[src] = nil

    TriggerClientEvent("vorp_voice:updateTalking", -1, talkingPlayers)
end)