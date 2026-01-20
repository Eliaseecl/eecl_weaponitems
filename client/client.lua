


RegisterCommand("guardar",function()
    local playerPed = PlayerPedId()
    nothing, weapon = GetCurrentPedWeapon(playerPed, true)
    for i,v in pairs(Config.Armas) do 
        if weapon == GetHashKey(v) then
            TriggerServerEvent('eecl_weaponitems:guardar',v)
        end
    end
end)

RegisterCommand("balas",function()
    local playerPed = PlayerPedId()
    nothing, weapon = GetCurrentPedWeapon(playerPed, true)
    for i,v in pairs(Config.Armas) do 
        if weapon == GetHashKey(v) then
            TriggerServerEvent('eecl_weaponitems:balas',v)
        end
    end
end)

RegisterNetEvent('eecl_weaponitems:cargar')
AddEventHandler('eecl_weaponitems:cargar', function(cantidad)
    ped = PlayerPedId() 
    if IsPedArmed(ped, 4) then
        hash=GetSelectedPedWeapon(ped)
        if hash~=nil then
            AddAmmoToPed(ped, hash, cantidad)
            TriggerServerEvent('eecl_weaponitems:remove',cantidad)
            ESX.ShowNotification(Config.Locales["usarcargador"])
        else
        ESX.ShowNotification(Config.Locales["noarma"])
        end
    else
        ESX.ShowNotification(Config.Locales["nocompatible"])
    end
end)