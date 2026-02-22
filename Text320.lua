local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer
local UserInputService = game:GetService("UserInputService")

-- =========================
-- TOGGLE REAL
-- =========================
if _G.JumpPowerGUI then
	_G.JumpPowerGUI:Destroy()
	_G.JumpPowerGUI = nil
	return
end

-- =========================
-- GUI
-- =========================

local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "JumpPowerGUI"
ScreenGui.ResetOnSpawn = false
ScreenGui.Parent = game.CoreGui

_G.JumpPowerGUI = ScreenGui

local TextBox = Instance.new("TextBox")
TextBox.Size = UDim2.new(0,170,0,50)
TextBox.Position = UDim2.new(0.5,-85,0.7,0)
TextBox.PlaceholderText = "Jump Power"
TextBox.Text = tostring(_G.FAKE_JUMP_POWER or 70)
TextBox.BackgroundColor3 = Color3.fromRGB(40,40,40)
TextBox.TextColor3 = Color3.new(1,1,1)
TextBox.TextScaled = true
TextBox.Parent = ScreenGui

-- =========================
-- DRAG FIX
-- =========================

local dragging = false
local dragInput, dragStart, startPos

TextBox.InputBegan:Connect(function(input)
	if input.UserInputType == Enum.UserInputType.Touch
	or input.UserInputType == Enum.UserInputType.MouseButton1 then
		
		dragging = true
		dragInput = input
		dragStart = input.Position
		startPos = TextBox.Position
	end
end)

UserInputService.InputChanged:Connect(function(input)
	if dragging and input == dragInput then
		local delta = input.Position - dragStart
		
		TextBox.Position = UDim2.new(
			startPos.X.Scale,
			startPos.X.Offset + delta.X,
			startPos.Y.Scale,
			startPos.Y.Offset + delta.Y
		)
	end
end)

UserInputService.InputEnded:Connect(function(input)
	if input == dragInput then
		dragging = false
	end
end)

-- =========================
-- ACTUALIZA EN TIEMPO REAL
-- =========================

TextBox:GetPropertyChangedSignal("Text"):Connect(function()
	local number = tonumber(TextBox.Text)
	if number then
		_G.FAKE_JUMP_POWER = number
	end
end)
