-- ESX.RegisterUsableItem("phone",function(source)
--     local xPlayer = ESX.GetPlayerFromId(source)
--     xPlayer.addWeapon(string.upper("weapon_pistol"), 0)
-- end)

CreateThread(function()
	for k,v in pairs(Config.Armas) do
		ESX.RegisterUsableItem(v, function(source)
      local xPlayer = ESX.GetPlayerFromId(source)
      local loadoutNum, weapon = xPlayer.getWeapon(v)
      if not weapon then
        xPlayer.addWeapon(string.upper(v), 0)
        xPlayer.removeInventoryItem(v, 1)
        TriggerClientEvent('esx:showNotification', source, Config.Locales["notificacion"])
      else 
        TriggerClientEvent('esx:showNotification', source, Config.Locales["yatieneestaarma"])
      end
    end)
  end
end)

ESX.RegisterUsableItem('balas100', function(source)
	TriggerClientEvent('eecl_weaponitems:cargar', source, 100)
end)

ESX.RegisterUsableItem('balas30', function(source)
	TriggerClientEvent('eecl_weaponitems:cargar', source, 30)
end)

ESX.RegisterUsableItem('balas10', function(source)
	TriggerClientEvent('eecl_weaponitems:cargar', source, 10)
end)

ESX.RegisterUsableItem('balas', function(source)
	TriggerClientEvent('eecl_weaponitems:cargar', source, 1)
end)


RegisterCommand("recargar",function(source)
  TriggerClientEvent('eecl_weaponitems:cargar', source, 100)
end)


if Config.Autoinstall then
  RegisterCommand("intalarbased",function(source)
    for i,v in pairs(Config.Armas) do 
      local name = v
      local label = ESX.GetWeaponLabel(v)
      local weight = Config.PesoArmas
      print("se esta instalando "..name)
      local id = MySQL.insert.await('INSERT INTO `items` (name, label, weight) VALUES (?, ?, ?)', {
        name, label, weight
      })
      
    end
    print("INSTALACION EXITOSA DE TODAS LAS ARMAS")
  end)
end


-- RegisterCommand("probar", function(source) -- esto lo hare una funcion para llamarlo desde el client
RegisterNetEvent('eecl_weaponitems:guardar')
AddEventHandler('eecl_weaponitems:guardar',function(arma)
    local arma = string.upper(arma)
    local xPlayer = ESX.GetPlayerFromId(source)
    local loadoutNum, weapon = xPlayer.getWeapon(arma)
    local test = xPlayer.getWeapon(arma)
    if weapon then
      local balas = weapon.ammo
      xPlayer.removeWeapon(arma)
      xPlayer.addInventoryItem(arma, 1)
      while balas >= 100 do
        balas = balas - 100
        xPlayer.addInventoryItem("balas100", 1)
        -- -- Aqui te va a quitar las balas del arma y te dara balas
      end

      while balas >= 30 do
        balas = balas - 30
        xPlayer.addInventoryItem("balas30", 1)
        -- Aqui te va a quitar las balas del arma y te dara balas
      end

      while balas >= 10 do
        balas = balas - 10
        xPlayer.addInventoryItem("balas10", 1)
        -- Aqui te va a quitar las balas del arma y te dara balas
      end

      if balas > 0 then
        xPlayer.addInventoryItem("balas", balas)
        balas = balas - balas  
        -- aqui te va a dar todas las balas en balas individuales
      end  
    else
      print('weapon not found!')
    end
end)

RegisterNetEvent('eecl_weaponitems:balas')
AddEventHandler('eecl_weaponitems:balas',function(arma)
    local arma = string.upper(arma)
    local xPlayer = ESX.GetPlayerFromId(source)
    local loadoutNum, weapon = xPlayer.getWeapon(arma)
    local test = xPlayer.getWeapon(arma)
    if weapon then
      local balas = weapon.ammo
      xPlayer.removeWeaponAmmo(arma, balas)
      while balas >= 100 do
        balas = balas - 100
        xPlayer.addInventoryItem("balas100", 1)
        -- -- Aqui te va a quitar las balas del arma y te dara balas
      end

      while balas >= 30 do
        balas = balas - 30
        xPlayer.addInventoryItem("balas30", 1)
        -- Aqui te va a quitar las balas del arma y te dara balas
      end

      while balas >= 10 do
        balas = balas - 10
        xPlayer.addInventoryItem("balas10", 1)
        -- Aqui te va a quitar las balas del arma y te dara balas
      end

      if balas > 0 then
        xPlayer.addInventoryItem("balas", balas)
        balas = balas - balas
        -- aqui te va a dar todas las balas en balas individuales
      end
    else
      print('weapon not found!')
    end
end)



RegisterServerEvent('eecl_weaponitems:remove')
AddEventHandler('eecl_weaponitems:remove', function(cantidad)
	local xPlayer = ESX.GetPlayerFromId(source)
  if cantidad == 100 then
	  xPlayer.removeInventoryItem('balas100', 1)
  end 

  if cantidad == 30 then
	  xPlayer.removeInventoryItem('balas30', 1)
  end 

  if cantidad == 10 then
	  xPlayer.removeInventoryItem('balas10', 1)
  end 

  if cantidad == 1 then
	  xPlayer.removeInventoryItem('balas', 1)
  end

end)

