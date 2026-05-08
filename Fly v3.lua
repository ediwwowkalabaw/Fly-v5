-- Fly v3 - Stable | made by meta ai
local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")
local RunService = game:GetService("RunService")

local player = Players.LocalPlayer
local char = player.Character or player.CharacterAdded:Wait()
local humanoid = char:WaitForChild("Humanoid")
local root = char:WaitForChild("HumanoidRootPart")

local flying = false
local speed = 50
local vel, gyro
local keys = {W=false, A=false, S=false, D=false, Space=false, LeftShift=false}

-- GUI
local playerGui = player:WaitForChild("PlayerGui")
if playerGui:FindFirstChild("FlyGUI") then
	playerGui:FindFirstChild("FlyGUI"):Destroy()
end

local gui = Instance.new("ScreenGui")
gui.Name = "FlyGUI"
gui.ResetOnSpawn = false
gui.Parent = playerGui

local btn = Instance.new("TextButton")
btn.Size = UDim2.new(0, 100, 0, 40)
btn.Position = UDim2.new(0, 20, 0.5, -20)
btn.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
btn.Text = "Fly: OFF [F]"
btn.TextColor3 = Color3.fromRGB(255, 255, 255)
btn.Font = Enum.Font.GothamBold
btn.TextSize = 14
btn.Parent = gui

local corner = Instance.new("UICorner")
corner.CornerRadius = UDim.new(0, 8)
corner.Parent = btn

-- Keybinds
UserInputService.InputBegan:Connect(function(input, gpe)
	if gpe then return end
	if input.KeyCode == Enum.KeyCode.F then
		toggleFly()
	elseif keys[input.KeyCode.Name] ~= nil then
		keys[input.KeyCode.Name] = true
	elseif input.KeyCode == Enum.KeyCode.Space then
		keys.Space = true
	elseif input.KeyCode == Enum.KeyCode.LeftShift then
		keys.LeftShift = true
	end
end)

UserInputService.InputEnded:Connect(function(input, gpe)
	if keys[input.KeyCode.Name] ~= nil then
		keys[input.KeyCode.Name] = false
	elseif input.KeyCode == Enum.KeyCode.Space then
		keys.Space = false
	elseif input.KeyCode == Enum.KeyCode.LeftShift then
		keys.LeftShift = false
	end
end)

function toggleFly()
	flying = not flying
	
	if flying then
		humanoid:ChangeState(Enum.HumanoidStateType.Physics)
		humanoid.PlatformStand = true
		
		vel = Instance.new("BodyVelocity")
		vel.MaxForce = Vector3.new(400000, 400000)
		vel.P = 1250
		vel.Velocity = Vector3.new(0, 0, 0)
		vel.Parent = root
		
		gyro = Instance.new("BodyGyro")
		gyro.MaxTorque = Vector3.new(400000, 400000, 400000)
		gyro.P = 3000
		gyro.D = 500
		gyro.CFrame = root.CFrame
		gyro.Parent = root
		
		btn.Text = "Fly: ON [F]"
		btn.BackgroundColor3 = Color3.fromRGB(0, 170, 0)
	else
