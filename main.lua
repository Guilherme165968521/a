-- Define the DrawBoxBorders function globally
function DrawBoxBorders(x, y, z, width, height, color)
    local offsetX = width / 2
    local offsetY = 0.2 -- Depth for the box
    local offsetZ = height / 2

    -- Define the 8 points of the 3D rectangle
    local p1 = vector3(x - offsetX, y - offsetY, z - offsetZ) -- Bottom-left-front
    local p2 = vector3(x + offsetX, y - offsetY, z - offsetZ) -- Bottom-right-front
    local p3 = vector3(x + offsetX, y + offsetY, z - offsetZ) -- Top-right-front
    local p4 = vector3(x - offsetX, y + offsetY, z - offsetZ) -- Top-left-front
    local p5 = vector3(x - offsetX, y - offsetY, z + offsetZ) -- Bottom-left-back
    local p6 = vector3(x + offsetX, y - offsetY, z + offsetZ) -- Bottom-right-back
    local p7 = vector3(x + offsetX, y + offsetY, z + offsetZ) -- Top-right-back
    local p8 = vector3(x - offsetX, y + offsetY, z + offsetZ) -- Top-left-back

    -- Draw lines to form the 3D box
    DrawLine(p1.x, p1.y, p1.z, p2.x, p2.y, p2.z, color[1], color[2], color[3], color[4]) -- Bottom-front
    DrawLine(p2.x, p2.y, p2.z, p3.x, p3.y, p3.z, color[1], color[2], color[3], color[4]) -- Right-front
    DrawLine(p3.x, p3.y, p3.z, p4.x, p4.y, p4.z, color[1], color[2], color[3], color[4]) -- Top-front
    DrawLine(p4.x, p4.y, p4.z, p1.x, p1.y, p1.z, color[1], color[2], color[3], color[4]) -- Left-front

    DrawLine(p5.x, p5.y, p5.z, p6.x, p6.y, p6.z, color[1], color[2], color[3], color[4]) -- Bottom-back
    DrawLine(p6.x, p6.y, p6.z, p7.x, p7.y, p7.z, color[1], color[2], color[3], color[4]) -- Right-back
    DrawLine(p7.x, p7.y, p7.z, p8.x, p8.y, p8.z, color[1], color[2], color[3], color[4]) -- Top-back
    DrawLine(p8.x, p8.y, p8.z, p5.x, p5.y, p5.z, color[1], color[2], color[3], color[4]) -- Left-back

    DrawLine(p1.x, p1.y, p1.z, p5.x, p5.y, p5.z, color[1], color[2], color[3], color[4]) -- Front-left
    DrawLine(p2.x, p2.y, p2.z, p6.x, p6.y, p6.z, color[1], color[2], color[3], color[4]) -- Front-right
    DrawLine(p3.x, p3.y, p3.z, p7.x, p7.y, p7.z, color[1], color[2], color[3], color[4]) -- Top-right
    DrawLine(p4.x, p4.y, p4.z, p8.x, p8.y, p8.z, color[1], color[2], color[3], color[4]) -- Top-left
end

-- Define the drawESP function globally
function drawESP()
    local players = GetActivePlayers()
    local playerPed = PlayerPedId()
    local playerCoords = GetEntityCoords(playerPed)

    -- Process players
    for _, player in ipairs(players) do
        local targetPed = GetPlayerPed(player)
        if targetPed ~= playerPed then
            local targetCoords = GetEntityCoords(targetPed)
            local distance = #(playerCoords - targetCoords)

            if distance < 1000.0 then
                local playerName = GetPlayerName(player)
                local onScreen, screenX, screenY = GetScreenCoordFromWorldCoord(targetCoords.x, targetCoords.y, targetCoords.z - 0.5)

                local vehicle = GetVehiclePedIsIn(targetPed, false)
                local speed = 0

                if vehicle == 0 then
                    local velocity = GetEntityVelocity(targetPed)
                    speed = math.sqrt(velocity.x^2 + velocity.y^2 + velocity.z^2)
                end

                local color = {255, 255, 255, 255} -- Default white
                if speed > 5.0 then
                    color = {255, 0, 0, 255} -- Red if "flying"
                end

                if onScreen then
                    -- Draw player name
                    SetTextFont(0)
                    SetTextProportional(1)
                    SetTextScale(0.0, 0.3)
                    SetTextColour(255, 255, 255, 255)
                    SetTextDropshadow(0, 0, 0, 0, 255)
                    SetTextEdge(2, 0, 0, 0, 150)
                    SetTextDropShadow()
                    SetTextOutline()
                    SetTextEntry("STRING")
                    AddTextComponentString(playerName)
                    DrawText(screenX, screenY)

                    -- Draw 3D box
                    DrawBoxBorders(targetCoords.x, targetCoords.y, targetCoords.z, 0.4, 1.5, color)
                end
            end
        end
    end

    -- Process NPCs
    local peds = GetGamePool('CPed')
    for _, ped in ipairs(peds) do
        if ped ~= playerPed and not IsPedAPlayer(ped) then
            local pedCoords = GetEntityCoords(ped)
            local distance = #(playerCoords - pedCoords)

            if distance < 1000.0 then
                local onScreen, screenX, screenY = GetScreenCoordFromWorldCoord(pedCoords.x, pedCoords.y, pedCoords.z - 0.5)

                local vehicle = GetVehiclePedIsIn(ped, false)
                local speed = 0

                if vehicle == 0 then
                    local velocity = GetEntityVelocity(ped)
                    speed = math.sqrt(velocity.x^2 + velocity.y^2 + velocity.z^2)
                end

                local color = {255, 255, 255, 255} -- Default white
                if speed > 5.0 then
                    color = {255, 0, 0, 255} -- Red if "flying"
                end

                if onScreen then
                    -- Draw NPC label
                    SetTextFont(0)
                    SetTextProportional(1)
                    SetTextScale(0.0, 0.3)
                    SetTextColour(255, 255, 255, 255)
                    SetTextDropshadow(0, 0, 0, 0, 255)
                    SetTextEdge(2, 0, 0, 0, 150)
                    SetTextDropShadow()
                    SetTextOutline()
                    SetTextEntry("STRING")
                    AddTextComponentString("NPC")
                    DrawText(screenX, screenY)

                    -- Draw 3D box
                    DrawBoxBorders(pedCoords.x, pedCoords.y, pedCoords.z, 0.4, 1.5, color)
                end
            end
        end
    end
end

-- Run ESP continuously with minimal delay
Citizen.CreateThread(function()
    print("ESP Ativado!")
    while true do
        drawESP()
        Citizen.Wait(0) -- Render every frame for smooth visuals
    end
end)
