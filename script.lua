local player = game.Players.LocalPlayer
local uis = game:GetService("UserInputService")
local basesFolder = workspace:FindFirstChild("Bases")

local TRANSPARENCIA_ALVO = 0.5
local DISTANCIA_TP = 100

local function definirTransparencia(ativar)
    if basesFolder then
        for _, parte in pairs(basesFolder:GetDescendants()) do
            if parte:IsA("BasePart") then
                parte.Transparency = ativar and TRANSPARENCIA_ALVO or 0
            end
        end
    end
end

local function executarFlashTP()
    local character = player.Character
    if not character or not character:FindFirstChild("HumanoidRootPart") then return end
    
    local itemEquipado = character:FindFirstChild("Brainrot")
    
    if itemEquipado then
        local rootPart = character.HumanoidRootPart
        rootPart.CFrame = rootPart.CFrame * CFrame.new(0, 0, -DISTANCIA_TP)
    end
end

definirTransparencia(true)

uis.InputBegan:Connect(function(input, processed)
    if processed then return end
    
    if input.KeyCode == Enum.KeyCode.P then
        executarFlashTP()
    end
end)
