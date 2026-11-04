--[[
	SOLO HUB - DISCORD GATE
	Discord: https://discord.gg/8SBVWCdua8
]]

local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")
local RunService = game:GetService("RunService")
local CoreGui = game:GetService("CoreGui")
local HttpService = game:GetService("HttpService")

local LP = Players.LocalPlayer
local INVITE_CODE = "8SBVWCdua8"
local DISCORD_INVITE = "https://discord.gg/" .. INVITE_CODE
local GUI_NAME = "SoloHub_KeyAuth"
local WINDOW_W, WINDOW_H = 440, 318

pcall(function()
	if CoreGui:FindFirstChild(GUI_NAME) then CoreGui[GUI_NAME]:Destroy() end
end)
if LP:FindFirstChild("PlayerGui") and LP.PlayerGui:FindFirstChild(GUI_NAME) then
	LP.PlayerGui[GUI_NAME]:Destroy()
end

local WHITE = Color3.fromRGB(255, 255, 255)
local T = {
	bgTop     = Color3.fromRGB(20, 21, 34),
	bgBottom  = Color3.fromRGB(7, 7, 10),
	card      = Color3.fromRGB(21, 22, 30),
	line      = Color3.fromRGB(48, 50, 66),
	text      = Color3.fromRGB(246, 246, 250),
	dim       = Color3.fromRGB(160, 162, 178),
	mute      = Color3.fromRGB(104, 106, 122),
	discord   = Color3.fromRGB(88, 101, 242),
	discordHi = Color3.fromRGB(142, 153, 255),
	good      = Color3.fromRGB(87, 242, 135),
	bad       = Color3.fromRGB(238, 112, 112),
}
local BOLD = Enum.Font.BuilderSansBold
local MEDIUM = Enum.Font.BuilderSansMedium
local BODY = Enum.Font.BuilderSans

local function make(class, props, parent)
	local obj = Instance.new(class)
	for key, value in pairs(props) do
		obj[key] = value
	end
	obj.Parent = parent
	return obj
end

local function round(parent, radius)
	make("UICorner", { CornerRadius = UDim.new(0, radius) }, parent)
end

local function label(parent, props)
	props.BackgroundTransparency = 1
	return make("TextLabel", props, parent)
end

local function tween(obj, time, props, style, direction)
	local t = TweenService:Create(obj, TweenInfo.new(time, style or Enum.EasingStyle.Quad, direction or Enum.EasingDirection.Out), props)
	t:Play()
	return t
end

local screen = make("ScreenGui", {
	Name = GUI_NAME,
	ResetOnSpawn = false,
	IgnoreGuiInset = true,
	DisplayOrder = 999,
	ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
})
pcall(function() screen.Parent = CoreGui end)
if not screen.Parent then
	screen.Parent = LP:WaitForChild("PlayerGui")
end

local backdrop = make("Frame", {
	Size = UDim2.fromScale(1, 1),
	BackgroundColor3 = Color3.new(0, 0, 0),
	BackgroundTransparency = 1,
	BorderSizePixel = 0,
}, screen)

local main = make("Frame", {
	Name = "MainCard",
	AnchorPoint = Vector2.new(0.5, 0.5),
	Size = UDim2.fromOffset(WINDOW_W, WINDOW_H),
	Position = UDim2.fromScale(0.5, 0.5),
	BackgroundColor3 = WHITE,
	BorderSizePixel = 0,
}, screen)
round(main, 16)
make("UIGradient", {
	Rotation = 90,
	Color = ColorSequence.new(T.bgTop, T.bgBottom),
}, main)

local mainScale = make("UIScale", { Scale = 0 }, main)

local function fitScale()
	local view = screen.AbsoluteSize
	return math.min(1, (view.X - 24) / WINDOW_W, (view.Y - 24) / WINDOW_H)
end

local glow = make("UIStroke", {
	Color = WHITE,
	Thickness = 1.6,
	ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
}, main)
local glowGradient = make("UIGradient", {
	Color = ColorSequence.new({
		ColorSequenceKeypoint.new(0, T.discord),
		ColorSequenceKeypoint.new(0.5, T.line),
		ColorSequenceKeypoint.new(1, T.discordHi),
	}),
}, glow)

local top = make("Frame", {
	Size = UDim2.new(1, 0, 0, 68),
	BackgroundTransparency = 1,
}, main)

local badge = make("Frame", {
	Size = UDim2.fromOffset(40, 40),
	Position = UDim2.fromOffset(20, 20),
	BackgroundColor3 = T.discord,
	BorderSizePixel = 0,
}, top)
round(badge, 10)
label(badge, {
	Size = UDim2.fromScale(1, 1),
	Font = BOLD,
	TextSize = 24,
	TextColor3 = WHITE,
	Text = "S",
})

label(top, {
	Position = UDim2.fromOffset(72, 21),
	Size = UDim2.fromOffset(280, 21),
	Font = BOLD,
	TextSize = 18,
	TextColor3 = T.text,
	TextXAlignment = Enum.TextXAlignment.Left,
	Text = "Solo Hub",
})

local liveDot = make("Frame", {
	Position = UDim2.fromOffset(72, 46),
	Size = UDim2.fromOffset(7, 7),
	BackgroundColor3 = T.good,
	BorderSizePixel = 0,
	Visible = false,
}, top)
round(liveDot, 4)

local countLabel = label(top, {
	Position = UDim2.fromOffset(72, 42),
	Size = UDim2.fromOffset(280, 15),
	Font = MEDIUM,
	TextSize = 13,
	TextColor3 = T.dim,
	TextXAlignment = Enum.TextXAlignment.Left,
	Text = "Official Discord",
})

local closeBtn = make("TextButton", {
	Size = UDim2.fromOffset(30, 30),
	Position = UDim2.new(1, -46, 0, 16),
	BackgroundColor3 = T.card,
	BackgroundTransparency = 1,
	BorderSizePixel = 0,
	AutoButtonColor = false,
	Font = MEDIUM,
	TextSize = 14,
	TextColor3 = T.mute,
	Text = "✕",
}, top)
round(closeBtn, 8)

label(main, {
	Position = UDim2.fromOffset(20, 80),
	Size = UDim2.new(1, -40, 0, 32),
	Font = BOLD,
	TextSize = 27,
	TextColor3 = T.text,
	TextXAlignment = Enum.TextXAlignment.Left,
	Text = "Get the script on Discord",
})

label(main, {
	Position = UDim2.fromOffset(20, 113),
	Size = UDim2.new(1, -40, 0, 20),
	Font = BODY,
	TextSize = 15,
	TextColor3 = T.dim,
	TextXAlignment = Enum.TextXAlignment.Left,
	Text = "Join the server to grab the newest version.",
})

local chipRow = make("Frame", {
	Position = UDim2.fromOffset(20, 148),
	Size = UDim2.new(1, -40, 0, 30),
	BackgroundTransparency = 1,
}, main)
make("UIListLayout", {
	FillDirection = Enum.FillDirection.Horizontal,
	Padding = UDim.new(0, 8),
	SortOrder = Enum.SortOrder.LayoutOrder,
}, chipRow)

for order, text in ipairs({ "Latest scripts", "Update alerts", "Community help" }) do
	local chip = make("Frame", {
		LayoutOrder = order,
		Size = UDim2.new(1 / 3, -6, 1, 0),
		BackgroundColor3 = T.card,
		BorderSizePixel = 0,
	}, chipRow)
	round(chip, 8)
	make("UIStroke", { Color = T.line, Thickness = 1 }, chip)
	label(chip, {
		Size = UDim2.fromScale(1, 1),
		Font = MEDIUM,
		TextSize = 13,
		TextColor3 = T.dim,
		Text = text,
	})
end

local discordBtn = make("TextButton", {
	Size = UDim2.new(1, -40, 0, 56),
	Position = UDim2.fromOffset(20, 194),
	BackgroundColor3 = WHITE,
	BorderSizePixel = 0,
	AutoButtonColor = false,
	Text = "",
}, main)
round(discordBtn, 12)
local btnScale = make("UIScale", { Scale = 1 }, discordBtn)
local shimmer = make("UIGradient", {
	Color = ColorSequence.new({
		ColorSequenceKeypoint.new(0, T.discord),
		ColorSequenceKeypoint.new(0.42, T.discord),
		ColorSequenceKeypoint.new(0.5, T.discordHi),
		ColorSequenceKeypoint.new(0.58, T.discord),
		ColorSequenceKeypoint.new(1, T.discord),
	}),
	Rotation = 15,
	Offset = Vector2.new(-1, 0),
}, discordBtn)

local btnLabel = label(discordBtn, {
	Size = UDim2.fromScale(1, 1),
	Font = BOLD,
	TextSize = 19,
	TextColor3 = WHITE,
	Text = "Join Discord  →",
})

local status = label(main, {
	Position = UDim2.fromOffset(20, 264),
	Size = UDim2.new(1, -40, 0, 36),
	Font = MEDIUM,
	TextSize = 13,
	TextWrapped = true,
	TextColor3 = T.mute,
	Text = "discord.gg/" .. INVITE_CODE,
})

local function httpRequest(options)
	local send = request or http_request or (syn and syn.request)
	if not send then return nil end
	local ok, response = pcall(send, options)
	return ok and response or nil
end

local function promptDiscordApp()
	local response = httpRequest({
		Url = "http://127.0.0.1:6463/rpc?v=1",
		Method = "POST",
		Headers = {
			["Content-Type"] = "application/json",
			["Origin"] = "https://discord.com",
		},
		Body = HttpService:JSONEncode({
			cmd = "INVITE_BROWSER",
			nonce = HttpService:GenerateGUID(false),
			args = { code = INVITE_CODE },
		}),
	})
	return response ~= nil and response.StatusCode == 200
end

local function copyInvite()
	local copy = setclipboard or toclipboard
	if not copy then return false end
	return (pcall(copy, DISCORD_INVITE))
end

local function setStatus(text, color)
	status.Text = text
	status.TextColor3 = color
end

task.spawn(function()
	local response = httpRequest({
		Url = "https://discord.com/api/v9/invites/" .. INVITE_CODE .. "?with_counts=true",
		Method = "GET",
	})
	if not response or response.StatusCode ~= 200 then return end
	local ok, data = pcall(HttpService.JSONDecode, HttpService, response.Body)
	if not ok or not data.approximate_member_count or not screen.Parent then return end
	liveDot.Visible = true
	countLabel.Position = UDim2.fromOffset(85, 42)
	countLabel.Text = string.format("%d online  ·  %d members", data.approximate_presence_count or 0, data.approximate_member_count)
end)

discordBtn.MouseEnter:Connect(function() tween(btnScale, 0.15, { Scale = 1.025 }) end)
discordBtn.MouseLeave:Connect(function() tween(btnScale, 0.15, { Scale = 1 }) end)
discordBtn.MouseButton1Down:Connect(function() tween(btnScale, 0.08, { Scale = 0.97 }) end)
discordBtn.MouseButton1Up:Connect(function() tween(btnScale, 0.12, { Scale = 1.025 }) end)

local busy = false
discordBtn.MouseButton1Click:Connect(function()
	if busy then return end
	busy = true
	local copied = copyInvite()
	btnLabel.Text = "Opening..."
	task.spawn(function()
		if promptDiscordApp() then
			btnLabel.Text = "Invite opened ✓"
			setStatus("Check Discord and accept the invite.", T.good)
		elseif copied then
			btnLabel.Text = "Link copied ✓"
			setStatus("Paste the link in your browser to join.", T.good)
		else
			btnLabel.Text = "Join Discord  →"
			setStatus("Join here: " .. DISCORD_INVITE, T.bad)
		end
		task.wait(2.5)
		if screen.Parent then btnLabel.Text = "Join Discord  →" end
		busy = false
	end)
end)

closeBtn.MouseEnter:Connect(function()
	tween(closeBtn, 0.12, { BackgroundTransparency = 0, TextColor3 = T.bad })
end)
closeBtn.MouseLeave:Connect(function()
	tween(closeBtn, 0.12, { BackgroundTransparency = 1, TextColor3 = T.mute })
end)
closeBtn.MouseButton1Click:Connect(function()
	tween(backdrop, 0.2, { BackgroundTransparency = 1 })
	tween(mainScale, 0.2, { Scale = 0 }, Enum.EasingStyle.Back, Enum.EasingDirection.In).Completed:Connect(function()
		screen:Destroy()
	end)
end)

local dragging, dragStart, startCenter
top.InputBegan:Connect(function(input)
	if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
		dragging = true
		dragStart = input.Position
		startCenter = main.AbsolutePosition + main.AbsoluteSize / 2
	end
end)

local connections = {
	UserInputService.InputEnded:Connect(function(input)
		if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
			dragging = false
		end
	end),
	UserInputService.InputChanged:Connect(function(input)
		if dragging and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
			local delta = input.Position - dragStart
			local view = screen.AbsoluteSize
			local half = main.AbsoluteSize / 2
			main.Position = UDim2.fromOffset(
				math.clamp(startCenter.X + delta.X, half.X, math.max(half.X, view.X - half.X)),
				math.clamp(startCenter.Y + delta.Y, half.Y, math.max(half.Y, view.Y - half.Y))
			)
		end
	end),
	RunService.RenderStepped:Connect(function(dt)
		glowGradient.Rotation = (glowGradient.Rotation + dt * 60) % 360
		local offset = shimmer.Offset.X + dt * 0.55
		shimmer.Offset = Vector2.new(offset > 1 and -1 or offset, 0)
	end),
}

screen.Destroying:Connect(function()
	for _, connection in ipairs(connections) do
		connection:Disconnect()
	end
end)

tween(backdrop, 0.3, { BackgroundTransparency = 0.45 })
tween(mainScale, 0.4, { Scale = fitScale() }, Enum.EasingStyle.Back)
