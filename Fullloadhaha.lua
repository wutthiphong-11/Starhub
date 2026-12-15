--=====================================================================
-- STAR HUB | Server-Injected Combat & Utility (ไม้พลู & มีดปากฉลาม)
-- อัปเกรดระบบฉีดแพ็กเก็ตทะลุเซิร์ฟเวอร์ (Server-Side Remote Injection)
--=====================================================================

local Svc = {
	Players = game:GetService("Players"),
	ReplicatedStorage = game:GetService("ReplicatedStorage"),
	ReplicatedFirst = game:GetService("ReplicatedFirst"),
	Lighting = game:GetService("Lighting"),
	StarterPack = game:GetService("StarterPack"),
	SoundService = game:GetService("SoundService"),
	AssetService = game:GetService("AssetService"),
	UserInputService = game:GetService("UserInputService"),
	GuiService = game:GetService("GuiService"),
	StarterGui = game:GetService("StarterGui"),
	CollectionService = game:GetService("CollectionService"),
	CoreGui = game:GetService("CoreGui"),
	Debris = game:GetService("Debris"),
	TweenService = game:GetService("TweenService"),
	RunService = game:GetService("RunService"),
	Stats = game:GetService("Stats"),
}

local LocalPlayer = Svc.Players.LocalPlayer or Svc.Players.PlayerAdded:Wait()
local PlayerScripts = LocalPlayer:FindFirstChild("PlayerScripts") or LocalPlayer:WaitForChild("PlayerScripts", 5)

local Ext = {
	newcclosure = type(newcclosure) == "function" and newcclosure or function(f) return f end,
	checkcaller = type(checkcaller) == "function" and checkcaller or function() return false end,
	getcallingscript = type(getcallingscript) == "function" and getcallingscript or function() return nil end,
	hookfunction = type(hookfunction) == "function" and hookfunction or nil,
	hookmetamethod = type(hookmetamethod) == "function" and hookmetamethod or nil,
	getconnections = type(getconnections) == "function" and getconnections or nil,
	firesignal = type(firesignal) == "function" and firesignal or nil,
	getupvalues = (type(debug) == "table" and type(debug.getupvalues) == "function") and debug.getupvalues or nil,
	setupvalue = (type(debug) == "table" and type(debug.setupvalue) == "function") and debug.setupvalue or nil,
	getconstants = (type(debug) == "table" and type(debug.getconstants) == "function") and debug.getconstants or nil,
	debuginfo = (type(debug) == "table" and type(debug.info) == "function") and debug.info or nil,
	iscclosure = type(iscclosure) == "function" and iscclosure or function() return false end,
}

--=====================================================================
-- 0.0 ClientGuard & Anti-Cheat Bypass (ป้องกันการโดนเตะเวลาฉีดแพ็กเก็ต)
--=====================================================================
do
	local PulseRemote = Svc.ReplicatedStorage:FindFirstChild("SaimaiIntegrityPulse")
		or Svc.ReplicatedStorage:WaitForChild("SaimaiIntegrityPulse", 10)

	local isExecClosure = isexecutorclosure or checkclosure or is_synapse_function
	local getGcFn = type(getgc) == "function" and getgc or nil
	local isLClosureFn = type(islclosure) == "function" and islclosure or nil
	local debugGetInfo = (type(debug) == "table" and type(debug.getinfo) == "function") and debug.getinfo or nil
	local patchedClosures = {}

	local function getFuncSourceAndName(fn)
		if debugGetInfo then
			local ok, info = pcall(debugGetInfo, fn)
			if ok and type(info) == "table" then
				return tostring(info.source or ""), tostring(info.name or "")
			end
		end
		if Ext.debuginfo then
			local ok, src, name = pcall(Ext.debuginfo, fn, "sn")
			if ok then return tostring(src or ""), tostring(name or "") end
		end
		return "", ""
	end

	local function scanAndPatchClientGuard()
		if not (getGcFn and Ext.getupvalues and Ext.setupvalue) then return false end
		if not PulseRemote or not PulseRemote.Parent then
			PulseRemote = Svc.ReplicatedStorage:FindFirstChild("SaimaiIntegrityPulse")
		end

		local newList, found = {}, false
		for _, obj in ipairs(getGcFn(false)) do
			if type(obj) == "function"
				and (not isLClosureFn or isLClosureFn(obj))
				and (not isExecClosure or not isExecClosure(obj))
				and not Ext.iscclosure(obj)
			then
				local src, fnName = getFuncSourceAndName(obj)
				if string.find(src, "ClientGuard", 1, true) then
					local ok, upvalues = pcall(Ext.getupvalues, obj)
					if ok and type(upvalues) == "table" then
						local hasGuardRef, boolCount, targetIdx = false, 0, nil
						for idx, val in pairs(upvalues) do
							if (PulseRemote and val == PulseRemote)
								or (type(val) == "table" and (rawget(val, "HumanoidRootPart") ~= nil or rawget(val, "BodyVelocity") ~= nil))
							then
								hasGuardRef = true
							elseif type(val) == "boolean" then
								boolCount += 1
								targetIdx = idx
							end
						end
						if (hasGuardRef or fnName == "isAdminNow") and boolCount == 1 and targetIdx then
							pcall(Ext.setupvalue, obj, targetIdx, true)
							table.insert(newList, { fn = obj, idx = targetIdx })
							found = true
						end
					end
				end
			end
		end
		if #newList > 0 then patchedClosures = newList end
		return found
	end

	task.spawn(function()
		local ps = PlayerScripts or LocalPlayer:WaitForChild("PlayerScripts", 10)
		if ps then
			local saimaiClient = ps:FindFirstChild("SaimaiClient") or ps:WaitForChild("SaimaiClient", 10)
			if saimaiClient then saimaiClient:WaitForChild("ClientGuard", 10) end
		end
		task.wait(0.2)
		scanAndPatchClientGuard()
		local lastRescan = os.clock()
		Svc.RunService.Heartbeat:Connect(function()
			local now = os.clock()
			if #patchedClosures == 0 or (now - lastRescan) >= 3.0 then
				lastRescan = now
				scanAndPatchClientGuard()
			end
			for i = 1, #patchedClosures do
				local e = patchedClosures[i]
				pcall(Ext.setupvalue, e.fn, e.idx, true)
			end
		end)
	end)
end

--=====================================================================
-- 0. ค่าตั้งต้น / สถานะ / แคช / คลังเก็บ Remote ฉีดทะลุเซิร์ฟ
--=====================================================================
local BatCombatConfig = {
	HitboxMultiplier = 1.85,
	Crit100InstantKill = true,
	MultiTargetCleave = true,
	ServerHitInject = true,
	CritBurstHits = 2,
	ForceHeadshot = true,
	DamageMode = "remote",
	KnifeBurstHits = 2,
	BatBurstHits = 2,
	KnifeReachBase = 6.8,
	BatReachBase = 7.5,
	MaxTargetsPerSwing = 4,
	HitWindowPad = 0.35,
	KnifeHitOffset = 0.28,
	BatHitOffset = 0.55,
}

local Cfg = {
	CritEnabled = true,
	CritRate = 100,
	CritHitbox = 1.85,
	SpinBoost = false,
	CloseRevive = false,
	BatHeadMagnet = true,
	HeadCamLock = false,
	SwingMode = "auto",

	KnifeLock = false,
	ForceExec = false,
	EasyEmo = false,
	AutoKnife = false,

	FistReach = false,
	FistReachMult = 1.6,
	KickLunge = false,

	AntiHeadCrit = false,
	AutoDodge = false,
	InfiniteStamina = false,
	AntiStun = false,
	SmartCombat = false,
	SkinSpawner = true,
	IgnoreFriends = false,
	StreamerMode = false,
}

local KnifeTakedownConfig = {
	Enabled = true,
	TriggerOnKill = true,
	TriggerOnSwing = false,
	TriggerOnHit = false,
	RequireKnife = false,
	AutoFaceTarget = true,
	TargetRange = 13.0,
	Cooldown = 0.45,
	AutoStopDelay = 1.6,
	SelectedEmoteKey = "auto",
}

local DeathHitVfxConfig = {
	UseHitVfxOnDeath = true,
	DisableHitVfxOnAlive = true,
	KeepKillFinisher = false,
}

local ServerRemotes = {
	Combat = {},      -- Remote โจมตีอาวุธ (Bat / Knife)
	Unarmed = {},     -- Remote หมัด / เตะ
	Stamina = {},     -- Remote สตามิน่า / สถานะตัวละคร
	Dodge = {},       -- Remote แดช / หลบ
	Skin = {},        -- Remote สวมใส่สกิน
	Emote = {},       -- Remote ท่าทาง / เผด็จศึก
	Templates = {
		bat = nil,
		knife = nil,
		fist = nil,
		dodge = nil,
		stamina = nil,
	}
}

local State = {
	InternalVfxDepth = 0,
	InternalEmoteDepth = 0,
	BypassTagSpoof = false,
	F5BypassExpireTime = 0,
	LastKillVfxTime = 0,
	LastSwingTime = 0,
	LastSwingVfxTime = 0,
	LastSwingWeapon = "bat",
	LastTakedownTime = 0,
	ComboCount = 0,
	LastComboTime = 0,
	EquippedSkins = { bat = "default", knife = "default" },
	FlipState = { bat = false, knife = false },
	ScaleMultiplier = { bat = 1.0, knife = 1.0 },
	SkinModelCache = {},
	updateUIState = nil,
	OrderIdx = { bat = 1, knife = 1 },
	HitboxSteps = { 1.0, 1.85, 2.35, 2.9 },
	HitboxStepIdx = 2,
	CapturedCombatRemote = nil,
	CapturedCombatTemplate = nil,
	CapturedCombatArgCount = 0,
	CapturedUnarmedRemote = nil,
	CapturedUnarmedTemplate = nil,
	CapturedUnarmedArgCount = 0,
	ReviveFlagUntil = 0,
	ReviveTarget = nil,
}

local Cache = {
	CustomInstances = setmetatable({}, { __mode = "k" }),
	OriginalPartTrans = setmetatable({}, { __mode = "k" }),
	RemoteBurstCooldown = setmetatable({}, { __mode = "k" }),
	RecentAttackedTargets = setmetatable({}, { __mode = "k" }),
	VerifiedKillTargets = setmetatable({}, { __mode = "k" }),
	PendingDeathRecords = setmetatable({}, { __mode = "k" }),
	HitVfxCooldown = setmetatable({}, { __mode = "k" }),
	KillVfxCooldown = setmetatable({}, { __mode = "k" }),
	HookedBorderClosures = setmetatable({}, { __mode = "k" }),
	LockedBorderObjects = setmetatable({}, { __mode = "k" }),
	WatchedPostEffects = setmetatable({}, { __mode = "k" }),
	CallerSecurityCache = setmetatable({}, { __mode = "k" }),
	WrappedCallbacks = setmetatable({}, { __mode = "k" }),
	ProcessedFeedItems = setmetatable({}, { __mode = "k" }),
	HookedFeedLabels = setmetatable({}, { __mode = "k" }),
	HookedHumanoids = setmetatable({}, { __mode = "k" }),
	LastHumHealth = setmetatable({}, { __mode = "k" }),
	HookedF5Conns = setmetatable({}, { __mode = "k" }),
	HookedTools = setmetatable({}, { __mode = "k" }),
	FriendCache = setmetatable({}, { __mode = "k" }),
	NativeFiredStamp = { attack = 0, impact = 0, skinHitFx = 0, audio = 0, finisher = 0 },
}

local Mods = {
	Shared = Svc.ReplicatedStorage:FindFirstChild("Shared") or Svc.ReplicatedStorage:WaitForChild("Shared", 2),
	RainbowUI = Svc.ReplicatedStorage:FindFirstChild("RainbowUI") or Svc.ReplicatedStorage:WaitForChild("RainbowUI", 2),
	SaimaiUI = Svc.ReplicatedStorage:FindFirstChild("SaimaiUI") or Svc.ReplicatedStorage:WaitForChild("SaimaiUI", 2),
	WeaponSkins = nil, SkinData = nil, SkinHitFx = nil, FivemSkinFx = nil, KillFeedSkins = nil,
	SaimaiWeaponMeshData = nil, FinisherPlayer = nil, ExtraFinisherModules = {}, BlockedBorderTextures = {},
	EmoteCatalog = nil, SaimaiEmoteMenuMod = nil, SaimaiMotorPlayer = nil, SaimaiAnimPack = nil,
	SaimaiPackKnife = nil, SaimaiPackBat = nil,
	HakuroRoot = Svc.ReplicatedStorage:FindFirstChild("HAKURO_VFX"),
	HakuroConfig = nil, HakuroSoundConfig = nil, HakuroModules = {}, UniqueHakuroModules = {},
}

local Helper = {}
local BorderSys = {}
local SkinReg = {
	WeaponOrders = {
		bat = { "default", "firered", "purple", "y2k", "chicken", "stlsaimai", "shadowchain", "hakuro" },
		knife = { "default", "firered", "purple", "y2k", "hakuro" },
	},
	WeaponModelNameToType = { SaimaiBat = "bat", SaimaiKnife = "knife" },
	AllOwnedStrByWeapon = {},
	KnownSkinKeywordsMap = {
		firered = true, purple = true, y2k = true, chicken = true,
		stlsaimai = true, shadowchain = true, cursedchain = true, hakuro = true,
	},
	KnownSkinKeywords = {},
}
local TakedownSys = { EmoteList = {}, EmoteIndex = 1, Remotes = {}, ActiveTrack = nil, StopToken = 0 }
local VfxSys = { ServerVfxTemplates = {}, ServerSoundTemplates = {} }
local CombatSys = {}
local NetSys = {}
local Skin3D = { TemplatesByName = {} }
local Feature = {}
local ServerInjector = {}

function Helper.isF5BypassActive() return os.clock() < State.F5BypassExpireTime end
function Helper.triggerF5BypassWindow(d) State.F5BypassExpireTime = math.max(State.F5BypassExpireTime, os.clock() + (d or 0.45)) end
function Helper.notify(title, text)
	pcall(function()
		Svc.StarterGui:SetCore("SendNotification", { Title = title, Text = text, Duration = 2.5 })
	end)
end

--=====================================================================
-- 0.5 ระบบสแกน Remote ทั้งเซิร์ฟเวอร์ (ServerInjector Discovery)
--=====================================================================
function ServerInjector.classifyAndRegisterRemote(obj)
	if not obj or not (obj:IsA("RemoteEvent") or obj:IsA("RemoteFunction")) then return end
	local low = obj.Name:lower()
	local fullLow = obj:GetFullName():lower()

	-- กรอง Remote ระบบป้องกันออก
	if low:find("guard") or low:find("ban") or low:find("kick") or low:find("report")
		or low:find("anti") or low:find("flag") or low:find("detect") or low:find("integrity") then
		return
	end

	-- 1. หมวด Combat (ไม้พลู / มีด / ดาเมจ)
	if low:find("hit") or low:find("damage") or low:find("dmg") or low:find("attack")
		or low:find("swing") or low:find("slash") or low:find("stab") or low:find("strike")
		or low:find("melee") or low:find("bat") or low:find("knife") or low:find("shark")
		or low:find("combat") or low:find("hurt") or low:find("crit") or low:find("weapon") then
		table.insert(ServerRemotes.Combat, obj)
	end

	-- 2. หมวด Unarmed (หมัด / เตะ)
	if low:find("fist") or low:find("punch") or low:find("kick") or low:find("unarmed")
		or low:find("hand") or low:find("brawl") or low:find("fight") or fullLow:find("fist") then
		table.insert(ServerRemotes.Unarmed, obj)
	end

	-- 3. หมวด Stamina / Stun / Status
	if low:find("stam") or low:find("energy") or low:find("sprint") or low:find("run")
		or low:find("stun") or low:find("ragdoll") or low:find("status") or low:find("recover") then
		table.insert(ServerRemotes.Stamina, obj)
	end

	-- 4. หมวด Dodge / Dash / Roll
	if low:find("dodge") or low:find("dash") or low:find("roll") or low:find("evade")
		or low:find("step") or low:find("slide") then
		table.insert(ServerRemotes.Dodge, obj)
	end

	-- 5. หมวด Skin / Equip
	if low:find("skin") or low:find("equip") or low:find("cosmetic") or low:find("customize")
		or low:find("wardrobe") or low:find("loadout") then
		table.insert(ServerRemotes.Skin, obj)
	end

	-- 6. หมวด Emote / Takedown / Finisher
	if low:find("emote") or low:find("takedown") or low:find("finisher") or low:find("taunt")
		or low:find("exec") or low:find("anim") then
		table.insert(ServerRemotes.Emote, obj)
	end
end

task.spawn(function()
	for _, root in ipairs({ Svc.ReplicatedStorage, workspace, Svc.StarterPack }) do
		local ok, list = pcall(root.GetDescendants, root)
		if ok and type(list) == "table" then
			for i, obj in ipairs(list) do
				if i % 500 == 0 then task.wait() end
				ServerInjector.classifyAndRegisterRemote(obj)
			end
		end
	end
end)

Svc.ReplicatedStorage.DescendantAdded:Connect(function(obj)
	ServerInjector.classifyAndRegisterRemote(obj)
end)

-- ฟังก์ชันยิงแพ็กเก็ตทะลุเซิร์ฟเวอร์แบบปลอดภัย
function ServerInjector.fireSafe(rem, ...)
	if not rem or not rem.Parent then return false end
	if rem:IsA("RemoteEvent") then
		return pcall(rem.FireServer, rem, ...)
	elseif rem:IsA("RemoteFunction") then
		task.spawn(pcall, rem.InvokeServer, rem, ...)
		return true
	end
	return false
end

--=====================================================================
-- 1. โหลดโมดูล + ปิดกรอบจอ
--=====================================================================
function Helper.collectBorderTexturesFromTable(tbl, visited)
	if type(tbl) ~= "table" then return end
	visited = visited or {}
	if visited[tbl] then return end
	visited[tbl] = true
	for k, v in pairs(tbl) do
		local kLow = tostring(k):lower()
		if type(v) == "string" then
			if kLow:find("border") or kLow:find("vignette") or kLow:find("flash") or kLow:find("overlay") then
				Mods.BlockedBorderTextures[v] = true
				local numId = v:match("(%d+)")
				if numId then Mods.BlockedBorderTextures["rbxassetid://" .. numId] = true end
			end
		elseif type(v) == "table" then
			Helper.collectBorderTexturesFromTable(v, visited)
		end
	end
end

function Helper.neuterClosure(fn)
	if type(fn) ~= "function" or not Ext.hookfunction or Cache.HookedBorderClosures[fn] then return end
	Cache.HookedBorderClosures[fn] = true
	pcall(function() Ext.hookfunction(fn, Ext.newcclosure(function() end)) end)
end

function Helper.disableBorderModule(mod)
	if type(mod) ~= "table" then return end
	for _, resetName in ipairs({ "hide", "stop", "clear", "reset", "destroy" }) do
		if type(mod[resetName]) == "function" then pcall(mod[resetName]) end
	end
	for k, fn in pairs(mod) do
		if type(fn) == "function" then
			local low = tostring(k):lower()
			if low ~= "hide" and low ~= "stop" and low ~= "clear" and low ~= "reset" and low ~= "destroy" then
				Helper.neuterClosure(fn)
				mod[k] = function() end
			end
		end
	end
end

function Helper.unlockModuleUpvalues(tbl, visited)
	if type(tbl) ~= "table" or not Ext.getupvalues or not Ext.setupvalue then return end
	visited = visited or {}
	if visited[tbl] then return end
	visited[tbl] = true
	for _, v in pairs(tbl) do
		if type(v) == "function" then
			local ok, uvs = pcall(Ext.getupvalues, v)
			if ok and type(uvs) == "table" then
				for idx, uv in pairs(uvs) do
					if type(uv) == "table" then
						if uv.Attack ~= nil or uv.Hit ~= nil or uv.Kill ~= nil or uv.Passive ~= nil or uv.KillBorder ~= nil or uv.Vignette ~= nil then
							pcall(function()
								if uv.Passive ~= nil then uv.Passive = true end
								if uv.Attack ~= nil then uv.Attack = true end
								if uv.Hit ~= nil then uv.Hit = true end
								if uv.Kill ~= nil then uv.Kill = true end
								if uv.Audio ~= nil then uv.Audio = true end
								if uv.Combo ~= nil then uv.Combo = true end
								if uv.KillBorder ~= nil then uv.KillBorder = false end
								if uv.Border ~= nil then uv.Border = false end
								if uv.Vignette ~= nil then uv.Vignette = false end
								if uv.ScreenBorder ~= nil then uv.ScreenBorder = false end
								if uv.Flash ~= nil then uv.Flash = false end
							end)
						end
					elseif type(uv) == "function" and Ext.debuginfo then
						local src = tostring(Ext.debuginfo(uv, "s") or ""):lower()
						local fname = tostring(Ext.debuginfo(uv, "n") or ""):lower()
						if src:find("border") or src:find("vignette") or fname:find("border") or fname:find("vignette") then
							Helper.neuterClosure(uv)
							pcall(Ext.setupvalue, v, idx, function() end)
						end
					elseif typeof(uv) == "Instance" then
						local low = uv.Name:lower()
						if low:find("border") or low:find("vignette") then
							if uv:IsA("LayerCollector") then uv.Enabled = false end
							if uv:IsA("GuiObject") then uv.Visible = false end
						end
					end
				end
			end
		elseif type(v) == "table" then
			Helper.unlockModuleUpvalues(v, visited)
		end
	end
end

pcall(function()
	local wsMod = (Mods.RainbowUI and Mods.RainbowUI:FindFirstChild("WeaponSkins"))
		or (Mods.Shared and Mods.Shared:FindFirstChild("WeaponSkins"))
	if wsMod and wsMod:IsA("ModuleScript") then Mods.WeaponSkins = require(wsMod) end

	local sdMod = Mods.SaimaiUI and Mods.SaimaiUI:FindFirstChild("Pages") and Mods.SaimaiUI.Pages:FindFirstChild("Skin")
		and Mods.SaimaiUI.Pages.Skin:FindFirstChild("SkinData")
	if sdMod and sdMod:IsA("ModuleScript") then Mods.SkinData = require(sdMod) end

	local fxMod = (Mods.RainbowUI and Mods.RainbowUI:FindFirstChild("SkinHitFx"))
		or (Mods.Shared and Mods.Shared:FindFirstChild("RainbowUI") and Mods.Shared.RainbowUI:FindFirstChild("SkinHitFx"))
	if fxMod and fxMod:IsA("ModuleScript") then
		Mods.SkinHitFx = require(fxMod)
		Helper.collectBorderTexturesFromTable(Mods.SkinHitFx)
	end

	local fivemMod = Mods.RainbowUI and Mods.RainbowUI:FindFirstChild("FivemSkinFx")
	if fivemMod and fivemMod:IsA("ModuleScript") then
		Mods.FivemSkinFx = require(fivemMod)
		Helper.collectBorderTexturesFromTable(Mods.FivemSkinFx)
	end

	local kfSkinsMod = (Mods.RainbowUI and Mods.RainbowUI:FindFirstChild("KillFeedSkins"))
		or (Mods.Shared and Mods.Shared:FindFirstChild("KillFeedSkins"))
	if kfSkinsMod and kfSkinsMod:IsA("ModuleScript") then Mods.KillFeedSkins = require(kfSkinsMod) end

	local meshDataMod = Svc.ReplicatedStorage:FindFirstChild("SaimaiWeaponMeshData", true)
	if meshDataMod and meshDataMod:IsA("ModuleScript") then Mods.SaimaiWeaponMeshData = require(meshDataMod) end

	local ccfFolder = Svc.ReplicatedStorage:FindFirstChild("CursedChainFinisher")
	if ccfFolder then
		local fpMod = ccfFolder:FindFirstChild("FinisherPlayer")
		if fpMod and fpMod:IsA("ModuleScript") then
			Mods.FinisherPlayer = require(fpMod)
			Helper.collectBorderTexturesFromTable(Mods.FinisherPlayer)
		end
		for _, desc in ipairs(ccfFolder:GetDescendants()) do
			if desc:IsA("ModuleScript") and desc ~= fpMod then
				local ok, m = pcall(require, desc)
				if ok and type(m) == "table" then
					table.insert(Mods.ExtraFinisherModules, m)
					Helper.collectBorderTexturesFromTable(m)
				end
			end
		end
	end

	local ecMod = Svc.ReplicatedStorage:FindFirstChild("EmoteCatalog", true)
		or (PlayerScripts and PlayerScripts:FindFirstChild("EmoteCatalog", true))
	if ecMod and ecMod:IsA("ModuleScript") then
		local ok, m = pcall(require, ecMod)
		if ok and type(m) == "table" then Mods.EmoteCatalog = m end
	end

	local emMenuMod = (PlayerScripts and PlayerScripts:FindFirstChild("SaimaiEmoteMenu", true))
		or Svc.ReplicatedStorage:FindFirstChild("SaimaiEmoteMenu", true)
	if emMenuMod and emMenuMod:IsA("ModuleScript") then
		local ok, m = pcall(require, emMenuMod)
		if ok and type(m) == "table" then Mods.SaimaiEmoteMenuMod = m end
	end

	local mpMod = Svc.ReplicatedStorage:FindFirstChild("SaimaiMotorPlayer", true)
		or (PlayerScripts and PlayerScripts:FindFirstChild("SaimaiMotorPlayer", true))
	if mpMod and mpMod:IsA("ModuleScript") then
		local ok, m = pcall(require, mpMod)
		if ok and type(m) == "table" then Mods.SaimaiMotorPlayer = m end
	end

	local apMod = Svc.ReplicatedStorage:FindFirstChild("SaimaiAnimPack", true)
	if apMod and apMod:IsA("ModuleScript") then
		local ok, m = pcall(require, apMod)
		if ok and type(m) == "table" then Mods.SaimaiAnimPack = m end
	end

	local kpMod = Svc.ReplicatedStorage:FindFirstChild("SaimaiPack_Knife", true)
	if kpMod and kpMod:IsA("ModuleScript") then
		local ok, m = pcall(require, kpMod)
		if ok and type(m) == "table" then Mods.SaimaiPackKnife = m end
	end

	local bpMod = Svc.ReplicatedStorage:FindFirstChild("SaimaiPack_Bat", true)
	if bpMod and bpMod:IsA("ModuleScript") then
		local ok, m = pcall(require, bpMod)
		if ok and type(m) == "table" then Mods.SaimaiPackBat = m end
	end

	if Mods.HakuroRoot then
		local cfgMod = Mods.HakuroRoot:FindFirstChild("Config") and Mods.HakuroRoot.Config:FindFirstChild("VFXConfig")
		if cfgMod and cfgMod:IsA("ModuleScript") then
			Mods.HakuroConfig = require(cfgMod)
			Helper.collectBorderTexturesFromTable(Mods.HakuroConfig)
			if type(Mods.HakuroConfig) == "table" and type(Mods.HakuroConfig.Enabled) == "table" then
				Mods.HakuroConfig.Enabled.Passive = true
				Mods.HakuroConfig.Enabled.Attack = true
				Mods.HakuroConfig.Enabled.Hit = true
				Mods.HakuroConfig.Enabled.Kill = true
				Mods.HakuroConfig.Enabled.Audio = true
				if Mods.HakuroConfig.Enabled.Combo ~= nil then Mods.HakuroConfig.Enabled.Combo = true end
				Mods.HakuroConfig.Enabled.KillBorder = false
				for k in pairs(Mods.HakuroConfig.Enabled) do
					local low = tostring(k):lower()
					if low:find("border") or low:find("vignette") or low:find("flash") then
						Mods.HakuroConfig.Enabled[k] = false
					end
				end
			end
		end

		local sndCfgMod = Mods.HakuroRoot:FindFirstChild("Config") and Mods.HakuroRoot.Config:FindFirstChild("SoundConfig")
		if sndCfgMod and sndCfgMod:IsA("ModuleScript") then Mods.HakuroSoundConfig = require(sndCfgMod) end

		local modulePaths = {
			AudioCore = { "Audio", "AudioCore" }, WeaponAudio = { "Audio", "WeaponAudio" },
			CombatAudio = { "Audio", "CombatAudio" }, KillAudio = { "Audio", "KillAudio" },
			Passive = { "Effects", "PassiveWeaponEffects" }, Attack = { "Effects", "AttackEffects" },
			Combo = { "Effects", "ComboEffects" }, Impact = { "Effects", "ImpactEffects" },
			KillFeed = { "UI", "KillFeed" }, KillBorder = { "UI", "KillBorder" },
		}

		local seenModTable = {}
		for key, path in pairs(modulePaths) do
			local cur = Mods.HakuroRoot
			for _, seg in ipairs(path) do cur = cur and cur:FindFirstChild(seg) end
			if cur and cur:IsA("ModuleScript") then
				local ok, mod = pcall(require, cur)
				if ok and type(mod) == "table" then
					Mods.HakuroModules[key] = mod
					if key == "KillBorder" then
						Helper.disableBorderModule(mod)
					else
						Helper.unlockModuleUpvalues(mod)
						if not seenModTable[mod] then
							seenModTable[mod] = true
							table.insert(Mods.UniqueHakuroModules, mod)
						end
						if type(mod.preload) == "function" then pcall(mod.preload) end
						if type(mod.start) == "function" then pcall(mod.start) end
					end
				end
			end
		end
	end
end)

Helper.unlockModuleUpvalues(Mods.SkinHitFx)
Helper.unlockModuleUpvalues(Mods.FivemSkinFx)
Helper.unlockModuleUpvalues(Mods.FinisherPlayer)
for _, m in ipairs(Mods.ExtraFinisherModules) do Helper.unlockModuleUpvalues(m) end

--=====================================================================
-- 2. บล็อกขอบจอ + ล้าง Blur
--=====================================================================
function BorderSys.isProtectedGameGui(inst)
	if Cache.CustomInstances[inst] then return true end
	local pgui = LocalPlayer:FindFirstChildOfClass("PlayerGui")
	local saimaiGui = pgui and pgui:FindFirstChild("SaimaiUI")
	if saimaiGui and (inst == saimaiGui or inst:IsDescendantOf(saimaiGui)) then return true end
	local low = inst.Name:lower()
	if low:find("hud") or low:find("hotbar") or low:find("inventory") or low:find("skin")
		or low:find("menu") or low:find("feed") or low:find("chat") or low:find("notify")
		or low:find("health") or low:find("status") or low:find("topbar") or low:find("emote") then
		return true
	end
	return false
end

function BorderSys.isScreenBorderGuiObject(inst)
	if typeof(inst) ~= "Instance" or not inst:IsA("GuiObject") then return false end
	if BorderSys.isProtectedGameGui(inst) then return false end
	local low = inst.Name:lower()
	local parentLow = inst.Parent and inst.Parent.Name:lower() or ""
	if low:find("killborder") or low:find("hakuroborder") or low:find("screenborder")
		or low:find("killvignette") or low:find("hitvignette") or low:find("bloodvignette")
		or low:find("vignette") or low:find("killflash") or low:find("screenflash")
		or parentLow:find("killborder") or parentLow:find("hakuroborder") or parentLow:find("vignette") then
		return true
	end
	if (inst:IsA("ImageLabel") or inst:IsA("ImageButton")) and inst.Image ~= "" then
		if Mods.BlockedBorderTextures[inst.Image] then return true end
	end
	return false
end

function BorderSys.lockOutBorderGui(inst)
	if not inst or not inst.Parent then return end
	if inst:IsA("GuiObject") then
		inst.Visible = false
		if inst:IsA("ImageLabel") or inst:IsA("ImageButton") then inst.ImageTransparency = 1 end
		if not Cache.LockedBorderObjects[inst] then
			Cache.LockedBorderObjects[inst] = true
			inst:GetPropertyChangedSignal("Visible"):Connect(function()
				if inst.Visible then inst.Visible = false end
			end)
		end
	end
end

function BorderSys.isKillPostEffect(eff)
	if not eff or not eff.Parent then return false end
	local low = eff.Name:lower()
	if low:find("kill") or low:find("hit") or low:find("finisher") or low:find("hakuro") or low:find("blood") or low:find("damage") or low:find("fx") then
		return true
	end
	return (os.clock() - State.LastKillVfxTime) <= 2.2
end

function BorderSys.watchPostEffect(eff)
	if not eff or Cache.WatchedPostEffects[eff] then return end
	if not (eff:IsA("BlurEffect") or eff:IsA("ColorCorrectionEffect")) then return end
	Cache.WatchedPostEffects[eff] = true
	local function suppressIfKill()
		if BorderSys.isKillPostEffect(eff) then
			eff.Enabled = false
			if eff:IsA("BlurEffect") then eff.Size = 0 end
		end
	end
	suppressIfKill()
	eff:GetPropertyChangedSignal("Enabled"):Connect(function() if eff.Enabled then suppressIfKill() end end)
	if eff:IsA("BlurEffect") then
		eff:GetPropertyChangedSignal("Size"):Connect(function() if eff.Size > 0 then suppressIfKill() end end)
	end
end

function BorderSys.clearKillScreenEffects()
	pcall(function()
		local pgui = LocalPlayer:FindFirstChildOfClass("PlayerGui")
		if pgui then
			for _, desc in ipairs(pgui:GetDescendants()) do
				if BorderSys.isScreenBorderGuiObject(desc) then BorderSys.lockOutBorderGui(desc) end
			end
		end
		local containers = { Svc.Lighting }
		if workspace.CurrentCamera then table.insert(containers, workspace.CurrentCamera) end
		for _, root in ipairs(containers) do
			for _, child in ipairs(root:GetChildren()) do
				if child:IsA("BlurEffect") or child:IsA("ColorCorrectionEffect") then
					BorderSys.watchPostEffect(child)
					if BorderSys.isKillPostEffect(child) then
						child.Enabled = false
						if child:IsA("BlurEffect") then child.Size = 0 end
					end
				end
			end
		end
	end)
end

--=====================================================================
-- 3. Skin registry + helper ตัวตนผู้เล่น
--=====================================================================
if Mods.WeaponSkins and type(Mods.WeaponSkins.Weapons) == "table" then
	for wType, wData in pairs(Mods.WeaponSkins.Weapons) do
		State.EquippedSkins[wType] = State.EquippedSkins[wType] or "default"
		State.FlipState[wType] = State.FlipState[wType] or false
		State.ScaleMultiplier[wType] = State.ScaleMultiplier[wType] or 1.0
		if type(wData.ModelName) == "string" and wData.ModelName ~= "" then SkinReg.WeaponModelNameToType[wData.ModelName] = wType end
		if type(wData.ToolName) == "string" and wData.ToolName ~= "" then SkinReg.WeaponModelNameToType[wData.ToolName] = wType end
		local list, seen = {}, {}
		if type(wData.Order) == "table" then
			for _, sid in ipairs(wData.Order) do
				if not seen[sid] then seen[sid] = true; table.insert(list, sid) end
			end
		end
		if type(wData.Skins) == "table" then
			for sid, spec in pairs(wData.Skins) do
				if not seen[sid] then seen[sid] = true; table.insert(list, sid) end
				if sid ~= "default" then SkinReg.KnownSkinKeywordsMap[tostring(sid):lower()] = true end
				if type(spec) == "table" then
					for _, field in ipairs({ "HitFx", "Vfx", "Fx", "TemplateName" }) do
						if type(spec[field]) == "string" and spec[field] ~= "" and spec[field] ~= "default" then
							SkinReg.KnownSkinKeywordsMap[spec[field]:lower()] = true
						end
					end
				end
			end
		end
		if #list > 0 then
			SkinReg.WeaponOrders[wType] = list
			SkinReg.AllOwnedStrByWeapon[wType] = table.concat(list, ",")
		end
	end
end

for wType, list in pairs(SkinReg.WeaponOrders) do
	if not SkinReg.AllOwnedStrByWeapon[wType] then SkinReg.AllOwnedStrByWeapon[wType] = table.concat(list, ",") end
end
for kw in pairs(SkinReg.KnownSkinKeywordsMap) do table.insert(SkinReg.KnownSkinKeywords, kw) end

function Helper.detectWeaponType(obj)
	if not obj or not (obj:IsA("Model") or obj:IsA("Tool")) then return nil end
	local mapped = SkinReg.WeaponModelNameToType[obj.Name]
	if mapped then return mapped end
	local low = obj.Name:lower()
	if low:find("knife", 1, true) or low:find("shark", 1, true) then return "knife"
	elseif low:find("bat", 1, true) then return "bat" end
	return nil
end
function Helper.isTrackedWeaponModel(obj) return Helper.detectWeaponType(obj) ~= nil end
function Helper.hasAnyCustomSkin()
	for _, sid in pairs(State.EquippedSkins) do if sid and sid ~= "default" then return true end end
	return false
end

do
	local SecurityKeywords = { "clientguard", "guard", "anticheat", "detect", "security", "tamper" }
	function Helper.isGameSecurityCaller(caller)
		if typeof(caller) ~= "Instance" then return false end
		local cached = Cache.CallerSecurityCache[caller]
		if cached ~= nil then return cached end
		local low = caller.Name:lower()
		for _, kw in ipairs(SecurityKeywords) do
			if low:find(kw, 1, true) then Cache.CallerSecurityCache[caller] = true; return true end
		end
		Cache.CallerSecurityCache[caller] = false
		return false
	end
end

function Helper.stripRichText(str)
	if type(str) ~= "string" then return "" end
	return (str:gsub("<[^>]+>", ""))
end
function Helper.escapeLuaPattern(str) return (str:gsub("([%(%)%.%%%+%-%*%?%[%]%^%$])", "%%%1")) end

function Helper.findExactTokenPos(cleanText, token)
	if type(cleanText) ~= "string" or type(token) ~= "string" or token == "" then return nil end
	local escaped = Helper.escapeLuaPattern(token)
	local searchFrom = 1
	while true do
		local s, e = cleanText:find(escaped, searchFrom)
		if not s then break end
		local prevCh = s > 1 and cleanText:sub(s - 1, s - 1) or ""
		local nextCh = e < #cleanText and cleanText:sub(e + 1, e + 1) or ""
		local validPrev = (prevCh == "") or (prevCh:match("[%s%[%]:%-%>%<%(%)•|/,]") ~= nil)
		local validNext = (nextCh == "") or (nextCh:match("[%s%[%]:%-%>%<%(%)•|/,]") ~= nil)
		if validPrev and validNext then return s, e end
		searchFrom = e + 1
	end
	return nil
end

function Helper.findPlayerMatchInText(cleanText, plr)
	if not plr or cleanText == "" then return nil end
	local s1 = Helper.findExactTokenPos(cleanText, plr.Name)
	local s2 = (plr.DisplayName ~= "" and plr.DisplayName ~= plr.Name) and Helper.findExactTokenPos(cleanText, plr.DisplayName) or nil
	if s1 and s2 then return math.min(s1, s2) end
	return s1 or s2
end

function Helper.isLocalPlayerIdentity(val)
	if val == nil then return false end
	local char = LocalPlayer.Character
	if val == LocalPlayer or (char and val == char) then return true end
	if val == LocalPlayer.Name or val == LocalPlayer.DisplayName or val == LocalPlayer.UserId or tostring(val) == tostring(LocalPlayer.UserId) then return true end
	if typeof(val) == "Instance" and char and val:IsDescendantOf(char) then return true end
	if type(val) == "string" and val ~= "" then
		local clean = Helper.stripRichText(val)
		if clean == LocalPlayer.Name or clean == LocalPlayer.DisplayName then return true end
	end
	return false
end

function Helper.isOtherPlayerIdentity(val)
	if val == nil or Helper.isLocalPlayerIdentity(val) then return false end
	if typeof(val) == "Instance" then
		if val:IsA("Player") then return true end
		if val:IsA("Model") and Svc.Players:GetPlayerFromCharacter(val) ~= nil then return true end
		local m = val:FindFirstAncestorOfClass("Model")
		if m and Svc.Players:GetPlayerFromCharacter(m) ~= nil then return true end
	elseif type(val) == "number" and val > 0 then
		return Svc.Players:GetPlayerByUserId(val) ~= nil
	elseif type(val) == "string" and val ~= "" then
		local clean = Helper.stripRichText(val)
		if Svc.Players:FindFirstChild(clean) ~= nil then return true end
		for _, p in ipairs(Svc.Players:GetPlayers()) do
			if p ~= LocalPlayer and (p.Name == clean or p.DisplayName == clean) then return true end
		end
	end
	return false
end

function Helper.resolveCharacterFromValue(val)
	if val == nil then return nil end
	if typeof(val) == "Instance" then
		if val:IsA("Player") then return val.Character
		elseif val:IsA("Model") and val:FindFirstChildOfClass("Humanoid") then return val
		elseif val:IsA("BasePart") then
			local m = val:FindFirstAncestorOfClass("Model")
			if m and m:FindFirstChildOfClass("Humanoid") then return m end
		end
	elseif type(val) == "number" and val > 0 then
		local plr = Svc.Players:GetPlayerByUserId(val)
		return plr and plr.Character or nil
	elseif type(val) == "string" and val ~= "" then
		local clean = Helper.stripRichText(val)
		local plr = Svc.Players:FindFirstChild(clean)
		if plr then return plr.Character end
		for _, p in ipairs(Svc.Players:GetPlayers()) do
			if p.Name == clean or p.DisplayName == clean then return p.Character end
		end
	end
	return nil
end

function Helper.isFriend(plr)
	if not Cfg.IgnoreFriends or not plr or plr == LocalPlayer then return false end
	local cached = Cache.FriendCache[plr]
	if cached ~= nil then return cached end
	local ok, res = pcall(function() return LocalPlayer:IsFriendsWith(plr.UserId) end)
	local val = ok and res == true
	Cache.FriendCache[plr] = val
	return val
end

function Helper.recordAttackedTarget(targetChar)
	if not targetChar or targetChar == LocalPlayer.Character then return end
	local now = os.clock()
	Cache.RecentAttackedTargets[targetChar] = now
	local hum = targetChar:FindFirstChildOfClass("Humanoid")
	if hum then Cache.RecentAttackedTargets[hum] = now end
end
function Helper.markVerifiedKill(targetChar)
	if not targetChar or targetChar == LocalPlayer.Character then return end
	local now = os.clock()
	Cache.VerifiedKillTargets[targetChar] = now
	local hum = targetChar:FindFirstChildOfClass("Humanoid")
	if hum then Cache.VerifiedKillTargets[hum] = now end
end
function Helper.isCharacterOrPlayerInstance(inst)
	if typeof(inst) ~= "Instance" then return false end
	if inst:IsA("Player") then return true end
	if inst:IsA("Model") and inst:FindFirstChildOfClass("Humanoid") then return true end
	return false
end

function Helper.getWeaponSpec(wType, skinId)
	local sid = skinId or State.EquippedSkins[wType]
	if not sid or sid == "default" then return nil end
	local wSpec = Mods.WeaponSkins and Mods.WeaponSkins.Weapons and Mods.WeaponSkins.Weapons[wType]
	return wSpec and wSpec.Skins and wSpec.Skins[sid] or nil
end
function Helper.getSkinDisplayName(wType, skinId)
	if not skinId or skinId == "default" then return "Default (เดิม)" end
	local spec = Helper.getWeaponSpec(wType, skinId)
	return (spec and spec.Name) or skinId
end
function Helper.getEquippedHitFx(wType)
	local spec = Helper.getWeaponSpec(wType)
	if not spec then return State.EquippedSkins[wType] end
	return spec.HitFx or spec.Vfx or spec.Fx or State.EquippedSkins[wType]
end

function Helper.getHeldWeaponModel()
	local char = LocalPlayer.Character
	if not char then return nil, nil end
	for modelName, wType in pairs(SkinReg.WeaponModelNameToType) do
		local found = char:FindFirstChild(modelName)
		if found then return found, wType end
	end
	for _, child in ipairs(char:GetChildren()) do
		local wType = Helper.detectWeaponType(child)
		if wType then return child, wType end
	end
	return nil, nil
end
function Helper.getHeldWeaponType()
	local _, wType = Helper.getHeldWeaponModel()
	return wType
end
function Helper.getActiveWeaponType()
	local held = Helper.getHeldWeaponType()
	if held then return held end
	if State.EquippedSkins.knife ~= "default" and State.EquippedSkins.bat == "default" then return "knife" end
	for wType, sid in pairs(State.EquippedSkins) do
		if sid ~= "default" then return wType end
	end
	return "bat"
end
function Helper.isHakuroSkin(skinId, hitFx) return skinId == "hakuro" or hitFx == "hakuro" end
function Helper.isChainFinisherSkin(skinId, hitFx)
	if not skinId then return false end
	return skinId == "shadowchain" or hitFx == "cursedchain" or tostring(skinId):lower():find("chain") ~= nil
end
function Helper.getTargetRootPosition(targetChar)
	if not targetChar then return nil end
	local hrp = targetChar:FindFirstChild("HumanoidRootPart")
		or targetChar:FindFirstChild("Torso")
		or targetChar:FindFirstChild("UpperTorso")
		or targetChar:FindFirstChildWhichIsA("BasePart")
	return hrp and hrp.Position or nil
end

--=====================================================================
-- 3.5 Knife Takedown (ฉีดท่าเผด็จศึกทะลุเซิร์ฟเวอร์)
--=====================================================================
do
	local TakedownKeywords = {
		{ kw = "knifetakedown", score = 100 }, { kw = "knife_takedown", score = 100 },
		{ kw = "knife takedown", score = 100 }, { kw = "knifefinisher", score = 95 },
		{ kw = "knife_finisher", score = 95 }, { kw = "knife finisher", score = 95 },
		{ kw = "takedown", score = 85 }, { kw = "finisher", score = 80 },
		{ kw = "อีโมร้อย", score = 90 }, { kw = "ร้อย", score = 75 }, { kw = "100", score = 65 },
		{ kw = "stab", score = 60 }, { kw = "execute", score = 60 }, { kw = "assassin", score = 55 },
		{ kw = "knife", score = 50 },
	}
	function TakedownSys.scoreEmoteEntry(keyStr, nameStr)
		local combined = (tostring(keyStr or "") .. " " .. tostring(nameStr or "")):lower()
		local best = 0
		for _, item in ipairs(TakedownKeywords) do
			if combined:find(item.kw, 1, true) and item.score > best then best = item.score end
		end
		return best
	end
end

function TakedownSys.normalizeAnimId(raw)
	if raw == nil then return nil end
	local num = tostring(raw):match("(%d+)")
	if num and #num >= 5 then return "rbxassetid://" .. num end
	return nil
end

function TakedownSys.collectEmotesFromTable(tbl, visited, depth)
	if type(tbl) ~= "table" or (depth or 0) > 4 then return end
	visited = visited or {}
	if visited[tbl] then return end
	visited[tbl] = true
	for k, v in pairs(tbl) do
		if type(v) == "table" then
			local id = v.Id or v.id or v.Key or v.key or v.EmoteId or v.emoteId or (type(k) == "string" and k or nil)
			local title = v.Name or v.name or v.Title or v.title or v.DisplayName or tostring(id or k)
			local animId = TakedownSys.normalizeAnimId(v.AnimId or v.animId or v.AnimationId or v.animationId or v.Anim or v.anim)
			local motorData = v.MotorData or v.motorData or v.Keyframes or v.keyframes or v.Pose or v.pose
			if id ~= nil and (animId ~= nil or motorData ~= nil or v.Name ~= nil or v.Title ~= nil or v.Category ~= nil) then
				table.insert(TakedownSys.EmoteList, { key = tostring(id), name = tostring(title), animId = animId, motorData = motorData, raw = v, score = TakedownSys.scoreEmoteEntry(id, title) })
			else
				TakedownSys.collectEmotesFromTable(v, visited, (depth or 0) + 1)
			end
		elseif type(v) == "string" or type(v) == "number" then
			local animId = TakedownSys.normalizeAnimId(v)
			local kStr = tostring(k)
			local sc = TakedownSys.scoreEmoteEntry(kStr, "")
			if animId and sc > 0 then
				table.insert(TakedownSys.EmoteList, { key = kStr, name = kStr, animId = animId, motorData = nil, raw = v, score = sc })
			end
		end
	end
end

function TakedownSys.unlockEmoteModules()
	for _, mod in ipairs({ Mods.EmoteCatalog, Mods.SaimaiEmoteMenuMod }) do
		if type(mod) == "table" then
			for fnName, fn in pairs(mod) do
				if type(fn) == "function" then
					local low = tostring(fnName):lower()
					if low:find("own") or low:find("unlock") or low:find("canuse") or low:find("hasemote") or low:find("check") then
						local origFn = fn
						mod[fnName] = function(player, ...)
							if player == nil or player == LocalPlayer then return true end
							return origFn(player, ...)
						end
					end
				end
			end
		end
	end
end

task.spawn(function()
	TakedownSys.unlockEmoteModules()
	TakedownSys.collectEmotesFromTable(Mods.EmoteCatalog, {}, 0)
	TakedownSys.collectEmotesFromTable(Mods.SaimaiAnimPack, {}, 0)
	TakedownSys.collectEmotesFromTable(Mods.SaimaiPackKnife, {}, 0)

	local ok, list = pcall(Svc.ReplicatedStorage.GetDescendants, Svc.ReplicatedStorage)
	if ok and type(list) == "table" then
		for i, obj in ipairs(list) do
			if i % 500 == 0 then task.wait() end
			if obj:IsA("RemoteEvent") or obj:IsA("RemoteFunction") then
				local low = obj.Name:lower()
				if not (low:find("guard") or low:find("ban") or low:find("kick") or low:find("report") or low:find("anti")) then
					if low:find("emote") or low:find("takedown") or low:find("finisher") or low:find("taunt") then
						table.insert(TakedownSys.Remotes, obj)
					end
				end
			elseif obj:IsA("Animation") and obj.AnimationId ~= "" then
				local sc = TakedownSys.scoreEmoteEntry(obj.Name, obj.Parent and obj.Parent.Name or "")
				if sc > 0 then
					table.insert(TakedownSys.EmoteList, { key = obj.Name, name = obj.Name, animId = obj.AnimationId, motorData = nil, raw = obj, score = sc })
				end
			end
		end
	end

	local dedup, cleaned = {}, {}
	for _, item in ipairs(TakedownSys.EmoteList) do
		local idKey = (item.key .. "|" .. tostring(item.animId or "")):lower()
		if not dedup[idKey] then dedup[idKey] = true; table.insert(cleaned, item) end
	end
	table.sort(cleaned, function(a, b)
		if a.score ~= b.score then return a.score > b.score end
		return a.name < b.name
	end)
	local hasDefaultKt = false
	for _, item in ipairs(cleaned) do
		if item.key:lower():find("takedown") or item.name:lower():find("takedown") then hasDefaultKt = true; break end
	end
	if not hasDefaultKt then
		table.insert(cleaned, 1, { key = "KnifeTakedown", name = "Knife Takedown", score = 100 })
		table.insert(cleaned, 2, { key = "KnifeFinisher", name = "Knife Finisher", score = 95 })
	end
	TakedownSys.EmoteList = cleaned
	TakedownSys.EmoteIndex = 1
	if State.updateUIState then State.updateUIState() end
end)

function TakedownSys.getActiveEntry()
	if #TakedownSys.EmoteList == 0 then return { key = "KnifeTakedown", name = "Knife Takedown", score = 100 } end
	if KnifeTakedownConfig.SelectedEmoteKey ~= "auto" then
		local wanted = tostring(KnifeTakedownConfig.SelectedEmoteKey):lower()
		for idx, item in ipairs(TakedownSys.EmoteList) do
			if item.key:lower() == wanted or item.name:lower() == wanted then
				TakedownSys.EmoteIndex = idx
				return item
			end
		end
	end
	return TakedownSys.EmoteList[TakedownSys.EmoteIndex] or TakedownSys.EmoteList[1]
end

function TakedownSys.findNearestTarget(maxRange)
	local myChar = LocalPlayer.Character
	local myRoot = myChar and myChar:FindFirstChild("HumanoidRootPart")
	local myHum = myChar and myChar:FindFirstChildOfClass("Humanoid")
	if not myRoot or not myHum or myHum.Health <= 0 then return nil, nil end
	local bestPlayer, bestChar, bestDist = nil, nil, maxRange or KnifeTakedownConfig.TargetRange or 13.0
	for _, plr in ipairs(Svc.Players:GetPlayers()) do
		if plr ~= LocalPlayer and plr.Character and not Helper.isFriend(plr) then
			local tChar = plr.Character
			local tHum = tChar:FindFirstChildOfClass("Humanoid")
			local tRoot = tChar:FindFirstChild("HumanoidRootPart")
			if tHum and tHum.Health > 0 and tRoot then
				local delta = tRoot.Position - myRoot.Position
				local flatDist = Vector3.new(delta.X, 0, delta.Z).Magnitude
				if flatDist > 0.2 and flatDist < bestDist then
					bestDist = flatDist; bestPlayer = plr; bestChar = tChar
				end
			end
		end
	end
	return bestChar, bestPlayer
end

function TakedownSys.stop()
	TakedownSys.StopToken += 1
	if TakedownSys.ActiveTrack then
		pcall(function() TakedownSys.ActiveTrack:Stop(0.12); TakedownSys.ActiveTrack:Destroy() end)
		TakedownSys.ActiveTrack = nil
	end
	if type(Mods.SaimaiMotorPlayer) == "table" then
		pcall(function()
			if type(Mods.SaimaiMotorPlayer.stop) == "function" then Mods.SaimaiMotorPlayer.stop()
			elseif type(Mods.SaimaiMotorPlayer.Stop) == "function" then Mods.SaimaiMotorPlayer.Stop() end
		end)
	end
	State.InternalEmoteDepth += 1
	for _, rem in ipairs(TakedownSys.Remotes) do
		ServerInjector.fireSafe(rem, "Stop")
	end
	for _, rem in ipairs(ServerRemotes.Emote) do
		ServerInjector.fireSafe(rem, "Stop")
	end
	State.InternalEmoteDepth -= 1
end

function TakedownSys.trigger(explicitTargetChar)
	if not KnifeTakedownConfig.Enabled then return end
	if State.InternalEmoteDepth > 0 then return end
	local now = os.clock()
	if (now - State.LastTakedownTime) < (KnifeTakedownConfig.Cooldown or 0.45) then return end
	State.LastTakedownTime = now

	local myChar = LocalPlayer.Character
	local myRoot = myChar and myChar:FindFirstChild("HumanoidRootPart")
	local myHum = myChar and myChar:FindFirstChildOfClass("Humanoid")
	if not myRoot or not myHum or myHum.Health <= 0 then return end

	local targetChar = explicitTargetChar
	local targetPlayer = targetChar and Svc.Players:GetPlayerFromCharacter(targetChar) or nil
	if not targetChar then targetChar, targetPlayer = TakedownSys.findNearestTarget(KnifeTakedownConfig.TargetRange) end

	if KnifeTakedownConfig.AutoFaceTarget and targetChar and targetChar ~= myChar then
		local tRoot = targetChar:FindFirstChild("HumanoidRootPart")
		if tRoot then
			local lookPos = Vector3.new(tRoot.Position.X, myRoot.Position.Y, tRoot.Position.Z)
			myRoot.CFrame = CFrame.lookAt(myRoot.Position, lookPos)
		end
	end

	local entry = TakedownSys.getActiveEntry()
	local token = TakedownSys.StopToken + 1
	TakedownSys.StopToken = token
	State.InternalEmoteDepth += 1

	-- ฉีดแพ็กเก็ตท่าเผด็จศึกไปยัง Remote ของเซิร์ฟเวอร์โดยตรง
	local allEmoteRems = {}
	for _, r in ipairs(TakedownSys.Remotes) do table.insert(allEmoteRems, r) end
	for _, r in ipairs(ServerRemotes.Emote) do table.insert(allEmoteRems, r) end

	for _, rem in ipairs(allEmoteRems) do
		ServerInjector.fireSafe(rem, entry.key, targetPlayer or targetChar)
		ServerInjector.fireSafe(rem, "Play", entry.key, targetPlayer or targetChar)
		ServerInjector.fireSafe(rem, "Takedown", entry.key, targetPlayer or targetChar)
	end

	if entry.motorData and type(Mods.SaimaiMotorPlayer) == "table" then
		pcall(function()
			if type(Mods.SaimaiMotorPlayer.play) == "function" then Mods.SaimaiMotorPlayer.play(myChar, entry.motorData)
			elseif type(Mods.SaimaiMotorPlayer.Play) == "function" then Mods.SaimaiMotorPlayer.Play(myChar, entry.motorData) end
		end)
	end

	if entry.animId then
		pcall(function()
			if TakedownSys.ActiveTrack then
				TakedownSys.ActiveTrack:Stop(0.08); TakedownSys.ActiveTrack:Destroy(); TakedownSys.ActiveTrack = nil
			end
			local animator = myHum:FindFirstChildOfClass("Animator") or myHum
			local anim = Instance.new("Animation")
			anim.AnimationId = entry.animId
			Cache.CustomInstances[anim] = true
			local track = animator:LoadAnimation(anim)
			track.Priority = Enum.AnimationPriority.Action4
			track.Looped = false
			track:Play(0.08, 1, 1.15)
			TakedownSys.ActiveTrack = track
			anim:Destroy()
		end)
	end

	State.InternalEmoteDepth -= 1

	local stopDelay = KnifeTakedownConfig.AutoStopDelay or 1.6
	if stopDelay > 0 then
		task.delay(stopDelay, function()
			if TakedownSys.StopToken == token then TakedownSys.stop() end
		end)
	end
end

function TakedownSys.canTriggerWithLoadout()
	if not KnifeTakedownConfig.Enabled then return false end
	local held = Helper.getHeldWeaponType()
	if KnifeTakedownConfig.RequireKnife then return held == "knife" end
	if held ~= nil then return true end
	local char = LocalPlayer.Character
	return char ~= nil and char:FindFirstChildOfClass("Tool") ~= nil
end

--=====================================================================
-- 4. ตัวคัดกรองเจ้าของ VFX + หุ้มโมดูล
--=====================================================================
do
	local ExplicitAttackerFields = {
		"attacker", "Attacker", "attackerModel", "AttackerModel", "attackerPlayer", "AttackerPlayer",
		"attackerName", "AttackerName", "attackerDisplayName", "AttackerDisplayName", "attackerUserId", "AttackerUserId",
		"killer", "Killer", "killerModel", "KillerModel", "killerPlayer", "KillerPlayer",
		"killerUserId", "KillerUserId", "killerName", "KillerName", "killerDisplayName", "KillerDisplayName",
		"source", "Source", "owner", "Owner", "from", "From", "dealer", "Dealer", "by", "By", "weapon", "Weapon", "tool", "Tool",
	}
	local ExplicitVictimFields = {
		"victim", "Victim", "victimModel", "VictimModel", "victimPlayer", "VictimPlayer",
		"victimUserId", "VictimUserId", "victimName", "VictimName", "victimDisplayName", "VictimDisplayName",
		"target", "Target", "targetModel", "TargetModel", "targetPlayer", "TargetPlayer",
		"targetName", "TargetName", "targetUserId", "TargetUserId",
		"hitChar", "HitChar", "hitCharacter", "HitCharacter", "hitPlayer", "HitPlayer",
		"damaged", "Damaged", "defender", "Defender", "to", "To", "recipient", "Recipient",
	}
	local AmbiguousActorFields = { "player", "Player", "char", "Char", "character", "Character", "userId", "UserId" }
	VfxSys.ExplicitVictimFields = ExplicitVictimFields

	function VfxSys.analyzeCombatOwnership(args, n)
		local explicitLocalAttacker, explicitOtherAttacker = false, false
		local localIsVictim, otherIsVictim = false, false
		local ambiguousLocal, ambiguousOther = false, false
		local detectedPos, charRefs = nil, {}
		local char = LocalPlayer.Character

		for i = 1, n do
			local v = args[i]
			if typeof(v) == "Vector3" then detectedPos = v
			elseif typeof(v) == "Instance" then
				if char and Helper.isTrackedWeaponModel(v) and v:IsDescendantOf(char) then explicitLocalAttacker = true
				elseif Helper.isCharacterOrPlayerInstance(v) then
					table.insert(charRefs, { isLocal = Helper.isLocalPlayerIdentity(v), isOther = Helper.isOtherPlayerIdentity(v), inst = v })
				elseif v:IsA("BasePart") then
					if not detectedPos then detectedPos = v.Position end
					local m = v:FindFirstAncestorOfClass("Model")
					if m and m:FindFirstChildOfClass("Humanoid") then
						table.insert(charRefs, { isLocal = Helper.isLocalPlayerIdentity(m), isOther = Helper.isOtherPlayerIdentity(m), inst = m })
					end
				end
			elseif type(v) == "string" and v ~= "" then
				if Helper.isLocalPlayerIdentity(v) then table.insert(charRefs, { isLocal = true, isOther = false, inst = LocalPlayer })
				elseif Helper.isOtherPlayerIdentity(v) then table.insert(charRefs, { isLocal = false, isOther = true, inst = v }) end
			elseif type(v) == "table" then
				if v.isMine == true then explicitLocalAttacker = true end
				if v.isMine == false then explicitOtherAttacker = true end
				local p = v.pos or v.position or v.hitPos or v.HitPos or v.origin
				if typeof(p) == "Vector3" then detectedPos = p end
				for _, f in ipairs(ExplicitVictimFields) do
					local fv = v[f]
					if fv ~= nil then
						if Helper.isLocalPlayerIdentity(fv) then localIsVictim = true
						elseif Helper.isOtherPlayerIdentity(fv) or typeof(fv) == "Instance" then otherIsVictim = true end
					end
				end
				for _, f in ipairs(ExplicitAttackerFields) do
					local fv = v[f]
					if fv ~= nil then
						if Helper.isLocalPlayerIdentity(fv) then explicitLocalAttacker = true
						elseif Helper.isOtherPlayerIdentity(fv) then explicitOtherAttacker = true end
					end
				end
				for _, f in ipairs(AmbiguousActorFields) do
					local fv = v[f]
					if fv ~= nil then
						if Helper.isLocalPlayerIdentity(fv) then ambiguousLocal = true
						elseif Helper.isOtherPlayerIdentity(fv) then ambiguousOther = true end
					end
				end
			end
		end

		if localIsVictim or explicitOtherAttacker then return false end
		if explicitLocalAttacker then return true end
		if ambiguousOther and not ambiguousLocal then return false end
		if ambiguousLocal and not ambiguousOther then
			if otherIsVictim then return true end
			if detectedPos and char then
				local myRoot = char:FindFirstChild("HumanoidRootPart")
				if myRoot and (detectedPos - myRoot.Position).Magnitude < 3.4 then return false end
			end
			return (os.clock() - State.LastSwingTime) <= 1.2
		end
		if #charRefs >= 2 then return charRefs[1].isLocal and not charRefs[2].isLocal
		elseif #charRefs == 1 then
			local only = charRefs[1]
			if only.isOther then return false end
			if only.isLocal then
				if detectedPos and char then
					local myRoot = char:FindFirstChild("HumanoidRootPart")
					if myRoot and (detectedPos - myRoot.Position).Magnitude < 3.4 then return false end
				end
				return (os.clock() - State.LastSwingTime) <= 1.2
			end
		end
		return false
	end
end

function VfxSys.isKillPayload(args, n)
	for i = 1, n do
		local v = args[i]
		if v == true then return true
		elseif type(v) == "string" then
			local low = v:lower()
			if low:find("kill") or low:find("finisher") or low:find("dead") or low:find("death") or low:find("feed") then return true end
		elseif type(v) == "table" then
			if v.isKill == true or v.kill == true or v.killed == true or v.dead == true or v.isFinisher == true then return true end
		end
	end
	return false
end

function VfxSys.upgradeArgValue(val, sid, hitFx, forceHitMode)
	if val == "default" then return sid
	elseif forceHitMode and val == true then return false
	elseif forceHitMode and type(val) == "string" and val:lower() == "kill" then return "hit"
	elseif type(val) == "table" then
		for _, k in ipairs({ "skin", "Skin", "skinId", "SkinId", "weaponSkin", "WeaponSkin", "equippedSkin", "EquippedSkin", "SaimaiSkin" }) do
			if val[k] == nil or val[k] == "default" then val[k] = sid end
		end
		if hitFx then
			for _, k in ipairs({ "hitFx", "HitFx", "skinHitFx", "SkinHitFx", "fx", "Fx", "effect", "Effect" }) do
				if val[k] == nil or val[k] == "default" then val[k] = hitFx end
			end
		end
		if forceHitMode then
			if val.isKill ~= nil then val.isKill = false end
			if val.kill ~= nil then val.kill = false end
			if val.killed ~= nil then val.killed = false end
			if val.isFinisher ~= nil then val.isFinisher = false end
		end
		if val.killBorder ~= nil then val.killBorder = false end
		if val.KillBorder ~= nil then val.KillBorder = false end
		if val.showBorder ~= nil then val.showBorder = false end
		if val.vignette ~= nil then val.vignette = false end
		if val.Vignette ~= nil then val.Vignette = false end
		if val.blur ~= nil then val.blur = false end
		if val.Blur ~= nil then val.Blur = false end
	end
	return val
end

do
	local IgnoredMethodNames = {
		preload = true, start = true, stop = true, get = true, init = true, update = true,
		step = true, render = true, tick = true, cleanup = true, destroy = true, dispose = true,
	}
	VfxSys.IgnoredMethodNames = IgnoredMethodNames

	function VfxSys.wrapModuleFunctions(mod, stampKey, skinFilter, role)
		if type(mod) ~= "table" then return end
		for k, fn in pairs(mod) do
			if type(fn) == "function" then
				local kLow = tostring(k):lower()
				if kLow:find("border") or kLow:find("vignette") then
					Helper.neuterClosure(fn)
					mod[k] = function() end
				elseif not IgnoredMethodNames[kLow] then
					mod[k] = function(...)
						if not Helper.hasAnyCustomSkin() then return fn(...) end
						local n = select("#", ...)
						local args = { ... }
						local isInternal = (State.InternalVfxDepth > 0)
						local isOurs = isInternal or VfxSys.analyzeCombatOwnership(args, n)
						if not isOurs then return fn(...) end
						local isKill = VfxSys.isKillPayload(args, n)
						if not isInternal and role == "hit" and DeathHitVfxConfig.DisableHitVfxOnAlive and not isKill then return fn(...) end
						if not isInternal and role == "kill" and DeathHitVfxConfig.UseHitVfxOnDeath and not DeathHitVfxConfig.KeepKillFinisher then return fn(...) end
						local wType = Helper.getActiveWeaponType()
						local sid = State.EquippedSkins[wType]
						if not sid or sid == "default" then return fn(...) end
						local hitFx = Helper.getEquippedHitFx(wType)
						if skinFilter and not skinFilter(sid, hitFx) then return fn(...) end
						if stampKey then Cache.NativeFiredStamp[stampKey] = os.clock() end
						if n == 0 then return fn() end
						local forceHitMode = (not isInternal) and (role == "hit") and isKill and DeathHitVfxConfig.UseHitVfxOnDeath and (not DeathHitVfxConfig.KeepKillFinisher)
						for i = 1, n do args[i] = VfxSys.upgradeArgValue(args[i], sid, hitFx, forceHitMode) end
						local r1, r2 = fn(table.unpack(args, 1, n))
						BorderSys.clearKillScreenEffects()
						return r1, r2
					end
				end
			end
		end
	end
end

VfxSys.wrapModuleFunctions(Mods.SkinHitFx, "skinHitFx", nil, "hit")
VfxSys.wrapModuleFunctions(Mods.FivemSkinFx, "skinHitFx", nil, "hit")
VfxSys.wrapModuleFunctions(Mods.HakuroModules.Attack, "attack", Helper.isHakuroSkin, "swing")
VfxSys.wrapModuleFunctions(Mods.HakuroModules.Impact, "impact", Helper.isHakuroSkin, "hit")
VfxSys.wrapModuleFunctions(Mods.HakuroModules.Combo, "impact", Helper.isHakuroSkin, "hit")
VfxSys.wrapModuleFunctions(Mods.HakuroModules.WeaponAudio, "audio", Helper.isHakuroSkin, "swing")
VfxSys.wrapModuleFunctions(Mods.HakuroModules.CombatAudio, "audio", Helper.isHakuroSkin, "hit")
VfxSys.wrapModuleFunctions(Mods.HakuroModules.KillAudio, "audio", Helper.isHakuroSkin, "kill")
VfxSys.wrapModuleFunctions(Mods.FinisherPlayer, "finisher", Helper.isChainFinisherSkin, "kill")
for _, m in ipairs(Mods.ExtraFinisherModules) do VfxSys.wrapModuleFunctions(m, "finisher", Helper.isChainFinisherSkin, "kill") end

--=====================================================================
-- 5. สแกนเทมเพลต VFX/Sound
--=====================================================================
function VfxSys.hasVisualVfx(inst)
	if inst:IsA("ParticleEmitter") or inst:IsA("Beam") or inst:IsA("Trail") or inst:IsA("Light") then return true end
	for _, d in ipairs(inst:GetDescendants()) do
		if d:IsA("ParticleEmitter") or d:IsA("Beam") or d:IsA("Trail") or d:IsA("Light") then return true end
	end
	return false
end

task.spawn(function()
	local count = 0
	for _, root in ipairs({ Svc.ReplicatedStorage, Svc.SoundService, Svc.StarterPack, Svc.Lighting, Svc.ReplicatedFirst }) do
		local ok, list = pcall(root.GetDescendants, root)
		if ok and type(list) == "table" then
			for _, obj in ipairs(list) do
				count += 1
				if count % 450 == 0 then task.wait() end
				local nameLow = obj.Name:lower()
				local parentLow = obj.Parent and obj.Parent.Name:lower() or ""
				for _, sid in ipairs(SkinReg.KnownSkinKeywords) do
					if nameLow:find(sid, 1, true) or parentLow:find(sid, 1, true) then
						if obj:IsA("Sound") and obj.SoundId ~= "" then
							VfxSys.ServerSoundTemplates[sid] = VfxSys.ServerSoundTemplates[sid] or {}
							table.insert(VfxSys.ServerSoundTemplates[sid], obj)
						elseif (obj:IsA("Folder") or obj:IsA("Model") or obj:IsA("BasePart") or obj:IsA("Attachment")) and VfxSys.hasVisualVfx(obj) then
							VfxSys.ServerVfxTemplates[sid] = VfxSys.ServerVfxTemplates[sid] or {}
							table.insert(VfxSys.ServerVfxTemplates[sid], obj)
						end
					end
				end
			end
		end
	end
end)

function VfxSys.invokeModuleByRole(mod, roleKeywords, ...)
	if type(mod) ~= "table" then return false end
	local called = false
	local args = { ... }
	local argc = select("#", ...)
	State.InternalVfxDepth += 1
	for k, fn in pairs(mod) do
		if type(fn) == "function" then
			local low = tostring(k):lower()
			if not low:find("border") and not low:find("vignette") and not VfxSys.IgnoredMethodNames[low] then
				for _, kw in ipairs(roleKeywords) do
					if low:find(kw) then
						if pcall(fn, table.unpack(args, 1, argc)) then called = true end
						break
					end
				end
			end
		end
	end
	State.InternalVfxDepth -= 1
	return called
end

do
	local SkinColorPalettes = {
		firered = { Color3.fromRGB(255, 65, 25), Color3.fromRGB(255, 210, 60) },
		purple = { Color3.fromRGB(170, 60, 255), Color3.fromRGB(235, 160, 255) },
		y2k = { Color3.fromRGB(255, 100, 205), Color3.fromRGB(115, 225, 255) },
		chicken = { Color3.fromRGB(255, 215, 50), Color3.fromRGB(255, 140, 25) },
		stlsaimai = { Color3.fromRGB(110, 240, 255), Color3.fromRGB(255, 120, 225) },
		hakuro = { Color3.fromRGB(240, 245, 255), Color3.fromRGB(185, 165, 255) },
		shadowchain = { Color3.fromRGB(145, 45, 240), Color3.fromRGB(40, 10, 75) },
	}
	function VfxSys.emitServerVfxBurst(pos, skinId, hitFx, isKill)
		local holder = Instance.new("Part")
		holder.Name = isKill and "SaimaiVerifiedKillVfx" or "SaimaiVerifiedHitVfx"
		holder.Size = Vector3.new(0.2, 0.2, 0.2)
		holder.CFrame = CFrame.new(pos)
		holder.Anchored = true
		holder.CanCollide = false
		holder.CanTouch = false
		holder.CanQuery = false
		holder.Transparency = 1
		holder.Parent = workspace

		local usedTemplate = false
		local tplList = VfxSys.ServerVfxTemplates[skinId] or (hitFx and VfxSys.ServerVfxTemplates[tostring(hitFx):lower()])
		if tplList and #tplList > 0 then
			for _, tpl in ipairs(tplList) do
				local c = tpl:Clone()
				if c:IsA("BasePart") then
					c.CFrame = CFrame.new(pos); c.Anchored = true; c.CanCollide = false; c.Transparency = 1
				elseif c:IsA("Model") then
					c:PivotTo(CFrame.new(pos))
					for _, p in ipairs(c:GetDescendants()) do
						if p:IsA("BasePart") then p.Anchored = true; p.CanCollide = false end
					end
				end
				c.Parent = holder
				for _, desc in ipairs(c:GetDescendants()) do
					if desc:IsA("ParticleEmitter") then
						usedTemplate = true
						desc.Enabled = false
						local baseCnt = tonumber(desc:GetAttribute("EmitCount")) or 26
						desc:Emit(isKill and baseCnt or math.max(8, math.floor(baseCnt * 0.45)))
					elseif desc:IsA("Light") then desc.Enabled = true
					elseif desc:IsA("Sound") and desc.SoundId ~= "" then
						desc.Volume = isKill and desc.Volume or (desc.Volume * 0.7)
						desc:Play()
					end
				end
			end
		end

		if isKill or not usedTemplate then
			local cols = SkinColorPalettes[skinId] or { Color3.fromRGB(255, 230, 140), Color3.fromRGB(255, 140, 60) }
			local light = Instance.new("PointLight")
			light.Color = cols[1]
			light.Brightness = isKill and 5 or 2.8
			light.Range = isKill and 16 or 10
			light.Parent = holder
			local pe = Instance.new("ParticleEmitter")
			pe.Texture = (Mods.HakuroConfig and Mods.HakuroConfig.Textures and Mods.HakuroConfig.Textures.Sparks) or "rbxasset://textures/particles/sparkles_main.dds"
			pe.Color = ColorSequence.new(cols[1], cols[2])
			pe.Size = NumberSequence.new({ NumberSequenceKeypoint.new(0, isKill and 0.75 or 0.42), NumberSequenceKeypoint.new(1, 0) })
			pe.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0), NumberSequenceKeypoint.new(0.75, 0.35), NumberSequenceKeypoint.new(1, 1) })
			pe.Lifetime = isKill and NumberRange.new(0.32, 0.75) or NumberRange.new(0.18, 0.38)
			pe.Speed = isKill and NumberRange.new(16, 30) or NumberRange.new(9, 18)
			pe.SpreadAngle = Vector2.new(180, 180)
			pe.LightEmission = 1
			pe.Rate = 0
			pe.Parent = holder
			pe:Emit(isKill and (usedTemplate and 14 or 32) or 14)
		end
		Svc.Debris:AddItem(holder, isKill and 1.8 or 0.9)
	end
end

function VfxSys.triggerSwingVFX(wType)
	local wModel, detectedType = Helper.getHeldWeaponModel()
	wType = wType or detectedType
	if not wType then return end
	local now = os.clock()
	State.LastSwingTime = now
	State.LastSwingWeapon = wType
	if (now - State.LastSwingVfxTime) < 0.12 then return end
	State.LastSwingVfxTime = now
	local skinId = State.EquippedSkins[wType]
	if not skinId or skinId == "default" then return end
	local hitFx = Helper.getEquippedHitFx(wType)
	local char = LocalPlayer.Character
	if wModel then
		for _, desc in ipairs(wModel:GetDescendants()) do
			if desc:IsA("Trail") or desc:IsA("Beam") then desc.Enabled = true end
		end
	end
	State.InternalVfxDepth += 1
	if Helper.isHakuroSkin(skinId, hitFx) and (now - Cache.NativeFiredStamp.attack) > 0.15 then
		local payload = { attacker = char, player = LocalPlayer, weapon = wModel, weaponType = wType, isMine = true }
		if Mods.HakuroModules.Attack then
			VfxSys.invokeModuleByRole(Mods.HakuroModules.Attack, { "attack", "swing", "slash", "play", "trigger" }, wModel or char, payload)
		end
	end
	State.InternalVfxDepth -= 1
end

function VfxSys.playHitVFXCore(pos, wType, victimChar)
	if typeof(pos) ~= "Vector3" then return end
	if victimChar and victimChar == LocalPlayer.Character then return end
	local now = os.clock()
	if victimChar then
		if Cache.HitVfxCooldown[victimChar] and (now - Cache.HitVfxCooldown[victimChar]) < 0.22 then return end
		Cache.HitVfxCooldown[victimChar] = now
	end
	wType = wType or Helper.getActiveWeaponType()
	local skinId = State.EquippedSkins[wType]
	if not skinId or skinId == "default" then return end
	local hitFx = Helper.getEquippedHitFx(wType)
	VfxSys.emitServerVfxBurst(pos, skinId, hitFx, false)
	BorderSys.clearKillScreenEffects()
end

function VfxSys.triggerHitVFX(pos, wType, victimChar)
	if DeathHitVfxConfig.DisableHitVfxOnAlive then
		local hum = victimChar and victimChar:FindFirstChildOfClass("Humanoid")
		if not hum or hum.Health > 0 then return end
	end
	VfxSys.playHitVFXCore(pos, wType, victimChar)
end

function VfxSys.triggerKillVFX(pos, wType, victimChar)
	if typeof(pos) ~= "Vector3" then return end
	if victimChar and victimChar == LocalPlayer.Character then return end
	local now = os.clock()
	if victimChar then
		if Cache.KillVfxCooldown[victimChar] and (now - Cache.KillVfxCooldown[victimChar]) < 2.5 then return end
		Cache.KillVfxCooldown[victimChar] = now
		Cache.PendingDeathRecords[victimChar] = nil
	end
	if KnifeTakedownConfig.Enabled and KnifeTakedownConfig.TriggerOnKill then
		local activeW = wType or Helper.getHeldWeaponType() or State.LastSwingWeapon
		if not KnifeTakedownConfig.RequireKnife or activeW == "knife" then task.defer(TakedownSys.trigger, victimChar) end
	end
	wType = wType or Helper.getActiveWeaponType()
	local skinId = State.EquippedSkins[wType]
	if not skinId or skinId == "default" then return end
	State.LastKillVfxTime = now
	BorderSys.clearKillScreenEffects()
	local hitFx = Helper.getEquippedHitFx(wType)
	VfxSys.emitServerVfxBurst(pos, skinId, hitFx, true)
end

--=====================================================================
-- 6. ระบบต่อสู้ฉีด Inject ทะลุเซิร์ฟเวอร์ (Bat / Knife / Fist / Kick)
--=====================================================================
local Swing = {
	Active = false, Id = 0, WeaponType = nil, WeaponModel = nil, Anchor = nil, Volume = nil,
	VolumeOffset = 0, MaxRange = 8, TouchParts = {}, WindowStart = 0, WindowEnd = 0,
	LastPoll = 0, Damaged = {}, NativeHit = {}, Sent = {}, Count = 0,
}

local SwingProfiles = {}
for _, pack in ipairs({ Mods.SaimaiPackBat, Mods.SaimaiPackKnife }) do
	if type(pack) == "table" then
		for id, clip in pairs(pack) do
			if type(clip) == "table" and type(clip.hit) == "number" and type(clip.dur) == "number" then
				SwingProfiles[tostring(id):lower()] = { hit = clip.hit, dur = clip.dur }
			end
		end
	end
end

local ProfileRules = {
	{ kw = "anti", score = 100 }, { kw = "short0", score = 95 }, { kw = "shortm90", score = 90 },
	{ kw = "walkattack", score = 85 }, { kw = "runattack", score = 80 }, { kw = "shortm180", score = 78 },
	{ kw = "short180", score = 76 }, { kw = "groundspot", score = 70 }, { kw = "low", score = 65 },
}

function CombatSys.findProfileByKeyword(kw)
	for id, prof in pairs(SwingProfiles) do
		if id:find(kw, 1, true) then return prof end
	end
	return nil
end

function CombatSys.getSwingProfile(wType, animName)
	if Cfg.CloseRevive and wType == "bat" and os.clock() < State.ReviveFlagUntil then
		local prof = CombatSys.findProfileByKeyword("shortm90")
		if prof then return prof end
	end
	if Cfg.SwingMode and Cfg.SwingMode ~= "auto" then
		local prof = CombatSys.findProfileByKeyword(Cfg.SwingMode)
		if prof then return prof end
	end
	if Cfg.SmartCombat then
		local myChar = LocalPlayer.Character
		local myRoot = myChar and myChar:FindFirstChild("HumanoidRootPart")
		if myRoot then
			local nearest, dist = Feature.getNearestTarget(20)
			if nearest then
				local tRoot = nearest:FindFirstChild("HumanoidRootPart")
				if tRoot then
					dist = (tRoot.Position - myRoot.Position).Magnitude
					if dist <= 6 then
						local prof = CombatSys.findProfileByKeyword("anti") or CombatSys.findProfileByKeyword("short0")
						if prof then return prof end
					elseif dist <= 11 then
						local prof = CombatSys.findProfileByKeyword("walkattack")
						if prof then return prof end
					else
						local prof = CombatSys.findProfileByKeyword("runattack")
						if prof then return prof end
					end
				end
			end
		end
	end
	local low = tostring(animName or ""):lower()
	if low ~= "" then
		local direct = SwingProfiles[low]
		if direct then return direct end
		for _, rule in ipairs(ProfileRules) do
			if low:find(rule.kw, 1, true) then
				local prof = CombatSys.findProfileByKeyword(rule.kw)
				if prof then return prof end
			end
		end
	end
	if wType == "knife" then return { hit = BatCombatConfig.KnifeHitOffset, dur = 1.05 } end
	return { hit = BatCombatConfig.BatHitOffset, dur = 1.40 }
end

function CombatSys.getWeaponTouchParts(weaponModel)
	local list = {}
	if not weaponModel then return list end
	for _, desc in ipairs(weaponModel:GetDescendants()) do
		if desc:IsA("BasePart") and not Cache.CustomInstances[desc] then
			if not desc.CanTouch then desc.CanTouch = true end
			table.insert(list, desc)
		end
	end
	table.sort(list, function(a, b) return (a.Size.X * a.Size.Y * a.Size.Z) > (b.Size.X * b.Size.Y * b.Size.Z) end)
	local out = {}
	for i = 1, math.min(#list, 3) do out[i] = list[i] end
	return out
end

function CombatSys.buildInjectedArg(tplVal, targetChar, targetPlayer, targetHead, hitPos, actualLimb, useCrit, wType)
	if tplVal == "__TARGET_PLAYER__" then return targetPlayer or targetChar
	elseif tplVal == "__TARGET_CHAR__" then return targetChar
	elseif tplVal == "__TARGET_HEAD__" then return (Cfg.BatHeadMagnet and targetHead) or actualLimb or targetHead
	elseif tplVal == "__TARGET_POS__" then return hitPos
	elseif type(tplVal) == "string" then
		local limbName = tplVal:match("^__TARGET_LIMB__:(.+)$") or tplVal:match("^__TARGET_LIMBNAME__:(.+)$")
		if limbName then
			if Cfg.BatHeadMagnet and targetHead then return targetHead end
			return (targetChar and targetChar:FindFirstChild(limbName)) or actualLimb or targetHead
		end
		if Cfg.ForceExec and wType == "knife" then
			local low = tplVal:lower()
			if low:find("swing") or low:find("slash") or low:find("light") or low:find("normal") then
				return "anti"
			end
		end
	elseif type(tplVal) == "table" then
		local copy = {}
		for k, v in pairs(tplVal) do
			copy[k] = CombatSys.buildInjectedArg(v, targetChar, targetPlayer, targetHead, hitPos, actualLimb, useCrit, wType)
		end
		if useCrit then
			if copy.isCrit ~= nil then copy.isCrit = true end
			if copy.crit ~= nil then copy.crit = true end
			if copy.critical ~= nil then copy.critical = true end
			if copy.isCritical ~= nil then copy.isCritical = true end
			if copy.Crit ~= nil then copy.Crit = true end
			if copy.IsCrit ~= nil then copy.IsCrit = true end
			if copy.critChance ~= nil then copy.critChance = 100 end
			if copy.CritChance ~= nil then copy.CritChance = 100 end
			if copy.critRate ~= nil then copy.critRate = 1 end
		end
		if Cfg.ForceExec and wType == "knife" then
			if copy.isHeavy ~= nil then copy.isHeavy = true end
			if copy.heavy ~= nil then copy.heavy = true end
			if copy.charged ~= nil then copy.charged = true end
			if copy.exec ~= nil then copy.exec = true end
			if copy.attackType ~= nil then copy.attackType = "anti" end
			if copy.swingType ~= nil then copy.swingType = "anti" end
		end
		if Cfg.BatHeadMagnet and targetHead then
			if copy.headshot ~= nil then copy.headshot = true end
			if copy.isHeadshot ~= nil then copy.isHeadshot = true end
			if copy.Headshot ~= nil then copy.Headshot = true end
			if typeof(copy.hitPart) == "Instance" then copy.hitPart = targetHead end
			if typeof(copy.HitPart) == "Instance" then copy.HitPart = targetHead end
			if typeof(copy.part) == "Instance" then copy.part = targetHead end
			if typeof(copy.Instance) == "Instance" then copy.Instance = targetHead end
			if type(copy.partName) == "string" then copy.partName = "Head" end
			if type(copy.PartName) == "string" then copy.PartName = "Head" end
			if typeof(copy.hitPos) == "Vector3" then copy.hitPos = targetHead.Position end
			if typeof(copy.HitPos) == "Vector3" then copy.HitPos = targetHead.Position end
			if typeof(copy.Position) == "Vector3" then copy.Position = targetHead.Position end
		end
		return copy
	end
	return tplVal
end

-- ระบบฉีดแพ็กเก็ตดาเมจทะลุเซิร์ฟเวอร์ (รองรับทั้ง Template ที่จับได้ และ Fallback ยิงตรงเข้า Combat Remote)
function CombatSys.injectServerKillPacket(targetChar, limb, hits, forcedWeaponType)
	if not BatCombatConfig.ServerHitInject then return false end
	local hum = targetChar and targetChar:FindFirstChildOfClass("Humanoid")
	if not hum or hum.Health <= 0 then return false end

	local fallbackPart = limb or targetChar:FindFirstChild("HumanoidRootPart") or targetChar:FindFirstChildWhichIsA("BasePart")
	local headPart = targetChar:FindFirstChild("Head") or fallbackPart
	local chosenLimb = (Cfg.BatHeadMagnet and headPart) or fallbackPart
	if not chosenLimb then return false end

	local plr = Svc.Players:GetPlayerFromCharacter(targetChar)
	local wType = forcedWeaponType or Helper.getHeldWeaponType() or State.LastSwingWeapon
	local useCrit = Cfg.CritEnabled and (Cfg.CritRate >= 100 or math.random(1, 100) <= Cfg.CritRate)
	local count = math.clamp(hits or BatCombatConfig.CritBurstHits or 1, 1, 5)
	local injected = false

	-- 1. กรณีเป็นหมัด/เตะ (Unarmed)
	if wType == "fist" then
		local uRem = State.CapturedUnarmedRemote
		if uRem and uRem.Parent and State.CapturedUnarmedTemplate then
			local n = State.CapturedUnarmedArgCount
			local args = {}
			for i = 1, n do
				args[i] = CombatSys.buildInjectedArg(State.CapturedUnarmedTemplate[i], targetChar, plr, headPart, chosenLimb.Position, chosenLimb, useCrit, "fist")
			end
			ServerInjector.fireSafe(uRem, table.unpack(args, 1, n))
			injected = true
		else
			-- Fallback ยิงเข้า Unarmed Remotes ที่สแกนเจอ
			for _, rem in ipairs(ServerRemotes.Unarmed) do
				ServerInjector.fireSafe(rem, targetChar, chosenLimb, chosenLimb.Position, {
					target = targetChar,
					victim = targetChar,
					hitPart = chosenLimb,
					hitPos = chosenLimb.Position,
					isCrit = useCrit,
					headshot = (chosenLimb == headPart),
					combo = State.ComboCount + 1,
				})
				injected = true
			end
		end
	end

	-- 2. กรณีเป็นอาวุธ (Bat / Knife) หรือมี Template ของเกมที่ดักจับได้แล้ว
	local rem = State.CapturedCombatRemote
	if rem and rem.Parent and State.CapturedCombatTemplate then
		local n = State.CapturedCombatArgCount
		local args = {}
		for i = 1, n do
			args[i] = CombatSys.buildInjectedArg(State.CapturedCombatTemplate[i], targetChar, plr, headPart, chosenLimb.Position, chosenLimb, useCrit, wType)
		end

		ServerInjector.fireSafe(rem, table.unpack(args, 1, n))
		injected = true
		if count > 1 then
			task.spawn(function()
				for _ = 2, count do
					task.wait(0.035)
					if hum.Health <= 0 or not rem.Parent then break end
					ServerInjector.fireSafe(rem, table.unpack(args, 1, n))
				end
			end)
		end
	elseif not injected and #ServerRemotes.Combat > 0 then
		-- Fallback ยิงแพ็กเก็ตมาตรฐานเข้า Combat Remotes ของเซิร์ฟเวอร์หากยังไม่เคยฟาดโดนใครมาก่อน
		local wModel = Helper.getHeldWeaponModel()
		local payload = {
			target = targetChar,
			victim = targetChar,
			targetPlayer = plr,
			hitPart = chosenLimb,
			partName = chosenLimb.Name,
			hitPos = chosenLimb.Position,
			weapon = wModel or wType,
			weaponType = wType,
			isCrit = useCrit,
			crit = useCrit,
			headshot = (chosenLimb == headPart),
			swingType = (Cfg.ForceExec and wType == "knife") and "anti" or Cfg.SwingMode,
		}
		for _, cRem in ipairs(ServerRemotes.Combat) do
			local rLow = cRem.Name:lower()
			if rLow:find("hit") or rLow:find("damage") or rLow:find("attack") or rLow:find("combat") then
				ServerInjector.fireSafe(cRem, targetChar, chosenLimb, chosenLimb.Position, payload)
				injected = true
			end
		end
	end

	return injected
end

local SwingOverlapParams = OverlapParams.new()
SwingOverlapParams.FilterType = Enum.RaycastFilterType.Exclude
SwingOverlapParams.MaxParts = 24

function CombatSys.deliverHit(targetChar, limb)
	if Swing.Sent[targetChar] then return end
	local hits = math.max(1, BatCombatConfig.CritBurstHits or ((Swing.WeaponType == "knife") and BatCombatConfig.KnifeBurstHits or BatCombatConfig.BatBurstHits))
	if BatCombatConfig.ServerHitInject and not Swing.NativeHit[targetChar] then
		if CombatSys.injectServerKillPacket(targetChar, limb, hits, Swing.WeaponType) then
			Swing.Sent[targetChar] = true
			Swing.Count += 1
		end
	end
end

function CombatSys.registerHit(targetChar, hitPart)
	if not Swing.Active or not targetChar or targetChar == LocalPlayer.Character then return end
	if Swing.Damaged[targetChar] then return end
	local hum = targetChar:FindFirstChildOfClass("Humanoid")
	if not hum or hum.Health <= 0 then return end
	local maxTargets = BatCombatConfig.MultiTargetCleave and (BatCombatConfig.MaxTargetsPerSwing or 4) or 1
	if Swing.Count >= maxTargets then return end
	Swing.Damaged[targetChar] = true

	local limb = hitPart
	if Cfg.BatHeadMagnet then
		local head = targetChar:FindFirstChild("Head")
		if head then limb = head end
	end
	Helper.recordAttackedTarget(targetChar)
	if KnifeTakedownConfig.Enabled and KnifeTakedownConfig.TriggerOnHit
		and (not KnifeTakedownConfig.RequireKnife or Swing.WeaponType == "knife") then
		task.defer(TakedownSys.trigger, targetChar)
	end
	CombatSys.deliverHit(targetChar, limb)
	if hum.Health <= 0 then NetSys.handleTargetDeathEvent(hum, targetChar) end
end

function CombatSys.pollHitbox()
	if not BatCombatConfig.Crit100InstantKill then CombatSys.endSwing(); return end
	local myChar = LocalPlayer.Character
	local vol, anchor = Swing.Volume, Swing.Anchor
	if not myChar or not vol or not vol.Parent or not anchor or not anchor.Parent
		or not Swing.WeaponModel or not Swing.WeaponModel:IsDescendantOf(myChar) then
		CombatSys.endSwing(); return
	end
	local maxTargets = BatCombatConfig.MultiTargetCleave and (BatCombatConfig.MaxTargetsPerSwing or 4) or 1
	if Swing.Count >= maxTargets then return end
	vol.CFrame = anchor.CFrame * CFrame.new(0, Swing.VolumeOffset, 0)
	SwingOverlapParams.FilterDescendantsInstances = { myChar }
	local ok, parts = pcall(workspace.GetPartsInPart, workspace, vol, SwingOverlapParams)
	if ok and type(parts) == "table" then
		local seen = {}
		for _, part in ipairs(parts) do
			if part and not part:IsDescendantOf(myChar) then
				local model = part:FindFirstAncestorOfClass("Model")
				if model and not seen[model] then
					seen[model] = true
					CombatSys.registerHit(model, part)
					if Swing.Count >= maxTargets then return end
				end
			end
		end
	end
	if Swing.Count < maxTargets then
		local myRoot = myChar:FindFirstChild("HumanoidRootPart")
		if myRoot then
			for _, plr in ipairs(Svc.Players:GetPlayers()) do
				local tChar = plr.Character
				if plr ~= LocalPlayer and tChar and not Swing.Damaged[tChar] and not Helper.isFriend(plr) then
					local tRoot = tChar:FindFirstChild("HumanoidRootPart")
					local tHum = tChar:FindFirstChildOfClass("Humanoid")
					if tRoot and tHum and tHum.Health > 0 then
						local delta = tRoot.Position - myRoot.Position
						local dist = delta.Magnitude
						if dist > 0.2 and dist <= Swing.MaxRange * 0.95
							and myRoot.CFrame.LookVector:Dot(delta.Unit) >= 0.30 then
							CombatSys.registerHit(tChar, tChar:FindFirstChild("Head") or tRoot)
							if Swing.Count >= maxTargets then return end
						end
					end
				end
			end
		end
	end
end

function CombatSys.endSwing()
	Swing.Active = false
	if Swing.Volume then Swing.Volume:Destroy() end
	Swing.Volume = nil
	Swing.WeaponModel = nil
	Swing.Anchor = nil
	Swing.TouchParts = {}
end

function CombatSys.beginSwing(wType, profile)
	CombatSys.endSwing()
	if not BatCombatConfig.Crit100InstantKill then return end
	local myChar = LocalPlayer.Character
	if not myChar then return end
	local wModel, detected = Helper.getHeldWeaponModel()
	wType = wType or detected
	if not wModel or (wType ~= "bat" and wType ~= "knife") then return end
	local anchor = wModel:FindFirstChild("MeshAnchor") or wModel:FindFirstChild("Handle") or wModel:FindFirstChildWhichIsA("BasePart")
	if not anchor or not anchor:IsA("BasePart") then return end

	local mult = math.max(1.0, Cfg.CritHitbox or 1.85)
	local isKnife = (wType == "knife")
	local length = (isKnife and 3.8 or 4.8) * mult
	local width = (isKnife and 2.4 or 2.6) * mult

	local vol = Instance.new("Part")
	vol.Name = "SaimaiSwingVolume"
	vol.Size = Vector3.new(width, length, width)
	vol.CFrame = anchor.CFrame * CFrame.new(0, length * 0.4, 0)
	vol.Transparency = 1
	vol.Anchored = true
	vol.CanCollide = false
	vol.CanQuery = false
	vol.CanTouch = false
	vol.Massless = true
	Cache.CustomInstances[vol] = true
	vol.Parent = workspace

	Swing.Active = true
	Swing.Id += 1
	Swing.WeaponType = wType
	Swing.WeaponModel = wModel
	Swing.Anchor = anchor
	Swing.Volume = vol
	Swing.VolumeOffset = length * 0.4
	Swing.TouchParts = CombatSys.getWeaponTouchParts(wModel)
	Swing.MaxRange = (isKnife and BatCombatConfig.KnifeReachBase or BatCombatConfig.BatReachBase) * mult
	Swing.Damaged = {}
	Swing.NativeHit = {}
	Swing.Sent = {}
	Swing.Count = 0
	Swing.LastPoll = 0

	local hit = (profile and profile.hit) or (isKnife and BatCombatConfig.KnifeHitOffset or BatCombatConfig.BatHitOffset)
	local dur = (profile and profile.dur) or 1.2
	local now = os.clock()
	Swing.WindowStart = now + math.max(0.01, hit * 0.75)
	Swing.WindowEnd = now + math.min(hit + (BatCombatConfig.HitWindowPad or 0.35), dur * 0.92)
	local myId = Swing.Id
	task.delay((Swing.WindowEnd - now) + 0.2, function()
		if Swing.Id == myId and Swing.Active then CombatSys.endSwing() end
	end)
end

function CombatSys.applyWeaponHitbox(weaponModel)
	if not weaponModel then return end
	local wType = Helper.detectWeaponType(weaponModel)
	if wType ~= "bat" and wType ~= "knife" then return end
	CombatSys.getWeaponTouchParts(weaponModel)
end

function CombatSys.onWeaponSwingStarted(wType, animName)
	local _, detectedType = Helper.getHeldWeaponModel()
	wType = wType or detectedType
	if wType ~= "bat" and wType ~= "knife" then return end
	State.LastSwingTime = os.clock()
	State.LastSwingWeapon = wType

	if Cfg.ForceExec and wType == "knife" then
		local prof = CombatSys.findProfileByKeyword("anti")
		if prof then animName = "anti" end
	end

	-- ฉีดแพ็กเก็ตแจ้งเซิร์ฟเวอร์ว่าเริ่มออกท่าฟาด/แทงด้วยโหมดที่เลือก
	local swingModeToSend = (Cfg.ForceExec and wType == "knife") and "anti" or Cfg.SwingMode
	if swingModeToSend ~= "auto" then
		for _, rem in ipairs(ServerRemotes.Combat) do
			local rLow = rem.Name:lower()
			if rLow:find("swing") or rLow:find("attack") or rLow:find("anim") then
				ServerInjector.fireSafe(rem, swingModeToSend, wType)
			end
		end
	end

	if BatCombatConfig.Crit100InstantKill then
		CombatSys.beginSwing(wType, CombatSys.getSwingProfile(wType, animName))
	end
	VfxSys.triggerSwingVFX(wType)
	Feature.onSwing(wType)
	if KnifeTakedownConfig.Enabled and KnifeTakedownConfig.TriggerOnSwing and TakedownSys.canTriggerWithLoadout() then
		task.defer(TakedownSys.trigger, nil)
	end
end

Svc.RunService.Heartbeat:Connect(function()
	if not Swing.Active then return end
	local now = os.clock()
	if now > Swing.WindowEnd then CombatSys.endSwing()
	elseif now >= Swing.WindowStart and (now - Swing.LastPoll) >= 0.03 then
		Swing.LastPoll = now
		CombatSys.pollHitbox()
	end
end)

--=====================================================================
-- 7. ดัก Remote + KillFeed + Humanoid (รวมระบบ Close Revive ตัดชุบทะลุเซิร์ฟ)
--=====================================================================
function NetSys.isConfirmedOurHit(hum, targetChar, isDeathCheck)
	local now = os.clock()
	if isDeathCheck then
		local verifiedAt = Cache.VerifiedKillTargets[hum] or (targetChar and Cache.VerifiedKillTargets[targetChar])
		if verifiedAt and (now - verifiedAt) <= 3.0 then return true end
	end
	local creator = hum:FindFirstChild("creator") or hum:FindFirstChild("Creator")
	if creator and creator:IsA("ObjectValue") and creator.Value ~= nil then
		if Helper.isLocalPlayerIdentity(creator.Value) then
			if isDeathCheck then Helper.markVerifiedKill(targetChar) end
			return true
		elseif Helper.isOtherPlayerIdentity(creator.Value) then return false end
	end
	for _, inst in ipairs({ hum, targetChar }) do
		if inst then
			for _, attrName in ipairs({ "LastHitBy", "Killer", "Attacker", "LastAttacker", "DamageBy", "KillBy", "Murderer" }) do
				local val = inst:GetAttribute(attrName)
				if val ~= nil and val ~= "" then
					if Helper.isLocalPlayerIdentity(val) then
						if isDeathCheck then Helper.markVerifiedKill(targetChar) end
						return true
					elseif Helper.isOtherPlayerIdentity(val) then return false end
				end
			end
		end
	end
	if isDeathCheck then return false end
	if not Swing.Active then return false end
	local held = Swing.WeaponType or Helper.getHeldWeaponType()
	if not held then return false end
	local myChar = LocalPlayer.Character
	local myRoot = myChar and myChar:FindFirstChild("HumanoidRootPart")
	local vicRoot = targetChar and (targetChar:FindFirstChild("HumanoidRootPart") or targetChar:FindFirstChildWhichIsA("BasePart"))
	if not myRoot or not vicRoot then return false end
	local delta = vicRoot.Position - myRoot.Position
	local dist = delta.Magnitude
	local maxRange = 12.0 * math.max(1, Cfg.CritHitbox)
	if dist > maxRange then return false end
	return true
end

function NetSys.handleTargetDeathEvent(hum, targetChar)
	local pos = Helper.getTargetRootPosition(targetChar)
	if not pos then return end
	local wType = Helper.getHeldWeaponType() or State.LastSwingWeapon
	if NetSys.isConfirmedOurHit(hum, targetChar, true) then
		VfxSys.triggerKillVFX(pos, wType, targetChar)
		return
	end
	Cache.PendingDeathRecords[targetChar] = { pos = pos, time = os.clock(), wType = wType }
	task.delay(0.12, function()
		if not targetChar or not targetChar.Parent then return end
		if Cache.KillVfxCooldown[targetChar] then return end
		if NetSys.isConfirmedOurHit(hum, targetChar, true) then VfxSys.triggerKillVFX(pos, wType, targetChar) end
	end)
end

function NetSys.watchTargetHumanoid(hum)
	if not hum or not hum:IsA("Humanoid") or Cache.HookedHumanoids[hum] then return end
	Cache.HookedHumanoids[hum] = true
	Cache.LastHumHealth[hum] = hum.Health
	hum.Died:Connect(function()
		local targetChar = hum.Parent
		if not targetChar or targetChar == LocalPlayer.Character then return end
		NetSys.handleTargetDeathEvent(hum, targetChar)
	end)
	hum.HealthChanged:Connect(function(hp)
		local prev = Cache.LastHumHealth[hum] or hp
		Cache.LastHumHealth[hum] = hp
		local targetChar = hum.Parent
		if not targetChar or targetChar == LocalPlayer.Character then return end
		if hp <= 0 then
			NetSys.handleTargetDeathEvent(hum, targetChar)
		elseif hp < prev then
			if Cfg.CloseRevive then
				State.ReviveFlagUntil = os.clock() + 2.5
				State.ReviveTarget = targetChar
			end
			Feature.onTargetDamaged(hum, targetChar)
			if NetSys.isConfirmedOurHit(hum, targetChar, false) then
				Helper.recordAttackedTarget(targetChar)
			end
		elseif hp > prev then
			-- ตรวจจับศัตรูกำลังชุบชีวิตหรือฮีลขึ้น -> ฉีดแพ็กเก็ตฟาดตัดชุบทะลุเซิร์ฟเวอร์ทันที!
			if Cfg.CloseRevive and hp > 0 and hp < hum.MaxHealth then
				State.ReviveFlagUntil = os.clock() + 3.0
				State.ReviveTarget = targetChar
				local myChar = LocalPlayer.Character
				local myRoot = myChar and myChar:FindFirstChild("HumanoidRootPart")
				local tRoot = targetChar:FindFirstChild("HumanoidRootPart")
				if myRoot and tRoot and (tRoot.Position - myRoot.Position).Magnitude <= (11 * math.max(1, Cfg.CritHitbox)) then
					local held = Helper.getHeldWeaponType()
					if held == "bat" or held == "knife" then
						task.spawn(function()
							CombatSys.injectServerKillPacket(targetChar, targetChar:FindFirstChild("Head") or tRoot, 2, held)
						end)
					end
				end
			end
		elseif hp > 20 then
			Cache.KillVfxCooldown[hum] = nil
			Cache.KillVfxCooldown[targetChar] = nil
			Cache.VerifiedKillTargets[hum] = nil
			Cache.VerifiedKillTargets[targetChar] = nil
			Cache.PendingDeathRecords[targetChar] = nil
		end
	end)
end

function NetSys.hookPlayerCharacter(plr)
	if plr == LocalPlayer then return end
	if plr.Character then
		local hum = plr.Character:FindFirstChildOfClass("Humanoid")
		if hum then NetSys.watchTargetHumanoid(hum) end
	end
	plr.CharacterAdded:Connect(function(char)
		local hum = char:WaitForChild("Humanoid", 5)
		if hum then NetSys.watchTargetHumanoid(hum) end
	end)
end

for _, plr in ipairs(Svc.Players:GetPlayers()) do NetSys.hookPlayerCharacter(plr) end
Svc.Players.PlayerAdded:Connect(NetSys.hookPlayerCharacter)

--=====================================================================
-- 8. __namecall Hook: ดักจับและแก้ไขแพ็กเก็ตขาออกทั้งหมดให้ทะลุเซิร์ฟเวอร์
--=====================================================================
do
	local TargetAttributeKeys = {
		WeaponSkin = true, Skin = true, SkinId = true, EquippedSkin = true,
		SaimaiSkin = true, HitFx = true, SkinHitFx = true, KillFeedSkin = true,
	}
	for wType in pairs(SkinReg.WeaponOrders) do
		TargetAttributeKeys["SaimaiSkin_" .. wType] = true
		TargetAttributeKeys["SaimaiOwnedSkins_" .. wType] = true
	end
	local CritAttributeKeys = { CritChance = true, CriticalChance = true, CritRate = true, CriticalRate = true }
	local HookedMethods = {
		GetAttribute = true, GetAttributes = true, HasTag = true, GetTags = true,
		GetChildren = true, GetDescendants = true, FindFirstChild = true,
		FindFirstChildOfClass = true, FindFirstChildWhichIsA = true,
		FireServer = true, InvokeServer = true,
	}

	local function isNonCombatRemoteName(nameLow)
		return nameLow:find("guard") or nameLow:find("ban") or nameLow:find("kick") or nameLow:find("report")
			or nameLow:find("anti") or nameLow:find("flag") or nameLow:find("detect")
			or nameLow:find("move") or nameLow:find("pos") or nameLow:find("cframe")
			or nameLow:find("ping") or nameLow:find("heartbeat")
			or nameLow:find("sound") or nameLow:find("audio") or nameLow:find("vfx")
			or nameLow:find("chat") or nameLow:find("phone") or nameLow:find("bank") or nameLow:find("carry")
	end

	local function isCombatAttackRemoteName(nameLow)
		if isNonCombatRemoteName(nameLow) then return false end
		return nameLow:find("hit") or nameLow:find("damage") or nameLow:find("dmg")
			or nameLow:find("attack") or nameLow:find("swing") or nameLow:find("slash")
			or nameLow:find("stab") or nameLow:find("strike") or nameLow:find("melee")
			or nameLow:find("bat") or nameLow:find("knife") or nameLow:find("shark")
			or nameLow:find("combat") or nameLow:find("hurt") or nameLow:find("crit")
			or nameLow:find("fist") or nameLow:find("punch") or nameLow:find("kick")
	end

	local function findVictimInArgs(args, n)
		local myChar = LocalPlayer.Character
		for i = 1, n do
			local v = args[i]
			if typeof(v) == "Instance" then
				if v:IsA("Player") and v ~= LocalPlayer and v.Character then return v.Character
				elseif v:IsA("Model") and v ~= myChar and v:FindFirstChildOfClass("Humanoid") then return v
				elseif v:IsA("BasePart") and (not myChar or not v:IsDescendantOf(myChar)) then
					local m = v:FindFirstAncestorOfClass("Model")
					if m and m ~= myChar and m:FindFirstChildOfClass("Humanoid") then return m end
				end
			elseif type(v) == "table" then
				for _, f in ipairs(VfxSys.ExplicitVictimFields) do
					local resolved = Helper.resolveCharacterFromValue(v[f])
					if resolved and resolved ~= myChar then return resolved end
				end
			end
		end
		return nil
	end

	local function templateFromVal(val, targetChar, targetPlayer)
		if typeof(val) == "Instance" then
			if val == targetPlayer then return "__TARGET_PLAYER__"
			elseif val == targetChar then return "__TARGET_CHAR__"
			elseif targetChar and val:IsDescendantOf(targetChar) then return "__TARGET_LIMB__:" .. val.Name end
			return val
		elseif typeof(val) == "Vector3" and targetChar then
			local root = targetChar:FindFirstChild("HumanoidRootPart")
			if root and (val - root.Position).Magnitude < 14 then return "__TARGET_POS__" end
			return val
		elseif type(val) == "string" and targetChar then
			if targetChar:FindFirstChild(val) then return "__TARGET_LIMBNAME__:" .. val end
			return val
		elseif type(val) == "table" then
			local t = {}
			for k, v in pairs(val) do t[k] = templateFromVal(v, targetChar, targetPlayer) end
			return t
		end
		return val
	end

	local function captureCombatTemplate(remote, args, n, targetChar, isUnarmed)
		if not remote or not remote:IsA("RemoteEvent") or not targetChar then return end
		local targetPlayer = Svc.Players:GetPlayerFromCharacter(targetChar)
		local tpl = {}
		for i = 1, n do tpl[i] = templateFromVal(args[i], targetChar, targetPlayer) end
		if isUnarmed then
			State.CapturedUnarmedRemote = remote
			State.CapturedUnarmedTemplate = tpl
			State.CapturedUnarmedArgCount = n
		else
			State.CapturedCombatRemote = remote
			State.CapturedCombatTemplate = tpl
			State.CapturedCombatArgCount = n
		end
	end

	local function upgradeAttackPacketForCrit(args, n, targetChar, heldWeapon)
		local targetHead = (Cfg.BatHeadMagnet and targetChar) and targetChar:FindFirstChild("Head") or nil
		for i = 1, n do
			local v = args[i]
			if typeof(v) == "Instance" and v:IsA("BasePart") and targetHead and targetChar and v:IsDescendantOf(targetChar) then
				args[i] = targetHead
			elseif typeof(v) == "Vector3" and targetHead and targetChar then
				local root = targetChar:FindFirstChild("HumanoidRootPart")
				if root and (v - root.Position).Magnitude < 14 then args[i] = targetHead.Position end
			elseif type(v) == "table" then
				if Cfg.CritEnabled then
					if v.isCrit ~= nil then v.isCrit = true end
					if v.crit ~= nil then v.crit = true end
					if v.critical ~= nil then v.critical = true end
					if v.isCritical ~= nil then v.isCritical = true end
					if v.Crit ~= nil then v.Crit = true end
					if v.IsCrit ~= nil then v.IsCrit = true end
					if v.critChance ~= nil then v.critChance = 100 end
					if v.CritChance ~= nil then v.CritChance = 100 end
					if v.critRate ~= nil then v.critRate = 1 end
					if v.isHeavy ~= nil then v.isHeavy = true end
					if v.heavy ~= nil then v.heavy = true end
					if v.charged ~= nil then v.charged = true end
				end
				if Cfg.ForceExec and heldWeapon == "knife" then
					if v.exec ~= nil then v.exec = true end
					if v.attackType ~= nil then v.attackType = "anti" end
					if v.swingType ~= nil then v.swingType = "anti" end
				end
				if targetHead then
					if v.headshot ~= nil then v.headshot = true end
					if v.isHeadshot ~= nil then v.isHeadshot = true end
					if v.Headshot ~= nil then v.Headshot = true end
					if typeof(v.hitPart) == "Instance" then v.hitPart = targetHead end
					if typeof(v.HitPart) == "Instance" then v.HitPart = targetHead end
					if typeof(v.part) == "Instance" then v.part = targetHead end
					if typeof(v.Instance) == "Instance" then v.Instance = targetHead end
					if type(v.partName) == "string" then v.partName = "Head" end
					if type(v.PartName) == "string" then v.PartName = "Head" end
					if typeof(v.hitPos) == "Vector3" then v.hitPos = targetHead.Position end
					if typeof(v.HitPos) == "Vector3" then v.HitPos = targetHead.Position end
					if typeof(v.Position) == "Vector3" then v.Position = targetHead.Position end
				end
			end
		end
	end

	if Ext.hookmetamethod then
		pcall(function()
			local oldNamecall
			oldNamecall = Ext.hookmetamethod(game, "__namecall", Ext.newcclosure(function(self, ...)
				if typeof(self) ~= "Instance" then return oldNamecall(self, ...) end
				local method = getnamecallmethod()
				if not HookedMethods[method] then return oldNamecall(self, ...) end
				local isFromExecutor = Ext.checkcaller()
				local caller = not isFromExecutor and Ext.getcallingscript() or nil
				local isSecurity = (not isFromExecutor) and Helper.isGameSecurityCaller(caller)

				if method == "FireServer" or method == "InvokeServer" then
					local rLow = self.Name:lower()
					if isSecurity then
						if rLow:find("guard") or rLow:find("report") or rLow:find("flag") or rLow:find("detect") or rLow:find("anticheat") then return nil end
						return oldNamecall(self, ...)
					end

					if not isFromExecutor then
						-- บล็อกแพ็กเก็ตลดสตามิน่าหรือติดสตันขาออกเมื่อเปิด InfiniteStamina / AntiStun
						if Cfg.InfiniteStamina and (rLow:find("stam") or rLow:find("sprint") or rLow:find("energy")) then
							local args = { ... }
							if type(args[1]) == "number" and args[1] < 100 then args[1] = 100 end
							if type(args[1]) == "string" and (args[1]:lower():find("drain") or args[1]:lower():find("use")) then
								return nil
							end
							return oldNamecall(self, table.unpack(args))
						end

						if Cfg.AntiStun and (rLow:find("stun") or rLow:find("ragdoll") or rLow:find("knock")) then
							return nil
						end

						-- ดักจับแพ็กเก็ตโจมตีของเกมเพื่อเรียนรู้โครงสร้างและฉีดค่า Crit / Headshot
						if not isNonCombatRemoteName(rLow) then
							local held = Helper.getHeldWeaponType()
							local recentSwing = (os.clock() - State.LastSwingTime) <= 1.3
							local n = select("#", ...)
							if n > 0 then
								local args = { ... }
								local targetChar = findVictimInArgs(args, n)
								local isUnarmed = (held == nil) and (rLow:find("fist") or rLow:find("punch") or rLow:find("kick") or rLow:find("unarmed") or rLow:find("melee"))
								local isBatOrKnife = (held == "bat" or held == "knife" or State.LastSwingWeapon == "bat" or State.LastSwingWeapon == "knife")

								if targetChar and (isBatOrKnife or isUnarmed or isCombatAttackRemoteName(rLow) or recentSwing) then
									Helper.recordAttackedTarget(targetChar)
									if method == "FireServer" then
										captureCombatTemplate(self, args, n, targetChar, isUnarmed)
									end
									if Cfg.CritEnabled then
										upgradeAttackPacketForCrit(args, n, targetChar, held)
										if Swing.Active then
											Swing.NativeHit[targetChar] = true
											if Swing.Sent[targetChar] and self == State.CapturedCombatRemote then return nil end
										end
										local hum = targetChar:FindFirstChildOfClass("Humanoid")
										local now = os.clock()
										local burstCount = math.clamp(math.floor((BatCombatConfig.CritBurstHits or 1) + 0.5), 1, 5)
										if method == "FireServer" and hum and hum.Health > 0 and burstCount > 1 and (not Cache.RemoteBurstCooldown[targetChar] or (now - Cache.RemoteBurstCooldown[targetChar]) >= 0.22) then
											Cache.RemoteBurstCooldown[targetChar] = now
											local extraHits = burstCount - 1
											task.spawn(function()
												for _ = 1, extraHits do
													task.wait(0.035)
													if not hum or hum.Health <= 0 or not self or not self.Parent then break end
													pcall(oldNamecall, self, table.unpack(args, 1, n))
												end
											end)
										end
									end
									return oldNamecall(self, table.unpack(args, 1, n))
								end
							end
						end
					end
					return oldNamecall(self, ...)
				end

				local myChar = LocalPlayer.Character

				if method == "GetChildren" or method == "GetDescendants" or method == "FindFirstChild" or method == "FindFirstChildOfClass" or method == "FindFirstChildWhichIsA" then
					if isFromExecutor or not myChar or (self ~= myChar and self.Parent ~= myChar) then return oldNamecall(self, ...) end
					if Helper.isF5BypassActive() and self == myChar then
						if method == "FindFirstChild" or method == "FindFirstChildOfClass" or method == "FindFirstChildWhichIsA" then
							local arg1 = ...
							if SkinReg.WeaponModelNameToType[arg1] or arg1 == "Tool" then return nil end
						else
							local list = oldNamecall(self, ...)
							if type(list) == "table" then
								local filtered = {}
								for _, ch in ipairs(list) do
									if not Cache.CustomInstances[ch] and not Helper.isTrackedWeaponModel(ch) and not ch:IsA("Tool") then
										table.insert(filtered, ch)
									end
								end
								return filtered
							end
						end
					elseif method == "GetChildren" or method == "GetDescendants" then
						local list = oldNamecall(self, ...)
						if type(list) == "table" then
							local filtered = {}
							for _, ch in ipairs(list) do
								if not Cache.CustomInstances[ch] or ch.Name == "HitboxExt" then table.insert(filtered, ch) end
							end
							return filtered
						end
						return list
					end
					return oldNamecall(self, ...)
				end

				if method == "GetAttribute" then
					local attr = ...
					if Cfg.CritEnabled and not isFromExecutor and not isSecurity and CritAttributeKeys[attr] then
						if self == LocalPlayer or (myChar and (self == myChar or self:IsDescendantOf(myChar))) then
							return (attr == "CritRate" or attr == "CriticalRate") and 1 or 100
						end
					end
					if Helper.isF5BypassActive() and not isFromExecutor and (self == LocalPlayer or (myChar and self == myChar)) and type(attr) == "string" and not TargetAttributeKeys[attr] then
						local aLow = attr:lower()
						if aLow:find("weapon") or aLow:find("bat") or aLow:find("knife") or aLow:find("tool") or aLow:find("equip") or aLow:find("combat") or aLow:find("hold") then
							return nil
						end
					end
					if not TargetAttributeKeys[attr] then return oldNamecall(self, ...) end
					if (isFromExecutor and State.InternalVfxDepth <= 0 and Ext.getcallingscript() == nil) or isSecurity then return oldNamecall(self, ...) end
					if self == LocalPlayer or (myChar and self == myChar) then
						local skinWType = type(attr) == "string" and attr:match("^SaimaiSkin_(.+)$")
						if skinWType and State.EquippedSkins[skinWType] ~= nil then return State.EquippedSkins[skinWType] end
						local ownedWType = type(attr) == "string" and attr:match("^SaimaiOwnedSkins_(.+)$")
						if ownedWType and SkinReg.AllOwnedStrByWeapon[ownedWType] ~= nil then return SkinReg.AllOwnedStrByWeapon[ownedWType] end
						if attr == "KillFeedSkin" then return State.EquippedSkins[Helper.getActiveWeaponType()] end
					elseif myChar and Helper.isTrackedWeaponModel(self) and self:IsDescendantOf(myChar) then
						local wType = Helper.detectWeaponType(self)
						local sid = State.EquippedSkins[wType]
						if attr == "WeaponSkin" or attr == "Skin" or attr == "SkinId" or attr == "EquippedSkin" or attr == "SaimaiSkin" or attr == ("SaimaiSkin_" .. wType) then
							return sid
						elseif attr == "HitFx" or attr == "SkinHitFx" then
							local fx = Helper.getEquippedHitFx(wType)
							if fx then return fx end
						end
					end
					return oldNamecall(self, ...)
				end

				if method == "GetAttributes" then
					local isPlayerTarget = (self == LocalPlayer or (myChar and self == myChar))
					local wType = (myChar ~= nil and Helper.isTrackedWeaponModel(self) and self:IsDescendantOf(myChar)) and Helper.detectWeaponType(self) or nil
					if not isPlayerTarget and not wType then return oldNamecall(self, ...) end
					if (isFromExecutor and State.InternalVfxDepth <= 0 and Ext.getcallingscript() == nil) or isSecurity then return oldNamecall(self, ...) end
					local res = oldNamecall(self, ...)
					if type(res) == "table" then
						if isPlayerTarget then
							for wt, sid in pairs(State.EquippedSkins) do
								res["SaimaiSkin_" .. wt] = sid
								res["SaimaiOwnedSkins_" .. wt] = SkinReg.AllOwnedStrByWeapon[wt]
							end
						elseif wType then
							local sid = State.EquippedSkins[wType]
							res.WeaponSkin = sid; res.Skin = sid; res.SkinId = sid; res.EquippedSkin = sid; res.SaimaiSkin = sid
							local fx = Helper.getEquippedHitFx(wType)
							if fx then res.HitFx = fx; res.SkinHitFx = fx end
						end
					end
					return res
				end

				if self == Svc.CollectionService then
					if method == "HasTag" then
						local inst, tag = ...
						if Helper.isF5BypassActive() and not isFromExecutor and (inst == LocalPlayer or (myChar and inst == myChar)) and type(tag) == "string" and tag ~= "hk_hakuro" then
							local tLow = tag:lower()
							if tLow:find("weapon") or tLow:find("bat") or tLow:find("knife") or tLow:find("tool") or tLow:find("equip") or tLow:find("combat") then
								return false
							end
						end
						local hakuroTag = (Mods.HakuroConfig and Mods.HakuroConfig.Tag) or "hk_hakuro"
						if (tag ~= "hk_hakuro" and tag ~= hakuroTag) or typeof(inst) ~= "Instance" or State.BypassTagSpoof then return oldNamecall(self, ...) end
						if (isFromExecutor and State.InternalVfxDepth <= 0 and Ext.getcallingscript() == nil) or isSecurity then return false end
						if inst == LocalPlayer or (myChar and inst == myChar) then
							if State.EquippedSkins.bat == "hakuro" or State.EquippedSkins.knife == "hakuro" then return true end
						elseif myChar and Helper.isTrackedWeaponModel(inst) and inst:IsDescendantOf(myChar) then
							local wt = Helper.detectWeaponType(inst)
							if State.EquippedSkins[wt] == "hakuro" then return true end
						end
					end
				end
				return oldNamecall(self, ...)
			end))
		end)
	end
end

--=====================================================================
-- 9. ค้นหาโมเดลสกิน 3D + ฉีดสกินเข้าเซิร์ฟเวอร์
--=====================================================================
task.spawn(function()
	local count = 0
	for _, root in ipairs({ Svc.ReplicatedStorage, Svc.ReplicatedFirst, Svc.Lighting, Svc.StarterPack }) do
		local ok, list = pcall(root.GetDescendants, root)
		if ok and type(list) == "table" then
			for _, obj in ipairs(list) do
				count += 1
				if count % 500 == 0 then task.wait() end
				if obj:IsA("Model") or obj:IsA("BasePart") then Skin3D.TemplatesByName[obj.Name:lower()] = obj end
			end
		end
	end
end)

function Skin3D.toAssetUri(id)
	if not id or id == "" then return nil end
	local s = tostring(id)
	if s:match("^%d+$") then return "rbxassetid://" .. s end
	return s
end

function Skin3D.getOrBuildSkinModel(wType, skinId)
	if not skinId or skinId == "default" then return nil end
	local cacheKey = wType .. ":" .. skinId
	if State.SkinModelCache[cacheKey] then return State.SkinModelCache[cacheKey] end
	local spec = Helper.getWeaponSpec(wType, skinId) or {}
	local meshDataEntry = nil
	if type(Mods.SaimaiWeaponMeshData) == "table" then
		local byW = Mods.SaimaiWeaponMeshData[wType] or (Mods.SaimaiWeaponMeshData.Weapons and Mods.SaimaiWeaponMeshData.Weapons[wType])
		if type(byW) == "table" then meshDataEntry = byW[skinId] or (byW.Skins and byW.Skins[skinId]) end
		if not meshDataEntry then meshDataEntry = Mods.SaimaiWeaponMeshData[skinId] or Mods.SaimaiWeaponMeshData[wType .. "_" .. skinId] end
	end
	local model = nil
	local tplName = spec.TemplateName or (meshDataEntry and meshDataEntry.TemplateName)
	local modelId = spec.ModelId or (meshDataEntry and meshDataEntry.ModelId)
	local meshId = spec.MeshId or (meshDataEntry and meshDataEntry.MeshId)
	local colorMap = spec.ColorMap or spec.TextureID or (meshDataEntry and (meshDataEntry.ColorMap or meshDataEntry.TextureID))
	local baseSize = spec.BaseSize or (meshDataEntry and meshDataEntry.BaseSize)

	if tplName and tplName ~= "" then
		local tpl = Skin3D.TemplatesByName[tplName:lower()] or Svc.ReplicatedStorage:FindFirstChild(tplName, true)
		if tpl then
			model = Instance.new("Model")
			local c = tpl:Clone()
			c.Parent = model
		end
	end
	if not model and modelId and modelId ~= "" and type(game.GetObjects) == "function" then
		local uri = Skin3D.toAssetUri(modelId)
		if uri then
			local ok, objs = pcall(function() return game:GetObjects(uri) end)
			if ok and type(objs) == "table" and objs[1] then
				model = Instance.new("Model")
				objs[1].Parent = model
			end
		end
	end
	if not model and meshId and meshId ~= "" then
		local meshUri = Skin3D.toAssetUri(meshId)
		local texUri = Skin3D.toAssetUri(colorMap)
		local part = Instance.new("Part")
		part.Size = typeof(baseSize) == "Vector3" and baseSize or Vector3.new(0.25, 2.4, 0.25)
		local sm = Instance.new("SpecialMesh")
		sm.MeshType = Enum.MeshType.FileMesh
		sm.MeshId = meshUri
		if texUri then sm.TextureId = texUri end
		sm.Parent = part
		model = Instance.new("Model")
		part.Parent = model
	end
	if model then State.SkinModelCache[cacheKey] = model end
	return model
end

-- ฟังก์ชันยิงสกินเข้าเซิร์ฟเวอร์ (ให้คนอื่นเห็นถ้าเซิร์ฟเวอร์รองรับ)
function Skin3D.injectServerSkin(wType, skinId)
	pcall(function()
		LocalPlayer:SetAttribute("SaimaiSkin_" .. wType, skinId)
		local char = LocalPlayer.Character
		if char then char:SetAttribute("SaimaiSkin_" .. wType, skinId) end
	end)
	for _, rem in ipairs(ServerRemotes.Skin) do
		ServerInjector.fireSafe(rem, wType, skinId)
		ServerInjector.fireSafe(rem, "Equip", wType, skinId)
		ServerInjector.fireSafe(rem, { weapon = wType, skin = skinId, skinId = skinId })
	end
end

--=====================================================================
-- 10. Attachment / สวมสกิน / ซิงก์ VFX
--=====================================================================
function Skin3D.clampSize(vec)
	return Vector3.new(math.min(vec.X, 9.5), math.min(vec.Y, 9.5), math.min(vec.Z, 9.5))
end

do
	local DefaultFrames = {
		bat = {
			Tip = Vector3.new(0, 2.55, 0), Head = Vector3.new(0, 2.05, 0),
			Mid = Vector3.new(0, 1.35, 0), Guard = Vector3.new(0, 0.55, 0),
			Grip = Vector3.new(0, -0.45, 0), ChainA = Vector3.new(0, 1.85, 0),
			ChainB = Vector3.new(0, 0.72, 0),
		},
		knife = {
			Tip = Vector3.new(0, 1.35, 0), Head = Vector3.new(0, 0.95, 0),
			Mid = Vector3.new(0, 0.55, 0), Guard = Vector3.new(0, 0.12, 0),
			Grip = Vector3.new(0, -0.35, 0),
		},
	}
	function Skin3D.ensureWeaponAttachments(targetPart, wType, scale, flipped, hitboxReachMult)
		if not targetPart then return end
		local frames = (Mods.HakuroConfig and Mods.HakuroConfig.WeaponFrames and Mods.HakuroConfig.WeaponFrames[wType]) or DefaultFrames[wType] or DefaultFrames.bat
		if type(frames) ~= "table" then return end
		local reachBoost = math.max(1.0, hitboxReachMult or 1.0)
		local mult = (scale or 1) * (flipped and -1 or 1)
		for attName, pos in pairs(frames) do
			if typeof(pos) == "Vector3" then
				local att = targetPart:FindFirstChild(attName)
				if not att then
					att = Instance.new("Attachment")
					att.Name = attName
					att.Parent = targetPart
					Cache.CustomInstances[att] = true
				end
				local extraY = (attName == "Tip" or attName == "Head" or attName == "Mid") and reachBoost or 1.0
				att.Position = Vector3.new(pos.X * (scale or 1), pos.Y * mult * extraY, pos.Z * (scale or 1))
			end
		end
	end
end

function Skin3D.hideDefaultWeaponParts(weaponModel)
	for _, desc in ipairs(weaponModel:GetDescendants()) do
		if not Cache.CustomInstances[desc] then
			if desc:IsA("Light") and (desc.Parent.Name == "MeshAnchor" or desc.Parent.Name == "VisualMesh" or desc.Parent.Name == "ClientVisualMesh") then
				desc.Enabled = false
			elseif desc:IsA("BasePart") then
				if Cache.OriginalPartTrans[desc] == nil then Cache.OriginalPartTrans[desc] = desc.Transparency end
				if desc.Name == "VisualMesh" then
					desc.Transparency = 0.88
					desc.LocalTransparencyModifier = 0.88
				else
					desc.Transparency = 1
					desc.LocalTransparencyModifier = 1
				end
			end
		end
	end
end

function Skin3D.applySkinToWeapon(weaponModel)
	if not weaponModel then return end
	local wType = Helper.detectWeaponType(weaponModel)
	if not wType then return end
	for _, desc in ipairs(weaponModel:GetDescendants()) do
		if Cache.CustomInstances[desc] then
			Cache.CustomInstances[desc] = nil
			desc:Destroy()
		end
	end
	if wType == "bat" or wType == "knife" then CombatSys.applyWeaponHitbox(weaponModel) end

	local skinId = State.EquippedSkins[wType] or "default"
	Skin3D.injectServerSkin(wType, skinId)

	local anchor = weaponModel:FindFirstChild("MeshAnchor") or weaponModel:FindFirstChild("Handle") or weaponModel:FindFirstChildWhichIsA("BasePart")
	local weaponScale = tonumber(weaponModel:GetAttribute("WeaponScale")) or 1
	local spec = Helper.getWeaponSpec(wType, skinId) or {}
	local specScale = tonumber(spec.MeshScale) or 1
	local finalScale = weaponScale * specScale * (State.ScaleMultiplier[wType] or 1.0)

	if anchor and anchor:IsA("BasePart") then
		Skin3D.ensureWeaponAttachments(anchor, wType, finalScale, State.FlipState[wType], Cfg.CritHitbox)
	end

	if skinId == "default" or not Cfg.SkinSpawner then
		for _, desc in ipairs(weaponModel:GetDescendants()) do
			if not Cache.CustomInstances[desc] then
				if desc:IsA("Light") then
					desc.Enabled = true
				elseif desc:IsA("BasePart") then
					if desc.Name == "VisualMesh" or desc.Name == "ClientVisualMesh" then
						desc.Transparency = Cache.OriginalPartTrans[desc] or 0
						desc.LocalTransparencyModifier = 0
					end
				end
			end
		end
		return
	end

	local skinTemplate = Skin3D.getOrBuildSkinModel(wType, skinId)
	if not skinTemplate or not anchor or not anchor:IsA("BasePart") then return end

	Skin3D.hideDefaultWeaponParts(weaponModel)
	local clone = skinTemplate:Clone()
	local parts, looseEffects = {}, {}
	for _, desc in ipairs(clone:GetDescendants()) do
		if desc:IsA("BasePart") then table.insert(parts, desc)
		elseif desc:IsA("Attachment") or desc:IsA("ParticleEmitter") or desc:IsA("Beam") or desc:IsA("Trail") or desc:IsA("Light") or desc:IsA("Sound") then
			if not desc:FindFirstAncestorWhichIsA("BasePart") then table.insert(looseEffects, desc) end
		end
	end
	if #parts == 0 then clone:Destroy(); return end

	local mainPart, maxVol = parts[1], 0
	for _, p in ipairs(parts) do
		local vol = p.Size.X * p.Size.Y * p.Size.Z
		if vol > maxVol then maxVol = vol; mainPart = p end
	end
	for _, fx in ipairs(looseEffects) do fx.Parent = mainPart end

	local posOffset = typeof(spec.PosOffset) == "Vector3" and spec.PosOffset or Vector3.zero
	local rotDeg = typeof(spec.RotOffsetDeg) == "Vector3" and spec.RotOffsetDeg or Vector3.zero
	local rotCF = CFrame.fromOrientation(math.rad(rotDeg.X), math.rad(rotDeg.Y), math.rad(rotDeg.Z))
	if State.FlipState[wType] then rotCF = rotCF * CFrame.Angles(math.pi, 0, 0) end

	local targetCF = anchor.CFrame * CFrame.new(posOffset) * rotCF
	local mainCF = mainPart.CFrame

	for _, p in ipairs(parts) do
		local origTrans = p.Transparency
		local targetTrans = origTrans < 0.95 and origTrans or 0
		local relCF = mainCF:ToObjectSpace(p.CFrame)
		local scaledRel = CFrame.new(relCF.Position * finalScale) * (relCF - relCF.Position)

		p.Name = "MeshPart"
		Cache.CustomInstances[p] = true
		p.Size = Skin3D.clampSize(p.Size * finalScale)
		local sm = p:FindFirstChildWhichIsA("SpecialMesh")
		if sm and sm.MeshType == Enum.MeshType.FileMesh then sm.Scale = sm.Scale * finalScale end
		for _, sub in ipairs(p:GetDescendants()) do
			Cache.CustomInstances[sub] = true
			if sub:IsA("ParticleEmitter") or sub:IsA("Beam") or sub:IsA("Trail") or sub:IsA("Light") then sub.Enabled = true end
		end
		p.CFrame = targetCF * scaledRel
		p.Anchored = false
		p.CanCollide = false
		p.CanTouch = false
		p.CanQuery = false
		p.Massless = true
		p.Transparency = targetTrans
		p.LocalTransparencyModifier = 0
		p.Parent = weaponModel
		local weld = Instance.new("WeldConstraint")
		Cache.CustomInstances[weld] = true
		weld.Part0 = anchor
		weld.Part1 = p
		weld.Parent = p
	end
	clone:Destroy()
end

function Skin3D.refreshCharacterWeapons()
	local char = LocalPlayer.Character
	if not char then return end
	for _, child in ipairs(char:GetChildren()) do
		if Helper.detectWeaponType(child) then Skin3D.applySkinToWeapon(child) end
	end
end

--=====================================================================
-- 11. เชื่อมอาวุธ / ตัวละคร / F5 Bypass
--=====================================================================
function Skin3D.watchWeaponInstance(weaponModel)
	local wType = Helper.detectWeaponType(weaponModel)
	if not wType then return end
	if weaponModel:IsA("Tool") and not Cache.HookedTools[weaponModel] then
		Cache.HookedTools[weaponModel] = true
		weaponModel.Activated:Connect(function() CombatSys.onWeaponSwingStarted(wType) end)
	end
	local anchor = weaponModel:FindFirstChild("MeshAnchor") or weaponModel:FindFirstChild("Handle") or weaponModel:FindFirstChildWhichIsA("BasePart")
	if anchor and anchor:IsA("BasePart") then
		anchor.Touched:Connect(function(hit)
			if not Swing.Active then return end
			local model = hit and hit:FindFirstAncestorOfClass("Model")
			if model then CombatSys.registerHit(model, hit) end
		end)
	end
	task.wait(0.1)
	Skin3D.applySkinToWeapon(weaponModel)
end

function Skin3D.hookChar(char)
	if not char then return end
	char.ChildAdded:Connect(function(child)
		if Helper.detectWeaponType(child) then Skin3D.watchWeaponInstance(child) end
	end)
	for _, child in ipairs(char:GetChildren()) do
		if Helper.detectWeaponType(child) then task.spawn(Skin3D.watchWeaponInstance, child) end
	end
	local hum = char:FindFirstChildOfClass("Humanoid") or char:WaitForChild("Humanoid", 5)
	if hum then
		hum.Jumping:Connect(function(active)
			if active and TakedownSys.ActiveTrack then TakedownSys.stop() end
		end)
		local animator = hum:FindFirstChildOfClass("Animator") or hum
		animator.AnimationPlayed:Connect(function(track)
			if char ~= LocalPlayer.Character then return end
			if track == TakedownSys.ActiveTrack then return end
			local wType = Helper.getHeldWeaponType()
			if not wType then return end
			local animName = (track.Animation and track.Animation.Name or ""):lower()
			if animName:find("idle") or animName:find("walk") or animName:find("run") or animName:find("jump") or animName:find("fall") or animName:find("equip") then return end
			CombatSys.onWeaponSwingStarted(wType, track.Animation and track.Animation.Name or "")
		end)
	end
end

if LocalPlayer.Character then Skin3D.hookChar(LocalPlayer.Character) end
LocalPlayer.CharacterAdded:Connect(Skin3D.hookChar)

function Skin3D.runVfxTest()
	local char = LocalPlayer.Character
	local hrp = char and char:FindFirstChild("HumanoidRootPart")
	if hrp then
		local wType = Helper.getActiveWeaponType()
		local dummy = Instance.new("Model")
		local dummyPart = Instance.new("Part")
		dummyPart.Name = "HumanoidRootPart"
		dummyPart.Anchored = true
		dummyPart.CanCollide = false
		dummyPart.Transparency = 1
		dummyPart.CFrame = hrp.CFrame * CFrame.new(0, 0, -5)
		dummyPart.Parent = dummy
		dummy.Parent = workspace
		Svc.Debris:AddItem(dummy, 2)
		VfxSys.triggerSwingVFX(wType)
		task.delay(0.18, function() VfxSys.triggerKillVFX(dummyPart.Position, wType, dummy) end)
	end
	Helper.notify("VFX Test", "เทส Swing -> Death เรียบร้อย!")
end

--=====================================================================
-- 12. ระบบฟีเจอร์เพิ่มเติม (ทุกฟังก์ชันฉีดทะลุเซิร์ฟเวอร์)
--=====================================================================
function Feature.getNearestTarget(maxRange, requireLowHp)
	local myChar = LocalPlayer.Character
	local myRoot = myChar and myChar:FindFirstChild("HumanoidRootPart")
	local myHum = myChar and myChar:FindFirstChildOfClass("Humanoid")
	if not myRoot or not myHum or myHum.Health <= 0 then return nil end
	local best, bestDist = nil, maxRange or 30
	for _, plr in ipairs(Svc.Players:GetPlayers()) do
		if plr ~= LocalPlayer and plr.Character and not Helper.isFriend(plr) then
			local tChar = plr.Character
			local tHum = tChar:FindFirstChildOfClass("Humanoid")
			local tRoot = tChar:FindFirstChild("HumanoidRootPart")
			if tHum and tHum.Health > 0 and tRoot then
				if not requireLowHp or tHum.Health <= (tHum.MaxHealth * 0.65) then
					local d = (tRoot.Position - myRoot.Position).Magnitude
					if d < bestDist then bestDist = d; best = tChar end
				end
			end
		end
	end
	return best, bestDist
end

function Feature.faceTarget(targetChar)
	local myChar = LocalPlayer.Character
	local myRoot = myChar and myChar:FindFirstChild("HumanoidRootPart")
	local tRoot = targetChar and targetChar:FindFirstChild("HumanoidRootPart")
	if not myRoot or not tRoot then return end
	myRoot.CFrame = CFrame.lookAt(myRoot.Position, Vector3.new(tRoot.Position.X, myRoot.Position.Y, tRoot.Position.Z))
end

-- พุ่งตัวด้วยฟิสิกส์ที่รีพลิเคตไปยังเซิร์ฟเวอร์ (Network Ownership อยู่ที่ผู้เล่น)
function Feature.serverReplicatedImpulse(dirUnit, speed, duration)
	local myChar = LocalPlayer.Character
	local myRoot = myChar and myChar:FindFirstChild("HumanoidRootPart")
	if not myRoot or dirUnit.Magnitude < 0.05 then return end

	myRoot.AssemblyLinearVelocity = Vector3.new(dirUnit.X * speed, myRoot.AssemblyLinearVelocity.Y, dirUnit.Z * speed)
	local bv = Instance.new("BodyVelocity")
	bv.MaxForce = Vector3.new(1e5, 0, 1e5)
	bv.Velocity = Vector3.new(dirUnit.X * speed, 0, dirUnit.Z * speed)
	bv.Parent = myRoot
	Svc.Debris:AddItem(bv, duration or 0.16)
end

function Feature.lunge(targetChar, dist)
	local myChar = LocalPlayer.Character
	local myRoot = myChar and myChar:FindFirstChild("HumanoidRootPart")
	local tRoot = targetChar and targetChar:FindFirstChild("HumanoidRootPart")
	if not myRoot or not tRoot then return end
	local dir = (tRoot.Position - myRoot.Position)
	dir = Vector3.new(dir.X, 0, dir.Z)
	if dir.Magnitude < 0.1 then return end
	myRoot.CFrame = CFrame.lookAt(myRoot.Position, myRoot.Position + dir.Unit)
	Feature.serverReplicatedImpulse(dir.Unit, math.clamp((dist or 6) * 4.5, 22, 72), 0.16)
end

-- Spin-Boost (หมุนตัวฟาด + ส่งมุมหมุนซิงก์ขึ้นเซิร์ฟเวอร์)
function Feature.spinBoost()
	local char = LocalPlayer.Character
	local hrp = char and char:FindFirstChild("HumanoidRootPart")
	local hum = char and char:FindFirstChildOfClass("Humanoid")
	if not hrp or not hum then return end
	local start = hrp.CFrame
	local t0 = os.clock()
	local dur = 0.25
	hum.AutoRotate = false
	local conn
	conn = Svc.RunService.RenderStepped:Connect(function()
		local a = (os.clock() - t0) / dur
		if a >= 1 or not hrp.Parent then
			if conn then conn:Disconnect() end
			return
		end
		hrp.CFrame = start * CFrame.Angles(0, math.rad(360 * a), 0)
		hrp.AssemblyAngularVelocity = Vector3.new(0, 28, 0)
	end)
	task.delay(dur, function()
		if hrp and hrp.Parent then hrp.AssemblyAngularVelocity = Vector3.zero end
		if hum and hum.Parent then hum.AutoRotate = true end
	end)
end

function Feature.onSwing(wType)
	if Cfg.SpinBoost and wType == "bat" then Feature.spinBoost() end
	if Cfg.EasyEmo and wType == "knife" then
		local t = Feature.getNearestTarget(14)
		if t then
			Feature.faceTarget(t)
			Feature.lunge(t, 6.5)
			-- ฉีดแพ็กเก็ตแทงเข้าเป้าพร้อมพุ่งหมุน
			task.delay(0.06, function()
				CombatSys.injectServerKillPacket(t, t:FindFirstChild("Head"), 2, "knife")
			end)
			local char = LocalPlayer.Character
			local hrp = char and char:FindFirstChild("HumanoidRootPart")
			if hrp then
				local start = hrp.CFrame
				local t0 = os.clock()
				local conn
				conn = Svc.RunService.RenderStepped:Connect(function()
					local a = (os.clock() - t0) / 0.28
					if a >= 1 or not hrp.Parent then
						if conn then conn:Disconnect() end
						return
					end
					hrp.CFrame = start * CFrame.Angles(0, math.rad(540 * a), 0)
				end)
			end
		end
	end
end

function Feature.onTargetDamaged(hum, targetChar)
	if Cfg.AntiStun then
		Feature.clearStunServer()
	end
end

-- Anti Stun ทะลุเซิร์ฟเวอร์ (ปลดสถานะสตัน/ล้มทั้งฝั่ง Client และยิง Remote ปลดสถานะ)
function Feature.clearStunServer()
	local myChar = LocalPlayer.Character
	local myHum = myChar and myChar:FindFirstChildOfClass("Humanoid")
	if not myHum then return end
	myHum.PlatformStand = false
	if myHum:GetState() == Enum.HumanoidStateType.Physics or myHum:GetState() == Enum.HumanoidStateType.Ragdoll then
		myHum:ChangeState(Enum.HumanoidStateType.GettingUp)
	end
	if myHum.WalkSpeed > 0 and myHum.WalkSpeed < 15 then
		myHum.WalkSpeed = 16
	end
	myChar:SetAttribute("Stunned", false)
	myChar:SetAttribute("Ragdoll", false)
	myHum:SetAttribute("Stunned", false)
	for _, rem in ipairs(ServerRemotes.Stamina) do
		local low = rem.Name:lower()
		if low:find("stun") or low:find("ragdoll") or low:find("recover") or low:find("status") then
			ServerInjector.fireSafe(rem, false)
			ServerInjector.fireSafe(rem, "Recover")
		end
	end
end

-- ลูปป้องกันสตันอัตโนมัติ
task.spawn(function()
	while true do
		task.wait(0.15)
		if Cfg.AntiStun then
			Feature.clearStunServer()
		end
	end
end)

-- Auto Dodge (ฉีดแรงพุ่งหลบ + ยิง Remote แดชขึ้นเซิร์ฟเวอร์)
local DodgeCooldown = 0
task.spawn(function()
	while true do
		task.wait(0.08)
		if Cfg.AutoDodge then
			local myChar = LocalPlayer.Character
			local myHum = myChar and myChar:FindFirstChildOfClass("Humanoid")
			if myHum and myHum.Health > 0 then
				local nearest, dist = Feature.getNearestTarget(9.5)
				if nearest and dist and dist < 8.8 and (os.clock() - DodgeCooldown) > 0.50 then
					local tRoot = nearest:FindFirstChild("HumanoidRootPart")
					local myRoot = myChar:FindFirstChild("HumanoidRootPart")
					if tRoot and myRoot then
						local dir = (myRoot.Position - tRoot.Position)
						dir = Vector3.new(dir.X, 0, dir.Z)
						if dir.Magnitude > 0.1 then
							DodgeCooldown = os.clock()
							Feature.serverReplicatedImpulse(dir.Unit, 50, 0.14)
							for _, rem in ipairs(ServerRemotes.Dodge) do
								ServerInjector.fireSafe(rem, dir.Unit)
								ServerInjector.fireSafe(rem, "Dodge", dir.Unit)
							end
						end
					end
				end
			end
		end
	end
end)

-- Anti Head-Crit (บิดองศาร่างกายและคอให้เซิร์ฟเวอร์อัปเดตตำแหน่งหัวหลบแนวฟาด)
task.spawn(function()
	while true do
		task.wait(0.12)
		if Cfg.AntiHeadCrit then
			local myChar = LocalPlayer.Character
			local myRoot = myChar and myChar:FindFirstChild("HumanoidRootPart")
			local myHum = myChar and myChar:FindFirstChildOfClass("Humanoid")
			if myRoot and myHum and myHum.Health > 0 then
				local nearest, dist = Feature.getNearestTarget(8.5)
				if nearest and dist then
					local tRoot = nearest:FindFirstChild("HumanoidRootPart")
					if tRoot then
						local dir = (tRoot.Position - myRoot.Position)
						dir = Vector3.new(dir.X, 0, dir.Z)
						if dir.Magnitude > 0.1 and myHum.MoveDirection.Magnitude < 0.2 then
							local side = Vector3.new(-dir.Unit.Z, 0, dir.Unit.X)
							local evadeDir = (dir.Unit * 0.25 + side * 0.95).Unit
							myRoot.CFrame = CFrame.lookAt(myRoot.Position, myRoot.Position + evadeDir)
						end
					end
				end
			end
		end
	end
end)

-- Infinite Stamina (อัปเดตค่าสตามิน่าทั้ง Client และส่งแพ็กเก็ตฟื้นฟูขึ้นเซิร์ฟเวอร์)
task.spawn(function()
	while true do
		task.wait(0.25)
		if Cfg.InfiniteStamina then
			local myChar = LocalPlayer.Character
			local myHum = myChar and myChar:FindFirstChildOfClass("Humanoid")
			if myHum then
				myHum:SetAttribute("Stamina", 100)
				myHum:SetAttribute("MaxStamina", 100)
				myHum:SetAttribute("StaminaValue", 100)
				if myChar then myChar:SetAttribute("Stamina", 100) end
				if myHum.WalkSpeed > 0 and myHum.WalkSpeed < 16 then myHum.WalkSpeed = 16 end
				for _, rem in ipairs(ServerRemotes.Stamina) do
					local low = rem.Name:lower()
					if low:find("stam") or low:find("energy") then
						ServerInjector.fireSafe(rem, 100)
						ServerInjector.fireSafe(rem, "Refill", 100)
					end
				end
			end
		end
	end
end)

-- Knife Lock (ล็อกเป้า + พุ่งเข้าหา + ฉีดแพ็กเก็ตมีดเข้าเซิร์ฟเวอร์)
local KnifeLockCd = 0
task.spawn(function()
	while true do
		task.wait(0.12)
		if Cfg.KnifeLock then
			local held = Helper.getHeldWeaponType()
			if held == "knife" then
				local t, dist = Feature.getNearestTarget(15, true)
				if t and dist then
					Feature.faceTarget(t)
					if dist > 4.5 and dist < 13 then Feature.lunge(t, dist) end
					if dist <= 7.5 and (os.clock() - KnifeLockCd) > 0.40 then
						KnifeLockCd = os.clock()
						CombatSys.onWeaponSwingStarted("knife", "anti")
						CombatSys.injectServerKillPacket(t, t:FindFirstChild("Head"), 2, "knife")
					end
				end
			end
		end
	end
end)

-- Auto Knife (แทงอัตโนมัติพร้อมฉีดแพ็กเก็ตทะลุเซิร์ฟเวอร์)
local AutoKnifeCd = 0
task.spawn(function()
	while true do
		task.wait(0.10)
		if Cfg.AutoKnife then
			local held = Helper.getHeldWeaponType()
			if held == "knife" and (os.clock() - AutoKnifeCd) > 0.38 then
				local t, dist = Feature.getNearestTarget(9.5)
				if t and dist then
					AutoKnifeCd = os.clock()
					Feature.faceTarget(t)
					CombatSys.onWeaponSwingStarted("knife", "anti")
					CombatSys.injectServerKillPacket(t, t:FindFirstChild("Head"), 2, "knife")
				end
			end
		end
	end
end)

-- Fist & Kick (ฉีดแพ็กเก็ตหมัดและเตะทะลุเซิร์ฟเวอร์ตามระยะที่ตั้งไว้)
function Feature.fistSweep()
	if not Cfg.FistReach then return end
	if Helper.getHeldWeaponType() then return end
	local myChar = LocalPlayer.Character
	local myRoot = myChar and myChar:FindFirstChild("HumanoidRootPart")
	if not myRoot then return end
	local reach = 8.5 * (Cfg.FistReachMult or 1.6)
	local target = Feature.getNearestTarget(reach)
	if not target then return end
	Feature.faceTarget(target)
	local head = target:FindFirstChild("Head")
	local hitPos = head and head.Position or Helper.getTargetRootPosition(target)
	if Cfg.KickLunge and hitPos then
		Feature.lunge(target, 6)
	end
	State.ComboCount += 1
	task.spawn(function()
		CombatSys.injectServerKillPacket(target, head, 2, "fist")
	end)
end

-- Head Camera Lock
local CamLockConn = nil
function Feature.setCamLock(on)
	local cam = workspace.CurrentCamera
	if on then
		if not cam or CamLockConn then return end
		cam.CameraType = Enum.CameraType.Scriptable
		CamLockConn = Svc.RunService.RenderStepped:Connect(function(dt)
			local t = Feature.getNearestTarget(34)
			local myChar = LocalPlayer.Character
			local hrp = myChar and myChar:FindFirstChild("HumanoidRootPart")
			local head = t and t:FindFirstChild("Head")
			if not hrp or not head then return end
			local want = CFrame.lookAt(hrp.Position + Vector3.new(0, 2.2, 0) - (head.Position - hrp.Position).Unit * 7.5, head.Position)
			cam.CFrame = cam.CFrame:Lerp(want, math.clamp(dt * 9, 0, 1))
		end)
	else
		if CamLockConn then CamLockConn:Disconnect(); CamLockConn = nil end
		if cam then cam.CameraType = Enum.CameraType.Custom end
	end
end

-- Streamer Mode
function Feature.applyStreamer(on)
	local char = LocalPlayer.Character
	local hum = char and char:FindFirstChildOfClass("Humanoid")
	if hum then
		hum.DisplayDistanceType = on and Enum.HumanoidDisplayDistanceType.None or Enum.HumanoidDisplayDistanceType.Viewer
	end
	for _, plr in ipairs(Svc.Players:GetPlayers()) do
		if plr ~= LocalPlayer and plr.Character then
			local h = plr.Character:FindFirstChildOfClass("Humanoid")
			if h then
				h.DisplayDistanceType = on and Enum.HumanoidDisplayDistanceType.None or Enum.HumanoidDisplayDistanceType.Viewer
			end
		end
	end
end

--=====================================================================
-- 13. STAR HUB UI LIBRARY (ธีมสีม่วง Neon Violet & โลโก้ STAR HUB หลัก)
--=====================================================================
local StarUi = {}
StarUi.__index = StarUi

do
	local DefaultLogoUrl = "https://raw.githubusercontent.com/wutthiphong-11/Ui/main/starhubbb.jpeg"

	local Theme = {
		MainBg = Color3.fromRGB(25, 20, 34),
		TabBarBg = Color3.fromRGB(18, 14, 26),
		ContentBg = Color3.fromRGB(20, 16, 28),
		PageBg = Color3.fromRGB(29, 23, 40),
		ElementBg = Color3.fromRGB(36, 28, 50),
		ValueBoxBg = Color3.fromRGB(23, 18, 33),
		LogoBg = Color3.fromRGB(21, 17, 30),
		Accent = Color3.fromRGB(158, 92, 248),
		PurpleGlow = Color3.fromRGB(192, 130, 255),
		RedAccent = Color3.fromRGB(220, 75, 110),
		TextWhite = Color3.fromRGB(245, 240, 255),
		TextGray = Color3.fromRGB(150, 138, 172),
		SwitchBg = Color3.fromRGB(240, 234, 252),
	}

	local function Create(className, props, children)
		local inst = Instance.new(className)
		for k, v in pairs(props or {}) do inst[k] = v end
		for _, child in pairs(children or {}) do child.Parent = inst end
		return inst
	end

	local function HttpFetch(url)
		url = url:gsub("https://github%.com/([^/]+)/([^/]+)/blob/", "https://raw.githubusercontent.com/%1/%2/")
		local req = request or http_request or (syn and syn.request) or (http and http.request)
		if req then
			local ok, res = pcall(function() return req({ Url = url, Method = "GET" }) end)
			if ok and res and res.Body and #res.Body > 0 then return res.Body end
		end
		local ok, body = pcall(function() return game:HttpGet(url) end)
		if ok and body and #body > 0 then return body end
		return nil
	end

	local function ResolveLogo(input)
		input = tostring(input or DefaultLogoUrl):gsub("^%s*(.-)%s*$", "%1")
		if input == "" or input == "rbxassetid://YOUR_IMAGE_ID" then input = DefaultLogoUrl end
		if input:match("^%d+$") then return "rbxassetid://" .. input end
		if input:match("^rbxassetid://") or input:match("^rbxasset://") then return input end

		if input:match("^https?://") then
			local getasset = getcustomasset or getsynasset
			local fileName = "starhubbb_logo.jpeg"
			if writefile and getasset then
				local imgData = HttpFetch(input)
				if imgData then pcall(writefile, fileName, imgData) end
				if isfile and isfile(fileName) then
					local okAsset, asset = pcall(getasset, fileName)
					if okAsset and asset then return asset end
				end
			end
		end
		return nil
	end

	local function CreateLogoIcon(parent, size, pos, logoAsset, cornerRadius, isLarge)
		local holder = Create("Frame", {
			Parent = parent,
			BackgroundColor3 = Theme.LogoBg,
			Size = size or UDim2.new(0, 26, 0, 26),
			Position = pos or UDim2.new(1, -38, 0.5, -13),
			ClipsDescendants = true,
		}, {
			Create("UICorner", { CornerRadius = UDim.new(0, cornerRadius or 6) }),
		})

		if logoAsset then
			Create("ImageLabel", {
				Parent = holder,
				BackgroundTransparency = 1,
				Size = UDim2.new(1, 0, 1, 0),
				Image = logoAsset,
				ScaleType = Enum.ScaleType.Fit,
			})
		else
			Create("TextLabel", {
				Parent = holder,
				BackgroundTransparency = 1,
				Size = UDim2.new(1, 0, 1, 0),
				Font = Enum.Font.GothamBlack,
				Text = "S★",
				TextColor3 = Theme.PurpleGlow,
				TextSize = isLarge and 22 or 13,
			})
		end
		return holder
	end

	local function CreateUserIcon(parent)
		local circle = Create("Frame", {
			Parent = parent,
			BackgroundColor3 = Theme.TextWhite,
			Size = UDim2.new(0, 18, 0, 18),
			Position = UDim2.new(0, 12, 0.5, -9),
		}, {
			Create("UICorner", { CornerRadius = UDim.new(1, 0) }),
		})
		Create("Frame", {
			Parent = circle,
			BackgroundColor3 = Theme.ElementBg,
			Size = UDim2.new(0, 6, 0, 6),
			Position = UDim2.new(0.5, -3, 0, 3),
		}, {
			Create("UICorner", { CornerRadius = UDim.new(1, 0) }),
		})
		Create("Frame", {
			Parent = circle,
			BackgroundColor3 = Theme.ElementBg,
			Size = UDim2.new(0, 10, 0, 6),
			Position = UDim2.new(0.5, -5, 0, 10),
		}, {
			Create("UICorner", { CornerRadius = UDim.new(1, 0) }),
		})
		return circle
	end

	function StarUi:create(titleText, creditText, customLogoId)
		titleText = tostring(titleText or "STAR HUB")
		creditText = tostring(creditText or "Powered by\nStarHub")
		local ActiveLogo = ResolveLogo(customLogoId)

		local firstWord, restWords = titleText:match("^(%S+)%s*(.*)$")
		firstWord = (firstWord or titleText):upper()
		restWords = (restWords or ""):upper()

		local guiParent = (gethui and gethui()) or Svc.CoreGui
		pcall(function()
			if guiParent:FindFirstChild("StarHubUI") then guiParent.StarHubUI:Destroy() end
		end)

		local ScreenGui = Create("ScreenGui", {
			Name = "StarHubUI",
			ResetOnSpawn = false,
			ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
			DisplayOrder = 999,
		})
		Cache.CustomInstances[ScreenGui] = true

		local ok = pcall(function() ScreenGui.Parent = guiParent end)
		if not ok then
			ScreenGui.Parent = LocalPlayer:WaitForChild("PlayerGui")
		end

		local MainFrame = Create("Frame", {
			Name = "MainFrame",
			Parent = ScreenGui,
			BackgroundColor3 = Theme.MainBg,
			Position = UDim2.new(0.5, -280, 0.5, -185),
			Size = UDim2.new(0, 560, 0, 370),
			BorderSizePixel = 0,
			Visible = true,
		}, {
			Create("UICorner", { CornerRadius = UDim.new(0, 6) }),
			Create("UIStroke", { Color = Color3.fromRGB(82, 54, 128), Thickness = 1.2 }),
		})

		local OpenToggleBtn = Create("TextButton", {
			Name = "StarHubOpenButton",
			Parent = ScreenGui,
			BackgroundColor3 = Theme.LogoBg,
			Position = UDim2.new(0, 20, 0.25, 0),
			Size = UDim2.new(0, 54, 0, 54),
			AutoButtonColor = false,
			Text = "",
			ClipsDescendants = true,
		}, {
			Create("UICorner", { CornerRadius = UDim.new(0, 12) }),
			Create("UIStroke", { Color = Theme.PurpleGlow, Thickness = 1.8 }),
		})

		CreateLogoIcon(OpenToggleBtn, UDim2.new(1, 0, 1, 0), UDim2.new(0, 0, 0, 0), ActiveLogo, 12, true)

		do
			local btnDragging = false
			local btnMoved = false
			local btnDragStart, btnStartPos

			OpenToggleBtn.InputBegan:Connect(function(input)
				if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
					btnDragging = true
					btnMoved = false
					btnDragStart = input.Position
					btnStartPos = OpenToggleBtn.Position
				end
			end)

			Svc.UserInputService.InputChanged:Connect(function(input)
				if btnDragging and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
					local delta = input.Position - btnDragStart
					if delta.Magnitude > 6 then btnMoved = true end
					if btnMoved then
						OpenToggleBtn.Position = UDim2.new(
							btnStartPos.X.Scale, btnStartPos.X.Offset + delta.X,
							btnStartPos.Y.Scale, btnStartPos.Y.Offset + delta.Y
						)
					end
				end
			end)

			Svc.UserInputService.InputEnded:Connect(function(input)
				if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
					if btnDragging then
						btnDragging = false
						if not btnMoved then
							MainFrame.Visible = not MainFrame.Visible
							Svc.TweenService:Create(OpenToggleBtn, TweenInfo.new(0.1), { Size = UDim2.new(0, 48, 0, 48) }):Play()
							task.delay(0.1, function()
								Svc.TweenService:Create(OpenToggleBtn, TweenInfo.new(0.15), { Size = UDim2.new(0, 54, 0, 54) }):Play()
							end)
						end
					end
				end
			end)
		end

		local TopBar = Create("Frame", {
			Name = "TopBar",
			Parent = MainFrame,
			BackgroundTransparency = 1,
			Size = UDim2.new(1, 0, 0, 38),
		})

		Create("TextLabel", {
			Parent = TopBar,
			BackgroundTransparency = 1,
			Position = UDim2.new(0, 14, 0, 0),
			Size = UDim2.new(0, 340, 1, 0),
			Font = Enum.Font.GothamBold,
			RichText = true,
			Text = string.format(
				'<font color="rgb(245,240,255)">%s</font> <font color="rgb(192,130,255)">%s</font>  <font color="rgb(140,126,165)" size="12">[ RightControl ]</font>',
				firstWord, restWords
			),
			TextSize = 15,
			TextXAlignment = Enum.TextXAlignment.Left,
		})

		Create("TextLabel", {
			Parent = TopBar,
			BackgroundTransparency = 1,
			Position = UDim2.new(1, -152, 0, 2),
			Size = UDim2.new(0, 106, 1, -4),
			Font = Enum.Font.GothamMedium,
			Text = creditText,
			TextColor3 = Theme.PurpleGlow,
			TextSize = 11,
			TextXAlignment = Enum.TextXAlignment.Right,
			TextYAlignment = Enum.TextYAlignment.Center,
		})

		CreateLogoIcon(TopBar, UDim2.new(0, 26, 0, 26), UDim2.new(1, -38, 0.5, -13), ActiveLogo, 6, false)

		local dragging, dragInput, dragStart, startPos
		TopBar.InputBegan:Connect(function(input)
			if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
				dragging = true
				dragStart = input.Position
				startPos = MainFrame.Position
				input.Changed:Connect(function()
					if input.UserInputState == Enum.UserInputState.End then dragging = false end
				end)
			end
		end)
		TopBar.InputChanged:Connect(function(input)
			if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then
				dragInput = input
			end
		end)
		Svc.UserInputService.InputChanged:Connect(function(input)
			if input == dragInput and dragging then
				local delta = input.Position - dragStart
				MainFrame.Position = UDim2.new(
					startPos.X.Scale, startPos.X.Offset + delta.X,
					startPos.Y.Scale, startPos.Y.Offset + delta.Y
				)
			end
		end)

		Svc.UserInputService.InputBegan:Connect(function(input, gameProcessed)
			if not gameProcessed and input.KeyCode == Enum.KeyCode.RightControl then
				MainFrame.Visible = not MainFrame.Visible
			end
		end)

		local TabBar = Create("Frame", {
			Name = "TabBar",
			Parent = MainFrame,
			BackgroundColor3 = Theme.TabBarBg,
			Position = UDim2.new(0, 12, 0, 40),
			Size = UDim2.new(1, -24, 0, 30),
		}, {
			Create("UICorner", { CornerRadius = UDim.new(0, 6) }),
			Create("UIStroke", { Color = Color3.fromRGB(58, 40, 90), Thickness = 1 }),
			Create("UIPadding", { PaddingLeft = UDim.new(0, 14), PaddingRight = UDim.new(0, 14) }),
			Create("UIListLayout", {
				FillDirection = Enum.FillDirection.Horizontal,
				SortOrder = Enum.SortOrder.LayoutOrder,
				Padding = UDim.new(0, 16),
				VerticalAlignment = Enum.VerticalAlignment.Center,
			}),
		})

		local ContentHolder = Create("Frame", {
			Name = "ContentHolder",
			Parent = MainFrame,
			BackgroundColor3 = Theme.ContentBg,
			Position = UDim2.new(0, 12, 0, 78),
			Size = UDim2.new(1, -24, 1, -90),
		}, {
			Create("UICorner", { CornerRadius = UDim.new(0, 6) }),
		})

		local WindowObj = { Tabs = {}, FirstTab = true, MainFrame = MainFrame }

		function WindowObj:Menu(menuName)
			menuName = tostring(menuName or "Menu")

			local TabBtn = Create("TextButton", {
				Parent = TabBar,
				BackgroundTransparency = 1,
				AutomaticSize = Enum.AutomaticSize.X,
				Size = UDim2.new(0, 0, 1, 0),
				Font = Enum.Font.GothamBold,
				Text = menuName,
				TextColor3 = WindowObj.FirstTab and Theme.PurpleGlow or Theme.TextGray,
				TextSize = 13,
			})

			local MenuContainer = Create("Frame", {
				Name = menuName .. "_Container",
				Parent = ContentHolder,
				BackgroundTransparency = 1,
				Size = UDim2.new(1, 0, 1, 0),
				Visible = WindowObj.FirstTab,
			}, {
				Create("UIPadding", {
					PaddingTop = UDim.new(0, 10),
					PaddingBottom = UDim.new(0, 10),
					PaddingLeft = UDim.new(0, 10),
					PaddingRight = UDim.new(0, 10),
				}),
				Create("UIListLayout", {
					FillDirection = Enum.FillDirection.Horizontal,
					SortOrder = Enum.SortOrder.LayoutOrder,
					Padding = UDim.new(0, 10),
				}),
			})

			table.insert(WindowObj.Tabs, { Button = TabBtn, Container = MenuContainer })
			WindowObj.FirstTab = false

			TabBtn.MouseButton1Click:Connect(function()
				for _, tab in ipairs(WindowObj.Tabs) do
					tab.Container.Visible = false
					tab.Button.TextColor3 = Theme.TextGray
				end
				MenuContainer.Visible = true
				TabBtn.TextColor3 = Theme.PurpleGlow
			end)

			local MenuObj = {}

			function MenuObj:Page()
				local PageCard = Create("Frame", {
					Name = "PageCard",
					Parent = MenuContainer,
					BackgroundColor3 = Theme.PageBg,
					Size = UDim2.new(0.49, 0, 1, 0),
				}, {
					Create("UICorner", { CornerRadius = UDim.new(0, 8) }),
					Create("UIStroke", { Color = Color3.fromRGB(54, 38, 84), Thickness = 1 }),
				})

				local Scroll = Create("ScrollingFrame", {
					Parent = PageCard,
					BackgroundTransparency = 1,
					Size = UDim2.new(1, -4, 1, -8),
					Position = UDim2.new(0, 0, 0, 4),
					CanvasSize = UDim2.new(0, 0, 0, 0),
					AutomaticCanvasSize = Enum.AutomaticSize.Y,
					ScrollBarThickness = 3,
					ScrollBarImageColor3 = Theme.Accent,
					BorderSizePixel = 0,
				}, {
					Create("UIPadding", {
						PaddingTop = UDim.new(0, 8),
						PaddingBottom = UDim.new(0, 8),
						PaddingLeft = UDim.new(0, 10),
						PaddingRight = UDim.new(0, 10),
					}),
					Create("UIListLayout", {
						SortOrder = Enum.SortOrder.LayoutOrder,
						Padding = UDim.new(0, 8),
					}),
				})

				local PageObj = {}

				function PageObj:Label(text)
					return Create("TextLabel", {
						Parent = Scroll,
						BackgroundTransparency = 1,
						Size = UDim2.new(1, 0, 0, 22),
						Font = Enum.Font.GothamBold,
						Text = tostring(text or "Label"),
						TextColor3 = Theme.PurpleGlow,
						TextSize = 13,
						TextXAlignment = Enum.TextXAlignment.Left,
						TextTruncate = Enum.TextTruncate.AtEnd,
					})
				end

				function PageObj:Button(text, arg2, callback)
					if type(arg2) == "function" then callback = arg2 end
					callback = callback or function() end

					local Btn = Create("TextButton", {
						Parent = Scroll,
						BackgroundColor3 = Theme.ElementBg,
						Size = UDim2.new(1, 0, 0, 34),
						AutoButtonColor = false,
						Text = "",
					}, {
						Create("UICorner", { CornerRadius = UDim.new(0, 6) }),
						Create("UIStroke", { Color = Theme.Accent, Thickness = 1.2 }),
					})

					local BtnLabel = Create("TextLabel", {
						Parent = Btn,
						BackgroundTransparency = 1,
						Position = UDim2.new(0, 10, 0, 0),
						Size = UDim2.new(1, -20, 1, 0),
						Font = Enum.Font.GothamMedium,
						Text = tostring(text or "Button"),
						TextColor3 = Theme.PurpleGlow,
						TextSize = 12,
						TextTruncate = Enum.TextTruncate.AtEnd,
					})

					Btn.MouseButton1Click:Connect(function()
						Svc.TweenService:Create(Btn, TweenInfo.new(0.1), { BackgroundColor3 = Color3.fromRGB(58, 42, 84) }):Play()
						task.delay(0.1, function()
							Svc.TweenService:Create(Btn, TweenInfo.new(0.15), { BackgroundColor3 = Theme.ElementBg }):Play()
						end)
						task.spawn(callback)
					end)

					return {
						Button = Btn,
						SetText = function(newText) BtnLabel.Text = tostring(newText) end,
						SetActive = function(isActive)
							Btn.BackgroundColor3 = isActive and Color3.fromRGB(64, 40, 98) or Theme.ElementBg
							BtnLabel.TextColor3 = isActive and Theme.TextWhite or Theme.PurpleGlow
						end,
					}
				end

				function PageObj:Toggle(text, arg2, defaultState, arg4, callback)
					if type(arg2) == "function" then
						callback = arg2
						defaultState = false
					elseif type(defaultState) == "function" then
						callback = defaultState
						defaultState = false
					elseif type(arg4) == "function" then
						callback = arg4
					end

					local state = (defaultState == true)
					callback = callback or function() end

					local ToggleBtn = Create("TextButton", {
						Parent = Scroll,
						BackgroundColor3 = Theme.ElementBg,
						Size = UDim2.new(1, 0, 0, 35),
						AutoButtonColor = false,
						Text = "",
					}, {
						Create("UICorner", { CornerRadius = UDim.new(0, 6) }),
					})

					local Stroke = Create("UIStroke", {
						Parent = ToggleBtn,
						Color = state and Theme.Accent or Theme.RedAccent,
						Thickness = 1.2,
					})

					CreateUserIcon(ToggleBtn)

					Create("TextLabel", {
						Parent = ToggleBtn,
						BackgroundTransparency = 1,
						Position = UDim2.new(0, 36, 0, 0),
						Size = UDim2.new(1, -82, 1, 0),
						Font = Enum.Font.GothamMedium,
						Text = tostring(text or "Toggle"),
						TextColor3 = Theme.TextWhite,
						TextSize = 12,
						TextXAlignment = Enum.TextXAlignment.Left,
						TextTruncate = Enum.TextTruncate.AtEnd,
					})

					local SwitchTrack = Create("Frame", {
						Parent = ToggleBtn,
						BackgroundColor3 = state and Theme.Accent or Color3.fromRGB(56, 46, 74),
						Position = UDim2.new(1, -42, 0.5, -8),
						Size = UDim2.new(0, 32, 0, 16),
					}, {
						Create("UICorner", { CornerRadius = UDim.new(1, 0) }),
					})

					local SwitchKnob = Create("Frame", {
						Parent = SwitchTrack,
						BackgroundColor3 = Theme.SwitchBg,
						Position = state and UDim2.new(1, -14, 0.5, -6) or UDim2.new(0, 2, 0.5, -6),
						Size = UDim2.new(0, 12, 0, 12),
					}, {
						Create("UICorner", { CornerRadius = UDim.new(1, 0) }),
					})

					local function setState(val, silent)
						state = (val == true)
						Svc.TweenService:Create(Stroke, TweenInfo.new(0.15), { Color = state and Theme.Accent or Theme.RedAccent }):Play()
						Svc.TweenService:Create(SwitchTrack, TweenInfo.new(0.15), { BackgroundColor3 = state and Theme.Accent or Color3.fromRGB(56, 46, 74) }):Play()
						Svc.TweenService:Create(SwitchKnob, TweenInfo.new(0.15), {
							Position = state and UDim2.new(1, -14, 0.5, -6) or UDim2.new(0, 2, 0.5, -6),
						}):Play()
						if not silent then task.spawn(callback, state) end
					end

					ToggleBtn.MouseButton1Click:Connect(function()
						setState(not state, false)
					end)

					return { Set = setState, Get = function() return state end }
				end

				function PageObj:Slider(text, min, max, defaultVal, callback, formatFn)
					min = min or 0
					max = max or 100
					local cur = math.clamp(defaultVal or min, min, max)
					callback = callback or function() end

					local Box = Create("Frame", {
						Parent = Scroll,
						BackgroundColor3 = Theme.ElementBg,
						Size = UDim2.new(1, 0, 0, 48),
					}, {
						Create("UICorner", { CornerRadius = UDim.new(0, 6) }),
						Create("UIStroke", { Color = Color3.fromRGB(58, 40, 90), Thickness = 1 }),
					})

					Create("TextLabel", {
						Parent = Box,
						BackgroundTransparency = 1,
						Position = UDim2.new(0, 10, 0, 5),
						Size = UDim2.new(1, -68, 0, 16),
						Font = Enum.Font.GothamMedium,
						Text = tostring(text or "Slider"),
						TextColor3 = Theme.TextWhite,
						TextSize = 11,
						TextXAlignment = Enum.TextXAlignment.Left,
						TextTruncate = Enum.TextTruncate.AtEnd,
					})

					local ValBox = Create("Frame", {
						Parent = Box,
						BackgroundColor3 = Theme.ValueBoxBg,
						Position = UDim2.new(1, -56, 0, 4),
						Size = UDim2.new(0, 46, 0, 18),
					}, {
						Create("UICorner", { CornerRadius = UDim.new(0, 4) }),
					})

					local ValLbl = Create("TextLabel", {
						Parent = ValBox,
						BackgroundTransparency = 1,
						Size = UDim2.new(1, 0, 1, 0),
						Font = Enum.Font.GothamBold,
						Text = formatFn and formatFn(cur) or tostring(cur),
						TextColor3 = Theme.PurpleGlow,
						TextSize = 10,
					})

					local HitArea = Create("TextButton", {
						Parent = Box,
						BackgroundTransparency = 1,
						Position = UDim2.new(0, 10, 0, 26),
						Size = UDim2.new(1, -20, 0, 16),
						Text = "",
					})

					local Track = Create("Frame", {
						Parent = HitArea,
						BackgroundColor3 = Theme.ValueBoxBg,
						Position = UDim2.new(0, 0, 0.5, -2),
						Size = UDim2.new(1, 0, 0, 4),
					}, {
						Create("UICorner", { CornerRadius = UDim.new(1, 0) }),
					})

					local alpha0 = (cur - min) / math.max(max - min, 1)
					local Fill = Create("Frame", {
						Parent = Track,
						BackgroundColor3 = Theme.Accent,
						Size = UDim2.new(alpha0, 0, 1, 0),
					}, {
						Create("UICorner", { CornerRadius = UDim.new(1, 0) }),
					})

					local Knob = Create("Frame", {
						Parent = Track,
						BackgroundColor3 = Theme.SwitchBg,
						AnchorPoint = Vector2.new(0.5, 0.5),
						Position = UDim2.new(alpha0, 0, 0.5, 0),
						Size = UDim2.new(0, 11, 0, 11),
					}, {
						Create("UICorner", { CornerRadius = UDim.new(1, 0) }),
					})

					local function setVal(v, silent)
						v = math.clamp(math.floor(v + 0.5), min, max)
						cur = v
						local a = (v - min) / math.max(max - min, 1)
						ValLbl.Text = formatFn and formatFn(v) or tostring(v)
						Fill.Size = UDim2.new(a, 0, 1, 0)
						Knob.Position = UDim2.new(a, 0, 0.5, 0)
						if not silent then task.spawn(callback, v) end
					end

					local sliding = false
					local function updateFromInput(input)
						local rel = math.clamp((input.Position.X - Track.AbsolutePosition.X) / math.max(Track.AbsoluteSize.X, 1), 0, 1)
						setVal(min + (max - min) * rel, false)
					end

					HitArea.InputBegan:Connect(function(input)
						if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
							sliding = true
							updateFromInput(input)
						end
					end)
					Svc.UserInputService.InputChanged:Connect(function(input)
						if sliding and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
							updateFromInput(input)
						end
					end)
					Svc.UserInputService.InputEnded:Connect(function(input)
						if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
							sliding = false
						end
					end)

					return { Set = setVal, Get = function() return cur end }
				end

				return PageObj
			end

			return MenuObj
		end

		return WindowObj
	end
end

--=====================================================================
-- 14. ประกอบเมนูทั้งหมดลง STAR HUB UI
--=====================================================================
local function buildStarHubUI()
	local Win = StarUi:create("STAR HUB", "Saimai Town\nServer Inject")

	-- แท็บ 1: Bat (ไม้พลู)
	local batMenu = Win:Menu("Bat")
	local batLeft = batMenu:Page()
	local batRight = batMenu:Page()

	batLeft:Label("Bat Server Inject")
	local tCrit = batLeft:Toggle("New Critical [F1]", Cfg.CritEnabled, function(v)
		Cfg.CritEnabled = v
		BatCombatConfig.Crit100InstantKill = v
	end)
	local sHitbox = batLeft:Slider("Crit Hitbox (x)", 10, 30, math.floor(Cfg.CritHitbox * 10 + 0.5), function(v)
		Cfg.CritHitbox = v / 10
		BatCombatConfig.HitboxMultiplier = Cfg.CritHitbox
		Skin3D.refreshCharacterWeapons()
	end, function(v) return string.format("%.1fx", v / 10) end)

	local sCritRate = batLeft:Slider("Crit Rate (%)", 0, 100, Cfg.CritRate, function(v)
		Cfg.CritRate = v
	end, function(v) return v .. "%" end)

	local tSpin = batLeft:Toggle("Bat Spin-Boost", Cfg.SpinBoost, function(v)
		Cfg.SpinBoost = v
	end)
	local tRevive = batLeft:Toggle("Close Revive (ตัดชุบเซิร์ฟ)", Cfg.CloseRevive, function(v)
		Cfg.CloseRevive = v
	end)
	local tHeadMag = batLeft:Toggle("Bat Head Magnet", Cfg.BatHeadMagnet, function(v)
		Cfg.BatHeadMagnet = v
		BatCombatConfig.ForceHeadshot = v
	end)
	local tCamLock = batLeft:Toggle("Head Camera Lock", Cfg.HeadCamLock, function(v)
		Cfg.HeadCamLock = v
		Feature.setCamLock(v)
	end)

	batRight:Label("Bat Swing Mode")
	local modeBtns = {}
	local modes = {
		{ "auto", "Auto Swing (อัตโนมัติ)" },
		{ "anti", "Anti Swing" },
		{ "short0", "Short0 Swing" },
		{ "walkattack", "Walk Attack" },
		{ "runattack", "Run Attack" },
	}
	for _, m in ipairs(modes) do
		local b
		b = batRight:Button(m[2], function()
			Cfg.SwingMode = m[1]
			if m[1] ~= "auto" then Cfg.SmartCombat = false end
			for id, btnObj in pairs(modeBtns) do btnObj.SetActive(id == m[1]) end
			Helper.notify("Bat Inject", "โหมดฟาดเซิร์ฟ: " .. m[2])
		end)
		b.SetActive(Cfg.SwingMode == m[1])
		modeBtns[m[1]] = b
	end

	batRight:Label("Bat Skins [F6]")
	local batSkinBtns = {}
	for _, sid in ipairs(SkinReg.WeaponOrders.bat or { "default" }) do
		local b = batRight:Button(Helper.getSkinDisplayName("bat", sid), function()
			State.EquippedSkins.bat = sid
			Skin3D.refreshCharacterWeapons()
			if State.updateUIState then State.updateUIState() end
		end)
		batSkinBtns[sid] = b
	end

	-- แท็บ 2: Knife (มีดปากฉลาม)
	local knifeMenu = Win:Menu("Knife")
	local knifeLeft = knifeMenu:Page()
	local knifeRight = knifeMenu:Page()

	knifeLeft:Label("Knife Server Inject")
	local tKnifeLock = knifeLeft:Toggle("Knife Lock (ล็อกเป้าเซิร์ฟ)", Cfg.KnifeLock, function(v)
		Cfg.KnifeLock = v
	end)
	local tForceExec = knifeLeft:Toggle("Force Exec (บังคับท่าหนัก)", Cfg.ForceExec, function(v)
		Cfg.ForceExec = v
	end)
	local tEasyEmo = knifeLeft:Toggle("Easy Emo (พุ่งหมุนแทง)", Cfg.EasyEmo, function(v)
		Cfg.EasyEmo = v
	end)
	local tAutoKnife = knifeLeft:Toggle("Auto Knife (แทงอัตโนมัติ)", Cfg.AutoKnife, function(v)
		Cfg.AutoKnife = v
	end)
	local tTakedown = knifeLeft:Toggle("Knife Takedown [F11]", KnifeTakedownConfig.Enabled, function(v)
		KnifeTakedownConfig.Enabled = v
		if not v then TakedownSys.stop() end
	end)
	local btnCycleEmote = knifeLeft:Button("ท่า Takedown: " .. TakedownSys.getActiveEntry().name, function()
		if #TakedownSys.EmoteList > 0 then
			TakedownSys.EmoteIndex = (TakedownSys.EmoteIndex % #TakedownSys.EmoteList) + 1
			KnifeTakedownConfig.SelectedEmoteKey = TakedownSys.EmoteList[TakedownSys.EmoteIndex].key
		end
		if State.updateUIState then State.updateUIState() end
		Helper.notify("ท่า Takedown", TakedownSys.getActiveEntry().name)
	end)

	knifeRight:Label("Knife Skins [F7]")
	local knifeSkinBtns = {}
	for _, sid in ipairs(SkinReg.WeaponOrders.knife or { "default" }) do
		local b = knifeRight:Button(Helper.getSkinDisplayName("knife", sid), function()
			State.EquippedSkins.knife = sid
			Skin3D.refreshCharacterWeapons()
			if State.updateUIState then State.updateUIState() end
		end)
		knifeSkinBtns[sid] = b
	end

	-- แท็บ 3: Fist & Kick (หมัดและเตะ)
	local fistMenu = Win:Menu("Fist & Kick")
	local fistLeft = fistMenu:Page()
	local fistRight = fistMenu:Page()

	fistLeft:Label("Unarmed Server Inject")
	local tFistReach = fistLeft:Toggle("Fist Reach (ฉีดระยะต่อย)", Cfg.FistReach, function(v)
		Cfg.FistReach = v
	end)
	local sFistMult = fistLeft:Slider("Reach Multiplier", 10, 30, math.floor(Cfg.FistReachMult * 10 + 0.5), function(v)
		Cfg.FistReachMult = v / 10
	end, function(v) return string.format("%.1fx", v / 10) end)
	local tKickLunge = fistLeft:Toggle("Kick Lunge (พุ่งเตะเซิร์ฟ)", Cfg.KickLunge, function(v)
		Cfg.KickLunge = v
	end)

	fistRight:Label("วิธีใช้งาน")
	fistRight:Label("1. เปิด Fist Reach")
	fistRight:Label("2. เก็บอาวุธให้มือเปล่า")
	fistRight:Label("3. คลิกซ้ายเพื่อฉีดหมัด/เตะ")

	-- แท็บ 4: Defense & Utility
	local defMenu = Win:Menu("Defense")
	local defLeft = defMenu:Page()
	local defRight = defMenu:Page()

	defLeft:Label("Defense Server Sync")
	local tAntiHead = defLeft:Toggle("Anti Head-Crit", Cfg.AntiHeadCrit, function(v)
		Cfg.AntiHeadCrit = v
	end)
	local tAutoDodge = defLeft:Toggle("Auto Dodge (หลบเซิร์ฟ)", Cfg.AutoDodge, function(v)
		Cfg.AutoDodge = v
	end)
	local tInfStam = defLeft:Toggle("Infinite Stamina", Cfg.InfiniteStamina, function(v)
		Cfg.InfiniteStamina = v
	end)
	local tAntiStun = defLeft:Toggle("Anti Stun (ปลดสตันเซิร์ฟ)", Cfg.AntiStun, function(v)
		Cfg.AntiStun = v
		if v then Feature.clearStunServer() end
	end)
	local tSmartCombat = defLeft:Toggle("Smart Combat", Cfg.SmartCombat, function(v)
		Cfg.SmartCombat = v
	end)

	defRight:Label("Visuals & Utility")
	local tSkinSpawn = defRight:Toggle("3D Skin Spawner", Cfg.SkinSpawner, function(v)
		Cfg.SkinSpawner = v
		Skin3D.refreshCharacterWeapons()
	end)
	local tIgnoreFriends = defRight:Toggle("Ignore Friends", Cfg.IgnoreFriends, function(v)
		Cfg.IgnoreFriends = v
	end)
	local tStreamer = defRight:Toggle("Streamer Mode", Cfg.StreamerMode, function(v)
		Cfg.StreamerMode = v
		Feature.applyStreamer(v)
	end)
	defRight:Button("Refresh Weapons & Hitbox", function()
		Skin3D.refreshCharacterWeapons()
		Helper.notify("รีเฟรชอาวุธ", "อัปเดตสกินและ Hitbox เรียบร้อย")
	end)
	defRight:Button("VFX Test [F10]", function()
		Skin3D.runVfxTest()
	end)

	-- แท็บ 5: Settings
	local setMenu = Win:Menu("Settings")
	local setLeft = setMenu:Page()
	local setRight = setMenu:Page()

	setLeft:Label("Controls & Reset")
	setLeft:Button("ซ่อน/เปิด UI [RightControl]", function()
		Win.MainFrame.Visible = not Win.MainFrame.Visible
	end)
	setLeft:Button("กลับด้านอาวุธ 180° [F8]", function()
		State.FlipState.bat = not State.FlipState.bat
		State.FlipState.knife = not State.FlipState.knife
		Skin3D.refreshCharacterWeapons()
		Helper.notify("กลับด้านอาวุธ", State.FlipState.bat and "หมุน 180° แล้ว" or "ปกติ")
	end)
	setLeft:Button("รีเซ็ต Hitbox (1.85x)", function()
		Cfg.CritHitbox = 1.85
		BatCombatConfig.HitboxMultiplier = 1.85
		sHitbox.Set(19, true)
		Skin3D.refreshCharacterWeapons()
	end)
	setLeft:Button("รีเซ็ตสกินทั้งหมด", function()
		for wType in pairs(State.EquippedSkins) do State.EquippedSkins[wType] = "default" end
		Skin3D.refreshCharacterWeapons()
		if State.updateUIState then State.updateUIState() end
	end)
	setLeft:Button("ปิดทุกฟีเจอร์ (Panic)", function()
		Cfg.CritEnabled = false; BatCombatConfig.Crit100InstantKill = false
		Cfg.SpinBoost = false; Cfg.CloseRevive = false
		Cfg.KnifeLock = false; Cfg.ForceExec = false; Cfg.EasyEmo = false; Cfg.AutoKnife = false
		Cfg.FistReach = false; Cfg.KickLunge = false
		Cfg.AntiHeadCrit = false; Cfg.AutoDodge = false; Cfg.InfiniteStamina = false; Cfg.AntiStun = false
		Cfg.SmartCombat = false; Cfg.HeadCamLock = false
		Feature.setCamLock(false)
		TakedownSys.stop()
		if State.updateUIState then State.updateUIState() end
		Helper.notify("Panic", "ปิดทุกฟีเจอร์แล้ว")
	end)

	setRight:Label("Hotkeys (คีย์ลัด)")
	setRight:Label("F1 : เปิด/ปิด คริ 100%")
	setRight:Label("F3 : ปรับระยะ Hitbox")
	setRight:Label("F6 : เปลี่ยนสกินไม้พลู")
	setRight:Label("F7 : เปลี่ยนสกินมีด")
	setRight:Label("F8 : กลับด้านอาวุธ 180°")
	setRight:Label("F9 : ปรับขนาดอาวุธ")
	setRight:Label("F10 : ทดสอบเอฟเฟกต์ VFX")
	setRight:Label("F11 : เปิด/ปิด Takedown")
	setRight:Label("RightCtrl : ซ่อน/แสดงเมนู")

	State.updateUIState = function()
		tCrit.Set(Cfg.CritEnabled, true)
		sHitbox.Set(math.floor(Cfg.CritHitbox * 10 + 0.5), true)
		sCritRate.Set(Cfg.CritRate, true)
		tSpin.Set(Cfg.SpinBoost, true)
		tRevive.Set(Cfg.CloseRevive, true)
		tHeadMag.Set(Cfg.BatHeadMagnet, true)
		tCamLock.Set(Cfg.HeadCamLock, true)

		tKnifeLock.Set(Cfg.KnifeLock, true)
		tForceExec.Set(Cfg.ForceExec, true)
		tEasyEmo.Set(Cfg.EasyEmo, true)
		tAutoKnife.Set(Cfg.AutoKnife, true)
		tTakedown.Set(KnifeTakedownConfig.Enabled, true)
		btnCycleEmote.SetText("ท่า Takedown: " .. TakedownSys.getActiveEntry().name)

		tFistReach.Set(Cfg.FistReach, true)
		sFistMult.Set(math.floor(Cfg.FistReachMult * 10 + 0.5), true)
		tKickLunge.Set(Cfg.KickLunge, true)

		tAntiHead.Set(Cfg.AntiHeadCrit, true)
		tAutoDodge.Set(Cfg.AutoDodge, true)
		tInfStam.Set(Cfg.InfiniteStamina, true)
		tAntiStun.Set(Cfg.AntiStun, true)
		tSmartCombat.Set(Cfg.SmartCombat, true)
		tSkinSpawn.Set(Cfg.SkinSpawner, true)
		tIgnoreFriends.Set(Cfg.IgnoreFriends, true)
		tStreamer.Set(Cfg.StreamerMode, true)

		for sid, btnObj in pairs(batSkinBtns) do
			btnObj.SetActive(State.EquippedSkins.bat == sid)
		end
		for sid, btnObj in pairs(knifeSkinBtns) do
			btnObj.SetActive(State.EquippedSkins.knife == sid)
		end
	end
	State.updateUIState()
end

xpcall(buildStarHubUI, function(err)
	warn("[STAR HUB UI Error]:", err)
end)

--=====================================================================
-- 15. คีย์ลัดทั้งหมด (F1, F3, F5-F11 + คลิกโจมตี)
--=====================================================================
Svc.UserInputService.InputBegan:Connect(function(input, gp)
	if input.KeyCode == Enum.KeyCode.F5 then
		if not Svc.UserInputService:GetFocusedTextBox() then Helper.triggerF5BypassWindow(0.45) end
		return
	end
	if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
		local held = Helper.getHeldWeaponType()
		if held then
			CombatSys.onWeaponSwingStarted(held)
		else
			Feature.fistSweep()
		end
		return
	end
	if gp then return end
	if input.KeyCode == Enum.KeyCode.F1 then
		Cfg.CritEnabled = not Cfg.CritEnabled
		BatCombatConfig.Crit100InstantKill = Cfg.CritEnabled
		if State.updateUIState then State.updateUIState() end
		Helper.notify("New Critical [F1]", Cfg.CritEnabled and "เปิด" or "ปิด")
	elseif input.KeyCode == Enum.KeyCode.F3 then
		State.HitboxStepIdx = (State.HitboxStepIdx % #State.HitboxSteps) + 1
		Cfg.CritHitbox = State.HitboxSteps[State.HitboxStepIdx]
		BatCombatConfig.HitboxMultiplier = Cfg.CritHitbox
		Skin3D.refreshCharacterWeapons()
		if State.updateUIState then State.updateUIState() end
		Helper.notify("Crit Hitbox [F3]", "ระยะปะทะ x" .. tostring(Cfg.CritHitbox))
	elseif input.KeyCode == Enum.KeyCode.F6 then
		local list = SkinReg.WeaponOrders.bat
		State.OrderIdx.bat = (State.OrderIdx.bat % #list) + 1
		State.EquippedSkins.bat = list[State.OrderIdx.bat]
		Skin3D.refreshCharacterWeapons()
		if State.updateUIState then State.updateUIState() end
		Helper.notify("สกินไม้พลู", Helper.getSkinDisplayName("bat", State.EquippedSkins.bat))
	elseif input.KeyCode == Enum.KeyCode.F7 then
		local list = SkinReg.WeaponOrders.knife
		State.OrderIdx.knife = (State.OrderIdx.knife % #list) + 1
		State.EquippedSkins.knife = list[State.OrderIdx.knife]
		Skin3D.refreshCharacterWeapons()
		if State.updateUIState then State.updateUIState() end
		Helper.notify("สกินปากฉลาม", Helper.getSkinDisplayName("knife", State.EquippedSkins.knife))
	elseif input.KeyCode == Enum.KeyCode.F8 then
		State.FlipState.bat = not State.FlipState.bat
		State.FlipState.knife = not State.FlipState.knife
		Skin3D.refreshCharacterWeapons()
		Helper.notify("กลับด้านอาวุธ", State.FlipState.bat and "หมุน 180° แล้ว" or "ปกติ")
	elseif input.KeyCode == Enum.KeyCode.F9 then
		State.ScaleMultiplier.bat = State.ScaleMultiplier.bat >= 1.4 and 0.8 or (math.floor((State.ScaleMultiplier.bat + 0.2) * 10 + 0.5) / 10)
		State.ScaleMultiplier.knife = State.ScaleMultiplier.bat
		Skin3D.refreshCharacterWeapons()
		Helper.notify("ขนาดอาวุธ", "x" .. tostring(State.ScaleMultiplier.bat))
	elseif input.KeyCode == Enum.KeyCode.F10 then
		Skin3D.runVfxTest()
	elseif input.KeyCode == Enum.KeyCode.F11 then
		KnifeTakedownConfig.Enabled = not KnifeTakedownConfig.Enabled
		if not KnifeTakedownConfig.Enabled then TakedownSys.stop() end
		if State.updateUIState then State.updateUIState() end
		Helper.notify("Knife Takedown [F11]", KnifeTakedownConfig.Enabled and "เปิด" or "ปิด")
	end
end)

BatCombatConfig.HitboxMultiplier = Cfg.CritHitbox
Helper.notify("STAR HUB Server Inject", "ระบบฉีดแพ็กเก็ตทะลุเซิร์ฟเวอร์ทุกฟังก์ชันพร้อมใช้งาน")
