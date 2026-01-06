--[[ 
    ratean UI Library
    GitHub loadstring 対応
    PC / Mobile 対応
]]

local Ratean = {}

-- Services
local Players = game:GetService("Players")
local UIS = game:GetService("UserInputService")
local Player = Players.LocalPlayer

-- GUI
local gui = Instance.new("ScreenGui")
gui.Name = "RateanHub"
gui.ResetOnSpawn = false
gui.Parent = game:GetService("CoreGui")

-- Main
local main = Instance.new("Frame", gui)
main.Size = UDim2.fromOffset(420,300)
main.Position = UDim2.fromScale(0.6,0.4)
main.BackgroundColor3 = Color3.fromRGB(20,20,20)
main.BorderSizePixel = 0
Instance.new("UICorner", main).CornerRadius = UDim.new(0,16)

-- Outline
local stroke = Instance.new("UIStroke", main)
stroke.Color = Color3.fromRGB(160,100,255)
stroke.Thickness = 2

-- Inner (半透明)
local inner = Instance.new("Frame", main)
inner.Size = UDim2.new(1,-12,1,-12)
inner.Position = UDim2.fromOffset(6,6)
inner.BackgroundColor3 = Color3.fromRGB(25,25,25)
inner.BackgroundTransparency = 0.25
inner.BorderSizePixel = 0
Instance.new("UICorner", inner).CornerRadius = UDim.new(0,14)

-- Title
local title = Instance.new("TextLabel", inner)
title.Size = UDim2.new(1,0,0,40)
title.BackgroundTransparency = 1
title.Text = "ratean"
title.Font = Enum.Font.GothamBold
title.TextSize = 20
title.TextColor3 = Color3.fromRGB(200,160,255)

-- Content
local content = Instance.new("ScrollingFrame", inner)
content.Position = UDim2.fromOffset(10,50)
content.Size = UDim2.new(1,-20,1,-60)
content.CanvasSize = UDim2.new(0,0,0,0)
content.ScrollBarImageTransparency = 1
content.BackgroundTransparency = 1

local layout = Instance.new("UIListLayout", content)
layout.Padding = UDim.new(0,8)

layout:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function()
	content.CanvasSize = UDim2.new(0,0,0,layout.AbsoluteContentSize.Y + 10)
end)

-- Drag (PC + Mobile)
do
	local dragging, dragStart, startPos

	main.InputBegan:Connect(function(i)
		if i.UserInputType == Enum.UserInputType.MouseButton1
		or i.UserInputType == Enum.UserInputType.Touch then
			dragging = true
			dragStart = i.Position
			startPos = main.Position
		end
	end)

	main.InputEnded:Connect(function(i)
		if i.UserInputType == Enum.UserInputType.MouseButton1
		or i.UserInputType == Enum.UserInputType.Touch then
			dragging = false
		end
	end)

	UIS.InputChanged:Connect(function(i)
		if dragging and (i.UserInputType == Enum.UserInputType.MouseMovement
		or i.UserInputType == Enum.UserInputType.Touch) then
			local delta = i.Position - dragStart
			main.Position = UDim2.new(
				startPos.X.Scale,
				startPos.X.Offset + delta.X,
				startPos.Y.Scale,
				startPos.Y.Offset + delta.Y
			)
		end
	end)
end

-- Button
function Ratean:Button(text, callback)
	local btn = Instance.new("TextButton", content)
	btn.Size = UDim2.new(1,-10,0,42)
	btn.BackgroundColor3 = Color3.fromRGB(120,70,200)
	btn.Text = text
	btn.TextColor3 = Color3.new(1,1,1)
	btn.Font = Enum.Font.GothamBold
	btn.TextSize = 15
	btn.BorderSizePixel = 0
	Instance.new("UICorner", btn).CornerRadius = UDim.new(0,12)

	btn.MouseButton1Click:Connect(function()
		if callback then callback() end
	end)
end

-- Toggle（丸スライド式）
function Ratean:Toggle(text, default, callback)
	local holder = Instance.new("Frame", content)
	holder.Size = UDim2.new(1,-10,0,42)
	holder.BackgroundTransparency = 1

	local label = Instance.new("TextLabel", holder)
	label.Size = UDim2.new(1,-60,1,0)
	label.BackgroundTransparency = 1
	label.Text = text
	label.TextColor3 = Color3.fromRGB(220,220,220)
	label.Font = Enum.Font.Gotham
	label.TextSize = 14
	label.TextXAlignment = Left

	local toggle = Instance.new("Frame", holder)
	toggle.Size = UDim2.fromOffset(46,24)
	toggle.Position = UDim2.new(1,-50,0.5,-12)
	toggle.BackgroundColor3 = Color3.fromRGB(60,60,60)
	toggle.BorderSizePixel = 0
	Instance.new("UICorner", toggle).CornerRadius = UDim.new(1,0)

	local knob = Instance.new("Frame", toggle)
	knob.Size = UDim2.fromOffset(20,20)
	knob.Position = default and UDim2.fromOffset(24,2) or UDim2.fromOffset(2,2)
	knob.BackgroundColor3 = default and Color3.fromRGB(160,100,255) or Color3.fromRGB(200,200,200)
	knob.BorderSizePixel = 0
	Instance.new("UICorner", knob).CornerRadius = UDim.new(1,0)

	local state = default

	local function set(v)
		state = v
		knob:TweenPosition(
			v and UDim2.fromOffset(24,2) or UDim2.fromOffset(2,2),
			"Out","Quad",0.15,true
		)
		knob.BackgroundColor3 = v and Color3.fromRGB(160,100,255) or Color3.fromRGB(200,200,200)
		if callback then callback(v) end
	end

	toggle.InputBegan:Connect(function(i)
		if i.UserInputType == Enum.UserInputType.MouseButton1
		or i.UserInputType == Enum.UserInputType.Touch then
			set(not state)
		end
	end)

	set(default)
end

return Ratean
