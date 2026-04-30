local ScreenGui = Instance.new("ScreenGui")
local MainFrame = Instance.new("Frame")
local Title = Instance.new("TextLabel")
local FlashButton = Instance.new("TextButton")
local TransparencyButton = Instance.new("TextButton")
local UIStroke = Instance.new("UIStroke")

ScreenGui.Parent = game.Players.LocalPlayer:WaitForChild("PlayerGui")

MainFrame.Name = "LK7_Main"
MainFrame.Parent = ScreenGui
MainFrame.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
MainFrame.Position = UDim2.new(0.5, -100, 0.5, -125)
MainFrame.Size = UDim2.new(0, 200, 0, 250)
MainFrame.Active = true
MainFrame.Draggable = true

UIStroke.Parent = MainFrame
UIStroke.Color = Color3.fromRGB(255, 0, 0)
UIStroke.Thickness = 2

Title.Parent = MainFrame
Title.Size = UDim2.new(1, 0, 0, 40)
Title.Text = "LK7 HUB"
Title.TextColor3 = Color3.fromRGB(255, 0, 0)
Title.BackgroundTransparency = 1
Title.TextSize = 20
Title.Font = Enum.Font.GothamBold

FlashButton.Parent = MainFrame
FlashButton.Position = UDim2.new(0.1, 0, 0.25, 0)
FlashButton.Size = UDim2.new(0.8, 0, 0, 35)
FlashButton.Text = "FLASH TP: OFF"
FlashButton.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
FlashButton.TextColor3 = Color3.fromRGB(255, 255, 255)
FlashButton.Font = Enum.Font.Gotham

TransparencyButton.Parent = MainFrame
TransparencyButton.Position = UDim2.new(0.1, 0, 0.45, 0)
TransparencyButton.Size = UDim2.new(0.8, 0, 0, 35)
TransparencyButton.Text = "BASES: VISÍVEIS"
TransparencyButton.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
TransparencyButton.TextColor3 = Color3.fromRGB(255, 255, 255)
TransparencyButton.Font = Enum.Font.Gotham

local flashAtivado = false
local basesInvisiveis = false
local basesFolder = workspace:FindFirstChild("Bases")

TransparencyButton.MouseButton1Click:Connect(function()
    basesInvisiveis = not basesInvisiveis
    TransparencyButton.Text = basesInvisiveis and "BASES: TRANSPARENTES" or "BASES: VISÍVEIS"
    TransparencyButton.TextColor3 = basesInvisiveis and Color3.fromRGB(255, 0, 0) or Color3.fromRGB(255, 255, 255)
    
    if basesFolder then
        for _, p in pairs(basesFolder:GetDescendants()) do
            if p:IsA("BasePart") then p.Transparency = basesInvisiveis and 0.6 or 0 end
        end
    end
end)

FlashButton.MouseButton1Click:Connect(function()
    flashAtivado = not flashAtivado
    FlashButton.Text = flashAtivado and "FLASH TP: ON" or "FLASH TP: OFF"
    FlashButton.TextColor3 = flashAtivado and Color3.fromRGB(255, 0, 0) or Color3.fromRGB(255, 255, 255)
end)

game:GetService("UserInputService").InputBegan:Connect(function(input, processed)
    if processed then return end
    if input.KeyCode == Enum.KeyCode.P and flashAtivado then
        local char = game.Players.LocalPlayer.Character
        if char and char:FindFirstChild("Brainrot") then
            char.HumanoidRootPart.CFrame = char.HumanoidRootPart.CFrame * CFrame.new(0, 0, -80)
        end
    end
end)
