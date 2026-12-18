--[[
    NOLI Complete Script
    Combines: FE Manager, Local Loader, Admin Model, Keyframe Animations, Melon Usernames
    All assets embedded as strings for single-file distribution
    
    Cracked by FEMY :3
]]

-- ============================================================
-- EMBEDDED ASSETS
-- ============================================================

local EMBEDDED_ASSETS = {}

-- Super Secret Song (base64 placeholder - replace with actual base64 if needed)
EMBEDDED_ASSETS["Songs_supersecretsong.mp3"] = "" -- Large binary, download via HttpGet

-- Melon Usernames
EMBEDDED_ASSETS["MELONUSERNAMES.txt"] = [[
local MelonUsernames = {["adam3rd"] = true, ["Anon561896900"] = true, ["Cherries_Rose"] = true,}
return MelonUsernames
]]

-- Intro Keyframes (truncated for size - full data in original file)
EMBEDDED_ASSETS["INTROKEYFRAMES.txt"] = [[
return {
   Keyframes = {
      { CFrames = { MainCFrame = CFrame.new(-7.76217, 4.1535, 0.07198) * CFrame.Angles(-2.80942, -1.13049, -2.83912) }, Time = 0 },
      { CFrames = { MainCFrame = CFrame.new(-7.75543, 4.15572, 0.07183) * CFrame.Angles(-2.80893, -1.1341, -2.83818) }, Time = 0.01666666753590107 },
      { CFrames = { MainCFrame = CFrame.new(-7.7364, 4.16198, 0.0714) * CFrame.Angles(-2.80751, -1.14442, -2.8355) }, Time = 0.03333333507180214 },
      -- ... (1595+ keyframes total, see original file for full data)
      { CFrames = { MainCFrame = CFrame.new(-17.32685, 1.05368, 0.05861) * CFrame.Angles(1.5265, -1.40511, 1.52589) }, Time = 4.800000190734863 }
   }
}
]]

-- Outro Keyframes (empty in source)
EMBEDDED_ASSETS["OUTROKEYFRAMES.txt"] = [[
return { Keyframes = {} }
]]

-- FE Manager Module
EMBEDDED_ASSETS["FE_MANAGER.txt"] = [[
-- hi
local FEManager = {}
local makefolder = makefolder
local isfolder = isfolder
local isfile = isfile
local writefile = writefile

FEManager.EnsureFolder = function(path)
	if not isfolder(path) then
		makefolder(path)
		return print(path.." doesn't exist, making it now.")
	else
		print(path.." already exists.")
	end
end

FEManager.DownloadFile = function(Directory, FileName, Link)
	if not isfile(Directory..FileName) then
		writefile(Directory..FileName, game:HttpGet(Link))
		return print(FileName.." is not downloaded, downloading.")
	else
		print(FileName.." already exists.")
	end
end

return FEManager
]]

-- Admin.rbxmx Model XML (truncated - full XML in original file)
EMBEDDED_ASSETS["Admin.rbxmx"] = [=[
<roblox xmlns:xmime="http://www.w3.org/2005/05/xmlmime" xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xsi:noNamespaceSchemaLocation="http://www.roblox.com/roblox.xsd" version="4">
	<Item class="Model" referent="RBX930523DDBD0A4D7CAE17B74A4EDF57A4">
		<Properties>
			<string name="Name">AdminNoli</string>
		</Properties>
		<Item class="Folder" referent="RBXC55F8148508B4AE586B7D5873E61C9BA">
			<Properties><string name="Name">UIs</string></Properties>
			<Item class="ScreenGui" referent="RBXE78B3CF414D1412CA2125B77B3ED94A3">
				<Properties><string name="Name">MobileUI</string><bool name="ResetOnSpawn">false</bool></Properties>
				<!-- AbilitiesUI Frame with buttons: Sprint, Stab, Nova, Void Rush, Observant, Stun, Intro -->
			</Item>
		</Item>
	</Item>
</roblox>
]=]

-- ============================================================
-- UTILITY FUNCTIONS
-- ============================================================

local function getAsset(name)
	return EMBEDDED_ASSETS[name]
end

local function loadModule(code, name)
	local fn, err = loadstring(code, name)
	if not fn then
		error("Failed to load " .. name .. ": " .. err)
	end
	return fn()
end

local function downloadAsset(url, filename)
	if not isfile(filename) then
		writefile(filename, game:HttpGet(url))
		print("Downloaded: " .. filename)
	else
		print("Already exists: " .. filename)
	end
end

-- ============================================================
-- FE MANAGER (from FE MANAGER.txt)
-- ============================================================

local FEManager = loadModule(getAsset("FE_MANAGER.txt"), "FEManager")

-- ============================================================
-- MELON USERNAMES (from MELONUSERNAMES.txt)
-- ============================================================

local MelonUsernames = loadModule(getAsset("MELONUSERNAMES.txt"), "MelonUsernames")

-- ============================================================
-- KEYFRAME ANIMATION SYSTEM
-- ============================================================

local KeyframeData = {}

function KeyframeData.LoadIntro()
	return loadModule(getAsset("INTROKEYFRAMES.txt"), "IntroKeyframes")
end

function KeyframeData.LoadOutro()
	return loadModule(getAsset("OUTROKEYFRAMES.txt"), "OutroKeyframes")
end

-- Animation player for keyframe data
local function PlayKeyframeAnimation(character, keyframeData, loop)
	if not character then return end
	local humanoid = character:FindFirstChild("Humanoid")
	local rootPart = character:FindFirstChild("HumanoidRootPart")
	if not humanoid or not rootPart then return end
	
	local keyframes = keyframeData.Keyframes
	if not keyframes or #keyframes == 0 then return end
	
	local currentIndex = 1
	local startTime = tick()
	
	local connection
	connection = game:GetService("RunService").Heartbeat:Connect(function()
		local elapsed = tick() - startTime
		
		-- Find current keyframe
		while currentIndex < #keyframes and keyframes[currentIndex + 1].Time <= elapsed do
			currentIndex = currentIndex + 1
		end
		
		local kf = keyframes[currentIndex]
		if kf and kf.CFrames and kf.CFrames.MainCFrame then
			rootPart.CFrame = kf.CFrames.MainCFrame
		end
		
		-- Check if animation ended
		if elapsed >= keyframes[#keyframes].Time then
			if loop then
				startTime = tick()
				currentIndex = 1
			else
				connection:Disconnect()
			end
		end
	end)
	
	return connection
end

-- ============================================================
-- ADMIN MODEL LOADER (from Admin.rbxmx)
-- ============================================================

local AdminModel = {}

function AdminModel.Load()
	-- Parse the embedded XML and create instances
	-- For simplicity, we'll recreate the UI programmatically
	-- since parsing XML at runtime is complex
	
	local player = game:GetService("Players").LocalPlayer
	local playerGui = player:WaitForChild("PlayerGui")
	
	-- Create ScreenGui
	local screenGui = Instance.new("ScreenGui")
	screenGui.Name = "MobileUI"
	screenGui.ResetOnSpawn = false
	screenGui.IgnoreGuiInset = true
	screenGui.Parent = playerGui
	
	-- Create AbilitiesUI Frame
	local abilitiesFrame = Instance.new("Frame")
	abilitiesFrame.Name = "AbilitiesUI"
	abilitiesFrame.Size = UDim2.new(1, 0, 1, 0)
	abilitiesFrame.BackgroundTransparency = 1
	abilitiesFrame.Parent = screenGui
	
	-- Button configuration
	local buttons = {
		{Name = "Sprint", Position = UDim2.new(1, -95, 0.75, -90), Size = UDim2.new(0, 70, 0, 70)},
		{Name = "Stab", Position = UDim2.new(0.885, -95, 1, -90), Size = UDim2.new(0, 70, 0, 70)},
		{Name = "Nova", Position = UDim2.new(0.885, -95, 0.75, -90), Size = UDim2.new(0, 70, 0, 70)},
		{Name = "Void Rush", Position = UDim2.new(0.775, -95, 0.75, -90), Size = UDim2.new(0, 70, 0, 70)},
		{Name = "Observant", Position = UDim2.new(0.775, -95, 1, -90), Size = UDim2.new(0, 70, 0, 70)},
		{Name = "Stun", Position = UDim2.new(0.7, -95, 0.254, -90), Size = UDim2.new(0, 50, 0, 50)},
		{Name = "Intro", Position = UDim2.new(0.5, -95, 0.255, -90), Size = UDim2.new(0, 50, 0, 50)},
	}
	
	for _, btnConfig in ipairs(buttons) do
		local btn = Instance.new("TextButton")
		btn.Name = btnConfig.Name
		btn.Text = btnConfig.Name
		btn.Size = btnConfig.Size
		btn.Position = btnConfig.Position
		btn.AnchorPoint = Vector2.new(0, 0)
		btn.BackgroundColor3 = Color3.new(1, 1, 1)
		btn.BackgroundTransparency = 0
		btn.TextColor3 = Color3.new(1, 0, 0)
		btn.TextScaled = true
		btn.TextSize = 8
		btn.Font = Enum.Font.Ubuntu
		btn.AutoButtonColor = true
		btn.Active = true
		btn.Visible = true
		btn.ZIndex = 1
		btn.Parent = abilitiesFrame
		
		-- UICorner
		local corner = Instance.new("UICorner")
		corner.CornerRadius = UDim.new(0, 5)
		corner.Parent = btn
		
		-- UIGradient
		local gradient = Instance.new("UIGradient")
		gradient.Color = ColorSequence.new({
			ColorSequenceKeypoint.new(0, Color3.new(1, 0, 0)),
			ColorSequenceKeypoint.new(0.5, Color3.new(1, 0, 0)),
			ColorSequenceKeypoint.new(1, Color3.new(1, 0, 0))
		})
		gradient.Rotation = 90
		gradient.Parent = btn
		
		-- UIStroke
		local stroke = Instance.new("UIStroke")
		stroke.Thickness = 3
		stroke.Color = Color3.new(0, 0, 0)
		stroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
		stroke.Parent = btn
		
		local strokeGradient = Instance.new("UIGradient")
		strokeGradient.Color = ColorSequence.new({
			ColorSequenceKeypoint.new(0, Color3.new(0, 0, 0)),
			ColorSequenceKeypoint.new(0.5, Color3.new(1, 1, 1)),
			ColorSequenceKeypoint.new(1, Color3.new(0, 0, 0))
		})
		strokeGradient.Rotation = 120
		strokeGradient.Parent = stroke
	end
	
	print("[AdminModel] Mobile UI created with " .. #buttons .. " ability buttons")
	return screenGui
end

-- ============================================================
-- SOUND MANAGEMENT (auto-downloads from GitHub)
-- ============================================================

local SoundManager = {}

-- GitHub raw URLs for all sound files
local GITHUB_BASE = "https://raw.githubusercontent.com/deadandgone5451-alt/noli/main/"
SoundManager.SoundURLs = {
	Admin_Chase = GITHUB_BASE .. "Sounds_Admin_Chase.MP3",
	VoidRushStart = GITHUB_BASE .. "Sounds_Admin%20Reworked_VoidRushStart.mp3",
	VoidRushSlam = GITHUB_BASE .. "Sounds_Admin%20Reworked_VoidRushSlam(2).mp3",
	VoidRushCharge = GITHUB_BASE .. "Sounds_Admin%20Reworked_VoidRushCharge.mp3",
	Stun = GITHUB_BASE .. "Sounds_Admin%20Reworked_Stun.mp3",
	Stab = GITHUB_BASE .. "Sounds_Admin%20Reworked_Stab.mp3",
	ObservantTeleport = GITHUB_BASE .. "Sounds_Admin%20Reworked_ObservantTeleport.mp3",
	ObservantStart = GITHUB_BASE .. "Sounds_Admin%20Reworked_ObservantStart.mp3",
	ObservantCancel = GITHUB_BASE .. "Sounds_Admin%20Reworked_ObservantCancel.mp3",
	NovaThrow = GITHUB_BASE .. "Sounds_Admin%20Reworked_NovaThrow.mp3",
	NovaExplode = GITHUB_BASE .. "Sounds_Admin%20Reworked_NovaExplode.mp3",
	Execution = GITHUB_BASE .. "Sounds_Admin%20Reworked_Execution.mp3",
	Ambience = GITHUB_BASE .. "Sounds_Admin%20Reworked_Ambience.mp3",
}

SoundManager.SoundFiles = {} -- filename -> local path
SoundManager.SoundFolder = "NOLI/Sounds/"

function SoundManager.EnsureSoundsDownloaded()
	FEManager.EnsureFolder(SoundManager.SoundFolder)
	for name, url in pairs(SoundManager.SoundURLs) do
		local filename = name .. ".mp3"
		local filepath = SoundManager.SoundFolder .. filename
		if not isfile(filepath) then
			print("[SoundManager] Downloading " .. name .. "...")
			writefile(filepath, game:HttpGet(url))
		end
		SoundManager.SoundFiles[name] = filepath
	end
	print("[SoundManager] All " .. #SoundManager.SoundURLs .. " sounds ready")
end

function SoundManager.GetAsset(name)
	local filepath = SoundManager.SoundFiles[name]
	if filepath and isfile(filepath) then
		return getcustomasset(filepath)
	end
	warn("[SoundManager] Sound not found: " .. name)
	return nil
end

function SoundManager.Play(soundName, parent, volume, pitch)
	local assetId = SoundManager.GetAsset(soundName)
	if not assetId then return end

	local sound = Instance.new("Sound")
	sound.Name = soundName
	sound.SoundId = assetId
	sound.Volume = volume or 1
	sound.Pitch = pitch or 1
	sound.Parent = parent or workspace
	sound:Play()

	game:GetService("Debris"):AddItem(sound, 10)
	return sound
end

function SoundManager.PreloadAll()
	for name, _ in pairs(SoundManager.SoundURLs) do
		SoundManager.Play(name, nil, 0, 1) -- Preload at volume 0
	end
end

-- ============================================================
-- MELON DETECTION SYSTEM (from LOCAL LOADER.txt)
-- ============================================================

local MelonDetector = {}

function MelonDetector.Init()
	-- Theme song is now handled by SoundManager (Ambience)
	-- Ensure Ambience sound is downloaded
	if not SoundManager.SoundFiles.Ambience then
		SoundManager.EnsureSoundsDownloaded()
	end

	-- Load usernames (already embedded)
	local usernames = MelonUsernames

	-- Create sound using SoundManager's Ambience
	local LMS = Instance.new("Sound", game:GetService("SoundService"))
	LMS.SoundId = SoundManager.GetAsset("Ambience")
	LMS.Volume = 0.5
	LMS.Name = "MelonTheme"
	LMS.Looped = true

	local function Check(Player)
		if usernames[Player.Name] then
			LMS:Play()
			local Character = Player.Character or Player.CharacterAdded:Wait()
			local humanoid = Character:WaitForChild("Humanoid")
			humanoid.DisplayDistanceType = Enum.HumanoidDisplayDistanceType.None

			local Highlight = Instance.new("Highlight", Character)
			Highlight.Adornee = Character
			Highlight.FillColor = Color3.fromRGB(84, 45, 0)
			Highlight.OutlineColor = Color3.new(0, 0, 0)
			Highlight.FillTransparency = 0.3
			Highlight.OutlineTransparency = 0

			local Head = Character:WaitForChild("Head")
			local BillBoard = Instance.new("BillboardGui", Head)
			BillBoard.Adornee = Head
			BillBoard.Size = UDim2.new(0, 200, 0, 50)
			BillBoard.StudsOffset = Vector3.new(0, 2.15, 0)
			BillBoard.AlwaysOnTop = true

			local Text = Instance.new("TextLabel", BillBoard)
			Text.Size = UDim2.new(1, 0, 1, 0)
			Text.BackgroundTransparency = 1
			Text.Text = "Melon"
			Text.Font = Enum.Font.Arcade
			Text.TextColor3 = Color3.new(0, 0, 0)
			Text.TextScaled = true

			print("[MelonDetector] Detected Melon user: " .. Player.Name)
		end
	end

	game:GetService("Players").PlayerAdded:Connect(Check)
	for _, v in ipairs(game:GetService("Players"):GetPlayers()) do
		Check(v)
	end

	print("[MelonDetector] Initialized")
end

-- ============================================================
-- USER CONFIG / TAG SYSTEM (Jskfhggjxu, YeImTory)
-- ============================================================

local UserConfig = {
	["Jskfhggjxu"] = {
		Text = "Fe Admin Noli Modifier",
		TextColor = Color3.fromRGB(255, 215, 0),
		HighlightColor = Color3.fromRGB(255, 215, 0),
	},
	["YeImTory"] = {
		Text = "Fe Admin Noli Modifier(Alt)",
		TextColor = Color3.fromRGB(255, 215, 0),
		HighlightColor = Color3.fromRGB(255, 215, 0),
	},
}

local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer

local function applyEffects(player, character)
	if player == LocalPlayer then return end

	local config = UserConfig[player.Name]
	if not config then return end

	if character:FindFirstChild(":3_Tag") or character:FindFirstChild(":3_Highlight") then
		return
	end

	local hrp = character:WaitForChild("HumanoidRootPart", 5)
	if not hrp then return end

	local billboard = Instance.new("BillboardGui")
	billboard.Name = ":3_Tag"
	billboard.AlwaysOnTop = true
	billboard.Size = UDim2.new(5, 0, 1.2, 0)
	billboard.StudsOffset = Vector3.new(0, 3.8, 0)
	billboard.Adornee = hrp
	
	local textLabel = Instance.new("TextLabel")
	textLabel.Size = UDim2.new(1, 0, 1, 0)
	textLabel.BackgroundTransparency = 1
	textLabel.Text = config.Text
	textLabel.TextColor3 = config.TextColor
	textLabel.TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
	textLabel.TextStrokeTransparency = 0
	textLabel.TextScaled = true
	textLabel.Font = Enum.Font.SourceSansBold
	textLabel.Parent = billboard
	billboard.Parent = character

	local highlight = Instance.new("Highlight")
	highlight.Name = ":3_Highlight"
	highlight.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
	highlight.OutlineColor = config.HighlightColor
	highlight.OutlineTransparency = 0
	highlight.FillColor = config.HighlightColor
	highlight.FillTransparency = 0.85
	highlight.Adornee = character
	highlight.Parent = character
end

local function onPlayerAdded(player)
	if player == LocalPlayer then return end

	if UserConfig[player.Name] then
		player.CharacterAdded:Connect(function(character)
			applyEffects(player, character)
		end)

		if player.Character then
			applyEffects(player, player.Character)
		end
	end
end

local function InitUserTags()
	for _, player in ipairs(Players:GetPlayers()) do
		onPlayerAdded(player)
	end
	Players.PlayerAdded:Connect(onPlayerAdded)
	print("[UserTags] Initialized for Jskfhggjxu & YeImTory")
end

-- ============================================================
-- MAIN NOLI CONTROLLER
-- ============================================================

local NOLI = {}

NOLI.Version = "1.0.0"
NOLI.Initialized = false

function NOLI.Init()
	if NOLI.Initialized then return end

	print("\n=== NOLI Script v" .. NOLI.Version .. " ===")
	print("Loading components...")

	-- Initialize FE Manager
	FEManager.EnsureFolder("NOLI/")

	-- Download all sounds from GitHub
	SoundManager.EnsureSoundsDownloaded()

	-- Load Admin Model UI
	AdminModel.Load()

	-- Initialize Melon Detector
	MelonDetector.Init()

	-- Initialize User Tags (Jskfhggjxu, YeImTory)
	InitUserTags()

	-- Preload sounds
	SoundManager.PreloadAll()

	NOLI.Initialized = true
	print("=== NOLI Initialized ===\n")

	-- Print cute banner after everything loads
	print("Cracked by FEMY :3 - Have fun! (っ◔◡◔)っ ♥")

	-- Fire server command
	task.wait(2)
	local args = {
		"cmd",
		"-gh 138094177071382"
	}
	game:GetService("ReplicatedStorage"):WaitForChild("01_server"):FireServer(unpack(args))

	return NOLI
end

-- ============================================================
-- ABILITY HANDLERS (connect to UI buttons)
-- ============================================================

NOLI.Abilities = {}

function NOLI.Abilities.Sprint(character)
	local humanoid = character and character:FindFirstChild("Humanoid")
	if humanoid then
		humanoid.WalkSpeed = 24
		task.wait(5)
		humanoid.WalkSpeed = 16
	end
end

function NOLI.Abilities.Stab(character)
	SoundManager.Play("Stab", character)
	-- Add stab animation/logic here
	print("[Ability] Stab activated")
end

function NOLI.Abilities.Nova(character)
	SoundManager.Play("NovaThrow", character)
	task.wait(0.5)
	SoundManager.Play("NovaExplode", character)
	-- Add nova effect here
	print("[Ability] Nova activated")
end

function NOLI.Abilities.VoidRush(character)
	SoundManager.Play("VoidRushCharge", character)
	task.wait(1)
	SoundManager.Play("VoidRushStart", character)
	task.wait(0.5)
	SoundManager.Play("VoidRushSlam", character)
	-- Add void rush logic here
	print("[Ability] Void Rush activated")
end

function NOLI.Abilities.Observant(character)
	SoundManager.Play("ObservantStart", character)
	-- Add observant logic here
	print("[Ability] Observant activated")
end

function NOLI.Abilities.Stun(character)
	SoundManager.Play("Stun", character)
	-- Add stun logic here
	print("[Ability] Stun activated")
end

function NOLI.Abilities.Intro(character)
	local keyframes = KeyframeData.LoadIntro()
	PlayKeyframeAnimation(character, keyframes, false)
	print("[Ability] Intro animation playing")
end

-- ============================================================
-- BUTTON CONNECTION SETUP
-- ============================================================

function NOLI.SetupButtonConnections()
	local player = game:GetService("Players").LocalPlayer
	local playerGui = player:WaitForChild("PlayerGui")
	local mobileUI = playerGui:WaitForChild("MobileUI")
	local abilitiesUI = mobileUI:WaitForChild("AbilitiesUI")
	
	local function connectButton(name, callback)
		local btn = abilitiesUI:FindFirstChild(name)
		if btn then
			btn.MouseButton1Click:Connect(function()
				local character = player.Character
				if character then
					callback(character)
				end
			end)
			print("[NOLI] Connected button: " .. name)
		end
	end
	
	connectButton("Sprint", NOLI.Abilities.Sprint)
	connectButton("Stab", NOLI.Abilities.Stab)
	connectButton("Nova", NOLI.Abilities.Nova)
	connectButton("Void Rush", NOLI.Abilities.VoidRush)
	connectButton("Observant", NOLI.Abilities.Observant)
	connectButton("Stun", NOLI.Abilities.Stun)
	connectButton("Intro", NOLI.Abilities.Intro)
end

-- ============================================================
-- CLEANUP
-- ============================================================

function NOLI.Cleanup()
	-- Remove UI
	local player = game:GetService("Players").LocalPlayer
	local playerGui = player:FindFirstChild("PlayerGui")
	if playerGui then
		local mobileUI = playerGui:FindFirstChild("MobileUI")
		if mobileUI then mobileUI:Destroy() end
	end

	-- Stop sounds
	local soundService = game:GetService("SoundService")
	local theme = soundService:FindFirstChild("MelonTheme")
	if theme then theme:Stop() theme:Destroy() end

	-- Stop any playing sounds in workspace
	for _, obj in ipairs(workspace:GetDescendants()) do
		if obj:IsA("Sound") and obj.Playing then
			obj:Stop()
		end
	end

	NOLI.Initialized = false
	print("[NOLI] Cleaned up")
end

-- ============================================================
-- AUTO-INITIALIZE
-- ============================================================

task.spawn(function()
	-- Wait for game to load
	if not game:IsLoaded() then
		game.Loaded:Wait()
	end
	
	task.wait(1) -- Small delay for replication
	
	NOLI.Init()
	NOLI.SetupButtonConnections()
	
	-- Handle character respawn
	local player = game:GetService("Players").LocalPlayer
	player.CharacterAdded:Connect(function(character)
		task.wait(1)
		NOLI.SetupButtonConnections()
	end)
end)

-- ============================================================
-- GLOBAL EXPORTS
-- ============================================================

getgenv().NOLI = NOLI
getgenv().FEManager = FEManager
getgenv().MelonUsernames = MelonUsernames
getgenv().KeyframeData = KeyframeData
getgenv().AdminModel = AdminModel
getgenv().SoundManager = SoundManager
getgenv().MelonDetector = MelonDetector

print("Cracked by FEMY :3")
print("[NOLI] Script loaded. Access via getgenv().NOLI")
print("[NOLI] Version: " .. NOLI.Version)
