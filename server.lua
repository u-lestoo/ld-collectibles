local RSGCore = exports['rsg-core']:GetCoreObject()

RegisterServerEvent('rsg-collectibles:server:GiveOxItem', function(id)
    local src = source
    local Player = RSGCore.Functions.GetPlayer(src)
    local itemData = Config.Collectibles[id]

    if not Player or not itemData then return end

    if exports.ox_inventory:CanCarryItem(src, itemData.item, itemData.count) then
        exports.ox_inventory:AddItem(src, itemData.item, itemData.count)
        
        TriggerClientEvent('ox_lib:notify', src, {
            title = 'Znalezisko',
            description = 'Znalazłeś ' .. itemData.count .. 'x ' .. itemData.label,
            type = 'success'
        })
    else
        TriggerClientEvent('ox_lib:notify', src, {
            title = 'Błąd',
            description = 'Masz zbyt pełne kieszenie!',
            type = 'error'
        })
    end
end)