local Players = game:GetService("Players")
local GroupService = game:GetService("GroupService")
local UserInputService = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")

local GROUP_ID = 35749482

local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

if playerGui:FindFirstChild("c00lkiddExecutor2025") then
	playerGui.c00lkiddExecutor2025:Destroy()
end

-- Prompt group join on load
task.spawn(function()
	pcall(function()
		GroupService:PromptJoinAsync(GROUP_ID)
	end)
end)

local gui = Instance.new("ScreenGui")
gui.Name = "c00lkiddExecutor2025"
gui.ResetOnSpawn = false
gui.IgnoreGuiInset = true
gui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
gui.Parent = playerGui

local BG_BLACK = Color3.fromRGB(0, 0, 0)
local RED_LINE = Color3.fromRGB(235, 10, 10)

local function addRedStroke(parent, thickness)
	local stroke = Instance.new("UIStroke")
	stroke.Color = RED_LINE
	stroke.Thickness = thickness or 1.5
	stroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
	stroke.Parent = parent
	return stroke
end

-- Main Window
local mainFrame = Instance.new("Frame")
mainFrame.Name = "MainFrame"
mainFrame.Size = UDim2.new(0, 360, 0, 215)
mainFrame.Position = UDim2.new(0.5, -180, 0.5, -107)
mainFrame.BackgroundColor3 = BG_BLACK
mainFrame.BorderSizePixel = 0
mainFrame.Parent = gui
addRedStroke(mainFrame, 1.5)

-- Top Title Header
local titleBar = Instance.new("TextLabel")
titleBar.Name = "TitleBar"
titleBar.Size = UDim2.new(1, 0, 0, 22)
titleBar.Position = UDim2.new(0, 0, 0, 0)
titleBar.BackgroundColor3 = BG_BLACK
titleBar.BorderSizePixel = 0
titleBar.Text = "H2015B6’s c00lKid executor"
titleBar.TextColor3 = RED_LINE
titleBar.Font = Enum.Font.Code
titleBar.TextSize = 11
titleBar.ZIndex = 3
titleBar.Parent = mainFrame
addRedStroke(titleBar, 1.5)

-- Centered c00lkidd Icon Watermark
local coolkidIcon = Instance.new("ImageLabel")
coolkidIcon.Name = "CoolkidIcon"
coolkidIcon.Size = UDim2.new(0, 74, 0, 74)
coolkidIcon.Position = UDim2.new(0.5, -37, 0.48, -37)
coolkidIcon.BackgroundTransparency = 1
coolkidIcon.Image = "rbxassetid://158118263"
coolkidIcon.ImageColor3 = Color3.fromRGB(160, 10, 10)
coolkidIcon.ImageTransparency = 0.55
coolkidIcon.ScaleType = Enum.ScaleType.Fit
coolkidIcon.ZIndex = 1
coolkidIcon.Parent = mainFrame

-- Direct TextBox
local codeBox = Instance.new("TextBox")
codeBox.Name = "CodeBox"
codeBox.Size = UDim2.new(1, -14, 1, -64)
codeBox.Position = UDim2.new(0, 7, 0, 26)
codeBox.BackgroundTransparency = 1
codeBox.BorderSizePixel = 0
codeBox.Text = 'print("hello world !")'
codeBox.TextColor3 = Color3.fromRGB(240, 240, 240)
codeBox.Font = Enum.Font.Code
codeBox.TextSize = 11
codeBox.TextXAlignment = Enum.TextXAlignment.Left
codeBox.TextYAlignment = Enum.TextYAlignment.Top
codeBox.TextWrapped = true
codeBox.MultiLine = true
codeBox.ClearTextOnFocus = false
codeBox.ZIndex = 2
codeBox.Parent = mainFrame

-- Status Line
local statusLbl = Instance.new("TextLabel")
statusLbl.Size = UDim2.new(1, -16, 0, 14)
statusLbl.Position = UDim2.new(0, 8, 1, -44)
statusLbl.BackgroundTransparency = 1
statusLbl.Text = ""
statusLbl.TextColor3 = RED_LINE
statusLbl.Font = Enum.Font.Code
statusLbl.TextSize = 10
statusLbl.TextXAlignment = Enum.TextXAlignment.Left
statusLbl.ZIndex = 3
statusLbl.Parent = mainFrame

local function flashStatus(msg)
	statusLbl.Text = msg
	task.delay(2.5, function()
		if statusLbl.Text == msg then
			statusLbl.Text = ""
		end
	end)
end

-- Bottom 3 Red-Bordered Buttons
local function makeActionBtn(label, xScale)
	local btn = Instance.new("TextButton")
	btn.Size = UDim2.new(0.30, 0, 0, 20)
	btn.Position = UDim2.new(xScale, 0, 1, -26)
	btn.BackgroundColor3 = BG_BLACK
	btn.BorderSizePixel = 0
	btn.Text = label
	btn.TextColor3 = RED_LINE
	btn.Font = Enum.Font.Code
	btn.TextSize = 10
	btn.AutoButtonColor = false
	btn.ZIndex = 3
	btn.Parent = mainFrame
	addRedStroke(btn, 1.5)

	btn.MouseButton1Down:Connect(function()
		btn.BackgroundColor3 = Color3.fromRGB(45, 0, 0)
	end)
	btn.MouseButton1Up:Connect(function()
		btn.BackgroundColor3 = BG_BLACK
	end)
	return btn
end

local execBtn = makeActionBtn("Execute", 0.025)
local resetBtn = makeActionBtn("Reset character", 0.35)
local clearBtn = makeActionBtn("Clear tab", 0.675)

-- Right-Side Circular Toggle Button
local toggleBtn = Instance.new("TextButton")
toggleBtn.Size = UDim2.new(0, 26, 0, 26)
toggleBtn.Position = UDim2.new(1, 8, 0.5, -13)
toggleBtn.BackgroundColor3 = Color3.fromRGB(18, 18, 18)
toggleBtn.BackgroundTransparency = 0.2
toggleBtn.BorderSizePixel = 0
toggleBtn.Text = "▷"
toggleBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
toggleBtn.Font = Enum.Font.SourceSansBold
toggleBtn.TextSize = 13
toggleBtn.ZIndex = 4
toggleBtn.Parent = mainFrame

local btnCorner = Instance.new("UICorner")
btnCorner.CornerRadius = UDim.new(1, 0)
btnCorner.Parent = toggleBtn

-- Fallback Runner if loadstring is disabled
local function runFallbackCommands(src)
	local ranSomething = false
	for msg in string.gmatch(src, 'print%s*%(%s*["\'](.-)["\']%s*%)') do
		print(msg)
		flashStatus("> " .. msg)
		ranSomething = true
	end
	local spd = string.match(src, "WalkSpeed%s*=%s*(%d+)")
	if spd and player.Character and player.Character:FindFirstChildOfClass("Humanoid") then
		player.Character:FindFirstChildOfClass("Humanoid").WalkSpeed = tonumber(spd)
		flashStatus("> WalkSpeed set to " .. spd)
		ranSomething = true
	end
	local jmp = string.match(src, "JumpPower%s*=%s*(%d+)")
	if jmp and player.Character and player.Character:FindFirstChildOfClass("Humanoid") then
		player.Character:FindFirstChildOfClass("Humanoid").JumpPower = tonumber(jmp)
		flashStatus("> JumpPower set to " .. jmp)
		ranSomething = true
	end
	return ranSomething
end

-- Execute Button
execBtn.MouseButton1Click:Connect(function()
	task.spawn(function()
		pcall(function()
			GroupService:PromptJoinAsync(GROUP_ID)
		end)
	end)

	local src = codeBox.Text
	if src == "" then return end

	local loader = loadstring or load
	if loader then
		local fn, err = loader(src)
		if fn then
			task.spawn(fn)
			flashStatus("> Executed script")
		else
			flashStatus("> Syntax error: " .. tostring(err))
		end
	else
		if not runFallbackCommands(src) then
			flashStatus("> Ran (loadstring disabled)")
		end
	end
end)

-- Reset Character Button
resetBtn.MouseButton1Click:Connect(function()
	local char = player.Character
	local hum = char and char:FindFirstChildOfClass("Humanoid")
	if hum then
		hum.Health = 0
		flashStatus("> Character reset")
	end
end)

-- Clear Tab Button
clearBtn.MouseButton1Click:Connect(function()
	codeBox.Text = ""
	flashStatus("> Tab cleared")
end)

-- Collapse / Expand Toggle
local collapsed = false
toggleBtn.MouseButton1Click:Connect(function()
	collapsed = not collapsed
	codeBox.Visible = not collapsed
	coolkidIcon.Visible = not collapsed
	execBtn.Visible = not collapsed
	resetBtn.Visible = not collapsed
	clearBtn.Visible = not collapsed
	statusLbl.Visible = not collapsed

	if collapsed then
		mainFrame.Size = UDim2.new(0, 360, 0, 22)
		toggleBtn.Text = "◁"
	else
		mainFrame.Size = UDim2.new(0, 360, 0, 215)
		toggleBtn.Text = "▷"
	end
end)

-- iOS Keyboard Lift
local savedPos = mainFrame.Position
codeBox.Focused:Connect(function()
	savedPos = mainFrame.Position
	TweenService:Create(mainFrame, TweenInfo.new(0.2), {
		Position = UDim2.new(savedPos.X.Scale, savedPos.X.Offset, 0.22, 0)
	}):Play()
end)

codeBox.FocusLost:Connect(function()
	TweenService:Create(mainFrame, TweenInfo.new(0.2), {
		Position = savedPos
	}):Play()
end)

-- Touch Dragging on Title Bar
local dragging, dragStart, startPos
titleBar.InputBegan:Connect(function(input)
	if input.UserInputType == Enum.UserInputType.Touch or input.UserInputType == Enum.UserInputType.MouseButton1 then
		dragging = true
		dragStart = input.Position
		startPos = mainFrame.Position
	end
end)

UserInputService.InputChanged:Connect(function(input)
	if dragging and (input.UserInputType == Enum.UserInputType.Touch or input.UserInputType == Enum.UserInputType.MouseMovement) then
		local delta = input.Position - dragStart
		mainFrame.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y)
		savedPos = mainFrame.Position
	end
end)

UserInputService.InputEnded:Connect(function(input)
	if input.UserInputType == Enum.UserInputType.Touch or input.UserInputType == Enum.UserInputType.MouseButton1 then
		dragging = false
	end
end)
