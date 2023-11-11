local QBCore = exports['qb-core']:GetCoreObject()
RegisterCommand("inspect" ,function(source, args) -- registers the command
        
    local input = args[1] -- gets the first argument from the command
    local src = source -- gets the player who ran the command

    -- checks to see if the player has the permission to run the command
   if QBCore.Functions.HasPermission(src, 'admin') or IsPlayerAceAllowed(src, 'command') then
       local targetPlayer = QBCore.Functions.GetPlayer(tonumber(input))

        -- checks to see if the player is online      
       if targetPlayer ~= nil then

           local bank = targetPlayer.PlayerData.money["bank"] -- gets the bank money from the player
           local cash = targetPlayer.PlayerData.money["cash"] -- gets the cash money from the player
           local job = targetPlayer.PlayerData.job.name -- gets the job name from the player
           local gang = targetPlayer.PlayerData.gang.name -- gets the gang name from the player
           local firstname = targetPlayer.PlayerData.charinfo.firstname -- gets the firstname from the player
            local lastname = targetPlayer.PlayerData.charinfo.lastname -- gets the lastname from the player

            TriggerClientEvent("inspect-admin:client:Check", src, targetPlayer, bank, cash,job, gang, firstname, lastname)
            -- sends the player info to the client
       else
              TriggerClientEvent("inspect-admin:client:Check",src, targetPlayer) 
              -- if the player is not online, it will send the player info as nil
      end
    else
        BanPlayer(src) -- if the player doesn't have the permission to run the command, it will ban the player
    end
    end) 
   

 























