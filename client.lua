local RSGCore = exports['rsg-core']:GetCoreObject()
local spawnedObjects = {}

CreateThread(function()
    for id, data in pairs(Config.Collectibles) do
        local obj = CreateObject(data.model, data.coords.x, data.coords.y, data.coords.z - 1.0, false, false, false)
        PlaceObjectOnGroundProperly(obj)
        FreezeEntityPosition(obj, true)
        SetEntityInvincible(obj, true)
        SetEntityCanBeDamaged(obj, false)
        
        spawnedObjects[id] = obj

        exports.ox_target:addLocalEntity(obj, {
            {
                name = 'collect_' .. id,
                icon = 'fa-solid fa-hand',
                label = 'Podnieś: ' .. data.label,
                distance = 2.0,
                onSelect = function()
                    CollectItem(id)
                end
            }
        })
    end
end)

function CollectItem(id)
    local data = Config.Collectibles[id]
    
    if exports.ox_lib:progressBar({
        duration = 4000,
        label = 'Przeszukiwanie...',
        useWhileDead = false,
        canCancel = true,
        disable = { move = true, car = true, mouse = false, combat = true },
        anim = { dict = data.anim.dict, clip = data.anim.clip },
    }) then 
        TriggerServerEvent('rsg-collectibles:server:GiveOxItem', id)
        
        if DoesEntityExist(spawnedObjects[id]) then
            DeleteObject(spawnedObjects[id])
            spawnedObjects[id] = nil
        end
    else 
        RSGCore.Functions.Notify("Przerwano!", "error")
    end
end