--[[
  LUCKY ZUBY AI BREAKER – DELTA COMPATIBLE
  Version: 1.1-DELTA
--]]

_G.Config = {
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

print("=== ZUNAMI CHEAT LOADED ===")

local function CreateESP(plr)
    if not _G.Config.ESP then return end
    if not plr.Character then return end
    local highlight = Instance.new("Highlight")
    highlight.Adornee = plr.Character
    highlight.FillColor = Color3.fromRGB(255,0,0)
    highlight.FillTransparency = 0.5
    highlight.OutlineColor = Color3.fromRGB(255,255,255)
    highlight.OutlineTransparency = 0.3
    highlight.Parent = plr.Character
end

local function AutoFarmLoop()
    if not _G.Config.AutoFarm then return end
    for _, v in pairs(workspace:GetDescendants()) do
        if v:IsA("Part") and v.CanTouch then
            if v:GetAttribute("collect") or v.Name:lower():find("brain") or v.Name:lower():find("point") then
                RootPart.CFrame = v.CFrame + Vector3.new(0, 2, 0)
                wait(0.1)
                for _, remote in pairs(ReplicatedStorage:GetChildren()) do
                    if remote:IsA("RemoteEvent") and (remote.Name:lower():find("collect") or remote.Name:lower():find("claim") or remote.Name:lower():find("grab")) then
                        remote:FireServer(v)
                        break
                    end
                end
            end
        end
    end
end

local function GetClosestEnemy()
    local closest, dist = nil, math.huge
    for _, plr in pairs(Players:GetPlayers()) do
        if plr ~= LocalPlayer and plr.Character and plr.Character:FindFirstChild("HumanoidRootPart") then
            if _G.Config.TeamCheck and plr.Team == LocalPlayer.Team then continue end
            local pos = plr.Character.HumanoidRootPart.Position
            local mag = (RootPart.Position - pos).Magnitude
            if mag < _G.Config.TargetDistance and mag < dist then
                closest = plr
                dist = mag
            end
        end
    end
    return closest
end

RunService.Heartbeat:Connect(function()
    if _G.Config.GodMode and Humanoid then
        Humanoid.Health = Humanoid.MaxHealth
        Humanoid.BreakJointsOnDeath = false
    end
    if _G.Config.Speed and Humanoid then
        Humanoid.WalkSpeed = _G.Config.Speed
    end
    if _G.Config.Fly then
        local bp = Character:FindFirstChild("BodyVelocity") or Instance.new("BodyVelocity")
        bp.Velocity = Vector3.new(0, 10, 0)
        bp.MaxForce = Vector3.new(0, 4000, 0)
        bp.Parent = RootPart
        RootPart.Anchored = false
    end
    if _G.Config.AutoFarm then
        AutoFarmLoop()
    end
    if _G.Config.Aimbot then
        local target = GetClosestEnemy()
        if target and target.Character and target.Character:FindFirstChild("HumanoidRootPart") then
            local targetPos = target.Character.HumanoidRootPart.Position
            local lookAt = CFrame.new(RootPart.Position, targetPos)
            RootPart.CFrame = lookAt
            for _, remote in pairs(ReplicatedStorage:GetChildren()) do
                if remote:IsA("RemoteEvent") and (remote.Name:lower():find("shoot") or remote.Name:lower():find("fire") or remote.Name:lower():find("attack")) then
                    remote:FireServer(target)
                    break
                end
            end
        end
    end
end)

for _, plr in pairs(Players:GetPlayers()) do
    if plr ~= LocalPlayer and plr.Character then
        CreateESP(plr)
    end
end
Players.PlayerAdded:Connect(function(plr)
    plr.CharacterAdded:Connect(function()
        wait(1)
        CreateESP(plr)
    end)
end)

UserInputService.InputBegan:Connect(function(input, gpe)
    if gpe then return end
    if input.KeyCode == Enum.KeyCode.F then
        _G.Config.Fly = not _G.Config.Fly
        if not _G.Config.Fly then
            local bp = Character:FindFirstChild("BodyVelocity")
            if bp then bp:Destroy() end
            RootPart.Anchored = false
        end
    end
end)

print("Lucky Zuby AI Breaker – Delta Mode Active!")
print("Config: AutoFarm="..tostring(_G.Config.AutoFarm)..", ESP="..tostring(_G.Config.ESP)..", Aimbot="..tostring(_G.Config.Aimbot))
