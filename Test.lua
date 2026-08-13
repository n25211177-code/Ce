-- AKENO CLIENT v6.0 FINAL - БЕЗ WALLHACK

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local Workspace = game:GetService("Workspace")

local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

-- SETTINGS
local Aimbot = false
local Triggerbot = false
local ESP = false
local Speed = false
local BunnyHop = false

-- GUI
local gui = Instance.new("ScreenGui")
gui.Name = "AkenoUI"
gui.ResetOnSpawn = false
gui.Parent = playerGui

-- FUNCTION: CHECK VISIBILITY
local function IsEnemyVisible(enemyPos, playerPos)
    local direction = (enemyPos - playerPos)
    local distance = direction.Magnitude
    
    if distance == 0 then return false end
    
    local rayParams = RaycastParams.new()
    rayParams.FilterType = Enum.RaycastFilterType.Blacklist
    rayParams.FilterDescendantsInstances = {player.Character}
    
    local rayResult = Workspace:Raycast(playerPos, direction.Unit * distance, rayParams)
    
    if rayResult then
        local hit = rayResult.Instance
        if hit and hit.Parent and hit.Parent:FindFirstChild("Humanoid") then
            return true
        end
        return false
    end
    
    return true
end

-- FUNCTION: GET CLOSEST VISIBLE ENEMY
local function GetClosestEnemy(maxDist)
    local closest = nil
    local closestDist = maxDist or 200
    
    for _, enemy in pairs(Players:GetPlayers()) do
        if enemy ~= player and enemy.Character then
            local enemyHRP = enemy.Character:FindFirstChild("HumanoidRootPart")
            local enemyHead = enemy.Character:FindFirstChild("Head")
            local enemyHum = enemy.Character:FindFirstChild("Humanoid")
            
            if enemyHRP and enemyHead and enemyHum and enemyHum.Health > 0 then
                if player.Character then
                    local playerHRP = player.Character:FindFirstChild("HumanoidRootPart")
                    if playerHRP then
                        local dist = (playerHRP.Position - enemyHRP.Position).Magnitude
                        
                        if dist < closestDist and IsEnemyVisible(enemyHead.Position, playerHRP.Position + Vector3.new(0, 3, 0)) then
                            closestDist = dist
                            closest = enemy
                        end
                    end
                end
            end
        end
    end
    
    return closest
end

-- BUTTONS
local btn1 = Instance.new("TextButton")
btn1.Text = "🎯 AIM\nOFF"
btn1.Size = UDim2.new(0, 75, 0, 60)
btn1.Position = UDim2.new(0, 15, 1, -320)
btn1.BackgroundColor3 = Color3.fromRGB(255, 100, 100)
btn1.TextColor3 = Color3.fromRGB(255, 255, 255)
btn1.TextSize = 10
btn1.Font = Enum.Font.GothamBold
btn1.BorderSizePixel = 2
btn1.Parent = gui
local c1 = Instance.new("UICorner")
c1.CornerRadius = UDim.new(0, 10)
c1.Parent = btn1
btn1.MouseButton1Click:Connect(function()
    Aimbot = not Aimbot
    btn1.Text = Aimbot and "🎯 AIM\nON" or "🎯 AIM\nOFF"
    btn1.BackgroundColor3 = Aimbot and Color3.fromRGB(100, 255, 100) or Color3.fromRGB(255, 100, 100)
end)

local btn2 = Instance.new("TextButton")
btn2.Text = "🔫 TRIG\nOFF"
btn2.Size = UDim2.new(0, 75, 0, 60)
btn2.Position = UDim2.new(0, 15, 1, -250)
btn2.BackgroundColor3 = Color3.fromRGB(255, 100, 100)
btn2.TextColor3 = Color3.fromRGB(255, 255, 255)
btn2.TextSize = 10
btn2.Font = Enum.Font.GothamBold
btn2.BorderSizePixel = 2
btn2.Parent = gui
local c2 = Instance.new("UICorner")
c2.CornerRadius = UDim.new(0, 10)
c2.Parent = btn2
btn2.MouseButton1Click:Connect(function()
    Triggerbot = not Triggerbot
    btn2.Text = Triggerbot and "🔫 TRIG\nON" or "🔫 TRIG\nOFF"
    btn2.BackgroundColor3 = Triggerbot and Color3.fromRGB(100, 255, 100) or Color3.fromRGB(255, 100, 100)
end)

local btn3 = Instance.new("TextButton")
btn3.Text = "👁 ESP\nOFF"
btn3.Size = UDim2.new(0, 75, 0, 60)
btn3.Position = UDim2.new(0, 15, 1, -180)
btn3.BackgroundColor3 = Color3.fromRGB(255, 100, 100)
btn3.TextColor3 = Color3.fromRGB(255, 255, 255)
btn3.TextSize = 10
btn3.Font = Enum.Font.GothamBold
btn3.BorderSizePixel = 2
btn3.Parent = gui
local c3 = Instance.new("UICorner")
c3.CornerRadius = UDim.new(0, 10)
c3.Parent = btn3
btn3.MouseButton1Click:Connect(function()
    ESP = not ESP
    btn3.Text = ESP and "👁 ESP\nON" or "👁 ESP\nOFF"
    btn3.BackgroundColor3 = ESP and Color3.fromRGB(100, 255, 100) or Color3.fromRGB(255, 100, 100)
end)

local btn4 = Instance.new("TextButton")
btn4.Text = "⚡ SPEED\nOFF"
btn4.Size = UDim2.new(0, 75, 0, 60)
btn4.Position = UDim2.new(0, 15, 1, -110)
btn4.BackgroundColor3 = Color3.fromRGB(255, 100, 100)
btn4.TextColor3 = Color3.fromRGB(255, 255, 255)
btn4.TextSize = 10
btn4.Font = Enum.Font.GothamBold
btn4.BorderSizePixel = 2
btn4.Parent = gui
local c4 = Instance.new("UICorner")
c4.CornerRadius = UDim.new(0, 10)
c4.Parent = btn4
btn4.MouseButton1Click:Connect(function()
    Speed = not Speed
    btn4.Text = Speed and "⚡ SPEED\nON" or "⚡ SPEED\nOFF"
    btn4.BackgroundColor3 = Speed and Color3.fromRGB(100, 255, 100) or Color3.fromRGB(255, 100, 100)
end)

local btn5 = Instance.new("TextButton")
btn5.Text = "🐰 BHOP\nOFF"
btn5.Size = UDim2.new(0, 75, 0, 60)
btn5.Position = UDim2.new(0, 100, 1, -320)
btn5.BackgroundColor3 = Color3.fromRGB(255, 100, 100)
btn5.TextColor3 = Color3.fromRGB(255, 255, 255)
btn5.TextSize = 10
btn5.Font = Enum.Font.GothamBold
btn5.BorderSizePixel = 2
btn5.Parent = gui
local c5 = Instance.new("UICorner")
c5.CornerRadius = UDim.new(0, 10)
c5.Parent = btn5
btn5.MouseButton1Click:Connect(function()
    BunnyHop = not BunnyHop
    btn5.Text = BunnyHop and "🐰 BHOP\nON" or "🐰 BHOP\nOFF"
    btn5.BackgroundColor3 = BunnyHop and Color3.fromRGB(100, 255, 100) or Color3.fromRGB(255, 100, 100)
end)

-- MAIN LOOP
RunService.RenderStepped:Connect(function()
    if not player.Character then return end
    
    local char = player.Character
    local humanoid = char:FindFirstChild("Humanoid")
    local hrp = char:FindFirstChild("HumanoidRootPart")
    
    if not humanoid or not hrp then return end
    
    -- SPEED
    if Speed then
        humanoid.WalkSpeed = 100
    else
        humanoid.WalkSpeed = 16
    end
    
    -- BUNNY HOP
    if BunnyHop then
        local state = humanoid:GetState()
        if state == Enum.HumanoidStateType.Landed or state == Enum.HumanoidStateType.Running then
            humanoid:ChangeState(Enum.HumanoidStateType.Jumping)
        end
    end
    
    -- AIMBOT
    if Aimbot then
        local target = GetClosestEnemy(150)
        
        if target and target.Character then
            local targetHead = target.Character:FindFirstChild("Head")
            if targetHead then
                local newCF = CFrame.lookAt(hrp.Position, targetHead.Position)
                hrp.CFrame = hrp.CFrame:Lerp(newCF, 0.15)
            end
        end
    end
    
    -- TRIGGERBOT
    if Triggerbot then
        local target = GetClosestEnemy(100)
        
        if target and target.Character then
            local targetHRP = target.Character:FindFirstChild("HumanoidRootPart")
            if targetHRP then
                local shootEvent = game:GetService("ReplicatedStorage"):FindFirstChild("Shoot")
                if shootEvent then
                    shootEvent:FireServer(targetHRP, true)
                end
            end
        end
    end
    
    -- ESP
    if ESP then
        for _, enemy in pairs(Players:GetPlayers()) do
            if enemy ~= player and enemy.Character then
                local head = enemy.Character:FindFirstChild("Head")
                if head then
                    local existing = head:FindFirstChild("ESPLabel")
                    if not existing then
                        local billboard = Instance.new("BillboardGui")
                        billboard.Name = "ESPLabel"
                        billboard.Parent = head
                        billboard.Size = UDim2.new(2, 0, 1, 0)
                        billboard.MaxDistance = 300
                        
                        local label = Instance.new("TextLabel")
                        label.Parent = billboard
                        label.BackgroundTransparency = 1
                        label.TextSize = 14
                        label.Font = Enum.Font.GothamBold
                        label.TextColor3 = Color3.fromRGB(255, 0, 0)
                    end
                    
                    local label = existing:FindFirstChildOfClass("TextLabel")
                    if label then
                        label.Text = enemy.Name
                    end
                end
            end
        end
    end
end)

print("✓ AKENO CLIENT v6.0 LOADED - NO WALLHACK")
