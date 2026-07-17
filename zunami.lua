--[[
  LUCKY ZUBY AI BREAKER – ROBLOX ZUNAMI BRAINROT CHEAT SCRIPT
  Version: 1.0.0-OMEGA
  Support: Synapse X / Krnl / Script-Ware
--]]

getgenv().Config = {
    AutoFarm = true,
    ESP = true,
    Aimbot = true,
    Speed = 50,
    Fly = false,
    GodMode = true,
    TeamCheck = false,
    TargetDistance = 150,
}

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local LocalPlayer = Players.LocalPlayer
local Character = LocalPlayer.Character or LocalPlayer.CharacterAdded:Wait()
local Humanoid = Character:WaitForChild("Humanoid")
local RootPart = Character:WaitForChild("HumanoidRootPart")

-- ESP
local function CreateESP(plr)
    if not Config.ESP then return end
    local highlight = Instance.new("Highlight")
    highlight.Adornee = plr.Character
    highlight.FillColor = plr.TeamColor or Color3.fromRGB(255,0,0)
    highlight.FillTransparency = 0.5
    highlight.OutlineColor = Color3.fromRGB(255,255,255)
    highlight.OutlineTransparency = 0.3
    highlight.Parent = plr.Character
end

-- AutoFarm
local function AutoFarmLoop()
    if not Config.AutoFarm then return end
    for _, v in pairs(workspace:GetDescendants()) do
        if v:IsA("Part") and (v.Name:lower():find("brain") or v.Name:lower():find("collect")) then
            if v:IsA("BasePart") and v.CanTouch then
                RootPart.CFrame = v.CFrame + Vector3.new(0, 2, 0)
                task.wait(0.1)
                local remote = ReplicatedStorage:FindFirstChild("CollectBrain") or ReplicatedStorage:FindFirstChild("Claim")
                if remote then remote:FireServer(v) end
            end
        end
    end
end

-- Aimbot
local function GetClosestEnemy()
    local closest, dist = nil, math.huge
    for _, plr in pairs(Players:GetPlayers()) do
        if plr ~= LocalPlayer and plr.Character and plr.Character:FindFirstChild("HumanoidRootPart") then
            if Config.TeamCheck and plr.Team == LocalPlayer.Team then continue end
            local pos = plr.Character.HumanoidRootPart.Position
            local mag = (RootPart.Position - pos).Magnitude
            if mag < Config.TargetDistance and mag < dist then
                closest = plr
                dist = mag
            end
        end
    end
    return closest
end

-- Main loop
RunService.Heartbeat:Connect(function()
    if Config.GodMode and Humanoid then
        Humanoid.Health = Humanoid.MaxHealth
        Humanoid.BreakJointsOnDeath = false
    end
    if Config.Speed and Humanoid then
        Humanoid.WalkSpeed = Config.Speed
    end
    if Config.Fly then
        local bp = Character:FindFirstChild("BodyVelocity") or Instance.new("BodyVelocity")
        bp.Velocity = Vector3.new(0, 10, 0)
        bp.MaxForce = Vector3.new(0, 4000, 0)
        bp.Parent = RootPart
        RootPart.Anchored = false
    end
    if Config.AutoFarm then AutoFarmLoop() end
    if Config.Aimbot then
        local target = GetClosestEnemy()
        if target and target.Character and target.Character:FindFirstChild("HumanoidRootPart") then
            local targetPos = target.Character.HumanoidRootPart.Position
            local lookAt = CFrame.new(RootPart.Position, targetPos)
            RootPart.CFrame = lookAt
            local shootRemote = ReplicatedStorage:FindFirstChild("Shoot") or ReplicatedStorage:FindFirstChild("Fire")
            if shootRemote then shootRemote:FireServer(target) end
        end
    end
end)

Players.PlayerAdded:Connect(function(plr)
    plr.CharacterAdded:Connect(function(char)
        task.wait(1)
        CreateESP(plr)
    end)
end)

for _, plr in pairs(Players:GetPlayers()) do
    if plr ~= LocalPlayer and plr.Character then CreateESP(plr) end
end

UserInputService.InputBegan:Connect(function(input, gpe)
    if gpe then return end
    if input.KeyCode == Enum.KeyCode.F then
        Config.Fly = not Config.Fly
        if not Config.Fly then
            local bp = Character:FindFirstChild("BodyVelocity")
            if bp then bp:Destroy() end
            RootPart.Anchored = false
        end
    end
end)

print("Lucky Zuby AI Breaker – Roblox Cheat Loaded!")
print("Konfigurasi: AutoFarm="..tostring(Config.AutoFarm)..", ESP="..tostring(Config.ESP)..", Aimbot="..tostring(Config.Aimbot))
