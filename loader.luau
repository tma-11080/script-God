local Rayfield = loadstring(game:HttpGet('https://sirius.menu/rayfield'))()

local Window = Rayfield:CreateWindow({
    Name = "Blox Fruits Hub | Rayfield",
    LoadingTitle = "たまごくん作",
    LoadingSubtitle = "nexsora作",
    ConfigurationSaving = {
        Enabled = false
    },
    Discord = { Enabled = false },
    KeySystem = false
})

local bloxTab = Window:CreateTab("Blox Fruits", 4483362458)
local monoTab = Window:CreateTab("物人", 4483362458)
local otherTab = Window:CreateTab("その他", 4483362458)

-- Blox Fruits Buttons
bloxTab:CreateButton({
    Name = "redz Minecraft font",
    Callback = function()
        loadstring(game:HttpGet("https://raw.githubusercontent.com/tma-11080/redz-Minecraft-font-NEW/refs/heads/main/loader.luau"))()
    end,
})

bloxTab:CreateButton({
    Name = "Fly",
    Callback = function()
        loadstring(game:HttpGet("https://raw.githubusercontent.com/luascriptsROBLOX/XeraFly/main/obf_T7i386U4GX5o5F972ArK1UT1cOx4C15fUwXS70d4M4878JzOy8v6dF4Lv8bmTE8B.lua.txt"))()
    end,
})

bloxTab:CreateButton({
    Name = "オートエイム",
    Callback = function()
        loadstring(game:HttpGet("https://raw.githubusercontent.com/Totocoems/Ace/main/Ace"))()
    end,
})

bloxTab:CreateButton({
    Name = "影MOD",
    Callback = function()
        loadstring(game:HttpGet("https://rawscripts.net/raw/Universal-Script-pshade-ultimate-25505"))()
    end,
})

bloxTab:CreateButton({
    Name = "運営殺しscript beta",
    Callback = function()
local Players = game:GetService("Players")
local localPlayer = Players.LocalPlayer

local gui = Instance.new("ScreenGui", game:GetService("CoreGui"))
gui.ResetOnSpawn = false

local draggableIcon = Instance.new("ImageButton", gui)
draggableIcon.Size = UDim2.new(0, 60, 0, 60)
draggableIcon.Position = UDim2.new(0, 100, 0, 100)
draggableIcon.Image = "rbxassetid://74521750290358"
draggableIcon.BackgroundColor3 = Color3.new(1, 1, 1)
draggableIcon.AutoButtonColor = false
draggableIcon.Active = true
draggableIcon.Draggable = true

local buttonFrame = Instance.new("Frame", draggableIcon)
buttonFrame.Size = UDim2.new(0, 120, 0, 90)
buttonFrame.Position = UDim2.new(0, 0, 1, 5)
buttonFrame.BackgroundTransparency = 1
buttonFrame.Visible = false

local function createButton(name, yOffset, callback)
	local btn = Instance.new("TextButton", buttonFrame)
	btn.Size = UDim2.new(1, 0, 0, 40)
	btn.Position = UDim2.new(0, 0, 0, yOffset)
	btn.Text = name
	btn.BackgroundColor3 = Color3.fromRGB(50, 50, 50)
	btn.TextColor3 = Color3.new(1, 1, 1)
	btn.Font = Enum.Font.SourceSansBold
	btn.TextSize = 20
	btn.MouseButton1Click:Connect(callback)
end

createButton("幽霊船", 0, function()
	local char = localPlayer.Character
	if not char then return end
	local hrp = char:FindFirstChild("HumanoidRootPart")
	if not hrp then return end
	hrp.CFrame = CFrame.new(908.06, 83, 32861.05)
	task.wait(0.1)
	hrp.CFrame = CFrame.new(908.06, 252.51, 32861.05)
end)

createButton("戻る", 45, function()
	local char = localPlayer.Character
	if not char then return end
	local hrp = char:FindFirstChild("HumanoidRootPart")
	if not hrp then return end
	hrp.CFrame = CFrame.new(-286.99, 306.35, 597.78)
	task.wait(0.5)
	hrp.CFrame = CFrame.new(-384.20, 73.24, 298.31)
end)

local iconToggled = false
draggableIcon.MouseButton1Click:Connect(function()
	iconToggled = not iconToggled
	buttonFrame.Visible = iconToggled
	draggableIcon.BackgroundColor3 = iconToggled and Color3.fromRGB(160, 160, 160) or Color3.new(1, 1, 1)
end)
    end,
})

bloxTab:CreateButton({
    Name = "thanHUB",
    Callback = function()
        loadstring(game:HttpGet("https://raw.githubusercontent.com/thantzy/thanhub/refs/heads/main/thanv1"))()
    end,
})

bloxTab:CreateButton({
    Name = "maru-HUB",
    Callback = function()
        loadstring(game:HttpGet("https://raw.githubusercontent.com/LuaCrack/KimP/refs/heads/main/MaruHub"))()
    end,
})

-- 物人 Buttons

monoTab:CreateButton({ Name = "おなごESP", Callback = function()
    local Players = game:GetService("Players")
    local RunService = game:GetService("RunService")
    local UserInputService = game:GetService("UserInputService")
    local localPlayer = Players.LocalPlayer
    local CoreGui = game:GetService("CoreGui")

    local ESPs = {}
    local ESPEnabled = false
    local TARGET_NAME = "xr3qz_l"

    local function createESP(player)
        if player == localPlayer then return end
        if player.Name ~= TARGET_NAME then return end
        if ESPs[player] then return end

        local Billboard = Instance.new("BillboardGui")
        Billboard.Name = "ESP_GUI"
        Billboard.Size = UDim2.new(0, 200, 0, 65)
        Billboard.StudsOffset = Vector3.new(0, 3, 0)
        Billboard.AlwaysOnTop = true

        local Text = Instance.new("TextLabel", Billboard)
        Text.Size = UDim2.new(1, 0, 1, 0)
        Text.BackgroundTransparency = 1
        Text.TextColor3 = Color3.new(1, 1, 1)
        Text.TextStrokeTransparency = 0.2
        Text.Font = Enum.Font.SourceSans
        Text.TextScaled = true

        local function update()
            if player.Character and player.Character:FindFirstChild("Head") then
                Billboard.Adornee = player.Character.Head
                local humanoid = player.Character:FindFirstChildOfClass("Humanoid")
                local health = humanoid and math.floor(humanoid.Health) or "???"
                local root = localPlayer.Character and localPlayer.Character:FindFirstChild("HumanoidRootPart")
                local distance = root and (player:DistanceFromCharacter(root.Position)) or 0
                Text.Text = string.format("名前: %s\n表示名: %s\n体力: [%s]\n距離: %dm", player.Name, player.DisplayName, health, math.floor(distance))
                Billboard.Parent = player.Character.Head
            else
                Billboard.Parent = nil
            end
        end

        local conn = RunService.RenderStepped:Connect(function()
            if ESPEnabled then
                update()
            else
                Billboard.Parent = nil
            end
        end)

        ESPs[player] = {Gui = Billboard, Connection = conn}
    end

    local function removeESP(player)
        if ESPs[player] then
            if ESPs[player].Gui then ESPs[player].Gui:Destroy() end
            if ESPs[player].Connection then ESPs[player].Connection:Disconnect() end
            ESPs[player] = nil
        end
    end

    for _, player in ipairs(Players:GetPlayers()) do
        if player ~= localPlayer and player.Name == TARGET_NAME then
            player.CharacterAdded:Connect(function()
                task.wait(1)
                createESP(player)
            end)
            if player.Character then
                createESP(player)
            end
        end
    end

    Players.PlayerAdded:Connect(function(player)
        if player ~= localPlayer and player.Name == TARGET_NAME then
            player.CharacterAdded:Connect(function()
                task.wait(1)
                createESP(player)
            end)
        end
    end)

    local IconGui = Instance.new("ScreenGui")
    IconGui.Name = "ESPIconToggle"
    IconGui.ResetOnSpawn = false
    IconGui.Parent = CoreGui

    local Icon = Instance.new("ImageButton")
    Icon.Name = "ToggleButton"
    Icon.Size = UDim2.new(0, 50, 0, 50)
    Icon.Position = UDim2.new(0, 10, 0, 10)
    Icon.BackgroundTransparency = 1
    Icon.Image = "rbxassetid://74521750290358"
    Icon.ImageColor3 = Color3.new(1, 1, 1)
    Icon.Parent = IconGui

    local dragging = false
    local dragStart, startPos

    Icon.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            dragging = true
            dragStart = input.Position
            startPos = Icon.Position
            input.Changed:Connect(function()
                if input.UserInputState == Enum.UserInputState.End then
                    dragging = false
                end
            end)
        end
    end)

    UserInputService.InputChanged:Connect(function(input)
        if dragging and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
            local delta = input.Position - dragStart
            Icon.Position = UDim2.new(
                startPos.X.Scale,
                startPos.X.Offset + delta.X,
                startPos.Y.Scale,
                startPos.Y.Offset + delta.Y
            )
        end
    end)

    Icon.MouseButton1Click:Connect(function()
        ESPEnabled = not ESPEnabled
        Icon.ImageColor3 = ESPEnabled and Color3.new(0.6, 0.6, 0.6) or Color3.new(1, 1, 1)
    end)
end })

monoTab:CreateButton({ Name = "オートエイム", Callback = function()
    local Players = game:GetService("Players")
    local RunService = game:GetService("RunService")
    local LocalPlayer = Players.LocalPlayer
    local Camera = workspace.CurrentCamera

    local AutoAimEnabled = false
    local LockedTarget = nil

    local iconTexture = "rbxassetid://74521750290358"

    local ScreenGui = Instance.new("ScreenGui", game.CoreGui)
    ScreenGui.ResetOnSpawn = false

    local ToggleButton = Instance.new("ImageButton")
    ToggleButton.Name = "AutoAimToggle"
    ToggleButton.Size = UDim2.new(0, 80, 0, 80)
    ToggleButton.Position = UDim2.new(0, 20, 0.5, -40)
    ToggleButton.BackgroundColor3 = Color3.fromRGB(50, 255, 50)
    ToggleButton.Image = iconTexture
    ToggleButton.Draggable = true
    ToggleButton.Parent = ScreenGui

    local OnLabel = Instance.new("TextLabel")
    OnLabel.Size = UDim2.new(1, 0, 0.3, 0)
    OnLabel.Position = UDim2.new(0, 0, 0.7, 0)
    OnLabel.BackgroundTransparency = 1
    OnLabel.Text = "OFF"
    OnLabel.TextColor3 = Color3.new(1, 1, 1)
    OnLabel.TextScaled = true
    OnLabel.Font = Enum.Font.SourceSansBold
    OnLabel.Parent = ToggleButton

    ToggleButton.MouseButton1Click:Connect(function()
        AutoAimEnabled = not AutoAimEnabled
        OnLabel.Text = AutoAimEnabled and "ON" or "OFF"
        ToggleButton.BackgroundColor3 = AutoAimEnabled and Color3.fromRGB(0, 170, 0) or Color3.fromRGB(50, 255, 50)

        if AutoAimEnabled then
            local closestPlayer = nil
            local closestDist = math.huge
            local screenCenter = Vector2.new(Camera.ViewportSize.X / 2, Camera.ViewportSize.Y / 2)

            for _, player in pairs(Players:GetPlayers()) do
                if player ~= LocalPlayer and player.Character and player.Character:FindFirstChild("HumanoidRootPart") then
                    local hrp = player.Character.HumanoidRootPart
                    local screenPoint, onScreen = Camera:WorldToViewportPoint(hrp.Position)
                    if onScreen then
                        local dist = (Vector2.new(screenPoint.X, screenPoint.Y) - screenCenter).Magnitude
                        if dist < closestDist then
                            closestDist = dist
                            closestPlayer = player
                        end
                    end
                end
            end

            LockedTarget = closestPlayer
        else
            LockedTarget = nil
        end
    end)

    RunService.RenderStepped:Connect(function()
        if AutoAimEnabled and LockedTarget and LockedTarget.Character and LockedTarget.Character:FindFirstChild("HumanoidRootPart") then
            local pos = LockedTarget.Character.HumanoidRootPart.Position
            Camera.CFrame = CFrame.new(Camera.CFrame.Position, pos)
        end
    end)
end })

-- その他 Buttons
otherTab:CreateButton({
    Name = "chatSPY",
    Callback = function()
        loadstring(game:HttpGet("https://pastebin.com/raw/z3x20sDz"))()
    end,
})

otherTab:CreateButton({
    Name = "サーバー再参加",
    Callback = function()
        game:GetService("TeleportService"):Teleport(game.PlaceId, game:GetService("Players").LocalPlayer)
    end,
})

otherTab:CreateButton({
    Name = "FixLag",
    Callback = function()
        loadstring(game:HttpGet("https://raw.githubusercontent.com/TurboLite/Script/main/FixLag.lua"))()
    end,
})

otherTab:CreateButton({
    Name = "FPS表示",
    Callback = function()
        loadstring(game:HttpGet("https://raw.githubusercontent.com/tma-11080/FPS-/refs/heads/main/loader.luau"))()
    end,
})

otherTab:CreateButton({
    Name = "座標",
    Callback = function()
        local Players = game:GetService("Players")
local RunService = game:GetService("RunService")

local player = Players.LocalPlayer
local character = player.Character or player.CharacterAdded:Wait()
local hrp = character:WaitForChild("HumanoidRootPart")

local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "PositionDisplay"
ScreenGui.ResetOnSpawn = false
ScreenGui.Parent = game:GetService("CoreGui")

local TextLabel = Instance.new("TextLabel")
TextLabel.Name = "PositionLabel"
TextLabel.Size = UDim2.new(0, 200, 0, 60)
TextLabel.Position = UDim2.new(1, -210, 0, 10)
TextLabel.BackgroundTransparency = 0.5
TextLabel.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
TextLabel.TextColor3 = Color3.fromRGB(0, 255, 0)
TextLabel.Font = Enum.Font.SourceSans
TextLabel.TextSize = 18
TextLabel.Text = ""
TextLabel.TextXAlignment = Enum.TextXAlignment.Left
TextLabel.TextYAlignment = Enum.TextYAlignment.Top
TextLabel.Parent = ScreenGui

RunService.RenderStepped:Connect(function()
    if not player.Character or not player.Character:FindFirstChild("HumanoidRootPart") then return end
    local pos = player.Character.HumanoidRootPart.Position
    TextLabel.Text = string.format("X: %.2f\nZ: %.2f\nY: %.2f", pos.X, pos.Z, pos.Y)
end)
    end,
})
