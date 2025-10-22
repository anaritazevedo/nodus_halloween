local Tunnel = module("vrp","lib/Tunnel")
local Proxy  = module("vrp","lib/Proxy")
vRP          = Proxy.getInterface("vRP")

local PERMISSAO_ADMIN = "Admin"
local ITEM_COIN       = "coinHalloween"
local isCollecting = {} 

RegisterCommand("playHalloween", function(source)
    local user_id = vRP.getUserId(source)
    if not user_id or not vRP.hasPermission(user_id, PERMISSAO_ADMIN) then
        TriggerClientEvent("Notify", source, "vermelho", "<b>HALLOWEEN</b><br>Sem permissão!", 5000)
        return
    end
    TriggerClientEvent("nodus_halloween:dicaGlobal", -1, "É EM UMA COVA QUE COMEÇA O FIM...")
end)

RegisterNetEvent("nodus_halloween:coletouPista")
AddEventHandler("nodus_halloween:coletouPista", function(etapa)
    local src = source
    local user_id = vRP.getUserId(src)
    if not user_id or isCollecting[user_id] then return end

    isCollecting[user_id] = true

    local moedasGanhas = math.random(5, 10)
    vRP.giveInventoryItem(user_id, ITEM_COIN, moedasGanhas, true)

    local chance = math.random(100)
    local baldeSorteado, nomeBalde = "", ""

    if chance <= 50 then
        baldeSorteado, nomeBalde = "baldeDeAboboraComum", "Balde Comum"
    elseif chance <= 75 then
        baldeSorteado, nomeBalde = "baldeDeAboboraIncomum", "Balde Incomum"
    elseif chance <= 90 then
        baldeSorteado, nomeBalde = "baldeDeAboboraRaro", "Balde Raro"
    elseif chance <= 98 then
        baldeSorteado, nomeBalde = "baldeDeAboboraEpico", "Balde Épico"
    else
        baldeSorteado, nomeBalde = "baldeDeAboboraLendario", "Balde Lendário"
    end

    vRP.giveInventoryItem(user_id, baldeSorteado, 1, true)
    
    TriggerClientEvent("Notify", src, "verde", "<b>RECOMPENSA</b><br>Você ganhou " .. moedasGanhas .. " Moedas e um <b>" .. nomeBalde .. "</b>!", 7000)
    
    TriggerClientEvent("nodus_halloween:proximaDica", src, etapa + 1)

    SetTimeout(5000, function()
        if isCollecting[user_id] then
            isCollecting[user_id] = nil
        end
    end)
end)


function checkWorking(src)
    if not Player(src) or not Player(src).state then return false end
    return Player(src).state.currentJob
end




RegisterServerEvent("nodus_halloween:reapplySkin")
AddEventHandler("nodus_halloween:reapplySkin",function()
    local source = source
    local user_id = vRP.getUserId(source)
    if user_id then
        if not checkWorking(source) then
            TriggerClientEvent("barbershop:apply",source,vRP.userData(user_id,"Barbershop"))
            TriggerClientEvent("skinshop:apply",source,vRP.userData(user_id,"Clothings"))
            TriggerClientEvent("tattoos:apply",source,vRP.userData(user_id,"Tatuagens"))
            TriggerClientEvent("target:resetDebug",source)

            local ped = GetPlayerPed(source)
            local coords = GetEntityCoords(ped)

            local activePlayers = vRPC.activePlayers(source)
            for _,v in ipairs(activePlayers) do
                async(function()
                    TriggerClientEvent("syncarea",v,coords["x"],coords["y"],coords["z"],1)
                end)
            end
        else
            TriggerClientEvent("Notify",source,"vermelho","Você está em serviço.",5000)
        end
    end
end)