local QBCore = exports['qb-core']:GetCoreObject()

RegisterNetEvent("qb-beekeeper:server:GetHive", function()
    local src = source
    local Player = QBCore.Functions.GetPlayer(src)
    if not Player then return end
    Player.Functions.AddItem("beehive", 1)
    TriggerClientEvent("QBCore:Notify", src, "Dapat sarang lebah", "success")
end)

RegisterNetEvent("qb-beekeeper:server:ProcessHoney", function()
    local src = source
    local Player = QBCore.Functions.GetPlayer(src)
    if not Player then return end

    local item = Player.Functions.GetItemByName("beehive")
    if item and item.amount > 0 then
        Player.Functions.RemoveItem("beehive", 1)
        Player.Functions.AddItem("honey", 2)
        TriggerClientEvent("QBCore:Notify", src, "Madu berhasil diproses", "success")
    else
        TriggerClientEvent("QBCore:Notify", src, "Tidak punya sarang lebah", "error")
    end
end)

RegisterNetEvent("qb-beekeeper:server:SellHoney", function()
    local src = source
    local Player = QBCore.Functions.GetPlayer(src)
    if not Player then return end

    local item = Player.Functions.GetItemByName("honey")
    if item and item.amount > 0 then
        local price = math.random(Config.HoneyPrice.min, Config.HoneyPrice.max)
        Player.Functions.RemoveItem("honey", item.amount)
        Player.Functions.AddMoney("cash", price * item.amount)
        TriggerClientEvent("QBCore:Notify", src, "Madu terjual", "success")
    else
        TriggerClientEvent("QBCore:Notify", src, "Tidak punya madu", "error")
    end
end)

RegisterNetEvent("qb-beekeeper:server:BeeSting", function()
    local src = source
    TriggerClientEvent("QBCore:Notify", src, "Disengat lebah!", "error")
end)
