Citizen.CreateThread(function()
    -- Register command /inspect
    RegisterNetEvent("inspect-admin:client:Check")
    AddEventHandler("inspect-admin:client:Check", function(targetPlayer, bank, cash, job, gang, firstname, lastname)
        
       -- checks to see if the player is online
        if targetPlayer ~= nil then

            -- prints the player info in chat
            TriggerEvent("chat:addMessage", {
                color = {255, 255, 255},
                multiline = true,
                args = { firstname.." "..lastname," | Bank: " .. bank .. " | Cash: " .. cash .. " | Job: " .. job .. " | Gang: " .. gang}
            }) 
        else

            -- prints error message in chat
            TriggerEvent("chat:addMessage", {
                color = {0, 0, 255},
                multiline = true,
                args = { "ServerInfo ", " Player not found or not Online!" }
            }) 
        end
    end)

    -- Adds suggestion to the command /inspect in chat
    TriggerEvent('chat:addSuggestion', '/inspect', 'Check PlayerInfo (admin)', {
        { name="ID", help="Player ID" }
    })
end)