pcall(function()

--================================================--
--  From FaaNeedMoney
--  Ping & FPS UI + Nama kiri dengan gradient
--================================================--

local Stats = game:GetService("Stats")
local UIS = game:GetService("UserInputService")
local RunService = game:GetService("RunService")
local CoreGui = game:GetService("CoreGui")

-- anti duplicate
if CoreGui:FindFirstChild("FaaNeedMoneyPingUI") then
	CoreGui.FaaNeedMoneyPingUI:Destroy()
end

-- ScreenGui
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "FaaNeedMoneyPingUI"
ScreenGui.ResetOnSpawn = false
ScreenGui.Parent = CoreGui

-- Main Frame
local MainFrame = Instance.new("Frame")
MainFrame.Size = UDim2.new(0,220,0,55)
MainFrame.Position = UDim2.new(0.02,0,0.15,0)
MainFrame.BackgroundColor3 = Color3.fromRGB(15,15,15)
MainFrame.BackgroundTransparency = 0.15
MainFrame.BorderSizePixel = 0
MainFrame.Active = true
MainFrame.Parent = ScreenGui
Instance.new("UICorner",MainFrame).CornerRadius = UDim.new(0,10)

-- Ping & FPS Text (Left-Aligned)
local InfoText = Instance.new("TextLabel")
InfoText.Size = UDim2.new(1,0,0.55,0)
InfoText.Position = UDim2.new(0,5,0,2)
InfoText.BackgroundTransparency = 1
InfoText.Font = Enum.Font.GothamBold
InfoText.TextSize = 16
InfoText.TextColor3 = Color3.fromRGB(255,255,255)
InfoText.TextXAlignment = Enum.TextXAlignment.Left
InfoText.TextYAlignment = Enum.TextYAlignment.Center
InfoText.Text = "Ping: -- ms | FPS: --"
InfoText.Parent = MainFrame

-- Nama di bawah, mentok ke kiri, ikut gradient
local NameText = Instance.new("TextLabel")
NameText.Size = UDim2.new(1,0,0.35,0)
NameText.Position = UDim2.new(0,5,0.6,0)
NameText.BackgroundTransparency = 1
NameText.Font = Enum.Font.GothamBold
NameText.TextSize = 14
NameText.TextColor3 = Color3.fromRGB(255,255,255)
NameText.TextXAlignment = Enum.TextXAlignment.Left
NameText.TextYAlignment = Enum.TextYAlignment.Center
NameText.Text = "Made By : FaaNeedMoney"
NameText.Parent = MainFrame

-- Gradient RGB untuk InfoText & NameText
local TextGradient = Instance.new("UIGradient")
TextGradient.Color = ColorSequence.new{
	ColorSequenceKeypoint.new(0,Color3.fromRGB(90,180,255)),
	ColorSequenceKeypoint.new(0.5,Color3.fromRGB(180,120,255)),
	ColorSequenceKeypoint.new(1,Color3.fromRGB(120,255,180))
}
TextGradient.Parent = InfoText

local NameGradient = TextGradient:Clone()
NameGradient.Parent = NameText

-- Hide / Show Button
local ToggleButton = Instance.new("TextButton")
ToggleButton.Size = UDim2.new(0,28,0,28)
ToggleButton.Position = UDim2.new(1,-32,0,4)
ToggleButton.BackgroundColor3 = Color3.fromRGB(30,30,30)
ToggleButton.Text = "–"
ToggleButton.Font = Enum.Font.GothamBold
ToggleButton.TextSize = 18
ToggleButton.TextColor3 = Color3.fromRGB(255,255,255)
ToggleButton.BorderSizePixel = 0
ToggleButton.Parent = MainFrame
Instance.new("UICorner",ToggleButton).CornerRadius = UDim.new(0,8)

local VisibleState = true
ToggleButton.MouseButton1Click:Connect(function()
	VisibleState = not VisibleState
	InfoText.Visible = VisibleState
	NameText.Visible = VisibleState
	MainFrame.Size = VisibleState and UDim2.new(0,220,0,55) or UDim2.new(0,45,0,35)
	ToggleButton.Text = VisibleState and "–" or "+"
end)

-- Ping Update setiap 1 detik
task.spawn(function()
	while task.wait(1) do
		local pingValue = "--"
		local Net = Stats:FindFirstChild("Network")
		if Net and Net.ServerStatsItem:FindFirstChild("Data Ping") then
			pingValue = math.floor(Net.ServerStatsItem["Data Ping"]:GetValue())
		end
		local fpsPart = InfoText.Text:match("| FPS: .+") or "| FPS: --"
		InfoText.Text = "Ping: "..pingValue.." ms "..fpsPart
	end
end)

-- FPS update real-time, tampil per 1 detik
local frameCount = 0
local lastTime = tick()
RunService.RenderStepped:Connect(function()
	frameCount = frameCount + 1
	local now = tick()
	if now - lastTime >= 1 then
		local fps = math.clamp(frameCount,1,9999)
		frameCount = 0
		lastTime = now
		local pingPart = InfoText.Text:match("Ping:.-ms") or "Ping: -- ms"
		InfoText.Text = pingPart.." | FPS: "..fps
	end
end)

-- Gradient Animation (lebih cepat)
local rot = 0
RunService.RenderStepped:Connect(function()
	rot = (rot + 2) % 360
	TextGradient.Rotation = rot
	NameGradient.Rotation = rot
end)

-- Drag (Mobile + PC)
local dragging, dragStart, startPos
MainFrame.InputBegan:Connect(function(i)
	if i.UserInputType == Enum.UserInputType.MouseButton1
	or i.UserInputType == Enum.UserInputType.Touch then
		dragging = true
		dragStart = i.Position
		startPos = MainFrame.Position
	end
end)

UIS.InputChanged:Connect(function(i)
	if dragging and (i.UserInputType == Enum.UserInputType.MouseMovement
	or i.UserInputType == Enum.UserInputType.Touch) then
		local d = i.Position - dragStart
		MainFrame.Position = UDim2.new(
			startPos.X.Scale,
			startPos.X.Offset + d.X,
			startPos.Y.Scale,
			startPos.Y.Offset + d.Y
		)
	end
end)

UIS.InputEnded:Connect(function()
	dragging = false
end)

end)
