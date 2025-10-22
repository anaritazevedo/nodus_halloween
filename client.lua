if _G.NodusHalloweenClientLoaded then return end
_G.NodusHalloweenClientLoaded = true

SetNuiFocus(false, false)

local drawDistance = 750.0 
local interactDistance = 1.6
local keyUse = 38 -- E

local Etapas = {
    { coords = vector3(-1724.96,-192.06,60.09), dica = "É EM UMA COVA QUE COMEÇA O FIM..." },
    { coords = vector3(-766.94,-23.41,41.08), dica = "MESMO AJOELHADO O CÉU ME NEGOU ABRIGO." },
    { coords = vector3(110.76,-1313.85,29.2), dica = "ENTRE LUZES VERMELHAS E PERDIÇÃO, PERDI MINHA ALMA." },
    { coords = vector3(914.06,56.55,80.9), dica = "A SORTE LEVOU TUDO, APOSTANDO PERDI MINHA DIGNIDADE" },
    { coords = vector3(-496.2,7372.8,12.86), dica = "NEM OS VIVOS PUDERAM ME CURAR." },
    { coords = vector3(324.95,3570.2,33.62), dica = "RISADAS INFANTIS NOS CORREDORES, MAS ENCONTREI VAZIO." },
    { coords = vector3(3426.44,5174.64,7.41), dica = "EU RODO, ILUMINO E ENXERGO A ESCURIDÃO DO MAR" },
    { coords = vector3(191.5,-994.12,30.09), dica = "UM SOPRO VERDE E UMA PLANTA REVELOU A VERDADE." },
    { coords = vector3(-1871.77,-368.62,49.47), dica = "CONFESSEI, MAS NINGUÉM ACREDITOU." },
    { coords = vector3(-1010.82,-2979.45,13.95), dica = "TENTEI FUGIR PELOS CÉUS..." },
    { coords = vector3(581.91,710.31,201.27), dica = "Quis andar nos flashes, mas, tropecei no abismo." },
    { coords = vector3(336.66,177.09,103.12), dica = "NO FIM, EM UM LUGAR ESCURO, TUDO ERA SÓ UM PESADELO..." },
    { coords = vector3(165.16,6404.37,31.12), dica = "Ferramentas rangem e garantem o roncar das motos" },
    { coords = vector3(-894.0,6038.33,48.81), dica = "Alta e coberta de folhas, nem sempre as histórias aqui são boas" },
    { coords = vector3(-8.17,-155.47,57.0), dica = "A criança dentro de mim não morre, são boas coleções!" },
    { coords = vector3(-124.73,6391.19,31.53), dica = "O rock é alto e as bebidas são fortes, meu lugar favorito!" },
    { coords = vector3(229.10, 217.29,104.74), dica = "Me roubam o tempo todo, mas quando to cheio, me pegam e me usam!" },
    { coords = vector3(-788.76,-2589.19,13.82), dica = "Quantas manchas pretas, oléo, cheiro de queimado e muito barulho" },
    { coords = vector3(-1459.5,-414.5,35.7), dica = "Me dão tudo que não é necessário para fazer dinheiro.. cansado de 'restos'." },
    { coords = vector3(-1660.02,-1126.66,13.02), dica = "Decidi me divertir, mas o medo de altura me consome.. não tenho coragem" },
    { coords = vector3(527.66,-3054.36,5.86), dica = "Me ignoram por estar longe, mas aqui o seu carro é bem vindo" },
    { coords = vector3(177.28,-991.75,29.99), dica = "Presto homenagem para um grande homem, inesquecivel" },
    { coords = vector3(-1175.12,4926.73,223.45), dica = "Onde ninguém usa pano e a fogueira nunca apaga, ali o segredo te aguarda." },
    { coords = vector3(178.41,-971.41,29.94), dica = "No coração da cidade, entre passos e conversas, algo espera ser encontrado." },
    { coords = vector3(502.78,5604.44,797.91), dica = "Nem tudo que brilha é ouro… e o verdadeiro tesouro nem sempre está ao alcance dos olhos." },
    { coords = vector3(-434.34,1090.67,332.53), dica = "O último segredo espera seu olhar... algo aguarda quem ousar procurar." }
}

local etapaAtiva = 0
local pressedCooldown = false

RegisterNetEvent("nodus_halloween:syncProgress")
AddEventHandler("nodus_halloween:syncProgress", function(etapaSalva)
    etapaAtiva = etapaSalva
    if etapaAtiva > 0 then
        TriggerEvent("Notify", "info", "<b>HALLOWEEN</b><br>Você continuou a caça ao tesouro!", 7000)
    end
end)

RegisterNetEvent("nodus_halloween:dicaGlobal")
AddEventHandler("nodus_halloween:dicaGlobal", function(msg)
    etapaAtiva = 1
    TriggerEvent("Notify", "info", "<b>HALLOWEEN</b><br><b>Evento iniciado!</b><br>" .. msg, 1)
end)

RegisterNetEvent("nodus_halloween:proximaDica")
AddEventHandler("nodus_halloween:proximaDica", function(proximaEtapa)
    TriggerEvent("Notify", "info", "", 0)
    Citizen.Wait(500)
    if proximaEtapa and Etapas[proximaEtapa] and proximaEtapa <= #Etapas then
        etapaAtiva = proximaEtapa
        TriggerEvent("Notify", "info", "<b>HALLOWEEN</b><br><b>Nova Pista:</b><br>" .. Etapas[etapaAtiva].dica, 1)
    else
        etapaAtiva = 0
        TriggerEvent("Notify", "verde", "<b>HALLOWEEN</b><br>Parabéns! Você concluiu a caça. Isso é apenas um começo leve. Hahaha. Desejamos um ótimo Halloween! ", 15000)
    end
end)

CreateThread(function()
    TriggerServerEvent("nodus_halloween:checkProgress")

    while true do
        local sleep = 1000
        if etapaAtiva > 0 and Etapas[etapaAtiva] then
            local ped = PlayerPedId()
            local p = GetEntityCoords(ped)
            local e = Etapas[etapaAtiva]
            local dist = #(p - e.coords)
            
            if dist < drawDistance then
                sleep = 0
                DrawMarker(27, e.coords.x, e.coords.y, e.coords.z - 0.95, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 1.0, 1.0, 1.0, 255, 140, 0, 100, false, true, 2, nil, nil, false)
                
                if dist < 4.0 then
                    DrawText3D(e.coords.x, e.coords.y, e.coords.z + 0.25, "~o~[E]~w~ Coletar os doces")
                end

                if dist < interactDistance and IsControlJustPressed(0, keyUse) and not pressedCooldown and not IsPauseMenuActive() then
                    pressedCooldown = true
                    local animDict = "amb@world_human_bum_wash@male@high@base"
                    local animName = "base"
                    local animDuration = 3000
                    RequestAnimDict(animDict)
                    while not HasAnimDictLoaded(animDict) do Citizen.Wait(100) end
                    DisableAllControlActions(0)
                    TaskPlayAnim(ped, animDict, animName, 8.0, -8.0, -1, 1, 0, false, false, false)
                    Citizen.Wait(animDuration)
                    ClearPedTasks(ped)
                    EnableAllControlActions(0)
                    TriggerServerEvent("nodus_halloween:coletouPista", etapaAtiva)
                    SetTimeout(1000, function() pressedCooldown = false end)
                end
            end
        end
        Wait(sleep)
    end
end)

local function playTiredAnimation()
    local playerPed = PlayerPedId()
    local animDict = "rcmbarry"
    local animName = "idle_d"
    RequestAnimDict(animDict)
    while not HasAnimDictLoaded(animDict) do Citizen.Wait(100) end
    TaskPlayAnim(playerPed, animDict, animName, 8.0, -8.0, 5000, 1, 0, false, false, false)
end

local function playDrinkingAnimation(callback)
    local playerPed = PlayerPedId()
    local animDict = "amb@world_human_drinking@beer@male@idle_a"
    local animName = "idle_a"
    local propName = "p_cs_bottle_01"
    local propHash = GetHashKey(propName)
    local boneIndex = GetPedBoneIndex(playerPed, 28422)
    
    RequestAnimDict(animDict)
    RequestModel(propHash)
    while not HasAnimDictLoaded(animDict) or not HasModelLoaded(propHash) do
        Citizen.Wait(100)
    end

    local prop = CreateObject(propHash, 0, 0, 0, true, true, true)
    AttachEntityToEntity(prop, playerPed, boneIndex, 0.0, 0.0, 0.05, 0.0, 0.0, 0.0, true, true, false, true, 1, true)
    
    TaskPlayAnim(playerPed, animDict, animName, 8.0, -8.0, -1, 49, 0, false, false, false)

    SetTimeout(4000, function()
        ClearPedTasks(playerPed)
        DeleteEntity(prop)
        if callback then
            callback()
        end
    end)
end

local configPotions = {
    superJumpActive = false,
    superSpeedActive = false,
    speedMultiplier = 1.3
}

RegisterNetEvent('hwn_potions:applySuperJump')
AddEventHandler('hwn_potions:applySuperJump', function()
    TriggerEvent("inventory:Close")
    playDrinkingAnimation(function()
        if configPotions.superJumpActive or configPotions.superSpeedActive then
            TriggerEvent("Notify", "vermelho", "<b>MAGIA</b><br>Você já está sob o efeito de outra poção.", 5000)
            return
        end
        configPotions.superJumpActive = true
        TriggerEvent("Notify", "amarelo", "<b>MAGIA</b><br>Você sente uma força incrível nas pernas!", 5000)
        CreateThread(function()
            local endTime = GetGameTimer() + 15000
            while GetGameTimer() < endTime do
                SetSuperJumpThisFrame(PlayerId())
                Wait(0)
            end
            configPotions.superJumpActive = false
            TriggerEvent("Notify", "info", "<b>MAGIA</b><br>O efeito do super pulo acabou.", 5000)
            playTiredAnimation()
        end)
    end)
end)

RegisterNetEvent('hwn_potions:applySuperSpeed')
AddEventHandler('hwn_potions:applySuperSpeed', function()
    TriggerEvent("inventory:Close")
    playDrinkingAnimation(function()
        if configPotions.superSpeedActive or configPotions.superJumpActive then
            TriggerEvent("Notify", "vermelho", "<b>MAGIA</b><br>Você já está sob o efeito de outra poção.", 5000)
            return
        end
        configPotions.superSpeedActive = true
        local player = PlayerId()
        SetRunSprintMultiplierForPlayer(player, configPotions.speedMultiplier)
        TriggerEvent("Notify", "amarelo", "<b>MAGIA</b><br>Você se sente incrivelmente rápido!", 5000)
        CreateThread(function()
            Wait(15000)
            SetRunSprintMultiplierForPlayer(player, 1.0)
            configPotions.superSpeedActive = false
            TriggerEvent("Notify", "info", "<b>MAGIA</b><br>O efeito da agilidade acabou.", 5000)
            playTiredAnimation()
        end)
    end)
end)

RegisterNetEvent('hwn_potions:applyPolymorph')
AddEventHandler('hwn_potions:applyPolymorph', function()
    TriggerEvent("inventory:Close")
    playDrinkingAnimation(function()
        local player = PlayerId()
        local playerPed = PlayerPedId()
        
        if IsPedInAnyVehicle(playerPed, false) then
            TriggerEvent("Notify", "vermelho", "<b>MAGIA</b><br>Você não pode se transformar dentro de um veículo.", 5000)
            TriggerServerEvent("hwn_potions:refundItem", "pocao_metamorfa")
            return
        end
        
        local originalModel = GetEntityModel(playerPed)

        local animalModels = {
            "a_c_cat_01", "a_c_deer", "a_c_hen", "a_c_cow", "a_c_rat", "a_c_pig", "a_c_rabbit_01", "a_c_boar" , "LAFUFU_BYSH",
        }
        
        local chosenAnimal = animalModels[math.random(#animalModels)]
        local newModel = GetHashKey(chosenAnimal)
        
        TriggerEvent("Notify", "amarelo", "<b>MAGIA</b><br>Você sente seu corpo se transformar!", 5000)

        CreateThread(function()
            DoScreenFadeOut(500)
            Wait(500)

            RequestModel(newModel)
            while not HasModelLoaded(newModel) do Citizen.Wait(50) end
            SetPlayerModel(player, newModel)
            SetPedDefaultComponentVariation(PlayerPedId())
            SetModelAsNoLongerNeeded(newModel)

            DoScreenFadeIn(500)
            
            Wait(15000)

            DoScreenFadeOut(500)
            Wait(500)
            
            RequestModel(originalModel)
            while not HasModelLoaded(originalModel) do Citizen.Wait(50) end
            SetPlayerModel(player, originalModel)
            SetModelAsNoLongerNeeded(originalModel)
            
            DoScreenFadeIn(500)
            Wait(2000) 
            
            TriggerServerEvent("nodus_halloween:reapplySkin")
            
            TriggerEvent("Notify", "info", "<b>MAGIA</b><br>A transformação acabou.", 5000)
        end)
    end)
end)

RegisterNetEvent('hwn_potions:applyPanic')
AddEventHandler('hwn_potions:applyPanic', function()
    TriggerEvent("inventory:Close")
    playDrinkingAnimation(function()
        TriggerEvent("Notify", "amarelo", "<b>MAGIA</b><br>Você emana uma aura aterrorizante!", 5000)
        CreateThread(function()
            local endTime = GetGameTimer() + 15000
            while GetGameTimer() < endTime do
                local playerPed = PlayerPedId()
                local playerPos = GetEntityCoords(playerPed)
                local peds = GetGamePool('CPed')
                for _, ped in ipairs(peds) do
                    if DoesEntityExist(ped) and not IsPedAPlayer(ped) then
                        if #(GetEntityCoords(ped) - playerPos) < 10.0 then
                            TaskSmartFleePed(ped, playerPed, 100.0, -1)
                        end
                    end
                end
                Citizen.Wait(1000)
            end
            TriggerEvent("Notify", "info", "<b>MAGIA</b><br>Sua aura de medo se dissipou.", 5000)
            playTiredAnimation()
        end)
    end)
end)

RegisterNetEvent('hwn_potions:trick_ragdoll')
AddEventHandler('hwn_potions:trick_ragdoll', function()
    TriggerEvent("inventory:Close")
    playDrinkingAnimation(function()
        TriggerEvent("Notify", "vermelho", "<b>TRAVESSURA!</b><br>Você tropeçou do nada!", 4000)
        SetPedToRagdoll(PlayerPedId(), 2000, 2000, 0, false, false, false)
    end)
end)

RegisterNetEvent('hwn_potions:trick_drunk')
AddEventHandler('hwn_potions:trick_drunk', function()
    TriggerEvent("inventory:Close")
    playDrinkingAnimation(function()
        TriggerEvent("Notify", "vermelho", "<b>TRAVESSURA!</b><br>O mundo começou a girar...", 4000)
        SetPedIsDrunk(PlayerPedId(), true)
        ShakeGameplayCam('DRUNK_SHAKE', 1.0)
        SetTimeout(15000, function() 
            SetPedIsDrunk(PlayerPedId(), false)
            StopGameplayCamShaking(true)
        end)
    end)
end)

RegisterNetEvent('hwn_potions:trick_fire')
AddEventHandler('hwn_potions:trick_fire', function()
    TriggerEvent("inventory:Close")
    playDrinkingAnimation(function()
        local playerPed = PlayerPedId()
        TriggerEvent("Notify", "vermelho", "<b>TRAVESSURA!</b><br>QUENTE, QUENTE, QUENTE!", 4000)
        StartEntityFire(playerPed)
        SetTimeout(3000, function()
            StopEntityFire(playerPed)
        end)
    end)
end)

RegisterNetEvent('hwn_potions:treat_armor')
AddEventHandler('hwn_potions:treat_armor', function()
    TriggerEvent("inventory:Close")
    playDrinkingAnimation(function()
        TriggerEvent("Notify", "verde", "<b>DOCE!</b><br>Você se sente mais protegido!", 4000)
        AddArmourToPed(PlayerPedId(), 25)
    end)
end)

RegisterNetEvent('hwn_potions:treat_heal')
AddEventHandler('hwn_potions:treat_heal', function()
    TriggerEvent("inventory:Close")
    playDrinkingAnimation(function()
        TriggerEvent("Notify", "verde", "<b>DOCE!</b><br>Você se sente revigorado!", 4000)
        SetEntityHealth(PlayerPedId(), GetEntityHealth(PlayerPedId()) + 25)
    end)
end)


