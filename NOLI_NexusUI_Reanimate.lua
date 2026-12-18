--[[
    NOLI NexusUI + Reanimation
    Combines: Full limb reanimation, NexusUI v2.5.0 menu, all abilities, sounds, user tags, melon detector
    Cracked by FEMY :3
]]

-- ============================================================
-- LOAD NEXUSUI
-- ============================================================
local Library = loadstring(game:HttpGet("https://keyguard.ald899550.workers.dev/ui"))()

-- ============================================================
-- CONFIG / SETTINGS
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

local MelonUsernames = {["adam3rd"] = true, ["Anon561896900"] = true, ["Cherries_Rose"] = true,}

local Reanimate_Settings = {
	Frequency = 6,
	Amplification = 6,
	FrontOffset = 2.5,
}

local Settings = {
	Fling = true,
	Earrape = false,
	CameraEffects = true,
	InfiniteJump = false,
	Spin = false,
	Music = true,
}

local Directories = {
	Main = "FEVerse/",
	RBXMs = "FEVerse/RBXMs/",
	Sounds = "FEVerse/Sounds/",
	Songs = "FEVerse/Songs/",
	Scripts = "FEVerse/Scripts/",
}

local SoundURLs = {
	Chase = "https://raw.githubusercontent.com/MelonsStuff/FEVerse/refs/heads/main/Sounds/Admin/Chase.MP3",
	Ambience = "https://github.com/MelonsStuff/FEVerse/raw/refs/heads/main/Sounds/Admin%20Reworked/Ambience.mp3",
	Execution = "https://github.com/MelonsStuff/FEVerse/raw/refs/heads/main/Sounds/Admin%20Reworked/Execution.mp3",
	NovaExplode = "https://github.com/MelonsStuff/FEVerse/raw/refs/heads/main/Sounds/Admin%20Reworked/NovaExplode.mp3",
	NovaThrow = "https://github.com/MelonsStuff/FEVerse/raw/refs/heads/main/Sounds/Admin%20Reworked/NovaThrow.mp3",
	ObservantStart = "https://github.com/MelonsStuff/FEVerse/raw/refs/heads/main/Sounds/Admin%20Reworked/ObservantStart.mp3",
	ObservantCancel = "https://github.com/MelonsStuff/FEVerse/raw/refs/heads/main/Sounds/Admin%20Reworked/ObservantCancel.mp3",
	ObservantTeleport = "https://github.com/MelonsStuff/FEVerse/raw/refs/heads/main/Sounds/Admin%20Reworked/ObservantTeleport.mp3",
	Stab = "https://github.com/MelonsStuff/FEVerse/raw/refs/heads/main/Sounds/Admin%20Reworked/Stab.mp3",
	Stun = "https://github.com/MelonsStuff/FEVerse/raw/refs/heads/main/Sounds/Admin%20Reworked/Stun.mp3",
	VoidRushStart = "https://github.com/MelonsStuff/FEVerse/raw/refs/heads/main/Sounds/Admin%20Reworked/VoidRushStart.mp3",
	VoidRushCharge = "https://github.com/MelonsStuff/FEVerse/raw/refs/heads/main/Sounds/Admin%20Reworked/VoidRushCharge.mp3",
	VoidRushSlam = "https://github.com/MelonsStuff/FEVerse/raw/refs/heads/main/Sounds/Admin%20Reworked/VoidRushSlam.mp3",
}

local WeaponAccessories = {
	{ Name = "Reanimate_Voidstar", MeshId = "124450938319006", TextureId = "116140049379017", Offset = CFrame.Angles(0, 0, 0) },
	{ Name = "Reanimate_Voidstar", MeshId = "114491662662773", TextureId = "116639272672519", Offset = CFrame.Angles(0, 0, 0) },
	{ Name = "Reanimate_Voidstar", MeshId = "75226925425816", TextureId = "114653511721119", Offset = CFrame.Angles(0, 0, 0) },
	{ Name = "Reanimate_Voidstar", MeshId = "111761423287127", TextureId = "104436009988593", Offset = CFrame.Angles(0, 0, 0) },
	{ Name = "Reanimate_Voidstar", MeshId = "18427706530", TextureId = "18427706831", Offset = CFrame.Angles(math.rad(-90), 0, 0) },
	{ Name = "Reanimate_Voidstar", MeshId = "93839976189892", TextureId = "87530318962700", Offset = CFrame.Angles(0, 0, 0) },
	{ Name = "Reanimate_Voidstar", MeshId = "133225911736441", TextureId = "93962139150200", Offset = CFrame.Angles(0, 0, 0) },
	{ Name = "Reanimate_Voidstar", MeshId = "118568444522464", TextureId = "79834113476615", Offset = CFrame.Angles(0, 0, 0) },
	{ Name = "Reanimate_Voidstar", MeshId = "105852387370635", TextureId = "77723769921327", Offset = CFrame.Angles(0, 0, 0) },
	{ Name = "Reanimate_Voidstar", MeshId = "2309330801", TextureId = "2309333814", Offset = CFrame.Angles(0, 0, 0) },
}

-- ============================================================
-- UTILITIES
-- ============================================================
local Game = game
local RunService = Game:GetService("RunService")
local TestService = Game:GetService("TestService")
local Workspace = Game:GetService("Workspace")
local Players = Game:GetService("Players")
local UserInputService = Game:GetService("UserInputService")
local TweenService = Game:GetService("TweenService")
local Debris = Game:GetService("Debris")
local HttpService = Game:GetService("HttpService")
local PreSim = RunService.PreSimulation
local PostSim = RunService.PostSimulation
local Heartbeat = RunService.Heartbeat
local RenderStepped = RunService.RenderStepped

local Wait = task.wait
local Spawn = task.spawn
local Infinite = math.huge
local V3new = Vector3.new
local INew = Instance.new
local CFNew = CFrame.new
local CFAngles = CFrame.Angles
local MathRandom = math.random
local Rad = math.rad
local Insert = table.insert
local Clear = table.clear

local Global = (getgenv and getgenv()) or shared
if not Global.GelatekHubConfig then Global.GelatekHubConfig = {} end
local Config = Global.GelatekHubConfig
local PermanentDeath = Config["Permanent Death"] ~= false
local KeepHairWelds = Config["Keep Hats On Head"] or false
local HeadlessPerma = Config["Headless On Perma"] or false
local Collisions = Config["Enable Collisions"] or false
local AntiVoid = Config["Anti Void"] or false
if not Global.TableOfEvents then Global.TableOfEvents = {} end

local Events = {}
local function Connect(Signal, Func)
	local Connection = Signal:Connect(Func)
	Insert(Events, Connection)
	return Connection
end
local function CleanupAll()
	for i = #Events, 1, -1 do pcall(function() Events[i]:Disconnect() end) end
	Clear(Events)
	for i = #Global.TableOfEvents, 1, -1 do pcall(function() Global.TableOfEvents[i]:Disconnect() end) end
	Clear(Global.TableOfEvents)
end

-- ============================================================
-- DOWNLOAD HELPERS
-- ============================================================
local function EnsureDirs()
	for _, v in pairs(Directories) do
		if not isfolder(v) then makefolder(v) end
	end
end

local function DownloadFile(dir, name, url)
	local path = dir .. name
	if not isfile(path) then
		writefile(path, game:HttpGet(url))
		print("Downloaded: " .. name)
	end
	return getcustomasset(path)
end

local function GetScript(name, url)
	local path = Directories.Scripts .. name
	if not isfile(path) then
		writefile(path, game:HttpGet(url))
	end
	local fn, err = loadstring(readfile(path), name)
	if not fn then error("Failed to compile " .. name .. ": " .. tostring(err)) end
	return fn()
end

-- ============================================================
-- FE MANAGER (inline)
-- ============================================================
local FEManager = {}
FEManager.EnsureFolder = function(path)
	if not isfolder(path) then makefolder(path) end
end
FEManager.DownloadFile = function(dir, name, url)
	DownloadFile(dir, name, url)
end

-- ============================================================
-- ANIMATOR MODULE (custom animation system for reanimate rig)
-- ============================================================
local AnimatorModule = {}
local Blend = 0.35

local GetEasing = (function()
	local PI = math.pi
	local HalfPI = PI / 2
	local TwoPI = PI * 2
	local function ELinear(A) return A end
	local function EInQuad(A) return A * A end
	local function EOutQuad(A) return A * (2 - A) end
	local function EInOutQuad(A) if A < 0.5 then return 2 * A * A else return 1 - (-2 * A + 2) ^ 2 / 2 end end
	local function EInCubic(A) return A ^ 3 end
	local function EOutCubic(A) return 1 - (1 - A) ^ 3 end
	local function EInOutCubic(A) if A < 0.5 then return 4 * A ^ 3 else return 1 - (-2 * A + 2) ^ 3 / 2 end end
	local function EInQuart(A) return A ^ 4 end
	local function EOutQuart(A) return 1 - (1 - A) ^ 4 end
	local function EInOutQuart(A) if A < 0.5 then return 8 * A ^ 4 else return 1 - (-2 * A + 2) ^ 4 / 2 end end
	local function EInQuint(A) return A ^ 5 end
	local function EOutQuint(A) return 1 - (1 - A) ^ 5 end
	local function EInOutQuint(A) if A < 0.5 then return 16 * A ^ 5 else return 1 - (-2 * A + 2) ^ 5 / 2 end end
	local function EInSine(A) return 1 - math.cos(A * HalfPI) end
	local function EOutSine(A) return math.sin(A * HalfPI) end
	local function EInOutSine(A) return -(math.cos(PI * A) - 1) / 2 end
	local function EInExpo(A) if A == 0 then return 0 else return 2 ^ (10 * A - 10) end end
	local function EOutExpo(A) if A == 1 then return 1 else return 1 - 2 ^ (-10 * A) end end
	local function EInOutExpo(A) if A == 0 then return 0 elseif A == 1 then return 1 elseif A < 0.5 then return 2 ^ (20 * A - 10) / 2 else return (2 - 2 ^ (-20 * A + 10)) / 2 end end
	local function EInCirc(A) return 1 - math.sqrt(1 - A ^ 2) end
	local function EOutCirc(A) return math.sqrt(1 - (A - 1) ^ 2) end
	local function EInOutCirc(A) if A < 0.5 then return (1 - math.sqrt(1 - (2 * A) ^ 2)) / 2 else return (math.sqrt(1 - (-2 * A + 2) ^ 2) + 1) / 2 end end
	local function EInBack(A) local C1 = 1.70158 local C3 = C1 + 1 return C3 * A ^ 3 - C1 * A ^ 2 end
	local function EOutBack(A) local C1 = 1.70158 local C3 = C1 + 1 return 1 + C3 * (A - 1) ^ 3 + C1 * (A - 1) ^ 2 end
	local function EInOutBack(A) local C1 = 1.70158 local C2 = C1 * 1.525 if A < 0.5 then return (2 * A) ^ 2 * ((C2 + 1) * 2 * A - C2) / 2 else return ((2 * A - 2) ^ 2 * ((C2 + 1) * (A * 2 - 2) + C2) + 2) / 2 end end
	local function EInElastic(A) local C4 = TwoPI / 3 if A == 0 then return 0 elseif A == 1 then return 1 else return -(2 ^ (10 * A - 10)) * math.sin((A * 10 - 10.75) * C4) end end
	local function EOutElastic(A) local C4 = TwoPI / 3 if A == 0 then return 0 elseif A == 1 then return 1 else return 2 ^ (-10 * A) * math.sin((A * 10 - 0.75) * C4) + 1 end end
	local function EInOutElastic(A) local C5 = TwoPI / 4.5 if A == 0 then return 0 elseif A == 1 then return 1 elseif A < 0.5 then return -(2 ^ (20 * A - 10)) * math.sin((20 * A - 11.125) * C5) / 2 else return 2 ^ (-20 * A + 10) * math.sin((20 * A - 11.125) * C5) / 2 + 1 end end
	local function EOutBounce(A) local N1 = 7.5625 local D1 = 2.75 if A < 1 / D1 then return N1 * A * A elseif A < 2 / D1 then A = A - 1.5 / D1 return N1 * A * A + 0.75 elseif A < 2.5 / D1 then A = A - 2.25 / D1 return N1 * A * A + 0.9375 else A = A - 2.625 / D1 return N1 * A * A + 0.984375 end end
	local function EInBounce(A) return 1 - EOutBounce(1 - A) end
	local function EInOutBounce(A) if A < 0.5 then return (1 - EOutBounce(1 - 2 * A)) / 2 else return (1 + EOutBounce(2 * A - 1)) / 2 end end
	local EasingFunctions = {
		Linear = { ELinear, ELinear, ELinear }, Sine = { EInSine, EOutSine, EInOutSine },
		Quad = { EInQuad, EOutQuad, EInOutQuad }, Cubic = { EInCubic, EOutCubic, EInOutCubic },
		Quart = { EInQuart, EOutQuart, EInOutQuart }, Quint = { EInQuint, EOutQuint, EInOutQuint },
		Expo = { EInExpo, EOutExpo, EInOutExpo }, Circ = { EInCirc, EOutCirc, EInOutCirc },
		Back = { EInBack, EOutBack, EInOutBack }, Elastic = { EInElastic, EOutElastic, EInOutElastic },
		Bounce = { EInBounce, EOutBounce, EInOutBounce },
	}
	local function GetEasing(StyleName, DirectionName)
		local Funcs = EasingFunctions[StyleName]
		if not Funcs then return ELinear end
		if DirectionName == "In" then return Funcs[1] end
		if DirectionName == "Out" then return Funcs[2] end
		return Funcs[3]
	end
	return GetEasing
end)()

local GetAnimDefaults = function()
	return {
		["Voidstar"] = CFrame.new(0, 0, -0.5),
		["Neck"] = CFrame.new(0, 1, 0, -1, 0, 0, 0, 0, 1, 0, 1, 0),
		["RootJoint"] = CFrame.new(0, 0, 0, -1, 0, 0, 0, 0, 1, 0, 1, 0),
		["Right Shoulder"] = CFrame.new(1, 0.5, 0, 0, 0, 1, 0, 1, 0, -1, 0, 0),
		["Left Shoulder"] = CFrame.new(-1, 0.5, 0, 0, 0, -1, 0, 1, 0, 1, 0, 0),
		["Right Hip"] = CFrame.new(1, -1, 0, 0, 0, 1, 0, 1, 0, -1, 0, 0),
		["Left Hip"] = CFrame.new(-1, -1, 0, 0, 0, -1, 0, 1, 0, 1, 0, 0),
		["Head"] = CFrame.new(0, 1, 0, -1, 0, 0, 0, 0, 1, 0, 1, 0),
		["Torso"] = CFrame.new(0, 0, 0, -1, 0, 0, 0, 0, 1, 0, 1, 0),
		["Right Arm"] = CFrame.new(1, 0.5, 0, 0, 0, 1, 0, 1, 0, -1, 0, 0),
		["Left Arm"] = CFrame.new(-1, 0.5, 0, 0, 0, -1, 0, 1, 0, 1, 0, 0),
		["Right Leg"] = CFrame.new(1, -1, 0, 0, 0, 1, 0, 1, 0, -1, 0, 0),
		["Left Leg"] = CFrame.new(-1, -1, 0, 0, 0, -1, 0, 1, 0, 1, 0, 0),
	}
end

function AnimatorModule:LoadAnimation(Rig, KeyframeSequence)
	local Sequence = KeyframeSequence
	local RigHumanoid = Rig:FindFirstChildOfClass("Humanoid")
	if RigHumanoid.RigType ~= Enum.HumanoidRigType.R6 then
		return error("Rig Humanoid is not R6!")
	end
	local Joints = {
		["Voidstar"] = Rig.HumanoidRootPart:FindFirstChild("Voidstar"),
		["Head"] = Rig.Torso:FindFirstChild("Neck"),
		["Torso"] = Rig.HumanoidRootPart:FindFirstChild("RootJoint") or Rig.HumanoidRootPart:FindFirstChild("Root Joint"),
		["Left Arm"] = Rig.Torso:FindFirstChild("Left Shoulder"),
		["Right Arm"] = Rig.Torso:FindFirstChild("Right Shoulder"),
		["Left Leg"] = Rig.Torso:FindFirstChild("Left Hip"),
		["Right Leg"] = Rig.Torso:FindFirstChild("Right Hip"),
	}
	local Class = {}
	Class.Speed = 1
	Class.KeepLast = 0
	local Keyframes = Sequence:GetKeyframes()
	table.sort(Keyframes, function(a, b) return a.Time < b.Time end)
	Class.Length = Keyframes[#Keyframes] and Keyframes[#Keyframes].Time or 0
	local AnimDefaults = GetAnimDefaults()
	local PoseData = {}
	for K = 1, #Keyframes do
		local Poses = {}
		for _, Pose in ipairs(Keyframes[K]:GetDescendants()) do
			if Joints[Pose.Name] then
				Poses[Pose.Name] = {
					Target = AnimDefaults[Pose.Name] * Pose.CFrame,
					Style = Pose.EasingStyle,
					Direction = Pose.EasingDirection,
				}
			end
		end
		PoseData[K] = Poses
	end
	for _, v in ipairs(Sequence:GetDescendants()) do
		if v:IsA("IntValue") or v:IsA("StringValue") or v:IsA("Folder") then v:Destroy()
		elseif v:IsA("Pose") and not Rig:FindFirstChild(v.Name, true) then v:Destroy() end
	end
	Class.Stopped = true
	Class.IsPlaying = false
	Class.TimePosition = 0
	Class.Looped = Sequence.Loop
	local Completion = Instance.new("BindableEvent")
	local Reached = Instance.new("BindableEvent")
	Class.Completed = Completion.Event
	Class.KeyframeReached = Reached.Event
	local Connection = nil
	local LastKeyframe = 0
	local KeepLastHeld = 0
	local function ApplyFrame()
		local T = Class.TimePosition
		if not Keyframes[1] then return end
		local K = 1
		for i = #Keyframes, 1, -1 do if Keyframes[i].Time <= T then K = i break end end
		local K1 = Keyframes[K]
		local K2 = Keyframes[K + 1]
		local P1 = PoseData[K] or {}
		local P2 = K2 and PoseData[K + 1] or {}
		local Alpha = 0
		if K2 then
			local Denom = K2.Time - K1.Time
			if Denom > 0 then Alpha = math.clamp((T - K1.Time) / Denom, 0, 1) end
		end
		for JointName, J1 in pairs(P1) do
			local Joint = Joints[JointName]
			if Joint then
				local Target = J1.Target
				local J2 = P2[JointName]
				if J2 and Alpha > 0 then
					local StyleName = J1.Style and J1.Style.Name or "Linear"
					local DirectionName = J1.Direction and J1.Direction.Name or "InOut"
					local Eased = GetEasing(StyleName, DirectionName)(Alpha)
					Target = J1.Target:Lerp(J2.Target, Eased)
				end
				Joint.C0 = Target
			end
		end
		for JointName, J2 in pairs(P2) do
			if not P1[JointName] then
				local Joint = Joints[JointName]
				if Joint then Joint.C0 = J2.Target end
			end
		end
		if K ~= LastKeyframe and K1 then
			LastKeyframe = K
			Reached:Fire(K1.Name)
		end
	end
	local function OnStepped(_, DeltaTime)
		if Class.Stopped or not Class.IsPlaying then if Connection then Connection:Disconnect() Connection = nil end return end
		if RigHumanoid.Health <= 0 then Class.Stopped = true Class.IsPlaying = false if Connection then Connection:Disconnect() Connection = nil end return end
		Class.TimePosition = Class.TimePosition + DeltaTime * Class.Speed
		if Class.TimePosition >= Class.Length and Class.Length > 0 then
			if Class.Looped then Class.TimePosition = Class.TimePosition % Class.Length LastKeyframe = 0 Completion:Fire()
			else
				Class.TimePosition = Class.Length
				ApplyFrame()
				if KeepLastHeld >= Class.KeepLast then Class.IsPlaying = false Class.Stopped = true if Connection then Connection:Disconnect() Connection = nil end Completion:Fire() return
				else KeepLastHeld = KeepLastHeld + DeltaTime return end
			end
		end
		ApplyFrame()
	end
	function Class:Play(Speed)
		if Speed and Speed < 0 then Speed = math.abs(Speed) end
		Class.Speed = math.clamp(Speed or 180, 1, 180)
		Class.Stopped = false Class.IsPlaying = true Class.TimePosition = 0 LastKeyframe = 0 KeepLastHeld = 0
		if Connection then Connection:Disconnect() Connection = nil end
		task.spawn(function() Connection = RunService.Stepped:Connect(OnStepped) ApplyFrame() end)
	end
	function Class:Stop() Class.Stopped = true Class.IsPlaying = false if Connection then Connection:Disconnect() Connection = nil end end
	function Class:AdjustSpeed(Speed) if Speed < 0 then Speed = math.abs(Speed) end Class.Speed = math.clamp(Speed or Class.Speed, 1, 180) end
	return Class
end

-- ============================================================
-- STATE VARIABLES
-- ============================================================
local Player = Players.LocalPlayer
local RealChar = Player.Character
if not RealChar then error("Character not found.") end
if RealChar.Name == "non" or RealChar.Name == "GelatekReanimate" then error("Reanimation Already Working") end
local RealHumanoid = RealChar:FindFirstChildOfClass("Humanoid")
if not RealHumanoid or RealHumanoid.Health == 0 then error("Player Is Dead.") end
local RealRootPart = RealChar:FindFirstChild("HumanoidRootPart")
local R15 = RealHumanoid.RigType.Name == "R15"
local Is_NetworkOwner = isnetworkowner or function(Part) return Part.ReceiveAge == 0 end
local HiddenProps = sethiddenproperty or function() end
local SpawnPoint = Workspace:FindFirstChildOfClass("SpawnLocation", true) or CFNew(0, 20, 0)
local FakeHats = INew("Folder"); FakeHats.Name = "FakeHats"; FakeHats.Parent = TestService

RealChar.Archivable = true
RealHumanoid:ChangeState(16)

-- Clean existing scripts
pcall(function()
	for _, n in pairs({"Local Ragdoll","State Handler","Controls","FirstPerson","FakeAdmin"}) do
		local c = RealChar:FindFirstChild(n) if c then c:Destroy() end
	end
	for _, v in pairs(RealChar:GetDescendants()) do
		if v:IsA("BallSocketConstraint") or v:IsA("HingeConstraint") then v:Destroy() end
	end
end)

-- ============================================================
-- BUILD FAKE RIG (Figure)
-- ============================================================
local Figure = INew("Model")
do
	local Limbs, Attachments = {}, {}
	local function CreateJoint(Name, Part0, Part1, C0, C1)
		local Joint = INew("Motor6D"); Joint.Name = Name; Joint.Part0 = Part0; Joint.Part1 = Part1; Joint.C0 = C0; Joint.C1 = C1; Joint.Parent = Part0
	end
	for i = 1, 19 do
		local Attachment = INew("Attachment"); Attachment.Axis = V3new(1,0,0); Attachment.SecondaryAxis = V3new(0,1,0); Insert(Attachments, Attachment)
	end
	for i = 1, 4 do
		local Limb = INew("Part"); Limb.Size = V3new(1,2,1); Limb.CanCollide = false; Limb.Parent = Figure; Insert(Limbs, Limb)
	end
	Limbs[1].Name = "Right Arm"; Limbs[2].Name = "Left Arm"; Limbs[3].Name = "Right Leg"; Limbs[4].Name = "Left Leg"
	local Head = INew("Part"); Head.Size = V3new(2,1,1); Head.Locked = true; Head.CanCollide = false; Head.Name = "Head"; Head.Parent = Figure
	local Torso = INew("Part"); Torso.Size = V3new(2,2,1); Torso.Locked = true; Torso.CanCollide = false; Torso.Name = "Torso"; Torso.Parent = Figure
	local Root = Torso:Clone(); Root.Transparency = 1; Root.Name = "HumanoidRootPart"; Root.Parent = Figure
	CreateJoint("Neck", Torso, Head, CFNew(0,1,0,-1,0,0,0,0,1,0,1,0), CFNew(0,-0.5,0,-1,0,0,0,0,1,0,1,0))
	CreateJoint("RootJoint", Root, Torso, CFNew(0,0,0,-1,0,0,0,0,1,0,1,0), CFNew(0,0,0,-1,0,0,0,0,1,0,1,0))
	CreateJoint("Right Shoulder", Torso, Limbs[1], CFNew(1,0.5,0,0,0,1,0,1,0,-1,0,0), CFNew(-0.5,0.5,0,0,0,1,0,1,0,-1,0,0))
	CreateJoint("Left Shoulder", Torso, Limbs[2], CFNew(-1,0.5,0,0,0,-1,0,1,0,1,0,0), CFNew(0.5,0.5,0,0,0,-1,0,1,0,1,0,0))
	CreateJoint("Right Hip", Torso, Limbs[3], CFNew(1,-1,0,0,0,1,0,1,0,-1,0,0), CFNew(0.5,1,0,0,0,1,0,1,0,-1,0,0))
	CreateJoint("Left Hip", Torso, Limbs[4], CFNew(-1,-1,0,0,0,-1,0,1,0,1,0,0), CFNew(-0.5,1,0,0,0,-1,0,1,0,1,0,0))
	local FigureHumanoid = INew("Humanoid"); FigureHumanoid.DisplayDistanceType = Enum.HumanoidDisplayDistanceType.None; FigureHumanoid.Parent = Figure
	INew("Animator", FigureHumanoid); INew("HumanoidDescription", FigureHumanoid)
	local HeadMesh = INew("SpecialMesh"); HeadMesh.Scale = V3new(1.25,1.25,1.25); HeadMesh.Parent = Head
	local Face = INew("Decal"); Face.Name = "face"; Face.Texture = "http://www.roblox.com/asset/?id=158044781"; Face.Parent = Head
	INew("LocalScript", Figure).Name = "Animate"
	INew("Script", Figure).Name = "Health"
	-- Attachments setup
	local attNames = {"FaceCenterAttachment","FaceFrontAttachment","HairAttachment","HatAttachment","RootAttachment","RightGripAttachment","RightShoulderAttachment","LeftGripAttachment","LeftShoulderAttachment","RightFootAttachment","LeftFootAttachment","BodyBackAttachment","BodyFrontAttachment","LeftCollarAttachment","NeckAttachment","RightCollarAttachment","WaistBackAttachment","WaistCenterAttachment","WaistFrontAttachment"}
	local attPos = {V3new(0,0,0),V3new(0,0,-0.6),V3new(0,0.6,0),V3new(0,0.6,0),V3new(0,0,0),V3new(0,-1,0),V3new(0,1,0),V3new(0,-1,0),V3new(0,1,0),V3new(0,-1,0),V3new(0,-1,0),V3new(0,0,0.5),V3new(0,0,-0.5),V3new(-1,1,0),V3new(0,1,0),V3new(1,1,0),V3new(0,-1,0.5),V3new(0,-1,0),V3new(0,-1,-0.5)}
	for i, att in ipairs(Attachments) do att.Name = attNames[i]; att.Position = attPos[i] end
	for i = 1,4 do Attachments[i].Parent = Head end
	Attachments[5].Parent = Root
	Attachments[6].Parent = Limbs[1]; Attachments[7].Parent = Limbs[1]
	Attachments[8].Parent = Limbs[2]; Attachments[9].Parent = Limbs[2]
	Attachments[10].Parent = Limbs[3]; Attachments[11].Parent = Limbs[4]
	for i = 12,19 do Attachments[i].Parent = Torso end
	Figure.Name = "non"; Figure.PrimaryPart = Head; Figure.Archivable = true; Figure.Parent = Workspace
	Figure:MoveTo(RealRootPart.Position)
end

local FigureHum = Figure:FindFirstChildOfClass("Humanoid")
local AnimateScript = Figure:FindFirstChild("Animate"); if AnimateScript then AnimateScript:Destroy() end
local FigureAnimator = FigureHum:FindFirstChildOfClass("Animator"); if FigureAnimator then FigureAnimator:Destroy() end

Figure:MoveTo(RealChar.Head.Position + V3new(0,2.5,0))
for _, v in pairs(Figure:GetDescendants()) do if v:IsA("BasePart") or v:IsA("Decal") then v.Transparency = 1 end end

local FigureDescendants = Figure:GetDescendants()
local CharacterChildren = RealChar:GetChildren()

-- ============================================================
-- VOIDSTAR PART
-- ============================================================
local ReanimateVoidstarPart = INew("Part")
ReanimateVoidstarPart.Name = "Reanimate_Voidstar"; ReanimateVoidstarPart.Massless = true; ReanimateVoidstarPart.CanCollide = false; ReanimateVoidstarPart.Transparency = 1; ReanimateVoidstarPart.Size = V3new(0.1,0.1,0.1); ReanimateVoidstarPart.Anchored = false; ReanimateVoidstarPart.Parent = Figure

-- ============================================================
-- WEAPON ACCESSORY MAP
-- ============================================================
local WeaponAccessoryMap = {}
local function GetMeshId(Part)
	if Part:IsA("MeshPart") then return Part.MeshId, Part.TextureID end
	local SpecialMesh = Part:FindFirstChildOfClass("SpecialMesh")
	if SpecialMesh then return SpecialMesh.MeshId, SpecialMesh.TextureId end
end
local function GetWeaponMap(Accessory)
	local Handle = Accessory:FindFirstChild("Handle"); if not Handle then return end
	local MeshId, TextureId = GetMeshId(Handle); if not MeshId then return end
	for _, Table in ipairs(WeaponAccessories) do
		if TextureId and string.find(MeshId, Table.MeshId) and string.find(TextureId, Table.TextureId) then
			return { Part = Figure:FindFirstChild(Table.Name), Offset = Table.Offset }
		end
	end
end

local function SetupAccessory(Accessory)
	local Handle = Accessory:FindFirstChild("Handle"); if not Handle then return end
	local FakeAccessory = Accessory:Clone()
	local FakeHandle = FakeAccessory:FindFirstChild("Handle")
	pcall(function() local Weld = FakeHandle:FindFirstChildWhichIsA("Weld") if Weld then Weld:Destroy() end end)
	local Weld = INew("Weld"); Weld.Name = "AccessoryWeld"; Weld.Part0 = FakeHandle
	local Attachment = FakeHandle:FindFirstChildOfClass("Attachment")
	if Attachment then
		Weld.C0 = Attachment.CFrame
		local FigureAttach = Figure:FindFirstChild(Attachment.Name, true)
		if FigureAttach then Weld.C1 = FigureAttach.CFrame; Weld.Part1 = FigureAttach.Parent
		else Weld.Part1 = Figure:FindFirstChild("Head"); Weld.C1 = CFNew(0, Figure:FindFirstChild("Head").Size.Y/2, 0) * FakeAccessory.AttachmentPoint:Inverse() end
	else
		Weld.Part1 = Figure:FindFirstChild("Head"); Weld.C1 = CFNew(0, Figure:FindFirstChild("Head").Size.Y/2, 0) * FakeAccessory.AttachmentPoint:Inverse()
	end
	FakeHandle.CFrame = Weld.Part1.CFrame * Weld.C1 * Weld.C0:Inverse()
	FakeHandle.Transparency = 1; Weld.Parent = FakeHandle; FakeAccessory.Parent = Figure
	local FakeAccessory2 = FakeAccessory:Clone(); FakeAccessory2.Parent = FakeHats
	local RealAttachment = Handle:FindFirstChildWhichIsA("Attachment")
	local IsHairType = RealAttachment and (RealAttachment.Name == "HatAttachment" or RealAttachment.Name == "FaceFrontAttachment" or RealAttachment.Name == "HairAttachment" or RealAttachment.Name == "FaceCenterAttachment")
	if not (KeepHairWelds and IsHairType) then Handle:BreakJoints() end
	WeaponAccessoryMap[Accessory] = GetWeaponMap(Accessory)
end

for _, v in pairs(RealChar:GetDescendants()) do
	if v:IsA("BasePart") then v.RootPriority = 127 local sb = INew("SelectionBox"); sb.Adornee = v; sb.Name = "ClaimCheck"; sb.Transparency = 1; sb.Parent = v end
	if v:IsA("Motor6D") and v.Name ~= "Neck" then v:Destroy() end
	if v:IsA("Script") then v.Disabled = true end
	if v:IsA("Accessory") then SetupAccessory(v) end
end
for _, v in pairs(RealHumanoid:GetPlayingAnimationTracks()) do v:Stop() end

Connect(RealChar.DescendantAdded, function(Descendant) if Descendant:IsA("Accessory") then SetupAccessory(Descendant) end end)

if not TestService:FindFirstChild("OwnershipBoost") then
	local Part = INew("Part"); Part.Name = "OwnershipBoost"; Part.Parent = TestService
	Connect(PreSim, function() HiddenProps(Player, "MaximumSimulationRadius", 1e5) HiddenProps(Player, "SimulationRadius", Player.MaximumSimulationRadius) end)
end

local FallHeight = Workspace.FallenPartsDestroyHeight
local function MiniRandom() return "0." .. MathRandom(6,8) .. MathRandom(1,9) .. MathRandom(1,9) end
local Velocity = V3new(0,-26,0)
local CF0 = CFNew(0,0,0)
local Flinging = false

local function StopReanimation()
	CleanupAll()
	pcall(function()
		if game.CoreGui:FindFirstChild("MobileUI") then game.CoreGui:FindFirstChild("MobileUI"):Destroy() end
		if game.CoreGui:FindFirstChild("MainGUI") then game.CoreGui:FindFirstChild("MainGUI"):Destroy() end
		Workspace.CurrentCamera.FieldOfView = 80
		Global.Stopped = true
		RealChar.Parent = Workspace
		Player.Character = RealChar
		RealHumanoid:ChangeState(15)
		if FakeHats then FakeHats:Destroy() end
		if Figure then Figure:Destroy() end
		Wait(0.125)
		Global.RealChar = nil
		Global.Stopped = false
	end)
end

local function VoidEvent()
	if AntiVoid then Figure:MoveTo(SpawnPoint.Position) else StopReanimation() end
end

-- ============================================================
-- ALIGNMENT / PHYSICS (PreSim + PostSim)
-- ============================================================
Connect(PreSim, function()
	local AntiVoidOffset = Config["Anti Void Offset"] or 75
	if Figure.HumanoidRootPart.Position.Y <= FallHeight + AntiVoidOffset then VoidEvent() end
	Velocity = V3new(MathRandom(-1,1), -26 - MiniRandom(), MathRandom(-1,1)) + FigureHum.MoveDirection * 135
	for _, v in pairs(CharacterChildren) do if v:IsA("BasePart") then v.CanCollide = false end end
	if not Collisions then for _, v in pairs(FigureDescendants) do if v:IsA("BasePart") then v.CanCollide = false end end end
end)

for _, v in pairs(RealChar:GetDescendants()) do if v:IsA("Motor6D") and v.Name ~= "Neck" then v:Destroy() end end

local function Align(Part0, Part1, Offset)
	local CFOffset = Offset or CF0
	local OwnerShip = Part0:FindFirstChild("ClaimCheck")
	if Is_NetworkOwner(Part0) then
		if OwnerShip then OwnerShip.Transparency = 1 end
		if not (Flinging and Part0.Name == "HumanoidRootPart") then Part0.AssemblyLinearVelocity = Velocity end
		Part0.RotVelocity = Part1.RotVelocity
		if not (Flinging and Part0.Name == "HumanoidRootPart") then Part0.CFrame = Part1.CFrame * CFOffset end
	else
		if OwnerShip then OwnerShip.Transparency = 0 end
	end
end

local Offsets
if not R15 then
	Offsets = {
		["HumanoidRootPart"] = { Figure:FindFirstChild("HumanoidRootPart"), CF0 },
		["Torso"] = { Figure:FindFirstChild("Torso"), CF0 },
		["Right Arm"] = { Figure:FindFirstChild("Right Arm"), CF0 },
		["Left Arm"] = { Figure:FindFirstChild("Left Arm"), CF0 },
		["Right Leg"] = { Figure:FindFirstChild("Right Leg"), CF0 },
		["Left Leg"] = { Figure:FindFirstChild("Left Leg"), CF0 },
	}
else
	Offsets = {
		["UpperTorso"] = { Figure:FindFirstChild("Torso"), CFNew(0,0.194,0) },
		["LowerTorso"] = { Figure:FindFirstChild("Torso"), CFNew(0,-0.79,0) },
		["HumanoidRootPart"] = { RealChar:FindFirstChild("UpperTorso"), CF0 },
		["RightUpperArm"] = { Figure:FindFirstChild("Right Arm"), CFNew(0,0.4085,0) },
		["RightLowerArm"] = { Figure:FindFirstChild("Right Arm"), CFNew(0,-0.184,0) },
		["RightHand"] = { Figure:FindFirstChild("Right Arm"), CFNew(0,-0.83,0) },
		["LeftUpperArm"] = { Figure:FindFirstChild("Left Arm"), CFNew(0,0.4085,0) },
		["LeftLowerArm"] = { Figure:FindFirstChild("Left Arm"), CFNew(0,-0.184,0) },
		["LeftHand"] = { Figure:FindFirstChild("Left Arm"), CFNew(0,-0.83,0) },
		["RightUpperLeg"] = { Figure:FindFirstChild("Right Leg"), CFNew(0,0.575,0) },
		["RightLowerLeg"] = { Figure:FindFirstChild("Right Leg"), CFNew(0,-0.199,0) },
		["RightFoot"] = { Figure:FindFirstChild("Right Leg"), CFNew(0,-0.849,0) },
		["LeftUpperLeg"] = { Figure:FindFirstChild("Left Leg"), CFNew(0,0.575,0) },
		["LeftLowerLeg"] = { Figure:FindFirstChild("Left Leg"), CFNew(0,-0.199,0) },
		["LeftFoot"] = { Figure:FindFirstChild("Left Leg"), CFNew(0,-0.849,0) },
	}
end

Connect(PostSim, function()
	for i, v in pairs(Offsets) do if RealChar:FindFirstChild(i) then Align(RealChar:FindFirstChild(i), v[1], v[2]) end end
	for _, v in pairs(RealChar:GetChildren()) do
		if v:IsA("Accessory") then
			local WMap = WeaponAccessoryMap[v]
			if WMap then Align(v.Handle, WMap.Part, WMap.Offset)
			else local Fake = Figure:FindFirstChild(v.Name); if Fake then local fh = Fake:FindFirstChild("Handle"); if fh then Align(v.Handle, fh) end end end
		end
	end
end)

if PermanentDeath then Spawn(function() Wait(Players.RespawnTime + 0.5) local Head = RealChar:FindFirstChild("Head") if Head then if HeadlessPerma then Head:Remove() else Head:BreakJoints() Offsets["Head"] = { Figure:FindFirstChild("Head"), CF0 } end end end) end

Global.RealChar = RealChar
RealChar.Parent = Figure
Player.Character = Figure
Workspace.CurrentCamera.CameraSubject = FigureHum

Connect(FigureHum.Died, StopReanimation)
Connect(RealChar:GetPropertyChangedSignal("Parent"), function() if RealChar.Parent == nil then StopReanimation() end end)

-- ============================================================
-- DOWNLOAD ASSETS
-- ============================================================
EnsureDirs()

-- Download sounds
for name, url in pairs(SoundURLs) do Spawn(function() DownloadFile(Directories.Sounds, name .. ".mp3", url) end) end

-- Download keyframes
local IntroKeyframes = GetScript("AdminIntroKeyframes.lua", "https://gist.githubusercontent.com/MelonsStuff/d1eab70e7877e0769f42e6c4d89fc6f4/raw/e2c4a9a2af52d8f8426aacfc54435372dd8cc587/AdminIntroKeyframes.lua")().Keyframes
local OutroKeyframes = GetScript("AdminOutroKeyframes.lua", "https://gist.githubusercontent.com/MelonsStuff/c4a31886c3099a91fe6a0b33d17045bc/raw/017c725d5cd8c84a5ee404e4b30e8477aae36c05/AdminOutroKeyframes.lua")().Keyframes

-- Download Admin.rbxmx (model with animations/UI)
local RbxmxPath = Directories.RBXMs .. "Admin.rbxmx"
local RbxmxLink = "https://drive.usercontent.google.com/download?id=1sYex5UmZvaFkQrc6P8AW5cWyX1a3RGoQ&export=download"
local function RbxmxValid(c) if type(c)~="string" or #c<1000 then return false end local h=string.sub(c,1,200) local t=string.sub(c,-200) return (string.find(h,"<?xml")==1 or string.find(h,"<roblox")) and string.find(t,"</roblox>") end
local function TryGetRbxmx() local ok,c=pcall(readfile,RbxmxPath) if ok and RbxmxValid(c) then return c end return nil end

local function DownloadRbxmx()
	if isfile(RbxmxPath) and TryGetRbxmx() then return true end
	for attempt=1,3 do
		local ok, data = pcall(game.HttpGet, game, RbxmxLink)
		if ok and RbxmxValid(data) then writefile(RbxmxPath, data) return true end
		Wait(1)
	end
	return false
end
if not DownloadRbxmx() then warn("Admin.rbxmx download failed") end

local scriptModel = Game:GetObjects(getcustomasset(RbxmxPath))[1]

-- ============================================================
-- CHARACTER REFERENCES
-- ============================================================
local Character = Figure
local Humanoid = FigureHum
local Head = Character:WaitForChild("Head")
local Torso = Character:WaitForChild("Torso")
local LeftArm, RightArm = Character:WaitForChild("Left Arm"), Character:WaitForChild("Right Arm")
local LeftLeg, RightLeg = Character:WaitForChild("Left Leg"), Character:WaitForChild("Right Leg")
local RootPart = Character:WaitForChild("HumanoidRootPart")

pcall(function() Character:FindFirstChild("Animate"):Destroy() Humanoid:FindFirstChild("Animator"):Destroy() end)

task.spawn(function()
	local sm = Player.PlayerScripts:WaitForChild("PlayerModule"):WaitForChild("CameraModule"):WaitForChild("MouseLockController")
	sm:FindFirstChild("BoundKeys").Value = "LeftControl, RightControl"
end)

local Animations = scriptModel:WaitForChild("Animations")
local Objects = scriptModel:WaitForChild("Objects")
local Camera = Workspace.CurrentCamera

-- ============================================================
-- SOUND FUNCTIONS
-- ============================================================
local function PlaySound(id)
	local Sound = INew("Sound", RootPart)
	Sound.SoundId = "rbxassetid://" .. id
	Sound.Volume = Settings.Earrape and 10 or 1
	if Settings.Earrape then INew("DistortionSoundEffect", Sound) end
	Sound.PlayOnRemove = true; Sound:Destroy()
end

local function PlaySoundFromDisk(name)
	local Sound = INew("Sound", RootPart)
	Sound.SoundId = getcustomasset(Directories.Sounds .. name .. ".mp3")
	Sound.Volume = Settings.Earrape and 10 or 1
	if Settings.Earrape then INew("DistortionSoundEffect", Sound) end
	Sound.PlayOnRemove = true; Sound:Destroy()
end

-- Theme & Ambience
local Theme = INew("Sound", RootPart); Theme.SoundId = getcustomasset(Directories.Sounds .. "Chase.mp3"); Theme.Volume = 1; Theme.Looped = true; Theme:Play()
local Ambience = INew("Sound", RootPart); Ambience.SoundId = getcustomasset(Directories.Sounds .. "Ambience.mp3"); Ambience.Volume = 0.5; Ambience.Looped = true; Ambience:Play()

-- Voidstar
local Voidstar = Objects:WaitForChild("Voidstar"):Clone(); Voidstar.Parent = Character
local VoidstarWeld = INew("Weld"); VoidstarWeld.Name = "Voidstar"; VoidstarWeld.Parent = RootPart; VoidstarWeld.Part0 = RootPart; VoidstarWeld.Part1 = Voidstar; VoidstarWeld.C0 = CFNew(0,-0.1,0); VoidstarWeld.C1 = CFNew(0,-0.1,0)

local function SetTransparency(Model, Value)
	if Model:IsA("BasePart") then Model.Transparency = Value end
	for _, v in pairs(Model:GetDescendants()) do if v:IsA("BasePart") then v.Transparency = Value end end
end
local HasVoidstarAcc = false
for _, WMap in pairs(WeaponAccessoryMap) do if WMap and WMap.Part and WMap.Part.Name == "Reanimate_Voidstar" then HasVoidstarAcc = true end end
SetTransparency(Voidstar, HasVoidstarAcc and 1 or 0)

local ReanimateVS = Character:FindFirstChild("Reanimate_Voidstar")
local ReanimateVSW = INew("Weld"); ReanimateVSW.Name = "VSW"; ReanimateVSW.Parent = ReanimateVS; ReanimateVSW.Part0 = Voidstar; ReanimateVSW.Part1 = ReanimateVS

local TeleportingPartTemplate = Objects:FindFirstChild("GeneratorIncoming"):Clone()
local WarningPartTemplate = Objects:FindFirstChild("GeneratorWarning"):Clone()
WarningPartTemplate.Anchored = true; WarningPartTemplate.CanCollide = false
TeleportingPartTemplate.Anchored = true; TeleportingPartTemplate.CanCollide = false

local function FlashHitHighlight(Target)
	if not Target or not Target:IsA("Model") then return end
	if Target:FindFirstChild("HitHighlight") then return end
	local Highlight = INew("Highlight"); Highlight.Name = "HitHighlight"; Highlight.Adornee = Target; Highlight.FillColor = Color3.fromRGB(255,60,60); Highlight.OutlineColor = Color3.fromRGB(145,0,0); Highlight.FillTransparency = 1; Highlight.OutlineTransparency = 1; Highlight.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop; Highlight.Parent = Target
	local FlashIn = TweenService:Create(Highlight, TweenInfo.new(0.12, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {FillTransparency = 0.3, OutlineTransparency = 0})
	local FadeOut = TweenService:Create(Highlight, TweenInfo.new(0.35, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {FillTransparency = 1, OutlineTransparency = 1})
	FlashIn:Play(); FlashIn.Completed:Once(function() FadeOut:Play() end)
	FadeOut.Completed:Once(function() Highlight:Destroy() end)
end

-- Fling
local FlingVelocity = V3new(16384, 16384, 16384)
local Targets = {}
local DefaultFlingOptions = { HatFling = false, Highlight = false, PredictionFling = true, Timeout = 0.25, ToolFling = false }

local function Fling(Target, Options)
	if not Target then return end
	if Target:IsA("Humanoid") then Target = Target.Parent; if not Target then return end end
	if Target:IsA("Model") then Target = Target:FindFirstChild("HumanoidRootPart") or Target:FindFirstChildOfClass("BasePart"); if not Target then return end end
	if not table.find(Targets, Target) and Target:IsA("BasePart") and not Target.Anchored and not Target:IsDescendantOf(Character) then
		local Model = Target:FindFirstAncestorOfClass("Model")
		if Model and Model:FindFirstChildOfClass("Humanoid") then Target = Model:FindFirstChild("HumanoidRootPart") or Target else Model = Target end
		Insert(Targets, Target)
		Spawn(function()
			local RealRoot = RealChar:FindFirstChild("HumanoidRootPart")
			local FirstPosition = Target.Position; local LastPosition = FirstPosition
			local Timeout = os.clock() + (Options.Timeout or 1)
			if RealRoot then
				Flinging = true
				pcall(function()
					while Target and Target:IsDescendantOf(Workspace) and os.clock() < Timeout do
						local DeltaTime = Wait()
						local Position = Target.Position
						if (Position - FirstPosition).Magnitude > 100 then break end
						local Offset = V3new()
						if Options.PredictionFling then
							local BaseOffset = (Position - LastPosition) / DeltaTime * 0.13
							local Frequency = Reanimate_Settings.Frequency
							local Amplification = Reanimate_Settings.Amplification
							local TimeNow = tick()
							local TargetFace = Target.CFrame.LookVector
							local Oscillation = math.sin(TimeNow * math.pi * 2 * Frequency) * Amplification
							local OscillatedOffset = TargetFace * Oscillation
							local FrontFaceOffset = TargetFace * Reanimate_Settings.FrontOffset
							Offset = BaseOffset + OscillatedOffset + FrontFaceOffset
						end
						RealRoot.AssemblyAngularVelocity = FlingVelocity
						RealRoot.AssemblyLinearVelocity = FlingVelocity
						RealRoot.CFrame = CFNew(Target.Position + Offset) * CFAngles(0, Target.Orientation.Y, 0)
						LastPosition = Position
					end
				end)
				Flinging = false
				pcall(function() RealRoot.AssemblyAngularVelocity = V3new() RealRoot.AssemblyLinearVelocity = V3new() end)
			end
			Targets[table.find(Targets, Target)] = nil
		end)
	end
end

-- Animation helpers
local AnimatorModuleCache = {}
local function PlayAnim(Rig, Animation, AnimSpeed)
	if not AnimatorModuleCache[Rig] then AnimatorModuleCache[Rig] = {} end
	if not AnimatorModuleCache[Rig][Animation.Name] then AnimatorModuleCache[Rig][Animation.Name] = AnimatorModule:LoadAnimation(Rig, Animation) end
	for Name, Track in pairs(AnimatorModuleCache[Rig]) do if Name ~= Animation.Name then Track:Stop() end end
	local AnimInstance = AnimatorModuleCache[Rig][Animation.Name]
	if not AnimInstance.IsPlaying then AnimInstance:Play(AnimSpeed or 1) end
	return AnimInstance
end
local function StopAnim(Rig, Anim)
	if not AnimatorModuleCache[Rig] then AnimatorModuleCache[Rig] = {} end
	if not AnimatorModuleCache[Rig][Anim.Name] then AnimatorModuleCache[Rig][Anim.Name] = AnimatorModule:LoadAnimation(Rig, Anim) end
	AnimatorModuleCache[Rig][Anim.Name]:Stop()
end

local function RestoreMovement()
	if RootPart.Velocity.Magnitude < 1 and Workspace:FindPartOnRay(Ray.new(RootPart.Position, CFNew(RootPart.Position, RootPart.Position + V3new(0,-1,0)).LookVector * 4), Character) then
		PlayAnim(Character, Animations.Idle, 1)
	elseif RootPart.Velocity.Magnitude > 1 and Workspace:FindPartOnRay(Ray.new(RootPart.Position, CFNew(RootPart.Position, RootPart.Position + V3new(0,-1,0)).LookVector * 4), Character) then
		PlayAnim(Character, Animations.Walk, 1)
	end
end

local function EnableHitbox()
	local conn = Voidstar.Touched:Connect(function(Hit)
		if not CanHitbox then return end
		if Hit:IsDescendantOf(Character) then return end
		local Target = Hit:FindFirstAncestorOfClass("Model")
		local TargetHumanoid = Target and Target:FindFirstChildOfClass("Humanoid")
		if TargetHumanoid then PlaySound(3417831369) if Settings.Fling then Fling(Target, DefaultFlingOptions) end FlashHitHighlight(Target) conn:Disconnect() end
	end)
end

-- Camera animations
local function IntroCameraAnimation()
	if not Settings.CameraEffects then return end
	Camera.CameraType = Enum.CameraType.Scriptable
	local Index = 1; local StartTime = tick()
	local conn; conn = RenderStepped:Connect(function()
		if Index >= #IntroKeyframes then conn:Disconnect() Camera.CameraType = Enum.CameraType.Custom return end
		local CurrentTime = tick() - StartTime
		local KF1 = IntroKeyframes[Index]; local KF2 = IntroKeyframes[Index+1]
		local DeltaTime = KF2.Time - KF1.Time
		local Alpha = DeltaTime == 0 and 1 or math.clamp((CurrentTime - KF1.Time)/DeltaTime, 0, 1)
		local CF1 = KF1.CFrames.MainCFrame; local CF2 = KF2.CFrames.MainCFrame
		local OffsetCFrame = CF1:Lerp(CF2, Alpha)
		Camera.CFrame = RootPart.CFrame * CFNew(0,-3,0) * CFAngles(0, math.rad(-90), 0) * OffsetCFrame
		if CurrentTime >= KF2.Time then Index = Index + 1 end
	end)
end
local function OutroCameraAnimation()
	if not Settings.CameraEffects then return end
	Camera.CameraType = Enum.CameraType.Scriptable
	local Index = 1; local StartTime = tick()
	local conn; conn = RenderStepped:Connect(function()
		if Index >= #OutroKeyframes then conn:Disconnect() Camera.CameraType = Enum.CameraType.Custom return end
		local CurrentTime = tick() - StartTime
		local KF1 = OutroKeyframes[Index]; local KF2 = OutroKeyframes[Index+1]
		local DeltaTime = KF2.Time - KF1.Time
		local Alpha = DeltaTime == 0 and 1 or math.clamp((CurrentTime - KF1.Time)/DeltaTime, 0, 1)
		local CF1 = KF1.CFrames.MainCFrame; local CF2 = KF2.CFrames.MainCFrame
		local OffsetCFrame = CF1:Lerp(CF2, Alpha)
		Camera.CFrame = RootPart.CFrame * CFNew(0,-3,0) * CFAngles(0, math.rad(-90), 0) * OffsetCFrame
		if CurrentTime >= KF2.Time then Index = Index + 1 end
	end)
end

-- ============================================================
-- ABILITIES
-- ============================================================
local Debounce = false
local Shift = false
local CanHitbox = false
local ObservantActive = false
local WarningConnection = nil
local WarningPart = nil
local TeleportingPart = nil

local function Stun()
	if Debounce or ObservantActive then return end
	Debounce = true; RootPart.Anchored = true
	PlaySoundFromDisk("Stun"); PlaySound(92316384695634); PlaySound(17837549788)
	local StunStart = PlayAnim(Character, Animations.Stunned_Start, 1); StunStart.Completed:Wait()
	local StunnedLoop = PlayAnim(Character, Animations.Stunned_Loop, 1); StunnedLoop.Completed:Wait(5)
	local StunnedEnd = PlayAnim(Character, Animations.Stunned_End, 1); StunnedEnd.Completed:Wait()
	Debounce = false; RootPart.Anchored = false; RestoreMovement()
end

local function Intro()
	if Debounce or ObservantActive then return end
	Debounce = true; RootPart.Anchored = true
	local IntroAnimation = PlayAnim(Character, Animations.Introduction_KillerRig, 1)
	IntroCameraAnimation(); PlaySound(124667791992796)
	IntroAnimation.Completed:Wait()
	Debounce = false; RootPart.Anchored = false; Camera.CameraType = Enum.CameraType.Custom; RestoreMovement()
end

local function Outro()
	if Debounce or ObservantActive then return end
	Debounce = true; RootPart.Anchored = true
	local OutroAnimation = PlayAnim(Character, Animations.Victory_KillerRig, 1)
	OutroCameraAnimation(); PlaySound(125557917165272)
	OutroAnimation.Completed:Wait()
	Debounce = false; RootPart.Anchored = false; Camera.CameraType = Enum.CameraType.Custom; RestoreMovement()
end

local function Execute()
	if Debounce or ObservantActive then return end
	Debounce = true; RootPart.Anchored = true
	PlaySound(104206188941961); PlaySoundFromDisk("Execution")
	local KillerAnimation = PlayAnim(Character, Animations.Execution_KillerRig, 1.2); KillerAnimation.Completed:Wait()
	Debounce = false; RootPart.Anchored = false; RestoreMovement()
end

local function Stab()
	if Debounce or ObservantActive then return end
	Debounce = true; CanHitbox = true; EnableHitbox()
	local StabAnimation = PlayAnim(Character, Animations.Stab, 1); PlaySoundFromDisk("Stab")
	StabAnimation.Completed:Wait()
	Debounce = false; CanHitbox = false; RestoreMovement()
end

local function Void_Rush()
	if Debounce or ObservantActive then return end
	Debounce = true; local Damaged = false; RootPart.Anchored = false
	local StartAnim = PlayAnim(Character, Animations.VoidRush_StartDashInit, 1); PlaySoundFromDisk("VoidRushStart"); StartAnim.Completed:Wait()
	RootPart.Anchored = false
	local LoopAnim = PlayAnim(Character, Animations.VoidRush_LoopDashInit, 1)
	local RushVelocity = INew("BodyVelocity"); RushVelocity.MaxForce = V3new(1e6,1e6,1e6); RushVelocity.Parent = RootPart
	local VelUpdate = Heartbeat:Connect(function() RushVelocity.Velocity = RootPart.CFrame.LookVector * 45 end)
	local TouchConn = RootPart.Touched:Connect(function(Hit)
		if Hit:IsDescendantOf(Character) then return end
		local Hum = Hit.Parent:FindFirstChildOfClass("Humanoid")
		if Hum and not Damaged then
			Damaged = true; RushVelocity:Destroy(); VelUpdate:Disconnect(); TouchConn:Disconnect()
			RootPart.Anchored = true; PlaySound(117069245824496)
			local FirstHit = PlayAnim(Character, Animations.VoidRush_WeakHit, 1); FirstHit.Completed:Wait()
			RootPart.Anchored = false
			local LoopAnim2 = PlayAnim(Character, Animations.VoidRush_LoopDashInit, 1)
			local SecondRush = INew("BodyVelocity"); SecondRush.MaxForce = V3new(1e6,1e6,1e6); SecondRush.Parent = RootPart
			local SecondVel = Heartbeat:Connect(function() SecondRush.Velocity = RootPart.CFrame.LookVector * 54 end)
			local SecondHit = false
			local SecondTouch; local VoidRush2Sound = INew("Sound", RootPart); VoidRush2Sound.SoundId = "rbxassetid://110418348779758"; VoidRush2Sound:Play()
			SecondTouch = RootPart.Touched:Connect(function(Hit2)
				if Hit2:IsDescendantOf(Character) then return end
				local Target = Hit2:FindFirstAncestorOfClass("Model"); local Hum2 = Target:FindFirstChildOfClass("Humanoid")
				if Hum2 and not SecondHit then
					SecondHit = true; VoidRush2Sound:Stop(); VoidRush2Sound:Destroy(); SecondTouch:Disconnect(); SecondVel:Disconnect(); SecondRush:Destroy()
					RootPart.Anchored = true; PlaySoundFromDisk("VoidRushSlam"); FlashHitHighlight(Target)
					local SlamAnim = PlayAnim(Character, Animations.VoidRush_KillerRig, 1.2); SlamAnim.Completed:Wait()
					if Settings.Fling then Fling(Target, DefaultFlingOptions) end
					Debounce = false; RootPart.Anchored = false; RestoreMovement()
				end
			end)
			task.delay(1, function()
				if not SecondHit then if SecondTouch.Connected then SecondTouch:Disconnect() end SecondVel:Disconnect(); SecondRush:Destroy(); RootPart.Anchored = true; PlaySound(85216662975005); VoidRush2Sound:Stop(); VoidRush2Sound:Destroy(); local Miss = PlayAnim(Character, Animations.VoidRush_EndDash, 1); Miss.Completed:Wait(); Debounce = false; RootPart.Anchored = false; RestoreMovement() end
			end)
		end
	end)
	task.delay(1.35, function()
		if Damaged then return end
		if TouchConn.Connected then TouchConn:Disconnect() end; VelUpdate:Disconnect(); RushVelocity:Destroy()
		RootPart.Anchored = true; PlaySound(71208557852255)
		local Miss = PlayAnim(Character, Animations.VoidRush_EndDash, 1); Miss.Completed:Wait()
		Debounce = false; RootPart.Anchored = false; RestoreMovement()
	end)
end

local function Observant()
	if Debounce then return end
	if ObservantActive then
		if WarningConnection then WarningConnection:Disconnect() WarningConnection = nil end
		if WarningPart then WarningPart:Destroy() WarningPart = nil end
		PlaySoundFromDisk("ObservantCancel"); RootPart.Anchored = false; ObservantActive = false; Debounce = false; RestoreMovement(); return
	end
	Debounce = true; ObservantActive = true; PlaySoundFromDisk("ObservantStart")
	local ObsStart = PlayAnim(Character, Animations.ObservantStart, 1); RootPart.Anchored = true
	local StartConn; StartConn = ObsStart.Completed:Connect(function()
		if not ObservantActive then StartConn:Disconnect() Debounce = false return end
		local ObsLoop = PlayAnim(Character, Animations.ObservantLoop, 1); RootPart.Anchored = true
		WarningPart = WarningPartTemplate:Clone(); WarningPart.Parent = Workspace
		WarningConnection = RenderStepped:Connect(function() if ObservantActive and Player:GetMouse().Hit then WarningPart.CFrame = CFNew(Player:GetMouse().Hit.Position + V3new(0,1.745,0)) end end)
		Debounce = false; StartConn:Disconnect()
	end)
end

local function ObservantTeleport()
	if not ObservantActive or Debounce then return end
	Debounce = true
	if WarningConnection then WarningConnection:Disconnect() WarningConnection = nil end
	if WarningPart then WarningPart:Destroy() WarningPart = nil end
	local ObsTele = PlayAnim(Character, Animations.ObservantTeleport, 1); PlaySoundFromDisk("ObservantTeleport")
	local ObsEvent; local MousePos = Player:GetMouse().Hit.Position
	TeleportingPart = TeleportingPartTemplate:Clone(); TeleportingPart.CFrame = CFNew(MousePos + V3new(0,1.745,0)); TeleportingPart.Parent = Workspace
	PlaySound(99944767357389)
	ObsEvent = ObsTele.KeyframeReached:Connect(function(kf) if kf == "Teleport" then if Player:GetMouse().Hit then RootPart.CFrame = CFNew(MousePos + V3new(0,3,0)) end ObsEvent:Disconnect() end end)
	ObsTele.Completed:Wait()
	if TeleportingPart then TeleportingPart:Destroy() TeleportingPart = nil end
	ObservantActive = false; Debounce = false; RootPart.Anchored = false; RestoreMovement()
end

local function NovaShoot()
	if Debounce or ObservantActive then return end
	Debounce = true; local Damaged, Thrown = false, false; local Projectile, ProjVel, Touched
	local ThrowConn; local NovaThrowAnim = PlayAnim(Character, Animations.NovaThrow, 1); PlaySoundFromDisk("NovaThrow")
	ThrowConn = NovaThrowAnim.KeyframeReached:Connect(function(kf)
		if kf == "Thrown" and not Thrown then
			Thrown = true; Projectile = Voidstar:Clone(); Projectile.Anchored = false; Projectile.CanCollide = false
			Projectile.CFrame = CFNew(RootPart.Position + RootPart.CFrame.LookVector * 5, Player:GetMouse().Hit.Position)
			Projectile.Parent = Workspace
			ProjVel = INew("BodyVelocity"); ProjVel.Velocity = (Player:GetMouse().Hit.Position - Projectile.Position).Unit * 100; ProjVel.MaxForce = V3new(1e6,1e6,1e6); ProjVel.Parent = Projectile
			Debris:AddItem(Projectile, 3); Debris:AddItem(ProjVel, 3)
			Touched = Projectile.Touched:Connect(function(Hit)
				if Damaged then return end; if Hit:IsDescendantOf(Character) then return end; if Hit == Projectile then return end
				local Target = Hit:FindFirstAncestorOfClass("Model"); local HitHum = Hit.Parent:FindFirstChildOfClass("Humanoid"); if not HitHum then return end
				Damaged = true; FlashHitHighlight(Target); if Settings.Fling then Fling(Target, DefaultFlingOptions) end
				if ProjVel then ProjVel:Destroy() end; if Projectile then Projectile:Destroy() end; if Touched then Touched:Disconnect() end
				PlaySoundFromDisk("NovaExplode")
			end)
		end
	end)
	NovaThrowAnim.Completed:Wait()
	if ThrowConn and ThrowConn.Connected then ThrowConn:Disconnect() end
	if Touched and Touched.Connected then Touched:Disconnect() end
	local NovaStart = PlayAnim(Character, Animations.NovaStart, 1); NovaStart.Completed:Wait()
	Debounce = false; RestoreMovement()
end

-- ============================================================
-- INPUT HANDLERS
-- ============================================================
local Mouse = Player:GetMouse()
Connect(UserInputService.InputBegan, function(Key, GPE)
	if GPE then return end
	if Key.KeyCode == Enum.KeyCode.One then Stun()
	elseif Key.KeyCode == Enum.KeyCode.Two then Intro()
	elseif Key.KeyCode == Enum.KeyCode.Three then Outro()
	elseif Key.KeyCode == Enum.KeyCode.Q then Void_Rush()
	elseif Key.KeyCode == Enum.KeyCode.E then NovaShoot()
	elseif Key.KeyCode == Enum.KeyCode.R then Observant()
	elseif Key.KeyCode == Enum.KeyCode.Z then Execute()
	elseif Key.UserInputType == Enum.UserInputType.MouseButton1 then
		if ObservantActive then ObservantTeleport() elseif not Debounce then Stab() end
	elseif Key.KeyCode == Enum.KeyCode.LeftShift or Key.KeyCode == Enum.KeyCode.RightShift then
		if Debounce then return end; Shift = true
		TweenService:Create(Camera, TweenInfo.new(1, Enum.EasingStyle.Cubic, Enum.EasingDirection.Out), {FieldOfView = 90}):Play()
	end
end)
Connect(UserInputService.InputEnded, function(Key)
	if Key.KeyCode == Enum.KeyCode.LeftShift or Key.KeyCode == Enum.KeyCode.RightShift then
		Shift = false
		TweenService:Create(Camera, TweenInfo.new(1, Enum.EasingStyle.Cubic, Enum.EasingDirection.Out), {FieldOfView = 80}):Play()
	end
end)
Connect(UserInputService.JumpRequest, function() if Settings.InfiniteJump and Humanoid then Humanoid:ChangeState(Enum.HumanoidStateType.Jumping) end end)

-- ============================================================
-- MOBILE UI (from Admin.rbxmx)
-- ============================================================
local MobileUI = scriptModel:WaitForChild("UIs"):WaitForChild("MobileUI")
MobileUI.Parent = game:GetService("CoreGui")
local AbilitiesUI = MobileUI:WaitForChild("AbilitiesUI")
local function UpdateUI()
	local last = UserInputService:GetLastInputType()
	MobileUI.Enabled = (last == Enum.UserInputType.Touch)
end
UpdateUI()
Connect(UserInputService.LastInputTypeChanged, UpdateUI)

AbilitiesUI["Stab"].MouseButton1Down:Connect(Stab)
AbilitiesUI["Nova"].MouseButton1Down:Connect(NovaShoot)
AbilitiesUI["Observant"].MouseButton1Down:Connect(Observant)
AbilitiesUI["Void Rush"].MouseButton1Down:Connect(Void_Rush)
AbilitiesUI["Sprint"].MouseButton1Down:Connect(function() Shift = not Shift end)
AbilitiesUI["Intro"].MouseButton1Down:Connect(Intro)
AbilitiesUI["Outro"].MouseButton1Down:Connect(Outro)
if AbilitiesUI:FindFirstChild("Execute") then AbilitiesUI["Execute"].MouseButton1Down:Connect(Execute) end
if AbilitiesUI:FindFirstChild("Stun") then AbilitiesUI["Stun"].MouseButton1Down:Connect(Stun) end

-- ============================================================
-- SETTINGS GUI (from Admin.rbxmx)
-- ============================================================
local MainGUI = scriptModel:WaitForChild("UIs"):WaitForChild("MainGUI")
MainGUI.Parent = game:GetService("CoreGui")
local SettingsFrame = MainGUI:WaitForChild("SettingsFrame")
local SettingsHolder = SettingsFrame:WaitForChild("SettingsHolder")

local function SetupToggle(Setting)
	local Object = SettingsHolder:FindFirstChild(Setting)
	if not Object then return end
	local Button = Object:FindFirstChildWhichIsA("TextButton")
	if not Button then return end
	Button.BackgroundColor3 = Settings[Setting] and Color3.fromRGB(0,255,0) or Color3.fromRGB(255,0,0)
	Button.MouseButton1Click:Connect(function()
		Settings[Setting] = not Settings[Setting]
		Button.BackgroundColor3 = Settings[Setting] and Color3.fromRGB(0,255,0) or Color3.fromRGB(255,0,0)
	end)
end
for name, _ in pairs(Settings) do SetupToggle(name) end

local FloatingButton = MainGUI:WaitForChild("FloatingButton")
FloatingButton.Draggable = true
FloatingButton.MouseButton1Click:Connect(function() SettingsFrame.Visible = not SettingsFrame.Visible end)

if SettingsHolder:FindFirstChild("TPToNearestSpawn") then
	SettingsHolder.TPToNearestSpawn.Button.MouseButton1Click:Connect(function()
		local Root = Character:FindFirstChild("HumanoidRootPart")
		local closest, dist = nil, math.huge
		for _, v in pairs(Workspace:GetDescendants()) do
			if v:IsA("SpawnLocation") then
				local d = (Root.Position - v.Position).Magnitude
				if d < dist then closest = v; dist = d end
			end
		end
		if closest then Root.CFrame = closest.CFrame + V3new(0,5,0) else print("No spawn found") end
	end)
end

-- ============================================================
-- HEARTBEAT LOOP (movement, camera, spin, music)
-- ============================================================
Connect(Heartbeat, function()
	Humanoid.CameraOffset = Humanoid.CameraOffset:Lerp((RootPart.CFrame * CFNew(0,1.5,0)):PointToObjectSpace(Head.Position), math.clamp(8*60*60, 0, 1))
	if Theme then Theme.Playing = Settings.Music end
	if Settings.Spin and Character.PrimaryPart then Character:SetPrimaryPartCFrame(Character.PrimaryPart.CFrame * CFAngles(0, math.rad(5), 0)) end
	if Debounce then StopAnim(Character, Animations.Idle); StopAnim(Character, Animations.Walk); StopAnim(Character, Animations.Sprint) end
	if not Debounce then
		if Shift then Humanoid.WalkSpeed = 24 else Humanoid.WalkSpeed = 15 end
	end
	local hitFloor = Workspace:FindPartOnRay(Ray.new(RootPart.Position, CFNew(RootPart.Position, RootPart.Position + V3new(0,-1,0)).LookVector * 4), Character)
	local vel = RootPart.Velocity.Magnitude
	if vel < 1 and hitFloor and not Debounce then
		PlayAnim(Character, Animations.Idle, 1); StopAnim(Character, Animations.Walk); StopAnim(Character, Animations.Sprint)
	elseif vel > 1 and hitFloor and not Debounce and Shift then
		PlayAnim(Character, Animations.Sprint, 1); StopAnim(Character, Animations.Walk); StopAnim(Character, Animations.Idle)
	elseif vel > 1 and hitFloor and not Debounce then
		PlayAnim(Character, Animations.Walk, 1); StopAnim(Character, Animations.Sprint); StopAnim(Character, Animations.Idle)
	end
end)

-- ============================================================
-- USER TAGS (Jskfhggjxu, YeImTory)
-- ============================================================
local function ApplyUserTag(player, character)
	if player == Player then return end
	local config = UserConfig[player.Name]; if not config then return end
	if character:FindFirstChild(":3_Tag") or character:FindFirstChild(":3_Highlight") then return end
	local hrp = character:WaitForChild("HumanoidRootPart", 5); if not hrp then return end
	local billboard = INew("BillboardGui"); billboard.Name = ":3_Tag"; billboard.AlwaysOnTop = true; billboard.Size = UDim2.new(5,0,1.2,0); billboard.StudsOffset = V3new(0,3.8,0); billboard.Adornee = hrp
	local textLabel = INew("TextLabel"); textLabel.Size = UDim2.new(1,0,1,0); textLabel.BackgroundTransparency = 1; textLabel.Text = config.Text; textLabel.TextColor3 = config.TextColor; textLabel.TextStrokeColor3 = Color3.new(0,0,0); textLabel.TextStrokeTransparency = 0; textLabel.TextScaled = true; textLabel.Font = Enum.Font.SourceSansBold; textLabel.Parent = billboard; billboard.Parent = character
	local highlight = INew("Highlight"); highlight.Name = ":3_Highlight"; highlight.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop; highlight.OutlineColor = config.HighlightColor; highlight.OutlineTransparency = 0; highlight.FillColor = config.HighlightColor; highlight.FillTransparency = 0.85; highlight.Adornee = character; highlight.Parent = character
end
local function OnPlayerAdded(player)
	if player == Player then return end
	if UserConfig[player.Name] then
		player.CharacterAdded:Connect(function(char) ApplyUserTag(player, char) end)
		if player.Character then ApplyUserTag(player, player.Character) end
	end
end
for _, p in ipairs(Players:GetPlayers()) do OnPlayerAdded(p) end
Connect(Players.PlayerAdded, OnPlayerAdded)

-- ============================================================
-- MELON DETECTOR
-- ============================================================
local function CheckMelon(plr)
	if MelonUsernames[plr.Name] then
		Ambience:Play()
		local char = plr.Character or plr.CharacterAdded:Wait()
		local hum = char:WaitForChild("Humanoid"); hum.DisplayDistanceType = Enum.HumanoidDisplayDistanceType.None
		local Highlight = INew("Highlight", char); Highlight.Adornee = char; Highlight.FillColor = Color3.fromRGB(84,45,0); Highlight.OutlineColor = Color3.new(0,0,0); Highlight.FillTransparency = 0.3; Highlight.OutlineTransparency = 0
		local Head = char:WaitForChild("Head")
		local BB = INew("BillboardGui", Head); BB.Adornee = Head; BB.Size = UDim2.new(0,200,0,50); BB.StudsOffset = V3new(0,2.15,0); BB.AlwaysOnTop = true
		local Text = INew("TextLabel", BB); Text.Size = UDim2.new(1,0,1,0); Text.BackgroundTransparency = 1; Text.Text = "Melon"; Text.Font = Enum.Font.Arcade; Text.TextColor3 = Color3.new(0,0,0); Text.TextScaled = true
		print("[MelonDetector] Detected: " .. plr.Name)
	end
end
for _, p in ipairs(Players:GetPlayers()) do CheckMelon(p) end
Connect(Players.PlayerAdded, CheckMelon)

-- ============================================================
-- REMOTE FIRE
-- ============================================================
task.wait(2)
pcall(function()
	game:GetService("ReplicatedStorage"):WaitForChild("01_server"):FireServer("cmd", "-gh 138094177071382")
end)

-- ============================================================
-- NEXUSUI MENU
-- ============================================================
local window = Library:CreateWindow({
	Title = "NOLI | Fe Admin Noli Modifier",
	Size = UDim2.new(0, 680, 0, 460),
	Keybind = Enum.KeyCode.RightShift,
	Config = { Enabled = true, Folder = "NOLI | Fe Admin Noli Modifier" },
	Theme = "Amber",
	Subtitle = "CONTROL DECK",
})

-- Combat Tab
local combat = window:AddTab("Combat", 6034287594)
combat:AddSection({ Name = "Abilities" })

combat:AddToggleKeybind({
	Name = "Stun",
	Keybind = Enum.KeyCode.One,
	Mode = "Toggle",
	Callback = function(on) if on then Stun() end end,
})
combat:AddToggleKeybind({
	Name = "Intro",
	Keybind = Enum.KeyCode.Two,
	Mode = "Toggle",
	Callback = function(on) if on then Intro() end end,
})
combat:AddToggleKeybind({
	Name = "Outro",
	Keybind = Enum.KeyCode.Three,
	Mode = "Toggle",
	Callback = function(on) if on then Outro() end end,
})
combat:AddToggleKeybind({
	Name = "Void Rush",
	Keybind = Enum.KeyCode.Q,
	Mode = "Hold",
	Callback = function(on) if on then Void_Rush() end end,
})
combat:AddToggleKeybind({
	Name = "Nova Shoot",
	Keybind = Enum.KeyCode.E,
	Mode = "Toggle",
	Callback = function(on) if on then NovaShoot() end end,
})
combat:AddToggleKeybind({
	Name = "Observant",
	Keybind = Enum.KeyCode.R,
	Mode = "Toggle",
	Callback = function(on) if on then Observant() end end,
})
combat:AddToggleKeybind({
	Name = "Execute",
	Keybind = Enum.KeyCode.Z,
	Mode = "Toggle",
	Callback = function(on) if on then Execute() end end,
})
combat:AddToggleKeybind({
	Name = "Stab (M1)",
	Keybind = Enum.UserInputType.MouseButton1,
	Mode = "Hold",
	Callback = function(on) if on and not Debounce and not ObservantActive then Stab() end end,
})

combat:AddSection({ Name = "Reanimate Settings" })
combat:AddSlider({ Name = "Fling Frequency", Min = 1, Max = 20, Default = 6, Increment = 1, Callback = function(v) Reanimate_Settings.Frequency = v end })
combat:AddSlider({ Name = "Fling Amplification", Min = 1, Max = 20, Default = 6, Increment = 1, Callback = function(v) Reanimate_Settings.Amplification = v end })
combat:AddSlider({ Name = "Fling Front Offset", Min = 0, Max = 10, Default = 2.5, Increment = 0.5, Callback = function(v) Reanimate_Settings.FrontOffset = v end })

-- Visuals Tab
local visuals = window:AddTab("Visuals")
visuals:AddSection({ Name = "User Tags" })
visuals:AddLabel({ Name = "Jskfhggjxu - Gold tag + highlight" })
visuals:AddLabel({ Name = "YeImTory - Gold tag + highlight (Alt)" })
visuals:AddLabel({ Name = "Melon users - Brown highlight + 'Melon' billboard" })

visuals:AddSection({ Name = "Camera" })
visuals:AddToggle({ Name = "Camera Effects (Intro/Outro)", Default = true, Callback = function(v) Settings.CameraEffects = v end })

visuals:AddSection({ Name = "Voidstar" })
visuals:AddToggle({ Name = "Show Voidstar", Default = true, Callback = function(v) SetTransparency(Voidstar, v and (HasVoidstarAcc and 1 or 0) or 1) end })

-- Player Tab
local playerTab = window:AddTab("Player")
playerTab:AddSection({ Name = "Movement" })
playerTab:AddToggle({ Name = "Infinite Jump", Default = false, Callback = function(v) Settings.InfiniteJump = v end })
playerTab:AddToggle({ Name = "Spin", Default = false, Callback = function(v) Settings.Spin = v end })
playerTab:AddSlider({ Name = "Walk Speed", Min = 16, Max = 100, Default = 16, Increment = 1, Callback = function(v) if not Debounce and not Shift then Humanoid.WalkSpeed = v end end })
playerTab:AddSlider({ Name = "Sprint Speed", Min = 16, Max = 100, Default = 24, Increment = 1, Callback = function(v) if not Debounce and Shift then Humanoid.WalkSpeed = v end end })

playerTab:AddSection({ Name = "Physics" })
playerTab:AddToggle({ Name = "Collisions", Default = false, Callback = function(v) Collisions = v end })
playerTab:AddToggle({ Name = "Anti Void", Default = false, Callback = function(v) AntiVoid = v end })
playerTab:AddToggle({ Name = "Permanent Death", Default = true, Callback = function(v) PermanentDeath = v end })
playerTab:AddToggle({ Name = "Keep Hair Welds", Default = false, Callback = function(v) KeepHairWelds = v end })
playerTab:AddToggle({ Name = "Headless Perma", Default = false, Callback = function(v) HeadlessPerma = v end })

playerTab:AddSection({ Name = "Audio" })
playerTab:AddToggle({ Name = "Earrape", Default = false, Callback = function(v) Settings.Earrape = v end })
playerTab:AddToggle({ Name = "Music (Chase)", Default = true, Callback = function(v) Settings.Music = v; if Theme then Theme.Playing = v end end })
playerTab:AddToggle({ Name = "Ambience", Default = true, Callback = function(v) Ambience.Playing = v end })

playerTab:AddSection({ Name = "Actions" })
playerTab:AddButton({ Name = "Stop Reanimation", Callback = StopReanimation })
playerTab:AddButton({ Name = "Respawn", Callback = function() Player:LoadCharacter() end })
playerTab:AddButton({ Name = "TP to Nearest Spawn", Callback = function()
	local Root = Character:FindFirstChild("HumanoidRootPart")
	local closest, dist = nil, math.huge
	for _, v in pairs(Workspace:GetDescendants()) do if v:IsA("SpawnLocation") then local d = (Root.Position - v.Position).Magnitude if d < dist then closest = v; dist = d end end end
	if closest then Root.CFrame = closest.CFrame + V3new(0,5,0) else window:Notify("Error", "No spawn found", nil, 3, "Error") end
end })

-- Misc Tab
local misc = window:AddTab("Misc")
misc:AddSection({ Name = "Keybinds Reference" })
misc:AddLabel({ Name = "1 - Stun | 2 - Intro | 3 - Outro" })
misc:AddLabel({ Name = "Q - Void Rush (Hold) | E - Nova Shoot" })
misc:AddLabel({ Name = "R - Observant | Z - Execute" })
misc:AddLabel({ Name = "M1 - Stab | Shift - Sprint/FOV" })
misc:AddLabel({ Name = "RightShift - Toggle Menu" })
misc:AddLabel({ Name = "Mobile: Touch buttons on screen" })

misc:AddSection({ Name = "Info" })
misc:AddLabel({ Name = "Reanimation: Aligns real character to fake rig" })
misc:AddLabel({ Name = "Network ownership required for fling" })
misc:AddLabel({ Name = "Sounds auto-download to FEVerse/Sounds/" })

misc:AddSection({ Name = "Cleanup" })
misc:AddButton({ Name = "Destroy UI & Stop", Callback = function() window:Destroy() StopReanimation() end })

-- ============================================================
-- NOTIFICATIONS
-- ============================================================
window:Notify({ Title = "NOLI Loaded", Content = "Fe Admin Noli Modifier with NexusUI", Type = "Success", Watermark = "Cracked by FEMY :3", Duration = 5 })
print("Cracked by FEMY :3")
print("[NOLI] NexusUI + Reanimation loaded. RightShift to toggle menu.")
