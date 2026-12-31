-- Solo Hub | Discord invite
local INVITE = "solohub"
local TITLE = "Solo Hub"
local TEXT = "Join the Discord for scripts, updates and support."

local Players = game:GetService("Players")
local HttpService = game:GetService("HttpService")
local TweenService = game:GetService("TweenService")

local LINK = "https://discord.gg/" .. INVITE
local GUI_NAME = "SoloDiscordInvite"
local request = request or http_request or (syn and syn.request) or (http and http.request)
local copy = setclipboard or toclipboard

local okHui, parent = pcall(function() return gethui() end)
if not okHui or typeof(parent) ~= "Instance" then
	parent = Players.LocalPlayer:WaitForChild("PlayerGui")
end
local old = parent:FindFirstChild(GUI_NAME)
if old then old:Destroy() end

local function new(class, props, under)
	local o = Instance.new(class)
	for k, v in pairs(props) do o[k] = v end
	o.Parent = under
	return o
end
local function round(o, r) new("UICorner", { CornerRadius = UDim.new(0, r) }, o) end

local gui = new("ScreenGui", { Name = GUI_NAME, ResetOnSpawn = false, IgnoreGuiInset = true, DisplayOrder = 999 }, parent)
local card = new("CanvasGroup", {
	AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.new(0.5, 0, 0.5, 14), Size = UDim2.fromOffset(300, 286),
	BackgroundColor3 = Color3.fromRGB(8, 8, 10), BorderSizePixel = 0, GroupTransparency = 1,
}, gui)
round(card, 14)
new("UIStroke", { Color = Color3.fromRGB(48, 48, 54), Thickness = 1 }, card)

local logo = new("ImageLabel", {
	AnchorPoint = Vector2.new(0.5, 0), Position = UDim2.new(0.5, 0, 0, 18), Size = UDim2.fromOffset(84, 84),
	BackgroundTransparency = 1, ScaleType = Enum.ScaleType.Fit,
}, card)
new("TextLabel", {
	Position = UDim2.fromOffset(20, 108), Size = UDim2.new(1, -40, 0, 26), BackgroundTransparency = 1,
	Font = Enum.Font.GothamBold, TextSize = 22, TextColor3 = Color3.new(1, 1, 1), Text = TITLE,
}, card)
local info = new("TextLabel", {
	Position = UDim2.fromOffset(20, 138), Size = UDim2.new(1, -40, 0, 38), BackgroundTransparency = 1, TextWrapped = true,
	Font = Enum.Font.Gotham, TextSize = 14, TextColor3 = Color3.fromRGB(170, 170, 178), Text = TEXT,
}, card)
local join = new("TextButton", {
	Position = UDim2.fromOffset(20, 188), Size = UDim2.new(1, -40, 0, 42), BackgroundColor3 = Color3.new(1, 1, 1),
	BorderSizePixel = 0, Font = Enum.Font.GothamBold, TextSize = 15, TextColor3 = Color3.new(0, 0, 0), Text = "Join Discord",
}, card)
round(join, 10)
local close = new("TextButton", {
	Position = UDim2.fromOffset(20, 238), Size = UDim2.new(1, -40, 0, 32), BackgroundTransparency = 1,
	Font = Enum.Font.GothamMedium, TextSize = 14, TextColor3 = Color3.fromRGB(150, 150, 158), Text = "Not now",
}, card)

-- Opens the invite in the Discord app on PC. Nothing happens on mobile or when Discord is closed.
-- All ports are tried at once because a closed one takes about 2 seconds to fail.
local function openInApp(onOpened)
	if not request then return end
	for port = 6463, 6472 do
		task.spawn(function()
			local ok, res = pcall(request, {
				Url = ("http://127.0.0.1:%d/rpc?v=1"):format(port),
				Method = "POST",
				Headers = { ["Content-Type"] = "application/json", Origin = "https://discord.com" },
				Body = HttpService:JSONEncode({
					cmd = "INVITE_BROWSER", args = { code = INVITE }, nonce = HttpService:GenerateGUID(false),
				}),
			})
			if ok and type(res) == "table" and res.StatusCode == 200 then onOpened() end
		end)
	end
end

local busy = false
join.MouseButton1Click:Connect(function()
	if busy then return end
	busy = true
	local copied = copy ~= nil and pcall(copy, LINK)
	join.Text = copied and "Link copied" or "Opening..."
	info.Text = copied and "Paste it in your browser if Discord doesn't open." or LINK
	openInApp(function()
		if gui.Parent then info.Text = "Check your Discord app to accept the invite." end
	end)
	task.delay(2, function()
		if gui.Parent then join.Text = "Join Discord" end
		busy = false
	end)
end)

close.MouseButton1Click:Connect(function()
	local t = TweenService:Create(card, TweenInfo.new(0.2), { GroupTransparency = 1 })
	t.Completed:Connect(function() gui:Destroy() end)
	t:Play()
end)

TweenService:Create(card, TweenInfo.new(0.35, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {
	GroupTransparency = 0, Position = UDim2.fromScale(0.5, 0.5),
}):Play()

-- The logo loads last, so a slow download never holds up the window.
task.spawn(function()
	pcall(function()
		local file = "solo_invite_logo.png"
		if not isfile(file) then
			writefile(file, game:HttpGet("https://getsolohub.com/assets/logo.png"))
		end
		logo.Image = getcustomasset(file)
	end)
end)
