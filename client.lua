local QBCore = exports['qb-core']:GetCoreObject()
local busy = false

local function DrawText3D(coords, text)
    SetTextScale(0.35,0.35)
    SetTextFont(4)
    SetTextCentre(true)
    SetTextEntry("STRING")
    AddTextComponentString(text)
    SetDrawOrigin(coords.x,coords.y,coords.z,0)
    DrawText(0.0,0.0)
    ClearDrawOrigin()
end

local function SkillCheck()
    return math.random(1,100) > Config.StingChance
end

CreateThread(function()
    while true do
        local sleep = 1000
        local ped = PlayerPedId()
        local pos = GetEntityCoords(ped)

        -- HIVE
        local distHive = #(pos - Config.HiveLocation)
        if distHive < 10 then
            sleep = 0
            DrawMarker(2, Config.HiveLocation,0,0,0,0,0,0,0.2,0.2,0.2,255,200,0,200,false,true)

            if distHive < 2 and not busy then
                DrawText3D(Config.HiveLocation + vector3(0,0,0.2), "[E] Ambil Sarang Lebah")
                if IsControlJustPressed(0,38) then
                    busy = true
                    QBCore.Functions.Progressbar("take_hive","Mengambil Sarang...",Config.TakeTime,false,true,{
                        disableMovement=true,disableCombat=true
                    },{
                        animDict="amb@world_human_gardener_plant@male@base",
                        anim="base",flags=49
                    },{}, {}, function()

                        if SkillCheck() then
                            TriggerServerEvent("qb-beekeeper:server:GetHive")
                        else
                            TriggerServerEvent("qb-beekeeper:server:BeeSting")
                        end
                        busy = false
                    end, function() busy=false end)
                end
            end
        end

        -- PROCESS
        local distProcess = #(pos - Config.ProcessLocation)
        if distProcess < 10 then
            sleep = 0
            DrawMarker(2, Config.ProcessLocation,0,0,0,0,0,0,0.2,0.2,0.2,0,255,100,200,false,true)

            if distProcess < 2 and not busy then
                DrawText3D(Config.ProcessLocation + vector3(0,0,0.2), "[E] Proses Madu")
                if IsControlJustPressed(0,38) then
                    busy = true
                    QBCore.Functions.Progressbar("process_honey","Memproses Madu...",Config.ProcessTime,false,true,{
                        disableMovement=true,disableCombat=true
                    },{
                        animDict="amb@prop_human_parking_meter@male@idle_a",
                        anim="idle_a",flags=49
                    },{}, {}, function()
                        TriggerServerEvent("qb-beekeeper:server:ProcessHoney")
                        busy = false
                    end, function() busy=false end)
                end
            end
        end

        -- SELL
        local distSell = #(pos - Config.SellLocation)
        if distSell < 10 then
            sleep = 0
            DrawMarker(2, Config.SellLocation,0,0,0,0,0,0,0.2,0.2,0.2,0,150,255,200,false,true)

            if distSell < 2 then
                DrawText3D(Config.SellLocation + vector3(0,0,0.2), "[E] Jual Madu")
                if IsControlJustPressed(0,38) then
                    TriggerServerEvent("qb-beekeeper:server:SellHoney")
                end
            end
        end

        CreateThread(function()
            -- HIVE BLIP
            local hiveBlip = AddBlipForCoord(Config.HiveLocation)
            SetBlipSprite(hiveBlip, 141) -- icon leaf (mirip alam)
            SetBlipDisplay(hiveBlip, 4)
            SetBlipScale(hiveBlip, 0.8)
            SetBlipColour(hiveBlip, 46)
            SetBlipAsShortRange(hiveBlip, true)
            BeginTextCommandSetBlipName("STRING")
            AddTextComponentString("Sarang Lebah")
            EndTextCommandSetBlipName(hiveBlip)

            -- PROCESS BLIP
            local processBlip = AddBlipForCoord(Config.ProcessLocation)
            SetBlipSprite(processBlip, 478) -- icon industry
            SetBlipDisplay(processBlip, 4)
            SetBlipScale(processBlip, 0.8)
            SetBlipColour(processBlip, 5)
            SetBlipAsShortRange(processBlip, true)
            BeginTextCommandSetBlipName("STRING")
            AddTextComponentString("Proses Madu")
            EndTextCommandSetBlipName(processBlip)

            -- SELL BLIP
            local sellBlip = AddBlipForCoord(Config.SellLocation)
            SetBlipSprite(sellBlip, 500) -- icon shop
            SetBlipDisplay(sellBlip, 4)
            SetBlipScale(sellBlip, 0.8)
            SetBlipColour(sellBlip, 2)
            SetBlipAsShortRange(sellBlip, true)
            BeginTextCommandSetBlipName("STRING")
            AddTextComponentString("Penjualan Madu")
            EndTextCommandSetBlipName(sellBlip)
        end)


        Wait(sleep)
    end
end)
