local Players = game:GetService("Players")

local tool = script.Parent
local fire = tool:WaitForChild("Fire")
local mouse = Players.LocalPlayer:GetMouse()

tool.Activated:Connect(function()
    fire:FireServer(mouse.Hit.Position)
end)
