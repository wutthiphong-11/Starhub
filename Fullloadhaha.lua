-- STAR HUB | Complete 3D Skin, Anti-Freeze Bypass, Bat Combat (100% Crit) & Knife Takedown (อีโมร้อย)
-- ยืนยันชื่อผู้สังหารจาก KillFeed / Killer Tag ก่อนเล่นเอฟเฟกต์ตอนตีตาย + กดตีแล้วออกท่า Knife Takedown / Finisher ทันที

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local ReplicatedFirst = game:GetService("ReplicatedFirst")
local Lighting = game:GetService("Lighting")
local StarterPack = game:GetService("StarterPack")
local SoundService = game:GetService("SoundService")
local AssetService = game:GetService("AssetService")
local UserInputService = game:GetService("UserInputService")
local GuiService = game:GetService("GuiService")
local StarterGui = game:GetService("StarterGui")
local CollectionService = game:GetService("CollectionService")
local CoreGui = game:GetService("CoreGui")
local Debris = game:GetService("Debris")
local TweenService = game:GetService("TweenService")

local LocalPlayer = Players.LocalPlayer
local PlayerScripts = LocalPlayer:FindFirstChild("PlayerScripts") or LocalPlayer:WaitForChild("PlayerScripts", 10)
local Shared = ReplicatedStorage:WaitForChild("Shared", 10)
local RainbowUI = ReplicatedStorage:WaitForChild("RainbowUI", 10)
local SaimaiUI = ReplicatedStorage:WaitForChild("SaimaiUI", 10)

local _newcclosure = type(newcclosure) == "function" and newcclosure or function(f) return f end
local _checkcaller = type(checkcaller) == "function" and checkcaller or function() return false end
local _getcallingscript = type(getcallingscript) == "function" and getcallingscript or function() return nil end
local _hookfunction = type(hookfunction) == "function" and hookfunction or nil
local _hookmetamethod = type(hookmetamethod) == "function" and hookmetamethod or nil
local _getconnections = type(getconnections) == "function" and getconnections or nil
local _firesignal = type(firesignal) == "function" and firesignal or nil
local _firetouchinterest = type(firetouchinterest) == "function" and firetouchinterest or nil
local _getupvalues = (type(debug) == "table" and type(debug.getupvalues) == "function") and debug.getupvalues or nil
local _setupvalue = (type(debug) == "table" and type(debug.setupvalue) == "function") and debug.setupvalue or nil
local _getconstants = (type(debug) == "table" and type(debug.getconstants) == "function") and debug.getconstants or nil
local _debuginfo = (type(debug) == "table" and type(debug.info) == "function") and debug.info or nil
local _iscclosure = type(iscclosure) == "function" and iscclosure or function() return false end

-- ============================================================================
-- 0. ตั้งค่าโหมดต่อสู้ไม้ตี (Bat Combat), ไม้คริ 100%, Knife Takedown (อีโมร้อย) & เอฟเฟกต์
-- ============================================================================
local BatCombatConfig = {
	HitboxMultiplier = 1.45,   -- ขยายระยะปะทะด้วย Part ล่องหน (ไม่แก้ Size จริง) | กด F3 สลับ 1.0 / 1.45 / 1.8 / 2.2
	SwingSpeed = 1.25,         -- ความเร็วฟาดไม้ 1.25x | กด F4 สลับ 1.0 / 1.25 / 1.45
	SoftLockEnabled = true,    -- ช่วยหันหน้าเข้าหาศัตรูใกล้สุดตอนกดตี | กด F2 เปิด/ปิด
	SoftLockRange = 12.0,      -- ระยะล็อกเป้าอัตโนมัติ (Studs)
	Crit100InstantKill = true, -- ไม้คริ 100% ตีโดนยังไงก็ตาย | กด F1 เปิด/ปิด
	CritBurstHits = 8,         -- จำนวนฮิตคริซ้อนต่อการตีโดน 1 ครั้ง (1-15)
	ForceHeadshot = true,      -- บังคับจุดปะทะเข้าหัว (Head) เพื่อติดตัวคูณคริสูงสุด
}

local KnifeTakedownConfig = {
	Enabled = true,            -- เปิดใช้งาน Knife Takedown / Knife Finisher (อีโมร้อย) | กด F11 เปิด/ปิด
	TriggerOnSwing = true,     -- กดตีปุ๊บอีโมปั๊บ (ออกท่าทันทีที่กดโจมตี)
	TriggerOnHit = true,       -- ตีโดนเป้าหมายแล้วออกท่าทันที
	RequireKnife = false,      -- false = กดตีด้วยอาวุธไหนก็อีโมให้เลย, true = เฉพาะตอนถือปากฉลาม (SaimaiKnife)
	AutoFaceTarget = true,     -- หันหน้าล็อกเป้าเข้าหาศัตรูใกล้สุดก่อนเล่นท่า Takedown
	TargetRange = 12.0,        -- ระยะตรวจจับเป้าหมายใกล้สุด (Studs)
	Cooldown = 0.35,           -- คูลดาวน์กันท่ารัวซ้อน (วินาที)
	AutoStopDelay = 1.6,       -- เวลาเล่นท่าก่อนยกเลิกอัตโนมัติ (วินาที, 0 = เล่นจนจบ/กระโดดยกเลิก)
	SelectedEmoteKey = "auto", -- "auto" = ค้นหา Knife Takedown / Knife Finisher อัตโนมัติ
}

local DeathHitVfxConfig = {
	UseHitVfxOnDeath = true,     -- นำเอฟเฟกต์ตอนตี (Hit VFX) มาเล่นตอนเป้าหมายตายแล้ว
	DisableHitVfxOnAlive = true, -- ปิดเอฟเฟกต์ตอนตีขณะที่เป้าหมายยังไม่ตาย
	KeepKillFinisher = false,    -- ปรับเป็น true หากต้องการให้เล่น KillAudio/Finisher เดิมควบคู่ไปด้วย
}

local InternalVfxDepth = 0
local InternalEmoteDepth = 0
local BypassTagSpoof = false
local F5BypassExpireTime = 0
local LastKillVfxTime = 0
local LastSwingTime = 0
local LastSwingWeapon = "bat"
local LastTakedownTime = 0
local ComboCount = 0
local LastComboTime = 0

local EquippedSkins = { bat = "default", knife = "default" }
local FlipState = { bat = false, knife = false }
local ScaleMultiplier = { bat = 1.0, knife = 1.0 }
local SkinModelCache = {}
local updateUIState = nil

-- Weak Tables สำหรับซ่อน Instance และค่าเดิมโดยไม่ทิ้ง Attribute บนวัตถุจริง (0 Footprint)
local CustomInstances = setmetatable({}, { __mode = "k" })
local OriginalPartTrans = setmetatable({}, { __mode = "k" })
local TouchForwardCooldown = setmetatable({}, { __mode = "k" })
local CritBurstCooldown = setmetatable({}, { __mode = "k" })
local RemoteBurstCooldown = setmetatable({}, { __mode = "k" })

local NativeFiredStamp = {
	attack = 0,
	impact = 0,
	skinHitFx = 0,
	audio = 0,
	finisher = 0,
}

local RecentAttackedTargets = setmetatable({}, { __mode = "k" })
local VerifiedKillTargets = setmetatable({}, { __mode = "k" }) -- ยืนยันแล้วว่าชื่อเราฆ่าเป้าหมายนี้จริง
local PendingDeathRecords = setmetatable({}, { __mode = "k" }) -- บันทึกจุดตายชั่วคราวรอ KillFeed ยืนยันชื่อ
local HitVfxCooldown = setmetatable({}, { __mode = "k" })
local KillVfxCooldown = setmetatable({}, { __mode = "k" })

local function isF5BypassActive()
	return os.clock() < F5BypassExpireTime
end

local function triggerF5BypassWindow(duration)
	F5BypassExpireTime = math.max(F5BypassExpireTime, os.clock() + (duration or 0.45))
end

-- ============================================================================
-- 1. โหลดโมดูลหลัก + ปิดเฉพาะ KillBorder/Vignette (เว้น KillFeed ไว้)
-- ============================================================================
local WeaponSkins = (RainbowUI and RainbowUI:FindFirstChild("WeaponSkins") and require(RainbowUI.WeaponSkins))
	or (Shared and Shared:FindFirstChild("WeaponSkins") and require(Shared.WeaponSkins))
local SkinData = SaimaiUI and SaimaiUI:FindFirstChild("Pages") and SaimaiUI.Pages:FindFirstChild("Skin")
	and SaimaiUI.Pages.Skin:FindFirstChild("SkinData") and require(SaimaiUI.Pages.Skin.SkinData)

local SkinHitFx = nil
local FivemSkinFx = nil
local KillFeedSkins = nil
local SaimaiWeaponMeshData = nil
local FinisherPlayer = nil
local ExtraFinisherModules = {}
local BlockedBorderTextures = {}

-- โมดูลระบบ Emote / MotorPlayer สำหรับ Knife Takedown (อีโมร้อย)
local EmoteCatalog = nil
local SaimaiEmoteMenuMod = nil
local SaimaiMotorPlayer = nil
local SaimaiAnimPack = nil
local SaimaiPackKnife = nil

local function collectBorderTexturesFromTable(tbl, visited)
	if type(tbl) ~= "table" then return end
	visited = visited or {}
	if visited[tbl] then return end
	visited[tbl] = true

	for k, v in pairs(tbl) do
		local kLow = tostring(k):lower()
		if type(v) == "string" then
			if kLow:find("border") or kLow:find("vignette") or kLow:find("flash") or kLow:find("overlay") then
				BlockedBorderTextures[v] = true
				local numId = v:match("(%d+)")
				if numId then
					BlockedBorderTextures["rbxassetid://" .. numId] = true
				end
			end
		elseif type(v) == "table" then
			collectBorderTexturesFromTable(v, visited)
		end
	end
end

pcall(function()
	local fxMod = (RainbowUI and RainbowUI:FindFirstChild("SkinHitFx"))
		or (Shared and Shared:FindFirstChild("RainbowUI") and Shared.RainbowUI:FindFirstChild("SkinHitFx"))
	if fxMod and fxMod:IsA("ModuleScript") then
		SkinHitFx = require(fxMod)
		collectBorderTexturesFromTable(SkinHitFx)
	end

	local fivemMod = RainbowUI and RainbowUI:FindFirstChild("FivemSkinFx")
	if fivemMod and fivemMod:IsA("ModuleScript") then
		FivemSkinFx = require(fivemMod)
		collectBorderTexturesFromTable(FivemSkinFx)
	end

	local kfSkinsMod = (RainbowUI and RainbowUI:FindFirstChild("KillFeedSkins"))
		or (Shared and Shared:FindFirstChild("KillFeedSkins"))
	if kfSkinsMod and kfSkinsMod:IsA("ModuleScript") then
		KillFeedSkins = require(kfSkinsMod)
	end

	local meshDataMod = ReplicatedStorage:FindFirstChild("SaimaiWeaponMeshData", true)
	if meshDataMod and meshDataMod:IsA("ModuleScript") then
		SaimaiWeaponMeshData = require(meshDataMod)
	end

	local ccfFolder = ReplicatedStorage:FindFirstChild("CursedChainFinisher")
	if ccfFolder then
		local fpMod = ccfFolder:FindFirstChild("FinisherPlayer")
		if fpMod and fpMod:IsA("ModuleScript") then
			FinisherPlayer = require(fpMod)
			collectBorderTexturesFromTable(FinisherPlayer)
		end
		for _, desc in ipairs(ccfFolder:GetDescendants()) do
			if desc:IsA("ModuleScript") and desc ~= fpMod then
				local ok, m = pcall(require, desc)
				if ok and type(m) == "table" then
					table.insert(ExtraFinisherModules, m)
					collectBorderTexturesFromTable(m)
				end
			end
		end
	end

	-- โหลดโมดูล EmoteCatalog / SaimaiMotorPlayer / SaimaiPack_Knife
	local ecMod = ReplicatedStorage:FindFirstChild("EmoteCatalog", true)
		or (PlayerScripts and PlayerScripts:FindFirstChild("EmoteCatalog", true))
	if ecMod and ecMod:IsA("ModuleScript") then
		local ok, m = pcall(require, ecMod)
		if ok and type(m) == "table" then
			EmoteCatalog = m
		end
	end

	local emMenuMod = (PlayerScripts and PlayerScripts:FindFirstChild("SaimaiEmoteMenu", true))
		or ReplicatedStorage:FindFirstChild("SaimaiEmoteMenu", true)
	if emMenuMod and emMenuMod:IsA("ModuleScript") then
		local ok, m = pcall(require, emMenuMod)
		if ok and type(m) == "table" then
			SaimaiEmoteMenuMod = m
		end
	end

	local mpMod = ReplicatedStorage:FindFirstChild("SaimaiMotorPlayer", true)
		or (PlayerScripts and PlayerScripts:FindFirstChild("SaimaiMotorPlayer", true))
	if mpMod and mpMod:IsA("ModuleScript") then
		local ok, m = pcall(require, mpMod)
		if ok and type(m) == "table" then
			SaimaiMotorPlayer = m
		end
	end

	local apMod = ReplicatedStorage:FindFirstChild("SaimaiAnimPack", true)
	if apMod and apMod:IsA("ModuleScript") then
		local ok, m = pcall(require, apMod)
		if ok and type(m) == "table" then
			SaimaiAnimPack = m
		end
	end

	local kpMod = ReplicatedStorage:FindFirstChild("SaimaiPack_Knife", true)
	if kpMod and kpMod:IsA("ModuleScript") then
		local ok, m = pcall(require, kpMod)
		if ok and type(m) == "table" then
			SaimaiPackKnife = m
		end
	end
end)

local HakuroRoot = ReplicatedStorage:FindFirstChild("HAKURO_VFX")
local HakuroConfig = nil
local HakuroSoundConfig = nil
local HakuroModules = {}
local UniqueHakuroModules = {}
local HookedBorderClosures = setmetatable({}, { __mode = "k" })

local function neuterClosure(fn)
	if type(fn) ~= "function" or not _hookfunction or HookedBorderClosures[fn] then return end
	HookedBorderClosures[fn] = true
	pcall(function()
		_hookfunction(fn, _newcclosure(function() end))
	end)
end

local function disableBorderModule(mod)
	if type(mod) ~= "table" then return end
	for _, resetName in ipairs({ "hide", "stop", "clear", "reset", "destroy" }) do
		if type(mod[resetName]) == "function" then
			pcall(mod[resetName])
		end
	end
	for k, fn in pairs(mod) do
		if type(fn) == "function" then
			local low = tostring(k):lower()
			if low ~= "hide" and low ~= "stop" and low ~= "clear" and low ~= "reset" and low ~= "destroy" then
				neuterClosure(fn)
				mod[k] = function() end
			end
		end
	end
end

local function unlockModuleUpvalues(tbl, visited)
	if type(tbl) ~= "table" or not _getupvalues or not _setupvalue then return end
	visited = visited or {}
	if visited[tbl] then return end
	visited[tbl] = true

	for _, v in pairs(tbl) do
		if type(v) == "function" then
			local ok, uvs = pcall(_getupvalues, v)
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
					elseif type(uv) == "function" and _debuginfo then
						local src = tostring(_debuginfo(uv, "s") or ""):lower()
						local fname = tostring(_debuginfo(uv, "n") or ""):lower()
						if src:find("border") or src:find("vignette") or fname:find("border") or fname:find("vignette") then
							neuterClosure(uv)
							pcall(_setupvalue, v, idx, function() end)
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
			unlockModuleUpvalues(v, visited)
		end
	end
end

pcall(function()
	if HakuroRoot then
		local cfgMod = HakuroRoot:FindFirstChild("Config") and HakuroRoot.Config:FindFirstChild("VFXConfig")
		if cfgMod and cfgMod:IsA("ModuleScript") then
			HakuroConfig = require(cfgMod)
			collectBorderTexturesFromTable(HakuroConfig)
			if type(HakuroConfig) == "table" and type(HakuroConfig.Enabled) == "table" then
				HakuroConfig.Enabled.Passive = true
				HakuroConfig.Enabled.Attack = true
				HakuroConfig.Enabled.Hit = true
				HakuroConfig.Enabled.Kill = true
				HakuroConfig.Enabled.Audio = true
				if HakuroConfig.Enabled.Combo ~= nil then HakuroConfig.Enabled.Combo = true end
				HakuroConfig.Enabled.KillBorder = false
				for k in pairs(HakuroConfig.Enabled) do
					local low = tostring(k):lower()
					if low:find("border") or low:find("vignette") or low:find("flash") then
						HakuroConfig.Enabled[k] = false
					end
				end
			end
		end

		local sndCfgMod = HakuroRoot:FindFirstChild("Config") and HakuroRoot.Config:FindFirstChild("SoundConfig")
		if sndCfgMod and sndCfgMod:IsA("ModuleScript") then
			HakuroSoundConfig = require(sndCfgMod)
		end

		local modulePaths = {
			AudioCore = { "Audio", "AudioCore" },
			WeaponAudio = { "Audio", "WeaponAudio" },
			CombatAudio = { "Audio", "CombatAudio" },
			KillAudio = { "Audio", "KillAudio" },
			Passive = { "Effects", "PassiveWeaponEffects" },
			Attack = { "Effects", "AttackEffects" },
			Combo = { "Effects", "ComboEffects" },
			Impact = { "Effects", "ImpactEffects" },
			KillFeed = { "UI", "KillFeed" },
			KillBorder = { "UI", "KillBorder" },
		}

		local seenModTable = {}
		for key, path in pairs(modulePaths) do
			local cur = HakuroRoot
			for _, seg in ipairs(path) do
				cur = cur and cur:FindFirstChild(seg)
			end
			if cur and cur:IsA("ModuleScript") then
				local ok, mod = pcall(require, cur)
				if ok and type(mod) == "table" then
					HakuroModules[key] = mod
					if key == "KillBorder" then
						disableBorderModule(mod)
					else
						unlockModuleUpvalues(mod)
						if not seenModTable[mod] then
							seenModTable[mod] = true
							table.insert(UniqueHakuroModules, mod)
						end
						if type(mod.preload) == "function" then pcall(mod.preload) end
						if type(mod.start) == "function" then pcall(mod.start) end
					end
				end
			end
		end

		local uiFolder = HakuroRoot:FindFirstChild("UI")
		if uiFolder then
			for _, child in ipairs(uiFolder:GetDescendants()) do
				if child:IsA("ModuleScript") then
					local low = child.Name:lower()
					if low:find("border") or low:find("vignette") or low:find("flash") then
						local ok, uiMod = pcall(require, child)
						if ok and type(uiMod) == "table" then
							disableBorderModule(uiMod)
						end
					end
				end
			end
		end
	end
end)

unlockModuleUpvalues(SkinHitFx)
unlockModuleUpvalues(FivemSkinFx)
unlockModuleUpvalues(FinisherPlayer)
for _, m in ipairs(ExtraFinisherModules) do
	unlockModuleUpvalues(m)
end

-- ============================================================================
-- 2. บล็อกกรอบจอ/ขอบมืด + ล้าง BlurEffect ค้าง
-- ============================================================================
local LockedBorderObjects = setmetatable({}, { __mode = "k" })

local function isProtectedGameGui(inst)
	if CustomInstances[inst] then
		return true
	end
	local pgui = LocalPlayer:FindFirstChildOfClass("PlayerGui")
	local saimaiGui = pgui and pgui:FindFirstChild("SaimaiUI")
	if saimaiGui and (inst == saimaiGui or inst:IsDescendantOf(saimaiGui)) then
		return true
	end
	local low = inst.Name:lower()
	if low:find("hud") or low:find("hotbar") or low:find("inventory") or low:find("skin")
		or low:find("menu") or low:find("feed") or low:find("chat") or low:find("notify")
		or low:find("health") or low:find("status") or low:find("topbar") or low:find("emote") then
		return true
	end
	return false
end

local function isScreenBorderGuiObject(inst)
	if typeof(inst) ~= "Instance" or not inst:IsA("GuiObject") then return false end
	if isProtectedGameGui(inst) then return false end

	local low = inst.Name:lower()
	local parentLow = inst.Parent and inst.Parent.Name:lower() or ""

	if low:find("killborder") or low:find("hakuroborder") or low:find("screenborder")
		or low:find("killvignette") or low:find("hitvignette") or low:find("bloodvignette")
		or low:find("vignette") or low:find("killflash") or low:find("screenflash")
		or parentLow:find("killborder") or parentLow:find("hakuroborder") or parentLow:find("vignette") then
		return true
	end

	if (inst:IsA("ImageLabel") or inst:IsA("ImageButton")) and inst.Image ~= "" then
		if BlockedBorderTextures[inst.Image] then
			return true
		end
	end

	return false
end

local function lockOutBorderGui(inst)
	if not inst or not inst.Parent then return end
	if inst:IsA("GuiObject") then
		inst.Visible = false
		if inst:IsA("ImageLabel") or inst:IsA("ImageButton") then
			inst.ImageTransparency = 1
		end
		if not LockedBorderObjects[inst] then
			LockedBorderObjects[inst] = true
			inst:GetPropertyChangedSignal("Visible"):Connect(function()
				if inst.Visible then
					inst.Visible = false
				end
			end)
		end
	end
end

local WatchedPostEffects = setmetatable({}, { __mode = "k" })

local function isKillPostEffect(eff)
	if not eff or not eff.Parent then return false end
	local low = eff.Name:lower()
	if low:find("kill") or low:find("hit") or low:find("finisher") or low:find("hakuro") or low:find("blood") or low:find("damage") or low:find("fx") then
		return true
	end
	return (os.clock() - LastKillVfxTime) <= 2.2
end

local function watchPostEffect(eff)
	if not eff or WatchedPostEffects[eff] then return end
	if not (eff:IsA("BlurEffect") or eff:IsA("ColorCorrectionEffect")) then return end
	WatchedPostEffects[eff] = true

	local function suppressIfKill()
		if isKillPostEffect(eff) then
			eff.Enabled = false
			if eff:IsA("BlurEffect") then
				eff.Size = 0
			end
		end
	end

	suppressIfKill()
	eff:GetPropertyChangedSignal("Enabled"):Connect(function()
		if eff.Enabled then
			suppressIfKill()
		end
	end)
	if eff:IsA("BlurEffect") then
		eff:GetPropertyChangedSignal("Size"):Connect(function()
			if eff.Size > 0 then
				suppressIfKill()
			end
		end)
	end
end

local function clearKillScreenEffects()
	pcall(function()
		local pgui = LocalPlayer:FindFirstChildOfClass("PlayerGui")
		if pgui then
			for _, desc in ipairs(pgui:GetDescendants()) do
				if isScreenBorderGuiObject(desc) then
					lockOutBorderGui(desc)
				end
			end
		end

		local containers = { Lighting }
		if workspace.CurrentCamera then
			table.insert(containers, workspace.CurrentCamera)
		end
		for _, root in ipairs(containers) do
			for _, child in ipairs(root:GetChildren()) do
				if child:IsA("BlurEffect") or child:IsA("ColorCorrectionEffect") then
					watchPostEffect(child)
					if isKillPostEffect(child) then
						child.Enabled = false
						if child:IsA("BlurEffect") then
							child.Size = 0
						end
					end
				end
			end
		end
	end)
end

for _, child in ipairs(Lighting:GetChildren()) do
	watchPostEffect(child)
end
Lighting.ChildAdded:Connect(function(child)
	watchPostEffect(child)
	if (os.clock() - LastKillVfxTime) <= 2.2 and (child:IsA("ColorCorrectionEffect") or child:IsA("BlurEffect")) then
		child.Enabled = false
		if child:IsA("BlurEffect") then child.Size = 0 end
		task.defer(function()
			if child and child.Parent then child:Destroy() end
		end)
	end
end)

local function hookCameraEffects(cam)
	if not cam then return end
	for _, child in ipairs(cam:GetChildren()) do
		watchPostEffect(child)
	end
	cam.ChildAdded:Connect(function(child)
		watchPostEffect(child)
		if (os.clock() - LastKillVfxTime) <= 2.2 and (child:IsA("ColorCorrectionEffect") or child:IsA("BlurEffect")) then
			child.Enabled = false
			if child:IsA("BlurEffect") then child.Size = 0 end
			task.defer(function()
				if child and child.Parent then child:Destroy() end
			end)
		end
	end)
end

if workspace.CurrentCamera then
	hookCameraEffects(workspace.CurrentCamera)
end
workspace:GetPropertyChangedSignal("CurrentCamera"):Connect(function()
	if workspace.CurrentCamera then
		hookCameraEffects(workspace.CurrentCamera)
	end
end)

local function notify(title, text)
	pcall(function()
		StarterGui:SetCore("SendNotification", {
			Title = title,
			Text = text,
			Duration = 2.5,
		})
	end)
end

-- ============================================================================
-- 3. Dynamic Skin Registry + O(1) Cached ClientGuard Detector + ตัวเช็กชื่อผู้เล่น
-- ============================================================================
local WeaponOrders = {
	bat = { "default", "firered", "purple", "y2k", "chicken", "stlsaimai", "shadowchain", "hakuro" },
	knife = { "default", "firered", "purple", "y2k", "hakuro" },
}
local WeaponModelNameToType = {
	SaimaiBat = "bat",
	SaimaiKnife = "knife",
}
local AllOwnedStrByWeapon = {}
local KnownSkinKeywordsMap = {
	firered = true, purple = true, y2k = true, chicken = true,
	stlsaimai = true, shadowchain = true, cursedchain = true, hakuro = true,
}

if WeaponSkins and type(WeaponSkins.Weapons) == "table" then
	for wType, wData in pairs(WeaponSkins.Weapons) do
		EquippedSkins[wType] = EquippedSkins[wType] or "default"
		FlipState[wType] = FlipState[wType] or false
		ScaleMultiplier[wType] = ScaleMultiplier[wType] or 1.0

		if type(wData.ModelName) == "string" and wData.ModelName ~= "" then
			WeaponModelNameToType[wData.ModelName] = wType
		end
		if type(wData.ToolName) == "string" and wData.ToolName ~= "" then
			WeaponModelNameToType[wData.ToolName] = wType
		end

		local list = {}
		local seen = {}
		if type(wData.Order) == "table" then
			for _, sid in ipairs(wData.Order) do
				if not seen[sid] then
					seen[sid] = true
					table.insert(list, sid)
				end
			end
		end
		if type(wData.Skins) == "table" then
			for sid, spec in pairs(wData.Skins) do
				if not seen[sid] then
					seen[sid] = true
					table.insert(list, sid)
				end
				if sid ~= "default" then
					KnownSkinKeywordsMap[tostring(sid):lower()] = true
				end
				if type(spec) == "table" then
					for _, field in ipairs({ "HitFx", "Vfx", "Fx", "TemplateName" }) do
						if type(spec[field]) == "string" and spec[field] ~= "" and spec[field] ~= "default" then
							KnownSkinKeywordsMap[spec[field]:lower()] = true
						end
					end
				end
			end
		end
		if #list > 0 then
			WeaponOrders[wType] = list
			AllOwnedStrByWeapon[wType] = table.concat(list, ",")
		end
	end
end

for wType, list in pairs(WeaponOrders) do
	if not AllOwnedStrByWeapon[wType] then
		AllOwnedStrByWeapon[wType] = table.concat(list, ",")
	end
end

local KnownSkinKeywords = {}
for kw in pairs(KnownSkinKeywordsMap) do
	table.insert(KnownSkinKeywords, kw)
end

local function detectWeaponType(obj)
	if not obj or not (obj:IsA("Model") or obj:IsA("Tool")) then return nil end
	return WeaponModelNameToType[obj.Name]
end

local function hasAnyCustomSkin()
	for _, sid in pairs(EquippedSkins) do
		if sid and sid ~= "default" then
			return true
		end
	end
	return false
end

local CallerSecurityCache = setmetatable({}, { __mode = "k" })
local SecurityKeywords = { "clientguard", "guard", "anticheat", "detect", "security", "tamper" }

local function isGameSecurityCaller(caller)
	if typeof(caller) ~= "Instance" then
		return false
	end
	local cached = CallerSecurityCache[caller]
	if cached ~= nil then
		return cached
	end
	local low = caller.Name:lower()
	for _, kw in ipairs(SecurityKeywords) do
		if low:find(kw, 1, true) then
			CallerSecurityCache[caller] = true
			return true
		end
	end
	CallerSecurityCache[caller] = false
	return false
end

local function stripRichText(str)
	if type(str) ~= "string" then return "" end
	return (str:gsub("<[^>]+>", ""))
end

local function escapeLuaPattern(str)
	return (str:gsub("([%(%)%.%%%+%-%*%?%[%]%^%$])", "%%%1"))
end

local function findExactTokenPos(cleanText, token)
	if type(cleanText) ~= "string" or type(token) ~= "string" or token == "" then
		return nil
	end
	local escaped = escapeLuaPattern(token)
	local searchFrom = 1
	while true do
		local s, e = cleanText:find(escaped, searchFrom)
		if not s then break end
		local prevCh = s > 1 and cleanText:sub(s - 1, s - 1) or ""
		local nextCh = e < #cleanText and cleanText:sub(e + 1, e + 1) or ""
		local validPrev = (prevCh == "") or (prevCh:match("[%s%[%]:%-%>%<%(%)•|/,]") ~= nil)
		local validNext = (nextCh == "") or (nextCh:match("[%s%[%]:%-%>%<%(%)•|/,]") ~= nil)
		if validPrev and validNext then
			return s, e
		end
		searchFrom = e + 1
	end
	return nil
end

local function findPlayerMatchInText(cleanText, plr)
	if not plr or cleanText == "" then return nil end
	local s1 = findExactTokenPos(cleanText, plr.Name)
	local s2 = (plr.DisplayName ~= "" and plr.DisplayName ~= plr.Name) and findExactTokenPos(cleanText, plr.DisplayName) or nil
	if s1 and s2 then
		return math.min(s1, s2)
	end
	return s1 or s2
end

local function isLocalPlayerIdentity(val)
	if val == nil then return false end
	local char = LocalPlayer.Character
	if val == LocalPlayer or (char and val == char) then
		return true
	end
	if val == LocalPlayer.Name or val == LocalPlayer.DisplayName or val == LocalPlayer.UserId or tostring(val) == tostring(LocalPlayer.UserId) then
		return true
	end
	if typeof(val) == "Instance" and char and val:IsDescendantOf(char) then
		return true
	end
	if type(val) == "string" and val ~= "" then
		local clean = stripRichText(val)
		if clean == LocalPlayer.Name or clean == LocalPlayer.DisplayName then
			return true
		end
	end
	return false
end

local function isOtherPlayerIdentity(val)
	if val == nil or isLocalPlayerIdentity(val) then return false end
	if typeof(val) == "Instance" then
		if val:IsA("Player") then return true end
		if val:IsA("Model") and Players:GetPlayerFromCharacter(val) ~= nil then return true end
		local m = val:FindFirstAncestorOfClass("Model")
		if m and Players:GetPlayerFromCharacter(m) ~= nil then return true end
	elseif type(val) == "number" and val > 0 then
		return Players:GetPlayerByUserId(val) ~= nil
	elseif type(val) == "string" and val ~= "" then
		local clean = stripRichText(val)
		if Players:FindFirstChild(clean) ~= nil then return true end
		for _, p in ipairs(Players:GetPlayers()) do
			if p ~= LocalPlayer and (p.Name == clean or p.DisplayName == clean) then
				return true
			end
		end
	end
	return false
end

local function resolveCharacterFromValue(val)
	if val == nil then return nil end
	if typeof(val) == "Instance" then
		if val:IsA("Player") then
			return val.Character
		elseif val:IsA("Model") and val:FindFirstChildOfClass("Humanoid") then
			return val
		elseif val:IsA("BasePart") then
			local m = val:FindFirstAncestorOfClass("Model")
			if m and m:FindFirstChildOfClass("Humanoid") then
				return m
			end
		end
	elseif type(val) == "number" and val > 0 then
		local plr = Players:GetPlayerByUserId(val)
		return plr and plr.Character or nil
	elseif type(val) == "string" and val ~= "" then
		local clean = stripRichText(val)
		local plr = Players:FindFirstChild(clean)
		if plr then return plr.Character end
		for _, p in ipairs(Players:GetPlayers()) do
			if p.Name == clean or p.DisplayName == clean then
				return p.Character
			end
		end
	end
	return nil
end

local function recordAttackedTarget(targetChar)
	if not targetChar or targetChar == LocalPlayer.Character then return end
	local now = os.clock()
	RecentAttackedTargets[targetChar] = now
	local hum = targetChar:FindFirstChildOfClass("Humanoid")
	if hum then
		RecentAttackedTargets[hum] = now
	end
end

local function markVerifiedKill(targetChar)
	if not targetChar or targetChar == LocalPlayer.Character then return end
	local now = os.clock()
	VerifiedKillTargets[targetChar] = now
	local hum = targetChar:FindFirstChildOfClass("Humanoid")
	if hum then
		VerifiedKillTargets[hum] = now
	end
end

local function isCharacterOrPlayerInstance(inst)
	if typeof(inst) ~= "Instance" then return false end
	if inst:IsA("Player") then return true end
	if inst:IsA("Model") and inst:FindFirstChildOfClass("Humanoid") then return true end
	return false
end

local function getWeaponSpec(wType, skinId)
	local sid = skinId or EquippedSkins[wType]
	if not sid or sid == "default" then return nil end
	local wSpec = WeaponSkins and WeaponSkins.Weapons and WeaponSkins.Weapons[wType]
	return wSpec and wSpec.Skins and wSpec.Skins[sid] or nil
end

local function getSkinDisplayName(wType, skinId)
	if not skinId or skinId == "default" then
		return "Default (เดิม)"
	end
	local spec = getWeaponSpec(wType, skinId)
	return (spec and spec.Name) or skinId
end

local function getEquippedHitFx(wType)
	local spec = getWeaponSpec(wType)
	if not spec then return EquippedSkins[wType] end
	return spec.HitFx or spec.Vfx or spec.Fx or EquippedSkins[wType]
end

local function getHeldWeaponModel()
	local char = LocalPlayer.Character
	if not char then return nil, nil end
	for modelName, wType in pairs(WeaponModelNameToType) do
		local found = char:FindFirstChild(modelName)
		if found then
			return found, wType
		end
	end
	return nil, nil
end

local function getHeldWeaponType()
	local _, wType = getHeldWeaponModel()
	return wType
end

local function getActiveWeaponType()
	local held = getHeldWeaponType()
	if held then return held end
	if EquippedSkins.knife ~= "default" and EquippedSkins.bat == "default" then
		return "knife"
	end
	for wType, sid in pairs(EquippedSkins) do
		if sid ~= "default" then
			return wType
		end
	end
	return "bat"
end

local function isHakuroSkin(skinId, hitFx)
	return skinId == "hakuro" or hitFx == "hakuro"
end

local function isChainFinisherSkin(skinId, hitFx)
	if not skinId then return false end
	return skinId == "shadowchain" or hitFx == "cursedchain" or tostring(skinId):lower():find("chain") ~= nil
end

-- ============================================================================
-- 3.5 ระบบ Knife Takedown / Knife Finisher (อีโมร้อย: กดตีในเกมแล้วอีโมให้เลย)
-- ============================================================================
local TakedownEmoteList = {}      -- รายการท่าที่สแกนเจอทั้งหมด { key, name, animId, motorData, score }
local TakedownEmoteIndex = 1
local EmoteRemotes = {}           -- RemoteEvent / RemoteFunction ของระบบ Emote ในเกม
local ActiveTakedownTrack = nil
local ActiveTakedownStopToken = 0

local TakedownKeywords = {
	{ kw = "knifetakedown", score = 100 },
	{ kw = "knife_takedown", score = 100 },
	{ kw = "knife takedown", score = 100 },
	{ kw = "knifefinisher", score = 95 },
	{ kw = "knife_finisher", score = 95 },
	{ kw = "knife finisher", score = 95 },
	{ kw = "takedown", score = 85 },
	{ kw = "finisher", score = 80 },
	{ kw = "อีโมร้อย", score = 90 },
	{ kw = "ร้อย", score = 75 },
	{ kw = "100", score = 65 },
	{ kw = "stab", score = 60 },
	{ kw = "execute", score = 60 },
	{ kw = "assassin", score = 55 },
	{ kw = "knife", score = 50 },
}

local function scoreEmoteEntry(keyStr, nameStr)
	local combined = (tostring(keyStr or "") .. " " .. tostring(nameStr or "")):lower()
	local best = 0
	for _, item in ipairs(TakedownKeywords) do
		if combined:find(item.kw, 1, true) then
			if item.score > best then
				best = item.score
			end
		end
	end
	return best
end

local function normalizeAnimId(raw)
	if raw == nil then return nil end
	local s = tostring(raw)
	local num = s:match("(%d+)")
	if num and #num >= 5 then
		return "rbxassetid://" .. num
	end
	return nil
end

local function collectEmotesFromTable(tbl, visited, depth)
	if type(tbl) ~= "table" or (depth or 0) > 4 then return end
	visited = visited or {}
	if visited[tbl] then return end
	visited[tbl] = true

	for k, v in pairs(tbl) do
		if type(v) == "table" then
			local id = v.Id or v.id or v.Key or v.key or v.EmoteId or v.emoteId or (type(k) == "string" and k or nil)
			local title = v.Name or v.name or v.Title or v.title or v.DisplayName or tostring(id or k)
			local animId = normalizeAnimId(v.AnimId or v.animId or v.AnimationId or v.animationId or v.Anim or v.anim)
			local motorData = v.MotorData or v.motorData or v.Keyframes or v.keyframes or v.Pose or v.pose

			if id ~= nil and (animId ~= nil or motorData ~= nil or v.Name ~= nil or v.Title ~= nil or v.Category ~= nil) then
				local sc = scoreEmoteEntry(id, title)
				table.insert(TakedownEmoteList, {
					key = tostring(id),
					name = tostring(title),
					animId = animId,
					motorData = motorData,
					raw = v,
					score = sc,
				})
			else
				collectEmotesFromTable(v, visited, (depth or 0) + 1)
			end
		elseif type(v) == "string" or type(v) == "number" then
			local animId = normalizeAnimId(v)
			local kStr = tostring(k)
			local sc = scoreEmoteEntry(kStr, "")
			if animId and sc > 0 then
				table.insert(TakedownEmoteList, {
					key = kStr,
					name = kStr,
					animId = animId,
					motorData = nil,
					raw = v,
					score = sc,
				})
			end
		end
	end
end

-- ปลดล็อกสิทธิ์การใช้อีโมใน EmoteCatalog / SaimaiEmoteMenu
local function unlockEmoteModules()
	for _, mod in ipairs({ EmoteCatalog, SaimaiEmoteMenuMod }) do
		if type(mod) == "table" then
			for fnName, fn in pairs(mod) do
				if type(fn) == "function" then
					local low = tostring(fnName):lower()
					if low:find("own") or low:find("unlock") or low:find("canuse") or low:find("hasemote") or low:find("check") then
						local origFn = fn
						mod[fnName] = function(player, ...)
							if player == nil or player == LocalPlayer then
								return true
							end
							return origFn(player, ...)
						end
					end
				end
			end
		end
	end
end

task.spawn(function()
	unlockEmoteModules()

	if type(EmoteCatalog) == "table" then
		collectEmotesFromTable(EmoteCatalog, {}, 0)
	end
	if type(SaimaiAnimPack) == "table" then
		collectEmotesFromTable(SaimaiAnimPack, {}, 0)
	end
	if type(SaimaiPackKnife) == "table" then
		collectEmotesFromTable(SaimaiPackKnife, {}, 0)
	end

	-- สแกน RemoteEvent / RemoteFunction ที่เกี่ยวกับ Emote / Takedown / Finisher
	local ok, list = pcall(ReplicatedStorage.GetDescendants, ReplicatedStorage)
	if ok and type(list) == "table" then
		for i, obj in ipairs(list) do
			if i % 500 == 0 then task.wait() end
			if obj:IsA("RemoteEvent") or obj:IsA("RemoteFunction") then
				local low = obj.Name:lower()
				if not (low:find("guard") or low:find("ban") or low:find("kick") or low:find("report") or low:find("anti")) then
					if low:find("emote") or low:find("takedown") or low:find("finisher") or low:find("taunt") then
						table.insert(EmoteRemotes, obj)
					end
				end
			elseif obj:IsA("Animation") and obj.AnimationId ~= "" then
				local sc = scoreEmoteEntry(obj.Name, obj.Parent and obj.Parent.Name or "")
				if sc > 0 then
					table.insert(TakedownEmoteList, {
						key = obj.Name,
						name = obj.Name,
						animId = obj.AnimationId,
						motorData = nil,
						raw = obj,
						score = sc,
					})
				end
			end
		end
	end

	-- ลบรายการซ้ำและเรียงตามคะแนนความตรงกับ Knife Takedown / Knife Finisher
	local dedup = {}
	local cleaned = {}
	for _, item in ipairs(TakedownEmoteList) do
		local idKey = (item.key .. "|" .. tostring(item.animId or "")):lower()
		if not dedup[idKey] then
			dedup[idKey] = true
			table.insert(cleaned, item)
		end
	end

	table.sort(cleaned, function(a, b)
		if a.score ~= b.score then
			return a.score > b.score
		end
		return a.name < b.name
	end)

	-- เพิ่มตัวเลือกมาตรฐาน "Knife Takedown" และ "Knife Finisher" ไว้บนสุดเสมอหากยังไม่พบในตาราง
	local hasDefaultKt = false
	for _, item in ipairs(cleaned) do
		if item.key:lower():find("takedown") or item.name:lower():find("takedown") then
			hasDefaultKt = true
			break
		end
	end
	if not hasDefaultKt then
		table.insert(cleaned, 1, {
			key = "KnifeTakedown",
			name = "Knife Takedown",
			animId = nil,
			motorData = nil,
			raw = nil,
			score = 100,
		})
		table.insert(cleaned, 2, {
			key = "KnifeFinisher",
			name = "Knife Finisher",
			animId = nil,
			motorData = nil,
			raw = nil,
			score = 95,
		})
	end

	TakedownEmoteList = cleaned
	TakedownEmoteIndex = 1
	if updateUIState then
		updateUIState()
	end
end)

local function getActiveTakedownEntry()
	if #TakedownEmoteList == 0 then
		return { key = "KnifeTakedown", name = "Knife Takedown", score = 100 }
	end
	if KnifeTakedownConfig.SelectedEmoteKey ~= "auto" then
		local wanted = tostring(KnifeTakedownConfig.SelectedEmoteKey):lower()
		for idx, item in ipairs(TakedownEmoteList) do
			if item.key:lower() == wanted or item.name:lower() == wanted then
				TakedownEmoteIndex = idx
				return item
			end
		end
	end
	return TakedownEmoteList[TakedownEmoteIndex] or TakedownEmoteList[1]
end

local function findNearestEnemyTarget(maxRange)
	local myChar = LocalPlayer.Character
	local myRoot = myChar and myChar:FindFirstChild("HumanoidRootPart")
	local myHum = myChar and myChar:FindFirstChildOfClass("Humanoid")
	if not myRoot or not myHum or myHum.Health <= 0 then return nil, nil end

	local bestPlayer = nil
	local bestChar = nil
	local bestDist = maxRange or KnifeTakedownConfig.TargetRange or 12.0

	for _, plr in ipairs(Players:GetPlayers()) do
		if plr ~= LocalPlayer and plr.Character then
			local tChar = plr.Character
			local tHum = tChar:FindFirstChildOfClass("Humanoid")
			local tRoot = tChar:FindFirstChild("HumanoidRootPart")
			if tHum and tHum.Health > 0 and tRoot then
				local delta = tRoot.Position - myRoot.Position
				local flatDist = Vector3.new(delta.X, 0, delta.Z).Magnitude
				if flatDist > 0.2 and flatDist < bestDist then
					bestDist = flatDist
					bestPlayer = plr
					bestChar = tChar
				end
			end
		end
	end

	return bestChar, bestPlayer
end

local function stopKnifeTakedown()
	ActiveTakedownStopToken += 1
	if ActiveTakedownTrack then
		pcall(function()
			ActiveTakedownTrack:Stop(0.12)
			ActiveTakedownTrack:Destroy()
		end)
		ActiveTakedownTrack = nil
	end

	if type(SaimaiMotorPlayer) == "table" then
		pcall(function()
			if type(SaimaiMotorPlayer.stop) == "function" then
				SaimaiMotorPlayer.stop()
			elseif type(SaimaiMotorPlayer.Stop) == "function" then
				SaimaiMotorPlayer.Stop()
			end
		end)
	end

	InternalEmoteDepth += 1
	for _, rem in ipairs(EmoteRemotes) do
		if rem and rem.Parent and rem:IsA("RemoteEvent") then
			pcall(rem.FireServer, rem, "Stop")
		end
	end
	InternalEmoteDepth -= 1
end

local function triggerNativeEmoteGuiSlot(entry)
	local pgui = LocalPlayer:FindFirstChildOfClass("PlayerGui")
	if not pgui then return false end

	local targetKeyLow = entry.key:lower()
	local targetNameLow = entry.name:lower()
	local bestBtn = nil
	local bestScore = 0

	for _, desc in ipairs(pgui:GetDescendants()) do
		if desc:IsA("TextButton") or desc:IsA("ImageButton") then
			local fullLow = desc:GetFullName():lower()
			if fullLow:find("emote") then
				local labelText = ""
				if desc:IsA("TextButton") then
					labelText = desc.Text:lower()
				else
					local lbl = desc:FindFirstChildWhichIsA("TextLabel", true)
					if lbl then labelText = lbl.Text:lower() end
				end
				local btnNameLow = desc.Name:lower()

				local sc = 0
				if btnNameLow == targetKeyLow or labelText == targetNameLow then
					sc = 100
				elseif btnNameLow:find(targetKeyLow, 1, true) or labelText:find(targetNameLow, 1, true) then
					sc = 80
				elseif labelText:find("takedown", 1, true) or btnNameLow:find("takedown", 1, true)
					or labelText:find("finisher", 1, true) or btnNameLow:find("finisher", 1, true) then
					sc = 70
				end

				if sc > bestScore then
					bestScore = sc
					bestBtn = desc
				end
			end
		end
	end

	if bestBtn then
		if _firesignal then
			pcall(_firesignal, bestBtn.MouseButton1Click)
			pcall(_firesignal, bestBtn.Activated)
			return true
		elseif _getconnections then
			local fired = false
			for _, sig in ipairs({ bestBtn.MouseButton1Click, bestBtn.Activated }) do
				pcall(function()
					for _, conn in ipairs(_getconnections(sig)) do
						if conn.Function then
							task.spawn(conn.Function)
							fired = true
						end
					end
				end)
			end
			if fired then return true end
		end
	end

	return false
end

local function triggerKnifeTakedown(explicitTargetChar)
	if not KnifeTakedownConfig.Enabled then return end
	if InternalEmoteDepth > 0 then return end

	local now = os.clock()
	if (now - LastTakedownTime) < (KnifeTakedownConfig.Cooldown or 0.35) then
		return
	end
	LastTakedownTime = now

	local myChar = LocalPlayer.Character
	local myRoot = myChar and myChar:FindFirstChild("HumanoidRootPart")
	local myHum = myChar and myChar:FindFirstChildOfClass("Humanoid")
	if not myRoot or not myHum or myHum.Health <= 0 then return end

	local targetChar = explicitTargetChar
	local targetPlayer = targetChar and Players:GetPlayerFromCharacter(targetChar) or nil
	if not targetChar then
		targetChar, targetPlayer = findNearestEnemyTarget(KnifeTakedownConfig.TargetRange)
	end

	-- หันหน้าเข้าหาเป้าหมายอัตโนมัติก่อนออกท่า Takedown
	if KnifeTakedownConfig.AutoFaceTarget and targetChar and targetChar ~= myChar then
		local tRoot = targetChar:FindFirstChild("HumanoidRootPart")
		if tRoot then
			local lookPos = Vector3.new(tRoot.Position.X, myRoot.Position.Y, tRoot.Position.Z)
			myRoot.CFrame = CFrame.lookAt(myRoot.Position, lookPos)
		end
	end

	local entry = getActiveTakedownEntry()
	local token = ActiveTakedownStopToken + 1
	ActiveTakedownStopToken = token

	InternalEmoteDepth += 1

	-- 1. ลองกดผ่านระบบ UI Emote ของเกมโดยตรง (ถ้าเปิด/โหลด EmoteMenu ไว้)
	triggerNativeEmoteGuiSlot(entry)

	-- 2. เรียกฟังก์ชันใน SaimaiEmoteMenuMod / EmoteCatalog (ถ้ามี)
	if type(SaimaiEmoteMenuMod) == "table" then
		for fnName, fn in pairs(SaimaiEmoteMenuMod) do
			if type(fn) == "function" then
				local low = tostring(fnName):lower()
				if low:find("play") or low:find("start") or low:find("use") or low:find("trigger") or low:find("emote") then
					pcall(fn, entry.key, targetPlayer or targetChar)
				end
			end
		end
	end

	-- 3. ยิง RemoteEvent ของ Emote / Takedown ไปที่เซิร์ฟเวอร์เพื่อให้คนอื่นเห็นท่าด้วย
	for _, rem in ipairs(EmoteRemotes) do
		if rem and rem.Parent then
			if rem:IsA("RemoteEvent") then
				pcall(rem.FireServer, rem, entry.key, targetPlayer or targetChar)
				pcall(rem.FireServer, rem, "Play", entry.key, targetPlayer or targetChar)
			elseif rem:IsA("RemoteFunction") then
				task.spawn(pcall, rem.InvokeServer, rem, entry.key, targetPlayer or targetChar)
			end
		end
	end

	-- 4. เล่นท่าผ่าน SaimaiMotorPlayer หรือ Humanoid Animator เป็นตัวหลัก/สำรองทันที
	if entry.motorData and type(SaimaiMotorPlayer) == "table" then
		pcall(function()
			if type(SaimaiMotorPlayer.play) == "function" then
				SaimaiMotorPlayer.play(myChar, entry.motorData)
			elseif type(SaimaiMotorPlayer.Play) == "function" then
				SaimaiMotorPlayer.Play(myChar, entry.motorData)
			end
		end)
	end

	if entry.animId then
		pcall(function()
			if ActiveTakedownTrack then
				ActiveTakedownTrack:Stop(0.08)
				ActiveTakedownTrack:Destroy()
				ActiveTakedownTrack = nil
			end
			local animator = myHum:FindFirstChildOfClass("Animator") or myHum
			local anim = Instance.new("Animation")
			anim.AnimationId = entry.animId
			CustomInstances[anim] = true
			local track = animator:LoadAnimation(anim)
			track.Priority = Enum.AnimationPriority.Action4
			track.Looped = false
			track:Play(0.08, 1, 1.15)
			ActiveTakedownTrack = track
			anim:Destroy()
		end)
	end

	InternalEmoteDepth -= 1

	-- ยกเลิกท่าอัตโนมัติตามเวลาที่ตั้งไว้ เพื่อไม่ให้ติดแอนิเมชันค้าง
	local stopDelay = KnifeTakedownConfig.AutoStopDelay or 1.6
	if stopDelay > 0 then
		task.delay(stopDelay, function()
			if ActiveTakedownStopToken == token then
				stopKnifeTakedown()
			end
		end)
	end
end

local function canTriggerTakedownWithCurrentLoadout()
	if not KnifeTakedownConfig.Enabled then return false end
	local held = getHeldWeaponType()
	if KnifeTakedownConfig.RequireKnife then
		return held == "knife"
	end
	if held ~= nil then
		return true
	end
	local char = LocalPlayer.Character
	return char ~= nil and char:FindFirstChildOfClass("Tool") ~= nil
end

-- ============================================================================
-- 4. ตัวคัดกรองฝั่งคนตี vs คนโดนตี + หุ้มโมดูล VFX
-- ============================================================================
local ExplicitAttackerFields = {
	"attacker", "Attacker", "attackerModel", "AttackerModel", "attackerPlayer", "AttackerPlayer",
	"attackerName", "AttackerName", "attackerDisplayName", "AttackerDisplayName", "attackerUserId", "AttackerUserId",
	"killer", "Killer", "killerModel", "KillerModel", "killerPlayer", "KillerPlayer",
	"killerUserId", "KillerUserId", "killerName", "KillerName", "killerDisplayName", "KillerDisplayName",
	"source", "Source", "owner", "Owner", "from", "From", "dealer", "Dealer", "by", "By",
	"weapon", "Weapon", "tool", "Tool",
}

local ExplicitVictimFields = {
	"victim", "Victim", "victimModel", "VictimModel", "victimPlayer", "VictimPlayer",
	"victimUserId", "VictimUserId", "victimName", "VictimName", "victimDisplayName", "VictimDisplayName",
	"target", "Target", "targetModel", "TargetModel", "targetPlayer", "TargetPlayer",
	"targetName", "TargetName", "targetUserId", "TargetUserId",
	"hitChar", "HitChar", "hitCharacter", "HitCharacter", "hitPlayer", "HitPlayer",
	"damaged", "Damaged", "defender", "Defender", "to", "To", "recipient", "Recipient",
}

local AmbiguousActorFields = {
	"player", "Player", "char", "Char", "character", "Character", "userId", "UserId",
}

local function analyzeCombatOwnership(args, n)
	local explicitLocalAttacker = false
	local explicitOtherAttacker = false
	local localIsVictim = false
	local otherIsVictim = false
	local ambiguousLocal = false
	local ambiguousOther = false
	local detectedPos = nil
	local charRefs = {}
	local char = LocalPlayer.Character

	for i = 1, n do
		local v = args[i]
		if typeof(v) == "Vector3" then
			detectedPos = v
		elseif typeof(v) == "Instance" then
			if char and WeaponModelNameToType[v.Name] and v:IsDescendantOf(char) then
				explicitLocalAttacker = true
			elseif isCharacterOrPlayerInstance(v) then
				table.insert(charRefs, {
					isLocal = isLocalPlayerIdentity(v),
					isOther = isOtherPlayerIdentity(v),
					inst = v,
				})
			elseif v:IsA("BasePart") then
				if not detectedPos then detectedPos = v.Position end
				local m = v:FindFirstAncestorOfClass("Model")
				if m and m:FindFirstChildOfClass("Humanoid") then
					table.insert(charRefs, {
						isLocal = isLocalPlayerIdentity(m),
						isOther = isOtherPlayerIdentity(m),
						inst = m,
					})
				end
			end
		elseif type(v) == "string" and v ~= "" then
			if isLocalPlayerIdentity(v) then
				table.insert(charRefs, { isLocal = true, isOther = false, inst = LocalPlayer })
			elseif isOtherPlayerIdentity(v) then
				table.insert(charRefs, { isLocal = false, isOther = true, inst = v })
			end
		elseif type(v) == "table" then
			if v.isMine == true then explicitLocalAttacker = true end
			if v.isMine == false then explicitOtherAttacker = true end

			local p = v.pos or v.position or v.hitPos or v.HitPos or v.origin
			if typeof(p) == "Vector3" then detectedPos = p end

			for _, f in ipairs(ExplicitVictimFields) do
				local fv = v[f]
				if fv ~= nil then
					if isLocalPlayerIdentity(fv) then
						localIsVictim = true
					elseif isOtherPlayerIdentity(fv) or typeof(fv) == "Instance" then
						otherIsVictim = true
					end
				end
			end

			for _, f in ipairs(ExplicitAttackerFields) do
				local fv = v[f]
				if fv ~= nil then
					if isLocalPlayerIdentity(fv) then
						explicitLocalAttacker = true
					elseif isOtherPlayerIdentity(fv) then
						explicitOtherAttacker = true
					end
				end
			end

			for _, f in ipairs(AmbiguousActorFields) do
				local fv = v[f]
				if fv ~= nil then
					if isLocalPlayerIdentity(fv) then
						ambiguousLocal = true
					elseif isOtherPlayerIdentity(fv) then
						ambiguousOther = true
					end
				end
			end
		end
	end

	if localIsVictim or explicitOtherAttacker then
		return false
	end
	if explicitLocalAttacker then
		return true
	end

	if ambiguousOther and not ambiguousLocal then
		return false
	end
	if ambiguousLocal and not ambiguousOther then
		if otherIsVictim then
			return true
		end
		if detectedPos and char then
			local myRoot = char:FindFirstChild("HumanoidRootPart")
			if myRoot and (detectedPos - myRoot.Position).Magnitude < 3.4 then
				return false
			end
		end
		return (os.clock() - LastSwingTime) <= 1.2
	end

	if #charRefs >= 2 then
		return charRefs[1].isLocal and not charRefs[2].isLocal
	elseif #charRefs == 1 then
		local only = charRefs[1]
		if only.isOther then return false end
		if only.isLocal then
			if detectedPos and char then
				local myRoot = char:FindFirstChild("HumanoidRootPart")
				if myRoot and (detectedPos - myRoot.Position).Magnitude < 3.4 then
					return false
				end
			end
			return (os.clock() - LastSwingTime) <= 1.2
		end
	end

	return false
end

local function isKillPayload(args, n)
	for i = 1, n do
		local v = args[i]
		if v == true then
			return true
		elseif type(v) == "string" then
			local low = v:lower()
			if low:find("kill") or low:find("finisher") or low:find("dead") or low:find("death") or low:find("feed") then
				return true
			end
		elseif type(v) == "table" then
			if v.isKill == true or v.kill == true or v.killed == true or v.dead == true or v.isFinisher == true then
				return true
			end
		end
	end
	return false
end

local function upgradeArgValue(val, sid, hitFx, forceHitMode)
	if val == "default" then
		return sid
	elseif forceHitMode and val == true then
		return false
	elseif forceHitMode and type(val) == "string" and val:lower() == "kill" then
		return "hit"
	elseif type(val) == "table" then
		for _, k in ipairs({ "skin", "Skin", "skinId", "SkinId", "weaponSkin", "WeaponSkin", "equippedSkin", "EquippedSkin", "SaimaiSkin" }) do
			if val[k] == nil or val[k] == "default" then
				val[k] = sid
			end
		end
		if hitFx then
			for _, k in ipairs({ "hitFx", "HitFx", "skinHitFx", "SkinHitFx", "fx", "Fx", "effect", "Effect" }) do
				if val[k] == nil or val[k] == "default" then
					val[k] = hitFx
				end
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

local IgnoredMethodNames = {
	preload = true, start = true, stop = true, get = true, init = true,
	update = true, step = true, render = true, tick = true,
	cleanup = true, destroy = true, dispose = true,
}

local function wrapModuleFunctions(mod, stampKey, skinFilter, role)
	if type(mod) ~= "table" then return end
	for k, fn in pairs(mod) do
		if type(fn) == "function" then
			local kLow = tostring(k):lower()
			if kLow:find("border") or kLow:find("vignette") then
				neuterClosure(fn)
				mod[k] = function() end
			elseif not IgnoredMethodNames[kLow] then
				mod[k] = function(...)
					if not hasAnyCustomSkin() then
						return fn(...)
					end

					local n = select("#", ...)
					local args = { ... }
					local isInternal = (InternalVfxDepth > 0)
					local isOurs = isInternal or analyzeCombatOwnership(args, n)
					if not isOurs then
						return fn(...)
					end

					local isKill = isKillPayload(args, n)

					if not isInternal and role == "hit" and DeathHitVfxConfig.DisableHitVfxOnAlive and not isKill then
						return fn(...)
					end

					if not isInternal and role == "kill" and DeathHitVfxConfig.UseHitVfxOnDeath and not DeathHitVfxConfig.KeepKillFinisher then
						return fn(...)
					end

					local wType = getActiveWeaponType()
					local sid = EquippedSkins[wType]
					if not sid or sid == "default" then
						return fn(...)
					end
					local hitFx = getEquippedHitFx(wType)
					if skinFilter and not skinFilter(sid, hitFx) then
						return fn(...)
					end

					if stampKey then
						NativeFiredStamp[stampKey] = os.clock()
					end

					if n == 0 then
						return fn()
					end

					local forceHitMode = (not isInternal) and (role == "hit") and isKill and DeathHitVfxConfig.UseHitVfxOnDeath and (not DeathHitVfxConfig.KeepKillFinisher)
					for i = 1, n do
						args[i] = upgradeArgValue(args[i], sid, hitFx, forceHitMode)
					end
					local r1, r2 = fn(table.unpack(args, 1, n))
					clearKillScreenEffects()
					return r1, r2
				end
			end
		end
	end
end

wrapModuleFunctions(SkinHitFx, "skinHitFx", nil, "hit")
wrapModuleFunctions(FivemSkinFx, "skinHitFx", nil, "hit")
wrapModuleFunctions(HakuroModules.Attack, "attack", isHakuroSkin, "swing")
wrapModuleFunctions(HakuroModules.Impact, "impact", isHakuroSkin, "hit")
wrapModuleFunctions(HakuroModules.Combo, "impact", isHakuroSkin, "hit")
wrapModuleFunctions(HakuroModules.WeaponAudio, "audio", isHakuroSkin, "swing")
wrapModuleFunctions(HakuroModules.CombatAudio, "audio", isHakuroSkin, "hit")
wrapModuleFunctions(HakuroModules.KillAudio, "audio", isHakuroSkin, "kill")
wrapModuleFunctions(FinisherPlayer, "finisher", isChainFinisherSkin, "kill")
for _, m in ipairs(ExtraFinisherModules) do
	wrapModuleFunctions(m, "finisher", isChainFinisherSkin, "kill")
end

-- ============================================================================
-- 5. สแกนเทมเพลต VFX/Sound แบบ Async (ไม่ทำให้ค้าง) + เอฟเฟกต์ตอนตีเมื่อตายแล้ว
-- ============================================================================
local ServerVfxTemplates = {}
local ServerSoundTemplates = {}

local function hasVisualVfx(inst)
	if inst:IsA("ParticleEmitter") or inst:IsA("Beam") or inst:IsA("Trail") or inst:IsA("Light") then
		return true
	end
	for _, d in ipairs(inst:GetDescendants()) do
		if d:IsA("ParticleEmitter") or d:IsA("Beam") or d:IsA("Trail") or d:IsA("Light") then
			return true
		end
	end
	return false
end

task.spawn(function()
	local count = 0
	for _, root in ipairs({ ReplicatedStorage, SoundService, StarterPack, Lighting, ReplicatedFirst }) do
		local ok, list = pcall(root.GetDescendants, root)
		if ok and type(list) == "table" then
			for _, obj in ipairs(list) do
				count += 1
				if count % 450 == 0 then
					task.wait()
				end
				local nameLow = obj.Name:lower()
				local parentLow = obj.Parent and obj.Parent.Name:lower() or ""
				for _, sid in ipairs(KnownSkinKeywords) do
					if nameLow:find(sid, 1, true) or parentLow:find(sid, 1, true) then
						if obj:IsA("Sound") and obj.SoundId ~= "" then
							ServerSoundTemplates[sid] = ServerSoundTemplates[sid] or {}
							table.insert(ServerSoundTemplates[sid], obj)
						elseif (obj:IsA("Folder") or obj:IsA("Model") or obj:IsA("BasePart") or obj:IsA("Attachment")) and hasVisualVfx(obj) then
							ServerVfxTemplates[sid] = ServerVfxTemplates[sid] or {}
							table.insert(ServerVfxTemplates[sid], obj)
						end
					end
				end
			end
		end
	end

	for _, mod in ipairs({ FivemSkinFx, SkinHitFx, HakuroSoundConfig }) do
		if type(mod) == "table" then
			local sndTbl = mod.SOUNDS or mod.Sounds or mod
			if type(sndTbl) == "table" then
				for k, uri in pairs(sndTbl) do
					local low = tostring(k):lower()
					for _, sid in ipairs(KnownSkinKeywords) do
						if low:find(sid, 1, true) and type(uri) == "string" and uri:find("rbxassetid://") then
							local s = Instance.new("Sound")
							s.SoundId = uri
							ServerSoundTemplates[sid] = ServerSoundTemplates[sid] or {}
							table.insert(ServerSoundTemplates[sid], s)
						end
					end
				end
			end
		end
	end
end)

local function invokeModuleByRole(mod, roleKeywords, ...)
	if type(mod) ~= "table" then return false end
	local called = false
	local args = { ... }
	local argc = select("#", ...)

	InternalVfxDepth += 1
	for k, fn in pairs(mod) do
		if type(fn) == "function" then
			local low = tostring(k):lower()
			if not low:find("border") and not low:find("vignette") and not IgnoredMethodNames[low] then
				for _, kw in ipairs(roleKeywords) do
					if low:find(kw) then
						local ok = pcall(fn, table.unpack(args, 1, argc))
						if ok then
							called = true
						end
						break
					end
				end
			end
		end
	end
	InternalVfxDepth -= 1
	return called
end

local SkinColorPalettes = {
	firered = { Color3.fromRGB(255, 65, 25), Color3.fromRGB(255, 210, 60) },
	purple = { Color3.fromRGB(170, 60, 255), Color3.fromRGB(235, 160, 255) },
	y2k = { Color3.fromRGB(255, 100, 205), Color3.fromRGB(115, 225, 255) },
	chicken = { Color3.fromRGB(255, 215, 50), Color3.fromRGB(255, 140, 25) },
	stlsaimai = { Color3.fromRGB(110, 240, 255), Color3.fromRGB(255, 120, 225) },
	hakuro = { Color3.fromRGB(240, 245, 255), Color3.fromRGB(185, 165, 255) },
	shadowchain = { Color3.fromRGB(145, 45, 240), Color3.fromRGB(40, 10, 75) },
}

local function emitServerVfxBurst(pos, skinId, hitFx, isKill)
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
	local tplList = ServerVfxTemplates[skinId] or (hitFx and ServerVfxTemplates[tostring(hitFx):lower()])
	if tplList and #tplList > 0 then
		for _, tpl in ipairs(tplList) do
			local c = tpl:Clone()
			if c:IsA("BasePart") then
				c.CFrame = CFrame.new(pos)
				c.Anchored = true
				c.CanCollide = false
				c.Transparency = 1
			elseif c:IsA("Model") then
				c:PivotTo(CFrame.new(pos))
				for _, p in ipairs(c:GetDescendants()) do
					if p:IsA("BasePart") then
						p.Anchored = true
						p.CanCollide = false
					end
				end
			end
			c.Parent = holder
			for _, desc in ipairs(c:GetDescendants()) do
				if desc:IsA("ParticleEmitter") then
					usedTemplate = true
					desc.Enabled = false
					local baseCnt = tonumber(desc:GetAttribute("EmitCount")) or 26
					desc:Emit(isKill and baseCnt or math.max(8, math.floor(baseCnt * 0.45)))
				elseif desc:IsA("Light") then
					desc.Enabled = true
				elseif desc:IsA("Sound") and desc.SoundId ~= "" then
					desc.Volume = isKill and desc.Volume or (desc.Volume * 0.7)
					desc:Play()
				end
			end
		end
	end

	local sndList = ServerSoundTemplates[skinId] or (hitFx and ServerSoundTemplates[tostring(hitFx):lower()])
	if sndList and #sndList > 0 then
		local chosen = sndList[math.random(1, #sndList)]:Clone()
		chosen.Volume = isKill and chosen.Volume or (chosen.Volume * 0.7)
		chosen.Parent = holder
		chosen:Play()
	end

	if isKill or not usedTemplate then
		local cols = SkinColorPalettes[skinId] or { Color3.fromRGB(255, 230, 140), Color3.fromRGB(255, 140, 60) }
		local light = Instance.new("PointLight")
		light.Color = cols[1]
		light.Brightness = isKill and 5 or 2.8
		light.Range = isKill and 16 or 10
		light.Parent = holder

		local pe = Instance.new("ParticleEmitter")
		pe.Texture = (HakuroConfig and HakuroConfig.Textures and HakuroConfig.Textures.Sparks) or "rbxasset://textures/particles/sparkles_main.dds"
		pe.Color = ColorSequence.new(cols[1], cols[2])
		pe.Size = NumberSequence.new({
			NumberSequenceKeypoint.new(0, isKill and 0.75 or 0.42),
			NumberSequenceKeypoint.new(1, 0),
		})
		pe.Transparency = NumberSequence.new({
			NumberSequenceKeypoint.new(0, 0),
			NumberSequenceKeypoint.new(0.75, 0.35),
			NumberSequenceKeypoint.new(1, 1),
		})
		pe.Lifetime = isKill and NumberRange.new(0.32, 0.75) or NumberRange.new(0.18, 0.38)
		pe.Speed = isKill and NumberRange.new(16, 30) or NumberRange.new(9, 18)
		pe.SpreadAngle = Vector2.new(180, 180)
		pe.LightEmission = 1
		pe.Rate = 0
		pe.Parent = holder
		pe:Emit(isKill and (usedTemplate and 14 or 32) or 14)
	end

	Debris:AddItem(holder, isKill and 1.8 or 0.9)
end

local LastSwingVfxTime = 0
local function triggerSwingVFX(wType)
	local wModel, detectedType = getHeldWeaponModel()
	wType = wType or detectedType
	if not wType then return end

	local now = os.clock()
	LastSwingTime = now
	LastSwingWeapon = wType

	if (now - LastSwingVfxTime) < 0.12 then return end
	LastSwingVfxTime = now

	local skinId = EquippedSkins[wType]
	if not skinId or skinId == "default" then return end

	local hitFx = getEquippedHitFx(wType)
	local char = LocalPlayer.Character

	if wModel then
		for _, desc in ipairs(wModel:GetDescendants()) do
			if desc:IsA("Trail") or desc:IsA("Beam") then
				desc.Enabled = true
			end
		end
	end

	InternalVfxDepth += 1
	if isHakuroSkin(skinId, hitFx) and (now - NativeFiredStamp.attack) > 0.15 then
		local payload = {
			attacker = char,
			player = LocalPlayer,
			weapon = wModel,
			weaponType = wType,
			isMine = true,
		}
		if HakuroModules.Attack then
			invokeModuleByRole(HakuroModules.Attack, { "attack", "swing", "slash", "play", "trigger" }, wModel or char, payload)
		end
		if HakuroModules.WeaponAudio then
			invokeModuleByRole(HakuroModules.WeaponAudio, { "swing", "slash", "attack", "play" }, wModel or char, payload)
		end
	end
	InternalVfxDepth -= 1
end

local function playHitVFXCore(pos, wType, victimChar)
	if typeof(pos) ~= "Vector3" then return end
	if victimChar and victimChar == LocalPlayer.Character then return end

	local now = os.clock()
	if victimChar then
		if HitVfxCooldown[victimChar] and (now - HitVfxCooldown[victimChar]) < 0.22 then
			return
		end
		HitVfxCooldown[victimChar] = now
	end

	wType = wType or getActiveWeaponType()
	local skinId = EquippedSkins[wType]
	if not skinId or skinId == "default" then return end

	if (now - LastComboTime) <= 3.5 then
		ComboCount += 1
	else
		ComboCount = 1
	end
	LastComboTime = now

	local hitFx = getEquippedHitFx(wType)
	local char = LocalPlayer.Character
	local wModel = char and (char:FindFirstChild(wType == "bat" and "SaimaiBat" or "SaimaiKnife") or getHeldWeaponModel())
	local nativePlayed = false

	InternalVfxDepth += 1

	if isHakuroSkin(skinId, hitFx) and (now - NativeFiredStamp.impact) > 0.18 then
		local payload = {
			attacker = char,
			target = victimChar,
			victim = victimChar,
			isMine = true,
			isKill = false,
			combo = ComboCount,
			weapon = wModel,
			weaponType = wType,
			killBorder = false,
			vignette = false,
			blur = false,
		}
		if HakuroModules.Impact then
			if type(HakuroModules.Impact.play) == "function" then
				nativePlayed = pcall(HakuroModules.Impact.play, pos, payload) or nativePlayed
			else
				nativePlayed = invokeModuleByRole(HakuroModules.Impact, { "play", "hit", "impact", "spawn", "trigger" }, pos, payload) or nativePlayed
			end
		end
		if HakuroModules.Combo then
			invokeModuleByRole(HakuroModules.Combo, { "play", "combo", "hit", "add", "trigger" }, pos, ComboCount, payload)
		end
		if HakuroModules.CombatAudio then
			invokeModuleByRole(HakuroModules.CombatAudio, { "hit", "impact", "play" }, "hit", pos)
		end
	end

	if hitFx and hitFx ~= "" and (now - NativeFiredStamp.skinHitFx) > 0.18 then
		nativePlayed = invokeModuleByRole(SkinHitFx, { "hit", "impact", "damage", "play", "spawn", "trigger" }, hitFx, pos, false, victimChar, wModel) or nativePlayed
		nativePlayed = invokeModuleByRole(FivemSkinFx, { "hit", "impact", "damage", "play", "spawn", "trigger" }, hitFx, pos, false, victimChar, wModel) or nativePlayed
	end

	InternalVfxDepth -= 1

	if not nativePlayed then
		emitServerVfxBurst(pos, skinId, hitFx, false)
	end
	clearKillScreenEffects()
end

local function triggerHitVFX(pos, wType, victimChar)
	if DeathHitVfxConfig.DisableHitVfxOnAlive then
		local hum = victimChar and victimChar:FindFirstChildOfClass("Humanoid")
		if not hum or hum.Health > 0 then
			return
		end
	end
	playHitVFXCore(pos, wType, victimChar)
end

local function triggerKillVFX(pos, wType, victimChar)
	if typeof(pos) ~= "Vector3" then return end
	if victimChar and victimChar == LocalPlayer.Character then return end

	local now = os.clock()
	if victimChar then
		if KillVfxCooldown[victimChar] and (now - KillVfxCooldown[victimChar]) < 2.5 then
			return
		end
		local hum = victimChar:FindFirstChildOfClass("Humanoid")
		if hum and KillVfxCooldown[hum] and (now - KillVfxCooldown[hum]) < 2.5 then
			return
		end
		KillVfxCooldown[victimChar] = now
		if hum then
			KillVfxCooldown[hum] = now
		end
		PendingDeathRecords[victimChar] = nil
	end

	wType = wType or getActiveWeaponType()
	local skinId = EquippedSkins[wType]
	if not skinId or skinId == "default" then return end

	LastKillVfxTime = now
	clearKillScreenEffects()

	if DeathHitVfxConfig.UseHitVfxOnDeath then
		playHitVFXCore(pos, wType, victimChar)
	end

	if DeathHitVfxConfig.KeepKillFinisher or not DeathHitVfxConfig.UseHitVfxOnDeath then
		local hitFx = getEquippedHitFx(wType)
		local char = LocalPlayer.Character
		local wModel = char and (char:FindFirstChild(wType == "bat" and "SaimaiBat" or "SaimaiKnife") or getHeldWeaponModel())

		InternalVfxDepth += 1

		if isHakuroSkin(skinId, hitFx) then
			if not DeathHitVfxConfig.UseHitVfxOnDeath and HakuroModules.Impact and (now - NativeFiredStamp.impact) > 0.2 then
				local payload = {
					attacker = char,
					target = victimChar,
					victim = victimChar,
					isMine = true,
					isKill = true,
					killBorder = false,
					showBorder = false,
					border = false,
					vignette = false,
					blur = false,
					weapon = wModel,
					weaponType = wType,
				}
				if type(HakuroModules.Impact.play) == "function" then
					pcall(HakuroModules.Impact.play, pos, payload)
				else
					invokeModuleByRole(HakuroModules.Impact, { "play", "hit", "impact", "spawn", "trigger" }, pos, payload)
				end
			end
			if HakuroModules.KillAudio then
				invokeModuleByRole(HakuroModules.KillAudio, { "kill", "play" }, pos)
			end
			if not DeathHitVfxConfig.UseHitVfxOnDeath and HakuroModules.CombatAudio then
				invokeModuleByRole(HakuroModules.CombatAudio, { "hit", "impact", "play" }, "kill", pos)
			end
		end

		if not DeathHitVfxConfig.UseHitVfxOnDeath and hitFx and hitFx ~= "" and (now - NativeFiredStamp.skinHitFx) > 0.2 then
			invokeModuleByRole(SkinHitFx, { "hit", "impact", "damage", "play", "spawn", "trigger" }, hitFx, pos, true, victimChar, wModel)
			invokeModuleByRole(SkinHitFx, { "kill", "finisher", "death" }, hitFx, pos, true, victimChar, wModel)
			invokeModuleByRole(FivemSkinFx, { "hit", "impact", "damage", "kill", "finisher", "play", "spawn", "trigger" }, hitFx, pos, true, victimChar, wModel)
		end

		if isChainFinisherSkin(skinId, hitFx) and (now - NativeFiredStamp.finisher) > 0.2 then
			local finData = {
				attacker = char,
				attackerModel = char,
				victim = victimChar,
				victimModel = victimChar,
				target = victimChar,
				targetModel = victimChar,
				position = pos,
				pos = pos,
				cframe = CFrame.new(pos),
				killBorder = false,
				showBorder = false,
				border = false,
				vignette = false,
				blur = false,
			}
			if FinisherPlayer then
				if type(FinisherPlayer.play) == "function" then
					pcall(FinisherPlayer.play, finData)
				else
					invokeModuleByRole(FinisherPlayer, { "play", "start", "trigger", "spawn" }, finData)
				end
			end
			for _, m in ipairs(ExtraFinisherModules) do
				invokeModuleByRole(m, { "play", "start", "trigger", "spawn" }, finData)
			end
		end

		InternalVfxDepth -= 1

		if not DeathHitVfxConfig.UseHitVfxOnDeath then
			emitServerVfxBurst(pos, skinId, hitFx, true)
		end
	end

	clearKillScreenEffects()
	task.defer(clearKillScreenEffects)
	task.delay(0.08, clearKillScreenEffects)
	task.delay(0.25, clearKillScreenEffects)
end

-- ============================================================================
-- 6. ระบบช่วยตีไม้ + ไม้คริ 100% ตีโดนยังไงก็ตาย (Crit100InstantKill Burst)
-- ============================================================================
local function executeCritInstantKillBurst(targetModel, weaponAnchor, fallbackHitPart)
	if not BatCombatConfig.Crit100InstantKill then return end
	if not targetModel or targetModel == LocalPlayer.Character then return end

	local hum = targetModel:FindFirstChildOfClass("Humanoid")
	if not hum or hum.Health <= 0 then return end

	local now = os.clock()
	if CritBurstCooldown[targetModel] and (now - CritBurstCooldown[targetModel]) < 0.28 then
		return
	end
	CritBurstCooldown[targetModel] = now
	recordAttackedTarget(targetModel)

	if not _firetouchinterest or not weaponAnchor or not weaponAnchor.Parent then
		return
	end

	local headPart = targetModel:FindFirstChild("Head")
	local rootPart = targetModel:FindFirstChild("HumanoidRootPart")
		or targetModel:FindFirstChild("UpperTorso")
		or targetModel:FindFirstChild("Torso")

	local primaryTarget = (BatCombatConfig.ForceHeadshot and headPart and headPart:IsA("BasePart"))
		and headPart
		or (fallbackHitPart and fallbackHitPart:IsA("BasePart") and fallbackHitPart)
		or headPart
		or rootPart

	if not primaryTarget then return end

	local burstCount = math.clamp(math.floor((BatCombatConfig.CritBurstHits or 8) + 0.5), 1, 15)

	task.spawn(function()
		for i = 1, burstCount do
			if not hum or hum.Health <= 0 or not weaponAnchor or not weaponAnchor.Parent then
				break
			end
			local partToHit = (BatCombatConfig.ForceHeadshot and headPart and headPart.Parent)
				and headPart
				or ((i % 2 == 1 and primaryTarget and primaryTarget.Parent) and primaryTarget or (rootPart or primaryTarget))

			if partToHit and partToHit.Parent then
				pcall(_firetouchinterest, partToHit, weaponAnchor, 0)
				pcall(_firetouchinterest, partToHit, weaponAnchor, 1)
			end
			if i % 3 == 0 then
				task.wait()
			end
		end
	end)
end

local function applyBatHitbox(weaponModel)
	if not weaponModel then return end
	local wType = detectWeaponType(weaponModel)
	if wType ~= "bat" then return end

	for _, ch in ipairs(weaponModel:GetChildren()) do
		if CustomInstances[ch] and ch.Name == "MeshPart" and ch:IsA("BasePart") and ch.Transparency == 1 and not ch:FindFirstChildOfClass("SpecialMesh") then
			CustomInstances[ch] = nil
			ch:Destroy()
		end
	end

	local mult = BatCombatConfig.HitboxMultiplier or 1.0
	if mult <= 1.0 then return end

	local anchor = weaponModel:FindFirstChild("MeshAnchor")
		or weaponModel:FindFirstChild("Handle")
		or weaponModel:FindFirstChildWhichIsA("BasePart")
	if not anchor or not anchor:IsA("BasePart") then return end

	local ext = Instance.new("Part")
	ext.Name = "MeshPart"
	ext.Size = Vector3.new(1.8 * mult, 3.6 * mult, 1.8 * mult)
	ext.CFrame = anchor.CFrame * CFrame.new(0, 1.2, 0)
	ext.Transparency = 1
	ext.LocalTransparencyModifier = 1
	ext.CanCollide = false
	ext.CanQuery = false
	ext.CanTouch = true
	ext.Massless = true
	ext.Anchored = false
	CustomInstances[ext] = true

	local weld = Instance.new("WeldConstraint")
	CustomInstances[weld] = true
	weld.Part0 = anchor
	weld.Part1 = ext
	weld.Parent = ext

	ext.Touched:Connect(function(hit)
		local myChar = LocalPlayer.Character
		if not myChar or not weaponModel:IsDescendantOf(myChar) then return end
		if (os.clock() - LastSwingTime) > 0.52 then return end
		if not hit or hit:IsDescendantOf(myChar) then return end

		local model = hit:FindFirstAncestorOfClass("Model")
		if not model or model == myChar then return end
		local hum = model:FindFirstChildOfClass("Humanoid")
		if not hum or hum.Health <= 0 then return end

		local now = os.clock()
		if TouchForwardCooldown[model] and (now - TouchForwardCooldown[model]) < 0.16 then
			return
		end
		TouchForwardCooldown[model] = now
		recordAttackedTarget(model)

		if KnifeTakedownConfig.Enabled and KnifeTakedownConfig.TriggerOnHit and not KnifeTakedownConfig.RequireKnife then
			task.defer(triggerKnifeTakedown, model)
		end

		if BatCombatConfig.Crit100InstantKill then
			executeCritInstantKillBurst(model, anchor, hit)
		elseif _firetouchinterest and anchor and anchor.Parent then
			pcall(_firetouchinterest, hit, anchor, 0)
			task.defer(function()
				if hit and hit.Parent and anchor and anchor.Parent then
					pcall(_firetouchinterest, hit, anchor, 1)
				end
			end)
		end
	end)

	ext.Parent = weaponModel
end

local function performSoftLockOn()
	if not BatCombatConfig.SoftLockEnabled then return end
	local myChar = LocalPlayer.Character
	local myRoot = myChar and myChar:FindFirstChild("HumanoidRootPart")
	local myHum = myChar and myChar:FindFirstChildOfClass("Humanoid")
	if not myRoot or not myHum or myHum.Health <= 0 then return end

	local bestRoot = nil
	local bestDist = BatCombatConfig.SoftLockRange

	for _, plr in ipairs(Players:GetPlayers()) do
		if plr ~= LocalPlayer and plr.Character then
			local tChar = plr.Character
			local tHum = tChar:FindFirstChildOfClass("Humanoid")
			local tRoot = tChar:FindFirstChild("HumanoidRootPart")
			if tHum and tHum.Health > 0 and tRoot then
				local delta = tRoot.Position - myRoot.Position
				local flatDelta = Vector3.new(delta.X, 0, delta.Z)
				local dist = flatDelta.Magnitude
				if dist > 0.3 and dist < bestDist then
					bestDist = dist
					bestRoot = tRoot
				end
			end
		end
	end

	if bestRoot then
		local lookPos = Vector3.new(bestRoot.Position.X, myRoot.Position.Y, bestRoot.Position.Z)
		myRoot.CFrame = CFrame.lookAt(myRoot.Position, lookPos)
	end
end

-- ============================================================================
-- 7. ดัก RemoteEvents + ตรวจชื่อเราตีเขาตายใน KillFeed UI + Humanoid
-- ============================================================================
local function rewriteVfxEventArgs(...)
	if not hasAnyCustomSkin() then
		return ...
	end
	local n = select("#", ...)
	if n == 0 then return ... end
	local args = { ... }

	if not analyzeCombatOwnership(args, n) then
		return ...
	end

	local char = LocalPlayer.Character
	local detectedWType = nil
	local detectedPos = nil
	local detectedKill = isKillPayload(args, n)
	local detectedVictim = nil

	for i = 1, n do
		local v = args[i]
		if typeof(v) == "Vector3" then
			detectedPos = v
		elseif typeof(v) == "Instance" then
			if char and v:IsDescendantOf(char) then
				local wt = WeaponModelNameToType[v.Name]
				if wt then detectedWType = wt end
			elseif v:IsA("Player") and v ~= LocalPlayer then
				local vChar = v.Character
				if vChar then
					detectedVictim = vChar
					local hrp = vChar:FindFirstChild("HumanoidRootPart")
					if hrp and not detectedPos then detectedPos = hrp.Position end
				end
			elseif v:IsA("Model") and v:FindFirstChildOfClass("Humanoid") and v ~= char then
				detectedVictim = v
				local hrp = v:FindFirstChild("HumanoidRootPart")
				if hrp and not detectedPos then detectedPos = hrp.Position end
			elseif v:IsA("BasePart") and (not char or not v:IsDescendantOf(char)) then
				if not detectedPos then detectedPos = v.Position end
				local m = v:FindFirstAncestorOfClass("Model")
				if m and m:FindFirstChildOfClass("Humanoid") and m ~= char then
					detectedVictim = m
				end
			end
		elseif type(v) == "string" then
			local low = v:lower()
			if low == "bat" or low == "saimaibat" then
				detectedWType = "bat"
			elseif low == "knife" or low == "saimaiknife" then
				detectedWType = "knife"
			elseif isOtherPlayerIdentity(v) then
				local vicChar = resolveCharacterFromValue(v)
				if vicChar and vicChar ~= char then
					detectedVictim = vicChar
					local hrp = vicChar:FindFirstChild("HumanoidRootPart")
					if hrp and not detectedPos then detectedPos = hrp.Position end
				end
			end
		elseif type(v) == "table" then
			local p = v.pos or v.position or v.hitPos or v.HitPos or v.origin
			if typeof(p) == "Vector3" then detectedPos = p end
			for _, f in ipairs(ExplicitVictimFields) do
				local vicChar = resolveCharacterFromValue(v[f])
				if vicChar and vicChar ~= char then
					detectedVictim = vicChar
					local hrp = vicChar:FindFirstChild("HumanoidRootPart")
					if hrp and not detectedPos then detectedPos = hrp.Position end
					break
				end
			end
			local wt = v.weapon or v.Weapon or v.weaponType or v.WeaponType
			if type(wt) == "string" then
				local low = wt:lower()
				if low:find("knife") then detectedWType = "knife"
				elseif low:find("bat") then detectedWType = "bat" end
			end
		end
	end

	local wType = detectedWType or getActiveWeaponType()
	local sid = EquippedSkins[wType]
	if not sid or sid == "default" then
		return ...
	end

	if detectedVictim then
		recordAttackedTarget(detectedVictim)
		local hum = detectedVictim:FindFirstChildOfClass("Humanoid")
		if hum and hum.Health <= 0 then
			detectedKill = true
		end
		if detectedKill then
			markVerifiedKill(detectedVictim)
		end
	end

	if DeathHitVfxConfig.DisableHitVfxOnAlive and not detectedKill then
		return ...
	end

	local hitFx = getEquippedHitFx(wType)
	for i = 1, n do
		args[i] = upgradeArgValue(args[i], sid, hitFx, false)
	end

	if detectedPos then
		if detectedKill then
			task.defer(triggerKillVFX, detectedPos, wType, detectedVictim)
		elseif not DeathHitVfxConfig.DisableHitVfxOnAlive then
			task.defer(triggerHitVFX, detectedPos, wType, detectedVictim)
		end
	end

	return table.unpack(args, 1, n)
end

local WrappedCallbacks = setmetatable({}, { __mode = "k" })
local function hookVfxRemote(remote)
	if not _getconnections or not _hookfunction then return end
	if not remote or not remote:IsA("RemoteEvent") then return end
	local low = remote.Name:lower()
	if low:find("guard") or low:find("ban") or low:find("kick") or low:find("report") or low:find("anti")
		or low:find("move") or low:find("pos") or low:find("sync") or low:find("replicat") or low:find("ping") then
		return
	end
	if low:find("fx") or low:find("hit") or low:find("kill") or low:find("skin") or low:find("hakuro") or low:find("finisher") or low:find("feed") then
		pcall(function()
			for _, conn in ipairs(_getconnections(remote.OnClientEvent)) do
				local fn = conn.Function
				if fn and not _iscclosure(fn) and not WrappedCallbacks[fn] then
					WrappedCallbacks[fn] = true
					local origFn
					origFn = _hookfunction(fn, _newcclosure(function(...)
						return origFn(rewriteVfxEventArgs(...))
					end))
				end
			end
		end)
	end
end

task.spawn(function()
	local ok, list = pcall(ReplicatedStorage.GetDescendants, ReplicatedStorage)
	if ok and type(list) == "table" then
		for i, obj in ipairs(list) do
			if i % 500 == 0 then task.wait() end
			if obj:IsA("RemoteEvent") then
				hookVfxRemote(obj)
			end
		end
	end
end)

ReplicatedStorage.DescendantAdded:Connect(function(obj)
	if obj:IsA("RemoteEvent") then
		task.defer(hookVfxRemote, obj)
	end
end)

-- ============================================================================
-- ระบบตรวจจับรายชื่อจาก KillFeed (ดูชื่อเราตีเขาตาย -> เล่นเอฟเฟกต์ตรงศพทันที)
-- ============================================================================
local ProcessedFeedItems = setmetatable({}, { __mode = "k" })

local function getTargetRootPosition(targetChar)
	if not targetChar then return nil end
	local hrp = targetChar:FindFirstChild("HumanoidRootPart")
		or targetChar:FindFirstChild("Torso")
		or targetChar:FindFirstChild("UpperTorso")
		or targetChar:FindFirstChildWhichIsA("BasePart")
	return hrp and hrp.Position or nil
end

local function findBestOtherPlayerInText(cleanText, minPosAfter)
	local bestPlayer = nil
	local bestPos = math.huge
	for _, p in ipairs(Players:GetPlayers()) do
		if p ~= LocalPlayer then
			local pos = findPlayerMatchInText(cleanText, p)
			if pos and (not minPosAfter or pos > minPosAfter) and pos < bestPos then
				bestPos = pos
				bestPlayer = p
			end
		end
	end
	return bestPlayer, bestPos
end

local function isMultiRowFeedList(container)
	if not container or container:IsA("TextLabel") or container:IsA("TextButton") then
		return false
	end
	if container:IsA("ScrollingFrame") then
		return true
	end
	local listLayout = container:FindFirstChildWhichIsA("UIListLayout")
	if listLayout and listLayout.FillDirection == Enum.FillDirection.Vertical then
		local frameChildren = 0
		for _, ch in ipairs(container:GetChildren()) do
			if ch:IsA("GuiObject") and ch.Visible then
				frameChildren += 1
				if frameChildren >= 2 then
					return true
				end
			end
		end
	end
	return false
end

local function checkKillfeedItem(item)
	if not item or not item.Parent or ProcessedFeedItems[item] then return end
	if not hasAnyCustomSkin() then return end
	if isMultiRowFeedList(item) then return end

	local labels = {}
	if item:IsA("TextLabel") or item:IsA("TextButton") then
		table.insert(labels, item)
	else
		for _, d in ipairs(item:GetDescendants()) do
			if d:IsA("TextLabel") or d:IsA("TextButton") then
				table.insert(labels, d)
			end
		end
	end
	if #labels == 0 or #labels > 10 then return end

	local killerLabelX = nil
	local killerLabelY = nil
	local victimPlayer = nil

	for _, lbl in ipairs(labels) do
		local clean = stripRichText(lbl.Text or "")
		if clean ~= "" then
			local myPos = findPlayerMatchInText(clean, LocalPlayer)
			if myPos then
				local sameLineVic, vicPos = findBestOtherPlayerInText(clean, nil)
				if sameLineVic and vicPos then
					if myPos < vicPos then
						victimPlayer = sameLineVic
						break
					else
						return
					end
				else
					killerLabelX = lbl.AbsolutePosition.X
					killerLabelY = lbl.AbsolutePosition.Y
				end
			end
		end
	end

	if not victimPlayer and killerLabelX and killerLabelY then
		local bestX = math.huge
		for _, lbl in ipairs(labels) do
			local clean = stripRichText(lbl.Text or "")
			if clean ~= "" and not findPlayerMatchInText(clean, LocalPlayer) then
				local cand = findBestOtherPlayerInText(clean, nil)
				if cand then
					local dy = math.abs(lbl.AbsolutePosition.Y - killerLabelY)
					local dx = lbl.AbsolutePosition.X - killerLabelX
					if dy <= 18 then
						if dx > 5 and lbl.AbsolutePosition.X < bestX then
							bestX = lbl.AbsolutePosition.X
							victimPlayer = cand
						elseif dx < -5 then
							return
						end
					end
				end
			end
		end
	end

	if victimPlayer and victimPlayer.Character then
		ProcessedFeedItems[item] = true
		local vChar = victimPlayer.Character
		markVerifiedKill(vChar)

		local pending = PendingDeathRecords[vChar]
		local pos = (pending and (os.clock() - pending.time) <= 1.2 and pending.pos)
			or getTargetRootPosition(vChar)
		local wType = (pending and pending.wType) or getHeldWeaponType() or LastSwingWeapon

		if pos then
			triggerKillVFX(pos, wType, vChar)
		end
	end
end

local HookedFeedLabels = setmetatable({}, { __mode = "k" })

pcall(function()
	local pgui = LocalPlayer:FindFirstChildOfClass("PlayerGui") or LocalPlayer:WaitForChild("PlayerGui", 5)
	if pgui then
		clearKillScreenEffects()

		pgui.DescendantAdded:Connect(function(desc)
			if isScreenBorderGuiObject(desc) then
				lockOutBorderGui(desc)
				return
			end
			task.defer(function()
				if desc and desc.Parent and isScreenBorderGuiObject(desc) then
					lockOutBorderGui(desc)
				end
			end)

			if not hasAnyCustomSkin() then return end
			if CustomInstances[desc] then return end
			if not (desc:IsA("Frame") or desc:IsA("CanvasGroup") or desc:IsA("TextLabel")) then return end

			local fullLow = desc:GetFullName():lower()
			if fullLow:find("feed") or fullLow:find("kill") or fullLow:find("death") or fullLow:find("notice") or fullLow:find("notify") then
				local targetItem = desc
				if desc:IsA("TextLabel") and desc.Parent and not isMultiRowFeedList(desc.Parent) then
					targetItem = desc.Parent
				end

				if desc:IsA("TextLabel") and not HookedFeedLabels[desc] then
					HookedFeedLabels[desc] = true
					local createdAt = os.clock()
					local conn
					conn = desc:GetPropertyChangedSignal("Text"):Connect(function()
						if (os.clock() - createdAt) > 0.6 then
							if conn then conn:Disconnect() end
							return
						end
						checkKillfeedItem(targetItem)
					end)
					task.delay(0.65, function()
						if conn then conn:Disconnect() end
					end)
				end

				task.defer(checkKillfeedItem, targetItem)
				task.delay(0.05, function()
					checkKillfeedItem(targetItem)
				end)
			end
		end)
	end
end)

UserInputService.InputBegan:Connect(function(input, gp)
	if gp then return end
	if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
		local held = getHeldWeaponType()
		if held then
			if held == "bat" then
				performSoftLockOn()
			end
			triggerSwingVFX(held)
		end

		-- กดตีในเกมปุ๊บ ออกท่า Knife Takedown / Finisher (อีโมร้อย) ให้ทันที
		if KnifeTakedownConfig.Enabled and KnifeTakedownConfig.TriggerOnSwing and canTriggerTakedownWithCurrentLoadout() then
			triggerKnifeTakedown(nil)
		end
	end
end)

local HookedHumanoids = setmetatable({}, { __mode = "k" })
local LastHumHealth = setmetatable({}, { __mode = "k" })

local function isConfirmedOurHit(hum, targetChar, isDeathCheck)
	local now = os.clock()

	if isDeathCheck then
		local verifiedAt = VerifiedKillTargets[hum] or (targetChar and VerifiedKillTargets[targetChar])
		if verifiedAt and (now - verifiedAt) <= 3.0 then
			return true
		end
	end

	local creator = hum:FindFirstChild("creator") or hum:FindFirstChild("Creator")
	if creator and creator:IsA("ObjectValue") and creator.Value ~= nil then
		if isLocalPlayerIdentity(creator.Value) then
			if isDeathCheck then markVerifiedKill(targetChar) end
			return true
		elseif isOtherPlayerIdentity(creator.Value) then
			return false
		end
	end

	for _, inst in ipairs({ hum, targetChar }) do
		if inst then
			for _, attrName in ipairs({ "LastHitBy", "Killer", "Attacker", "LastAttacker", "DamageBy", "KillBy", "Murderer" }) do
				local val = inst:GetAttribute(attrName)
				if val ~= nil and val ~= "" then
					if isLocalPlayerIdentity(val) then
						if isDeathCheck then markVerifiedKill(targetChar) end
						return true
					elseif isOtherPlayerIdentity(val) then
						return false
					end
				end
			end
		end
	end

	if isDeathCheck then
		return false
	end

	local held = getHeldWeaponType()
	if not held or (now - LastSwingTime) > 0.65 then return false end

	local myChar = LocalPlayer.Character
	local myRoot = myChar and myChar:FindFirstChild("HumanoidRootPart")
	local vicRoot = targetChar and (targetChar:FindFirstChild("HumanoidRootPart") or targetChar:FindFirstChildWhichIsA("BasePart"))
	if not myRoot or not vicRoot then return false end

	local delta = vicRoot.Position - myRoot.Position
	local dist = delta.Magnitude
	local maxRange = 10.5 * math.max(1, BatCombatConfig.HitboxMultiplier)
	if dist > maxRange then return false end

	if dist > 0.1 then
		local dot = myRoot.CFrame.LookVector:Dot(delta.Unit)
		if dot < 0.05 then
			return false
		end
	end

	return true
end

local function handleTargetDeathEvent(hum, targetChar)
	local pos = getTargetRootPosition(targetChar)
	if not pos then return end
	local wType = getHeldWeaponType() or LastSwingWeapon

	if isConfirmedOurHit(hum, targetChar, true) then
		triggerKillVFX(pos, wType, targetChar)
		return
	end

	PendingDeathRecords[targetChar] = {
		pos = pos,
		time = os.clock(),
		wType = wType,
	}

	task.delay(0.12, function()
		if not targetChar or not targetChar.Parent then return end
		if KillVfxCooldown[targetChar] then return end
		if isConfirmedOurHit(hum, targetChar, true) then
			triggerKillVFX(pos, wType, targetChar)
		end
	end)
end

local function watchTargetHumanoid(hum)
	if not hum or not hum:IsA("Humanoid") or HookedHumanoids[hum] then return end
	HookedHumanoids[hum] = true
	LastHumHealth[hum] = hum.Health

	hum.Died:Connect(function()
		if not hasAnyCustomSkin() then return end
		local targetChar = hum.Parent
		if not targetChar or targetChar == LocalPlayer.Character then return end
		handleTargetDeathEvent(hum, targetChar)
	end)

	hum.HealthChanged:Connect(function(hp)
		local prev = LastHumHealth[hum] or hp
		LastHumHealth[hum] = hp
		if not hasAnyCustomSkin() then return end
		local targetChar = hum.Parent
		if not targetChar or targetChar == LocalPlayer.Character then return end

		if hp <= 0 then
			handleTargetDeathEvent(hum, targetChar)
		elseif hp < prev then
			if isConfirmedOurHit(hum, targetChar, false) then
				recordAttackedTarget(targetChar)
				if not DeathHitVfxConfig.DisableHitVfxOnAlive then
					local pos = getTargetRootPosition(targetChar)
					if pos then
						triggerHitVFX(pos, getHeldWeaponType() or LastSwingWeapon, targetChar)
					end
				end
			end
		elseif hp > 20 then
			KillVfxCooldown[hum] = nil
			KillVfxCooldown[targetChar] = nil
			VerifiedKillTargets[hum] = nil
			VerifiedKillTargets[targetChar] = nil
			PendingDeathRecords[targetChar] = nil
		end
	end)
end

local function hookPlayerCharacter(plr)
	if plr == LocalPlayer then return end
	if plr.Character then
		local hum = plr.Character:FindFirstChildOfClass("Humanoid")
		if hum then watchTargetHumanoid(hum) end
	end
	plr.CharacterAdded:Connect(function(char)
		local hum = char:WaitForChild("Humanoid", 5)
		if hum then watchTargetHumanoid(hum) end
	end)
end

for _, plr in ipairs(Players:GetPlayers()) do
	hookPlayerCharacter(plr)
end
Players.PlayerAdded:Connect(hookPlayerCharacter)

task.spawn(function()
	local ok, list = pcall(workspace.GetDescendants, workspace)
	if ok and type(list) == "table" then
		for i, desc in ipairs(list) do
			if i % 600 == 0 then task.wait() end
			if desc:IsA("Humanoid") then
				watchTargetHumanoid(desc)
			end
		end
	end
end)
workspace.DescendantAdded:Connect(function(desc)
	if desc:IsA("Humanoid") then watchTargetHumanoid(desc) end
end)

-- ============================================================================
-- 8. Fast-Exit __namecall Hook + บังคับ 100% Crit & Instant Kill บนแพ็กเก็ตโจมตี
-- ============================================================================
local TargetAttributeKeys = {
	WeaponSkin = true,
	Skin = true,
	SkinId = true,
	EquippedSkin = true,
	SaimaiSkin = true,
	HitFx = true,
	SkinHitFx = true,
	KillFeedSkin = true,
}
for wType in pairs(WeaponOrders) do
	TargetAttributeKeys["SaimaiSkin_" .. wType] = true
	TargetAttributeKeys["SaimaiOwnedSkins_" .. wType] = true
end

local CritAttributeKeys = {
	CritChance = true,
	CriticalChance = true,
	CritRate = true,
	CriticalRate = true,
}

local HookedMethods = {
	GetAttribute = true,
	GetAttributes = true,
	HasTag = true,
	GetTags = true,
	GetChildren = true,
	GetDescendants = true,
	FindFirstChild = true,
	FindFirstChildOfClass = true,
	FindFirstChildWhichIsA = true,
	FireServer = true,
	InvokeServer = true,
}

local function isCombatAttackRemoteName(nameLow)
	if nameLow:find("guard") or nameLow:find("ban") or nameLow:find("kick") or nameLow:find("report")
		or nameLow:find("anti") or nameLow:find("flag") or nameLow:find("detect")
		or nameLow:find("move") or nameLow:find("pos") or nameLow:find("cframe")
		or nameLow:find("sync") or nameLow:find("replicat") or nameLow:find("ping")
		or nameLow:find("heartbeat") or nameLow:find("anim") or nameLow:find("sound")
		or nameLow:find("audio") or nameLow:find("vfx") or nameLow:find("fx")
		or nameLow:find("skin") or nameLow:find("equip") or nameLow:find("chat")
		or nameLow:find("emote") or nameLow:find("phone") or nameLow:find("bank") or nameLow:find("carry") then
		return false
	end
	return nameLow:find("hit") or nameLow:find("damage") or nameLow:find("dmg")
		or nameLow:find("attack") or nameLow:find("swing") or nameLow:find("slash")
		or nameLow:find("strike") or nameLow:find("melee") or nameLow:find("bat")
		or nameLow:find("knife") or nameLow:find("combat") or nameLow:find("hurt") or nameLow:find("crit")
end

local function upgradeAttackPacketForCrit(args, n)
	local targetChar = nil
	local myChar = LocalPlayer.Character

	for i = 1, n do
		local v = args[i]
		if typeof(v) == "Instance" then
			if v:IsA("Player") and v ~= LocalPlayer and v.Character then
				targetChar = v.Character
			elseif v:IsA("Model") and v ~= myChar and v:FindFirstChildOfClass("Humanoid") then
				targetChar = v
			elseif v:IsA("BasePart") and (not myChar or not v:IsDescendantOf(myChar)) then
				local m = v:FindFirstAncestorOfClass("Model")
				if m and m ~= myChar and m:FindFirstChildOfClass("Humanoid") then
					targetChar = m
				end
			end
		elseif type(v) == "table" then
			for _, f in ipairs(ExplicitVictimFields) do
				local resolved = resolveCharacterFromValue(v[f])
				if resolved and resolved ~= myChar then
					targetChar = resolved
					break
				end
			end
		end
	end

	local targetHead = (BatCombatConfig.ForceHeadshot and targetChar) and targetChar:FindFirstChild("Head") or nil

	for i = 1, n do
		local v = args[i]
		if typeof(v) == "Instance" and v:IsA("BasePart") and targetHead and targetChar and v:IsDescendantOf(targetChar) then
			args[i] = targetHead
		elseif type(v) == "table" then
			if v.isCrit ~= nil or v.crit == nil then v.isCrit = true end
			if v.crit ~= nil then v.crit = true end
			if v.critical ~= nil then v.critical = true end
			if v.isCritical ~= nil then v.isCritical = true end
			if v.Crit ~= nil then v.Crit = true end
			if v.IsCrit ~= nil then v.IsCrit = true end
			if v.critChance ~= nil then v.critChance = 100 end
			if v.CritChance ~= nil then v.CritChance = 100 end
			if v.critRate ~= nil then v.critRate = 1 end
			if v.critMultiplier ~= nil then v.critMultiplier = math.max(tonumber(v.critMultiplier) or 2, 10) end
			if v.CritMultiplier ~= nil then v.CritMultiplier = math.max(tonumber(v.CritMultiplier) or 2, 10) end
			if v.isHeavy ~= nil then v.isHeavy = true end
			if v.heavy ~= nil then v.heavy = true end
			if v.charged ~= nil then v.charged = true end
			if v.charge ~= nil and type(v.charge) == "number" then v.charge = math.max(v.charge, 1) end
			if targetHead then
				if v.headshot ~= nil then v.headshot = true end
				if v.isHeadshot ~= nil then v.isHeadshot = true end
				if v.Headshot ~= nil then v.Headshot = true end
				if typeof(v.hitPart) == "Instance" then v.hitPart = targetHead end
				if typeof(v.HitPart) == "Instance" then v.HitPart = targetHead end
				if typeof(v.part) == "Instance" then v.part = targetHead end
				if type(v.partName) == "string" then v.partName = "Head" end
				if type(v.PartName) == "string" then v.PartName = "Head" end
				if typeof(v.hitPos) == "Vector3" then v.hitPos = targetHead.Position end
				if typeof(v.HitPos) == "Vector3" then v.HitPos = targetHead.Position end
			end
		end
	end

	return targetChar
end

local function filterCustomChildren(list)
	if type(list) ~= "table" then return list end
	local filtered = {}
	for _, ch in ipairs(list) do
		if not CustomInstances[ch] then
			table.insert(filtered, ch)
		end
	end
	return filtered
end

if _hookmetamethod then
	pcall(function()
		local oldNamecall
		oldNamecall = _hookmetamethod(game, "__namecall", _newcclosure(function(self, ...)
			if typeof(self) ~= "Instance" then
				return oldNamecall(self, ...)
			end

			local method = getnamecallmethod()
			if not HookedMethods[method] then
				return oldNamecall(self, ...)
			end

			local isFromExecutor = _checkcaller()
			local caller = not isFromExecutor and _getcallingscript() or nil
			local isSecurity = (not isFromExecutor) and isGameSecurityCaller(caller)

			if method == "FireServer" or method == "InvokeServer" then
				local rLow = self.Name:lower()
				if isSecurity then
					if rLow:find("guard") or rLow:find("report") or rLow:find("flag") or rLow:find("detect") or rLow:find("anticheat") then
						return nil
					end
					return oldNamecall(self, ...)
				end

				-- เมื่อตัวเกมส่งแพ็กเก็ตโจมตี (รวมถึงปุ่มตีบนมือถือ) ให้สั่งออกท่า Knife Takedown / อีโมร้อยทันที
				if not isFromExecutor and method == "FireServer" and isCombatAttackRemoteName(rLow) then
					if KnifeTakedownConfig.Enabled and canTriggerTakedownWithCurrentLoadout() then
						task.defer(triggerKnifeTakedown, nil)
					end
				end

				-- โหมดไม้คริ 100% ตีโดนยังไงก็ตาย: บังคับค่าคริ + ยิงฮิตซ้อนตอนไม้ตีโดนเป้า
				if not isFromExecutor and BatCombatConfig.Crit100InstantKill and method == "FireServer" and isCombatAttackRemoteName(rLow) then
					local held = getHeldWeaponType()
					if held == "bat" or (LastSwingWeapon == "bat" and (os.clock() - LastSwingTime) <= 0.85) then
						local n = select("#", ...)
						if n > 0 then
							local args = { ... }
							local targetChar = upgradeAttackPacketForCrit(args, n)
							if targetChar then
								recordAttackedTarget(targetChar)
								local hum = targetChar:FindFirstChildOfClass("Humanoid")
								local now = os.clock()
								local burstCount = math.clamp(math.floor((BatCombatConfig.CritBurstHits or 8) + 0.5), 1, 15)

								if hum and hum.Health > 0 and burstCount > 1 and (not RemoteBurstCooldown[targetChar] or (now - RemoteBurstCooldown[targetChar]) >= 0.32) then
									RemoteBurstCooldown[targetChar] = now
									local extraHits = burstCount - 1
									task.spawn(function()
										for j = 1, extraHits do
											if not hum or hum.Health <= 0 or not self or not self.Parent then
												break
											end
											pcall(oldNamecall, self, table.unpack(args, 1, n))
											if j % 3 == 0 then
												task.wait()
											end
										end
									end)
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
				if isFromExecutor or not myChar or (self ~= myChar and self.Parent ~= myChar) then
					return oldNamecall(self, ...)
				end

				if isF5BypassActive() and self == myChar then
					if method == "FindFirstChild" or method == "FindFirstChildOfClass" or method == "FindFirstChildWhichIsA" then
						local arg1 = ...
						if WeaponModelNameToType[arg1] or arg1 == "Tool" then
							return nil
						end
					else
						local list = oldNamecall(self, ...)
						if type(list) == "table" then
							local filtered = {}
							for _, ch in ipairs(list) do
								if not CustomInstances[ch] and not WeaponModelNameToType[ch.Name] and not ch:IsA("Tool") then
									table.insert(filtered, ch)
								end
							end
							return filtered
						end
					end
				elseif method == "GetChildren" or method == "GetDescendants" then
					local res = oldNamecall(self, ...)
					return filterCustomChildren(res)
				end

				return oldNamecall(self, ...)
			end

			if method == "GetAttribute" then
				local attr = ...
				if BatCombatConfig.Crit100InstantKill and not isFromExecutor and not isSecurity and CritAttributeKeys[attr] then
					if self == LocalPlayer or (myChar and (self == myChar or self:IsDescendantOf(myChar))) then
						return (attr == "CritRate" or attr == "CriticalRate") and 1 or 100
					end
				end

				if isF5BypassActive() and not isFromExecutor and (self == LocalPlayer or (myChar and self == myChar)) and type(attr) == "string" and not TargetAttributeKeys[attr] then
					local aLow = attr:lower()
					if aLow:find("weapon") or aLow:find("bat") or aLow:find("knife") or aLow:find("tool") or aLow:find("equip") or aLow:find("combat") or aLow:find("hold") then
						return nil
					end
				end

				if not TargetAttributeKeys[attr] then
					return oldNamecall(self, ...)
				end

				if (isFromExecutor and InternalVfxDepth <= 0 and _getcallingscript() == nil) or isSecurity then
					return oldNamecall(self, ...)
				end

				if self == LocalPlayer or (myChar and self == myChar) then
					local skinWType = type(attr) == "string" and attr:match("^SaimaiSkin_(.+)$")
					if skinWType and EquippedSkins[skinWType] ~= nil then
						return EquippedSkins[skinWType]
					end
					local ownedWType = type(attr) == "string" and attr:match("^SaimaiOwnedSkins_(.+)$")
					if ownedWType and AllOwnedStrByWeapon[ownedWType] ~= nil then
						return AllOwnedStrByWeapon[ownedWType]
					end
					if attr == "KillFeedSkin" then
						return EquippedSkins[getActiveWeaponType()]
					end
				elseif myChar and WeaponModelNameToType[self.Name] and self:IsDescendantOf(myChar) then
					local wType = WeaponModelNameToType[self.Name]
					local sid = EquippedSkins[wType]
					if attr == "WeaponSkin" or attr == "Skin" or attr == "SkinId" or attr == "EquippedSkin" or attr == "SaimaiSkin" or attr == ("SaimaiSkin_" .. wType) then
						return sid
					elseif attr == "HitFx" or attr == "SkinHitFx" then
						local fx = getEquippedHitFx(wType)
						if fx then return fx end
					end
				end

				return oldNamecall(self, ...)
			end

			if method == "GetAttributes" then
				local isPlayerTarget = (self == LocalPlayer or (myChar and self == myChar))
				local wType = (myChar ~= nil and WeaponModelNameToType[self.Name] and self:IsDescendantOf(myChar)) and WeaponModelNameToType[self.Name] or nil
				if not isPlayerTarget and not wType then
					return oldNamecall(self, ...)
				end

				if (isFromExecutor and InternalVfxDepth <= 0 and _getcallingscript() == nil) or isSecurity then
					return oldNamecall(self, ...)
				end

				local res = oldNamecall(self, ...)
				if type(res) == "table" then
					if isPlayerTarget then
						for wt, sid in pairs(EquippedSkins) do
							res["SaimaiSkin_" .. wt] = sid
							res["SaimaiOwnedSkins_" .. wt] = AllOwnedStrByWeapon[wt]
						end
					elseif wType then
						local sid = EquippedSkins[wType]
						res.WeaponSkin = sid
						res.Skin = sid
						res.SkinId = sid
						res.EquippedSkin = sid
						res.SaimaiSkin = sid
						local fx = getEquippedHitFx(wType)
						if fx then
							res.HitFx = fx
							res.SkinHitFx = fx
						end
					end
				end
				return res
			end

			if self == CollectionService then
				if method == "HasTag" then
					local inst, tag = ...
					if isF5BypassActive() and not isFromExecutor and (inst == LocalPlayer or (myChar and inst == myChar)) and type(tag) == "string" and tag ~= "hk_hakuro" then
						local tLow = tag:lower()
						if tLow:find("weapon") or tLow:find("bat") or tLow:find("knife") or tLow:find("tool") or tLow:find("equip") or tLow:find("combat") then
							return false
						end
					end

					local hakuroTag = (HakuroConfig and HakuroConfig.Tag) or "hk_hakuro"
					if (tag ~= "hk_hakuro" and tag ~= hakuroTag) or typeof(inst) ~= "Instance" or BypassTagSpoof then
						return oldNamecall(self, ...)
					end

					if (isFromExecutor and InternalVfxDepth <= 0 and _getcallingscript() == nil) or isSecurity then
						return false
					end

					if inst == LocalPlayer or (myChar and inst == myChar) then
						if EquippedSkins.bat == "hakuro" or EquippedSkins.knife == "hakuro" then
							return true
						end
					elseif myChar and WeaponModelNameToType[inst.Name] and inst:IsDescendantOf(myChar) then
						local wt = WeaponModelNameToType[inst.Name]
						if EquippedSkins[wt] == "hakuro" then
							return true
						end
					end
				elseif method == "GetTags" then
					if (EquippedSkins.bat == "hakuro" or EquippedSkins.knife == "hakuro") and isSecurity then
						local res = oldNamecall(self, ...)
						if type(res) == "table" then
							local hakuroTag = (HakuroConfig and HakuroConfig.Tag) or "hk_hakuro"
							local filtered = {}
							for _, t in ipairs(res) do
								if t ~= "hk_hakuro" and t ~= hakuroTag then
									table.insert(filtered, t)
								end
							end
							return filtered
						end
					end
				end
			end

			return oldNamecall(self, ...)
		end))
	end)
end

-- ============================================================================
-- 9. ค้นหาและสร้างโมเดลสกิน 3D (Async Indexing ไม่ให้ค้าง)
-- ============================================================================
local TemplatesByName = {}
task.spawn(function()
	local count = 0
	for _, root in ipairs({ ReplicatedStorage, ReplicatedFirst, Lighting, StarterPack }) do
		local ok, list = pcall(root.GetDescendants, root)
		if ok and type(list) == "table" then
			for _, obj in ipairs(list) do
				count += 1
				if count % 500 == 0 then task.wait() end
				if obj:IsA("Model") or obj:IsA("BasePart") then
					TemplatesByName[obj.Name:lower()] = obj
				end
			end
		end
	end

	if type(getnilinstances) == "function" then
		local ok, nils = pcall(getnilinstances)
		if ok and type(nils) == "table" then
			for i, inst in ipairs(nils) do
				if i % 500 == 0 then task.wait() end
				if typeof(inst) == "Instance" and (inst:IsA("Model") or inst:IsA("BasePart")) then
					TemplatesByName[inst.Name:lower()] = inst
				end
			end
		end
	end
end)

local function toAssetUri(id)
	if not id or id == "" then return nil end
	local s = tostring(id)
	if s:match("^%d+$") then
		return "rbxassetid://" .. s
	end
	return s
end

local function getOrBuildSkinModel(wType, skinId)
	if not skinId or skinId == "default" then return nil end
	local cacheKey = wType .. ":" .. skinId
	if SkinModelCache[cacheKey] then
		return SkinModelCache[cacheKey]
	end

	local spec = getWeaponSpec(wType, skinId) or {}
	local meshDataEntry = nil
	if type(SaimaiWeaponMeshData) == "table" then
		local byW = SaimaiWeaponMeshData[wType] or (SaimaiWeaponMeshData.Weapons and SaimaiWeaponMeshData.Weapons[wType])
		if type(byW) == "table" then
			meshDataEntry = byW[skinId] or (byW.Skins and byW.Skins[skinId])
		end
		if not meshDataEntry then
			meshDataEntry = SaimaiWeaponMeshData[skinId] or SaimaiWeaponMeshData[wType .. "_" .. skinId]
		end
	end

	local model = nil
	local tplName = spec.TemplateName or (meshDataEntry and meshDataEntry.TemplateName)
	local modelId = spec.ModelId or (meshDataEntry and meshDataEntry.ModelId)
	local meshId = spec.MeshId or (meshDataEntry and meshDataEntry.MeshId)
	local colorMap = spec.ColorMap or spec.TextureID or (meshDataEntry and (meshDataEntry.ColorMap or meshDataEntry.TextureID))
	local baseSize = spec.BaseSize or (meshDataEntry and meshDataEntry.BaseSize)

	if tplName and tplName ~= "" then
		local tpl = TemplatesByName[tplName:lower()]
		if not tpl then
			tpl = ReplicatedStorage:FindFirstChild(tplName, true)
		end
		if tpl then
			model = Instance.new("Model")
			local c = tpl:Clone()
			c.Parent = model
		end
	end

	if not model and modelId and modelId ~= "" and type(game.GetObjects) == "function" then
		local uri = toAssetUri(modelId)
		if uri then
			local ok, objs = pcall(function()
				return game:GetObjects(uri)
			end)
			if ok and type(objs) == "table" and objs[1] then
				model = Instance.new("Model")
				objs[1].Parent = model
			end
		end
	end

	if not model and meshId and meshId ~= "" then
		local meshUri = toAssetUri(meshId)
		local texUri = toAssetUri(colorMap)
		local mp = nil

		if type(Content) == "table" and type(Content.fromUri) == "function" then
			local okEm, em = pcall(function()
				return AssetService:CreateEditableMeshAsync(Content.fromUri(meshUri))
			end)
			if okEm and em then
				local okMp, res = pcall(function()
					return AssetService:CreateMeshPartAsync(em)
				end)
				if okMp and res then
					mp = res
				end
			end
		end

		if mp then
			if texUri then mp.TextureID = texUri end
			if typeof(baseSize) == "Vector3" then mp.Size = baseSize end
			model = Instance.new("Model")
			mp.Parent = model
		else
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
	end

	if model then
		SkinModelCache[cacheKey] = model
	end
	return model
end

-- ============================================================================
-- 10. ติดตั้ง Attachment + สวมโมเดล (Zero-Footprint) + ซิงก์ออร่า/Hitbox
-- ============================================================================
local function clampSize(vec)
	return Vector3.new(
		math.min(vec.X, 9.5),
		math.min(vec.Y, 9.5),
		math.min(vec.Z, 9.5)
	)
end

local DefaultFrames = {
	bat = {
		Tip = Vector3.new(0, 2.55, 0),
		Head = Vector3.new(0, 2.05, 0),
		Mid = Vector3.new(0, 1.35, 0),
		Guard = Vector3.new(0, 0.55, 0),
		Grip = Vector3.new(0, -0.45, 0),
		ChainA = Vector3.new(0, 1.85, 0),
		ChainB = Vector3.new(0, 0.72, 0),
	},
	knife = {
		Tip = Vector3.new(0, 1.35, 0),
		Head = Vector3.new(0, 0.95, 0),
		Mid = Vector3.new(0, 0.55, 0),
		Guard = Vector3.new(0, 0.12, 0),
		Grip = Vector3.new(0, -0.35, 0),
	},
}

local function ensureWeaponAttachments(targetPart, wType, scale, flipped)
	if not targetPart then return end
	local frames = (HakuroConfig and HakuroConfig.WeaponFrames and HakuroConfig.WeaponFrames[wType])
		or DefaultFrames[wType]
		or DefaultFrames.bat
	if type(frames) ~= "table" then return end

	local mult = (scale or 1) * (flipped and -1 or 1)
	for attName, pos in pairs(frames) do
		if typeof(pos) == "Vector3" then
			local att = targetPart:FindFirstChild(attName)
			if not att then
				att = Instance.new("Attachment")
				att.Name = attName
				att.Parent = targetPart
				CustomInstances[att] = true
			end
			att.Position = Vector3.new(pos.X * (scale or 1), pos.Y * mult, pos.Z * (scale or 1))
		end
	end
end

local function hideDefaultWeaponParts(weaponModel)
	for _, desc in ipairs(weaponModel:GetDescendants()) do
		if not CustomInstances[desc] then
			if desc:IsA("Light") and (desc.Parent.Name == "MeshAnchor" or desc.Parent.Name == "VisualMesh" or desc.Parent.Name == "ClientVisualMesh") then
				desc.Enabled = false
			elseif desc:IsA("BasePart") then
				if OriginalPartTrans[desc] == nil then
					OriginalPartTrans[desc] = desc.Transparency
				end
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

local function clearCachedEntry(fn, weaponModel)
	if type(fn) ~= "function" or not _getupvalues then return end
	local ok, uvs = pcall(_getupvalues, fn)
	if ok and type(uvs) == "table" then
		for _, uv in pairs(uvs) do
			if type(uv) == "table" and uv[weaponModel] ~= nil then
				uv[weaponModel] = nil
			end
		end
	end
end

local function syncAllWeaponVFX(weaponModel, wType, skinId)
	if not weaponModel then return end
	local hakuroTag = (HakuroConfig and HakuroConfig.Tag) or "hk_hakuro"
	local char = LocalPlayer.Character

	pcall(function()
		BypassTagSpoof = true
		local hasAnyHakuro = (EquippedSkins.bat == "hakuro" or EquippedSkins.knife == "hakuro")
		if skinId == "hakuro" then
			if CollectionService:HasTag(weaponModel, hakuroTag) then
				CollectionService:RemoveTag(weaponModel, hakuroTag)
			end
			CollectionService:AddTag(weaponModel, hakuroTag)
		else
			if CollectionService:HasTag(weaponModel, hakuroTag) then
				CollectionService:RemoveTag(weaponModel, hakuroTag)
			end
		end
		if char then
			if hasAnyHakuro then
				if not CollectionService:HasTag(char, hakuroTag) then
					CollectionService:AddTag(char, hakuroTag)
				end
			else
				if CollectionService:HasTag(char, hakuroTag) then
					CollectionService:RemoveTag(char, hakuroTag)
				end
			end
		end
		BypassTagSpoof = false
	end)

	InternalVfxDepth += 1
	for _, fxMod in ipairs({ SkinHitFx, FivemSkinFx }) do
		if fxMod then
			pcall(function()
				if type(fxMod.untrackWeapon) == "function" then
					fxMod.untrackWeapon(weaponModel)
				end
				if type(fxMod.trackWeapon) == "function" then
					clearCachedEntry(fxMod.trackWeapon, weaponModel)
					fxMod.trackWeapon(weaponModel)
				end
			end)
		end
	end

	for _, mod in ipairs(UniqueHakuroModules) do
		pcall(function()
			if type(mod.untrackWeapon) == "function" then
				mod.untrackWeapon(weaponModel)
			end
			if skinId == "hakuro" then
				if type(mod.trackWeapon) == "function" then
					clearCachedEntry(mod.trackWeapon, weaponModel)
					mod.trackWeapon(weaponModel)
				elseif type(mod.refresh) == "function" then
					mod.refresh()
				end
			end
		end)
	end
	InternalVfxDepth -= 1

	task.defer(function()
		if not weaponModel or not weaponModel.Parent then return end
		for _, desc in ipairs(weaponModel:GetDescendants()) do
			if desc:IsA("ParticleEmitter") or desc:IsA("Beam") or desc:IsA("Trail") then
				desc.Enabled = true
			elseif desc:IsA("Light") and desc.Parent and desc.Parent.Name ~= "VisualMesh" and desc.Parent.Name ~= "ClientVisualMesh" then
				desc.Enabled = true
			end
		end
	end)
end

local function applySkinToWeapon(weaponModel)
	if not weaponModel then return end
	local wType = detectWeaponType(weaponModel)
	if not wType then return end

	for _, desc in ipairs(weaponModel:GetDescendants()) do
		if CustomInstances[desc] then
			CustomInstances[desc] = nil
			desc:Destroy()
		end
	end

	if wType == "bat" then
		applyBatHitbox(weaponModel)
	end

	local skinId = EquippedSkins[wType] or "default"
	local anchor = weaponModel:FindFirstChild("MeshAnchor")
		or weaponModel:FindFirstChild("Handle")
		or weaponModel:FindFirstChildWhichIsA("BasePart")

	local weaponScale = tonumber(weaponModel:GetAttribute("WeaponScale")) or 1
	local spec = getWeaponSpec(wType, skinId) or {}
	local specScale = tonumber(spec.MeshScale) or 1
	local finalScale = weaponScale * specScale * (ScaleMultiplier[wType] or 1.0)

	if anchor and anchor:IsA("BasePart") then
		ensureWeaponAttachments(anchor, wType, finalScale, FlipState[wType])
	end

	if skinId == "default" then
		for _, desc in ipairs(weaponModel:GetDescendants()) do
			if not CustomInstances[desc] then
				if desc:IsA("Light") then
					desc.Enabled = true
				elseif desc:IsA("BasePart") then
					if desc.Name == "VisualMesh" or desc.Name == "ClientVisualMesh" then
						desc.Transparency = OriginalPartTrans[desc] or 0
						desc.LocalTransparencyModifier = 0
					end
				end
			end
		end
		syncAllWeaponVFX(weaponModel, wType, "default")
		return
	end

	local skinTemplate = getOrBuildSkinModel(wType, skinId)
	if not skinTemplate or not anchor or not anchor:IsA("BasePart") then
		syncAllWeaponVFX(weaponModel, wType, skinId)
		return
	end

	hideDefaultWeaponParts(weaponModel)

	local clone = skinTemplate:Clone()
	local parts = {}
	local looseEffects = {}

	for _, desc in ipairs(clone:GetDescendants()) do
		if desc:IsA("BasePart") then
			table.insert(parts, desc)
		elseif desc:IsA("Attachment") or desc:IsA("ParticleEmitter") or desc:IsA("Beam") or desc:IsA("Trail") or desc:IsA("Light") or desc:IsA("Sound") then
			if not desc:FindFirstAncestorWhichIsA("BasePart") then
				table.insert(looseEffects, desc)
			end
		end
	end

	if #parts == 0 then
		clone:Destroy()
		syncAllWeaponVFX(weaponModel, wType, skinId)
		return
	end

	local mainPart = parts[1]
	local maxVol = 0
	for _, p in ipairs(parts) do
		local vol = p.Size.X * p.Size.Y * p.Size.Z
		if vol > maxVol then
			maxVol = vol
			mainPart = p
		end
	end

	for _, fx in ipairs(looseEffects) do
		fx.Parent = mainPart
	end

	local posOffset = typeof(spec.PosOffset) == "Vector3" and spec.PosOffset or Vector3.zero
	local rotDeg = typeof(spec.RotOffsetDeg) == "Vector3" and spec.RotOffsetDeg or Vector3.zero
	local rotCF = CFrame.fromOrientation(math.rad(rotDeg.X), math.rad(rotDeg.Y), math.rad(rotDeg.Z))
	if FlipState[wType] then
		rotCF = rotCF * CFrame.Angles(math.pi, 0, 0)
	end

	local targetCF = anchor.CFrame * CFrame.new(posOffset) * rotCF
	local mainCF = mainPart.CFrame

	for _, p in ipairs(parts) do
		local origTrans = p.Transparency
		local targetTrans = origTrans < 0.95 and origTrans or 0
		local relCF = mainCF:ToObjectSpace(p.CFrame)
		local scaledRel = CFrame.new(relCF.Position * finalScale) * (relCF - relCF.Position)

		p.Name = "MeshPart"
		CustomInstances[p] = true
		p.Size = clampSize(p.Size * finalScale)

		local sm = p:FindFirstChildWhichIsA("SpecialMesh")
		if sm and sm.MeshType == Enum.MeshType.FileMesh then
			sm.Scale = sm.Scale * finalScale
		end

		for _, sub in ipairs(p:GetDescendants()) do
			CustomInstances[sub] = true
			if sub:IsA("ParticleEmitter") or sub:IsA("Beam") or sub:IsA("Trail") or sub:IsA("Light") then
				sub.Enabled = true
			end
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

		p:GetPropertyChangedSignal("Transparency"):Connect(function()
			if p.Parent and p.Transparency ~= targetTrans then
				p.Transparency = targetTrans
			end
		end)
		p:GetPropertyChangedSignal("LocalTransparencyModifier"):Connect(function()
			if p.Parent and p.LocalTransparencyModifier ~= 0 then
				p.LocalTransparencyModifier = 0
			end
		end)

		task.defer(function()
			if p and p.Parent then
				p.Transparency = targetTrans
				p.LocalTransparencyModifier = 0
			end
		end)

		local weld = Instance.new("WeldConstraint")
		CustomInstances[weld] = true
		weld.Part0 = anchor
		weld.Part1 = p
		weld.Parent = p
	end

	clone:Destroy()
	syncAllWeaponVFX(weaponModel, wType, skinId)
end

local function refreshCharacterWeapons()
	local char = LocalPlayer.Character
	if not char then return end
	for _, child in ipairs(char:GetChildren()) do
		if detectWeaponType(child) then
			applySkinToWeapon(child)
		end
	end
end

-- ============================================================================
-- 11. ปลดล็อกหน้า F5 + KillFeedSkins + เชื่อมต่ออาวุธและท่าฟาด
-- ============================================================================
if SkinData then
	local origIsOwned = SkinData.isSkinOwned
	SkinData.isSkinOwned = function(player, weaponId, skinId)
		if player == LocalPlayer then return true end
		return origIsOwned(player, weaponId, skinId)
	end

	local origGetVisible = SkinData.getVisibleSkins
	SkinData.getVisibleSkins = function(player, weaponObj)
		if player == LocalPlayer and type(weaponObj) == "table" and type(weaponObj.skins) == "table" then
			return weaponObj.skins
		end
		return origGetVisible(player, weaponObj)
	end

	local origGetEquipped = SkinData.getEquippedSkin
	SkinData.getEquippedSkin = function(player, weaponId)
		if player == LocalPlayer then return EquippedSkins[weaponId] or "default" end
		return origGetEquipped(player, weaponId)
	end

	local origEquip = SkinData.equipSkin
	SkinData.equipSkin = function(player, weaponId, skinId)
		if player == LocalPlayer then
			EquippedSkins[weaponId] = skinId
			refreshCharacterWeapons()
			if updateUIState then updateUIState() end
			task.defer(function()
				pcall(function() GuiService.SelectedObject = nil end)
			end)
			return true
		end
		return origEquip(player, weaponId, skinId)
	end
end

if WeaponSkins then
	if type(WeaponSkins.isOwnedFromPlayer) == "function" then
		local origWsOwned = WeaponSkins.isOwnedFromPlayer
		WeaponSkins.isOwnedFromPlayer = function(player, weaponId, skinId)
			if player == LocalPlayer then return true end
			return origWsOwned(player, weaponId, skinId)
		end
	end
	if type(WeaponSkins.getEquippedSkin) == "function" then
		local origWsEquip = WeaponSkins.getEquippedSkin
		WeaponSkins.getEquippedSkin = function(player, weaponId)
			if player == LocalPlayer then return EquippedSkins[weaponId] or "default" end
			return origWsEquip(player, weaponId)
		end
	end
end

if KillFeedSkins then
	for k, fn in pairs(KillFeedSkins) do
		if type(fn) == "function" then
			local low = tostring(k):lower()
			if low:find("get") or low:find("resolve") or low:find("skin") then
				KillFeedSkins[k] = function(arg1, arg2, ...)
					local sid = EquippedSkins[getActiveWeaponType()]
					if sid and sid ~= "default" then
						if isLocalPlayerIdentity(arg1) or isLocalPlayerIdentity(arg2) then
							local res = fn(arg1, sid, ...)
							if res ~= nil then return res end
						end
					end
					return fn(arg1, arg2, ...)
				end
			end
		end
	end
end

pcall(function()
	GuiService:GetPropertyChangedSignal("SelectedObject"):Connect(function()
		if GuiService.SelectedObject ~= nil and not UserInputService:GetFocusedTextBox() then
			task.defer(function()
				pcall(function() GuiService.SelectedObject = nil end)
			end)
		end
	end)
end)

local function hasExactF5Reference(fn, depth)
	if type(fn) ~= "function" or _iscclosure(fn) or (depth or 0) > 1 then
		return false
	end
	local foundF5 = false
	if _getupvalues then
		local ok, uvs = pcall(_getupvalues, fn)
		if ok and type(uvs) == "table" then
			for _, uv in pairs(uvs) do
				if uv == Enum.KeyCode.F5 then
					foundF5 = true
				elseif type(uv) == "function" and hasExactF5Reference(uv, (depth or 0) + 1) then
					foundF5 = true
				end
			end
		end
	end
	if _getconstants then
		local ok, consts = pcall(_getconstants, fn)
		if ok and type(consts) == "table" then
			for _, c in pairs(consts) do
				if c == "RightControl" or c == "HideHUD" or c == "HideAll" then
					return false
				end
				if c == "F5" then
					foundF5 = true
				end
			end
		end
	end
	return foundF5
end

local HookedF5Conns = setmetatable({}, { __mode = "k" })
local function hookGameF5InputConnections()
	if not _getconnections or not _hookfunction then return end
	pcall(function()
		for _, conn in ipairs(_getconnections(UserInputService.InputBegan)) do
			local fn = conn.Function
			if fn and not _iscclosure(fn) and not HookedF5Conns[fn] and hasExactF5Reference(fn, 0) then
				HookedF5Conns[fn] = true
				local origFn
				origFn = _hookfunction(fn, _newcclosure(function(input, gp)
					if typeof(input) == "Instance" and input.KeyCode == Enum.KeyCode.F5 and not UserInputService:GetFocusedTextBox() then
						pcall(function() GuiService.SelectedObject = nil end)
						triggerF5BypassWindow(0.45)
						local ok, r1, r2 = pcall(origFn, input, false)
						if ok then return r1, r2 end
						return
					end
					return origFn(input, gp)
				end))
			end
		end
	end)
end

hookGameF5InputConnections()
task.delay(1.5, hookGameF5InputConnections)

local function watchWeaponInstance(weaponModel)
	local wType = detectWeaponType(weaponModel)
	if not wType then return end

	weaponModel.DescendantAdded:Connect(function(desc)
		if EquippedSkins[wType] == "default" then return end
		if CustomInstances[desc] then return end
		task.defer(function()
			if not weaponModel or not weaponModel.Parent then return end
			if EquippedSkins[wType] == "default" then return end
			hideDefaultWeaponParts(weaponModel)
			for _, p in ipairs(weaponModel:GetChildren()) do
				if CustomInstances[p] and p:IsA("BasePart") and p.Transparency < 1 then
					p.Transparency = 0
					p.LocalTransparencyModifier = 0
				end
			end
		end)
	end)

	local anchor = weaponModel:FindFirstChild("MeshAnchor")
		or weaponModel:FindFirstChild("Handle")
		or weaponModel:FindFirstChildWhichIsA("BasePart")
	if anchor and anchor:IsA("BasePart") then
		anchor.Touched:Connect(function(hit)
			local myChar = LocalPlayer.Character
			if not myChar or not weaponModel:IsDescendantOf(myChar) then return end
			if (os.clock() - LastSwingTime) > 0.52 then return end
			local model = hit and hit:FindFirstAncestorOfClass("Model")
			if not model or model == myChar then return end
			local hum = model:FindFirstChildOfClass("Humanoid")
			if not hum then return end
			recordAttackedTarget(model)

			-- ตีโดนตัวเป้าหมายปุ๊บ ออกท่า Knife Takedown / Finisher (อีโมร้อย) ทันที
			if KnifeTakedownConfig.Enabled and KnifeTakedownConfig.TriggerOnHit then
				if not KnifeTakedownConfig.RequireKnife or wType == "knife" then
					task.defer(triggerKnifeTakedown, model)
				end
			end

			if wType == "bat" and BatCombatConfig.Crit100InstantKill and hum.Health > 0 then
				executeCritInstantKillBurst(model, anchor, hit)
			end

			if hum.Health <= 0 then
				handleTargetDeathEvent(hum, model)
			elseif not DeathHitVfxConfig.DisableHitVfxOnAlive then
				triggerHitVFX(hit.Position, wType, model)
			end
		end)
	end

	task.wait(0.12)
	applySkinToWeapon(weaponModel)
end

local function hookChar(char)
	if not char then return end
	char.ChildAdded:Connect(function(child)
		if detectWeaponType(child) then
			watchWeaponInstance(child)
		end
	end)
	for _, child in ipairs(char:GetChildren()) do
		if detectWeaponType(child) then
			task.spawn(watchWeaponInstance, child)
		end
	end

	local hum = char:FindFirstChildOfClass("Humanoid") or char:WaitForChild("Humanoid", 5)
	if hum then
		-- กระโดดเพื่อยกเลิกท่า Knife Takedown ได้ตลอดเวลา
		hum.Jumping:Connect(function(active)
			if active and ActiveTakedownTrack then
				stopKnifeTakedown()
			end
		end)

		local animator = hum:FindFirstChildOfClass("Animator") or hum
		animator.AnimationPlayed:Connect(function(track)
			if char ~= LocalPlayer.Character then return end
			if track == ActiveTakedownTrack then return end

			local wType = getHeldWeaponType()
			if not wType then return end

			local animName = (track.Animation and track.Animation.Name or ""):lower()
			if animName:find("idle") or animName:find("walk") or animName:find("run") or animName:find("jump") or animName:find("fall") or animName:find("equip") then
				return
			end

			if wType == "bat" and BatCombatConfig.SwingSpeed > 1.0 then
				pcall(function()
					track:AdjustSpeed(BatCombatConfig.SwingSpeed)
				end)
			end

			triggerSwingVFX(wType)

			-- เมื่อตัวละครเล่นแอนิเมชันฟาด/แทง ให้สั่ง Knife Takedown / อีโมร้อย ทันที
			if KnifeTakedownConfig.Enabled and KnifeTakedownConfig.TriggerOnSwing and canTriggerTakedownWithCurrentLoadout() then
				task.defer(triggerKnifeTakedown, nil)
			end
		end)
	end
end

if LocalPlayer.Character then
	hookChar(LocalPlayer.Character)
end
LocalPlayer.CharacterAdded:Connect(hookChar)

local function runVfxTest()
	local char = LocalPlayer.Character
	local hrp = char and char:FindFirstChild("HumanoidRootPart")
	if hrp then
		local wType = getActiveWeaponType()
		local dummy = Instance.new("Model")
		local dummyPart = Instance.new("Part")
		dummyPart.Name = "HumanoidRootPart"
		dummyPart.Anchored = true
		dummyPart.CanCollide = false
		dummyPart.Transparency = 1
		dummyPart.CFrame = hrp.CFrame * CFrame.new(0, 0, -5)
		dummyPart.Parent = dummy
		dummy.Parent = workspace
		Debris:AddItem(dummy, 2)

		triggerSwingVFX(wType)
		task.delay(0.18, function()
			triggerKillVFX(dummyPart.Position, wType, dummy)
		end)
	end
	notify("VFX Test [F10]", "เทส Swing -> Death เรียบร้อย!")
end

-- ============================================================================
-- 12. คีย์ลัดควบคุมทั้งหมด (F1-F11)
-- ============================================================================
local OrderIdx = { bat = 1, knife = 1 }
local HitboxSteps = { 1.0, 1.45, 1.8, 2.2 }
local HitboxStepIdx = 2
local SpeedSteps = { 1.0, 1.25, 1.45 }
local SpeedStepIdx = 2

UserInputService.InputBegan:Connect(function(input, gp)
	if input.KeyCode == Enum.KeyCode.F5 then
		if not UserInputService:GetFocusedTextBox() then
			triggerF5BypassWindow(0.45)
		end
		return
	end

	if gp then return end
	if input.KeyCode == Enum.KeyCode.F1 then
		BatCombatConfig.Crit100InstantKill = not BatCombatConfig.Crit100InstantKill
		if updateUIState then updateUIState() end
		notify("ไม้คริ 100% [F1]", BatCombatConfig.Crit100InstantKill and "เปิด (ตีโดนตายทันที)" or "ปิด")
	elseif input.KeyCode == Enum.KeyCode.F2 then
		BatCombatConfig.SoftLockEnabled = not BatCombatConfig.SoftLockEnabled
		if updateUIState then updateUIState() end
		notify("ล็อกเป้าไม้ตี [F2]", BatCombatConfig.SoftLockEnabled and "เปิด (หันเข้าเป้าอัตโนมัติ)" or "ปิด")
	elseif input.KeyCode == Enum.KeyCode.F3 then
		HitboxStepIdx = (HitboxStepIdx % #HitboxSteps) + 1
		BatCombatConfig.HitboxMultiplier = HitboxSteps[HitboxStepIdx]
		refreshCharacterWeapons()
		if updateUIState then updateUIState() end
		notify("Hitbox ไม้ตี [F3]", "ระยะปะทะ x" .. tostring(BatCombatConfig.HitboxMultiplier))
	elseif input.KeyCode == Enum.KeyCode.F4 then
		SpeedStepIdx = (SpeedStepIdx % #SpeedSteps) + 1
		BatCombatConfig.SwingSpeed = SpeedSteps[SpeedStepIdx]
		if updateUIState then updateUIState() end
		notify("ความเร็วฟาดไม้ [F4]", "สปีดฟาด x" .. tostring(BatCombatConfig.SwingSpeed))
	elseif input.KeyCode == Enum.KeyCode.F6 then
		local list = WeaponOrders.bat
		OrderIdx.bat = (OrderIdx.bat % #list) + 1
		local sid = list[OrderIdx.bat]
		EquippedSkins.bat = sid
		refreshCharacterWeapons()
		if updateUIState then updateUIState() end
		notify("สกินไม้พลู", getSkinDisplayName("bat", sid))
	elseif input.KeyCode == Enum.KeyCode.F7 then
		local list = WeaponOrders.knife
		OrderIdx.knife = (OrderIdx.knife % #list) + 1
		local sid = list[OrderIdx.knife]
		EquippedSkins.knife = sid
		refreshCharacterWeapons()
		if updateUIState then updateUIState() end
		notify("สกินปากฉลาม", getSkinDisplayName("knife", sid))
	elseif input.KeyCode == Enum.KeyCode.F8 then
		FlipState.bat = not FlipState.bat
		FlipState.knife = not FlipState.knife
		refreshCharacterWeapons()
		if updateUIState then updateUIState() end
		notify("กลับด้านอาวุธ", FlipState.bat and "หมุน 180° แล้ว" or "กลับเป็นปกติ")
	elseif input.KeyCode == Enum.KeyCode.F9 then
		ScaleMultiplier.bat = ScaleMultiplier.bat >= 1.4 and 0.8 or (math.floor((ScaleMultiplier.bat + 0.2) * 10 + 0.5) / 10)
		ScaleMultiplier.knife = ScaleMultiplier.bat
		refreshCharacterWeapons()
		if updateUIState then updateUIState() end
		notify("ปรับขนาดอาวุธ", "ขนาด x" .. tostring(ScaleMultiplier.bat))
	elseif input.KeyCode == Enum.KeyCode.F10 then
		runVfxTest()
	elseif input.KeyCode == Enum.KeyCode.F11 then
		KnifeTakedownConfig.Enabled = not KnifeTakedownConfig.Enabled
		if not KnifeTakedownConfig.Enabled then
			stopKnifeTakedown()
		end
		if updateUIState then updateUIState() end
		notify("Knife Takedown (อีโมร้อย) [F11]", KnifeTakedownConfig.Enabled and "เปิด (กดตีแล้วอีโมเลย)" or "ปิด")
	end
end)

-- ============================================================================
-- 13. STAR HUB UI LIBRARY (ธีมสีม่วง Neon Violet & Dark Purple)
-- ============================================================================
local StarUi = {}
StarUi.__index = StarUi

local DefaultLogoUrl = "https://raw.githubusercontent.com/wutthiphong-11/Ui/main/starhubbb.jpeg"

local function HttpFetch(url)
	url = url:gsub("https://github%.com/([^/]+)/([^/]+)/blob/", "https://raw.githubusercontent.com/%1/%2/")

	local req = request or http_request or (syn and syn.request) or (http and http.request)
	if req then
		local ok, res = pcall(function()
			return req({ Url = url, Method = "GET" })
		end)
		if ok and res and res.Body and #res.Body > 0 then
			return res.Body
		end
	end

	local ok, body = pcall(function()
		return game:HttpGet(url)
	end)
	if ok and body and #body > 0 then
		return body
	end

	return nil
end

local function ResolveLogo(input)
	input = tostring(input or DefaultLogoUrl):gsub("^%s*(.-)%s*$", "%1")
	if input == "" or input == "rbxassetid://YOUR_IMAGE_ID" then
		input = DefaultLogoUrl
	end

	if input:match("^%d+$") then
		return "rbxassetid://" .. input
	end

	if input:match("^rbxassetid://") or input:match("^rbxasset://") then
		return input
	end

	if input:match("^https?://") then
		local getasset = getcustomasset or getsynasset
		local fileName = "starhubbb_logo.jpeg"

		if writefile and getasset then
			local imgData = HttpFetch(input)
			if imgData then
				pcall(writefile, fileName, imgData)
			end
			if isfile and isfile(fileName) then
				local okAsset, asset = pcall(getasset, fileName)
				if okAsset and asset then
					return asset
				end
			end
		end
	end

	return nil
end

local Theme = {
	MainBg = Color3.fromRGB(25, 20, 34),        -- พื้นหลังหน้าต่างหลัก (ม่วงเข้ม)
	TabBarBg = Color3.fromRGB(18, 14, 26),      -- แถบแท็บเมนู (ม่วงมืด)
	ContentBg = Color3.fromRGB(20, 16, 28),     -- พื้นหลังกล่องเนื้อหา
	PageBg = Color3.fromRGB(29, 23, 40),        -- พื้นหลังการ์ดซ้าย/ขวา
	ElementBg = Color3.fromRGB(36, 28, 50),     -- พื้นหลังปุ่มและ Toggle
	ValueBoxBg = Color3.fromRGB(23, 18, 33),    -- ช่องแสดงตัวเลข Slider
	LogoBg = Color3.fromRGB(21, 17, 30),        -- พื้นหลังโลโก้
	Accent = Color3.fromRGB(158, 92, 248),      -- สีม่วงหลัก (เส้นขอบ/แถบเลื่อน/ปุ่ม)
	PurpleGlow = Color3.fromRGB(192, 130, 255), -- สีม่วงสว่างไฮไลต์โลโก้
	RedAccent = Color3.fromRGB(220, 75, 110),   -- สีชมพูแดง (ตอนปิด Toggle)
	TextWhite = Color3.fromRGB(245, 240, 255),  -- สีตัวอักษรขาวอมม่วงอ่อน
	TextGray = Color3.fromRGB(150, 138, 172),   -- สีตัวอักษรแท็บที่ไม่ได้เลือก
	SwitchBg = Color3.fromRGB(240, 234, 252)    -- สีพื้นสวิตช์ Toggle
}

local function Create(className, props, children)
	local inst = Instance.new(className)
	for k, v in pairs(props or {}) do
		inst[k] = v
	end
	for _, child in pairs(children or {}) do
		child.Parent = inst
	end
	return inst
end

local function CreateLogoIcon(parent, size, pos, logoAsset, cornerRadius, isLarge)
	local holder = Create("Frame", {
		Parent = parent,
		BackgroundColor3 = Theme.LogoBg,
		Size = size or UDim2.new(0, 26, 0, 26),
		Position = pos or UDim2.new(1, -38, 0.5, -13),
		ClipsDescendants = true
	}, {
		Create("UICorner", { CornerRadius = UDim.new(0, cornerRadius or 6) })
	})

	if logoAsset then
		Create("ImageLabel", {
			Parent = holder,
			BackgroundTransparency = 1,
			Size = UDim2.new(1, 0, 1, 0),
			Image = logoAsset,
			ScaleType = Enum.ScaleType.Fit
		})
	else
		Create("TextLabel", {
			Parent = holder,
			BackgroundTransparency = 1,
			Size = UDim2.new(1, 0, 1, 0),
			Font = Enum.Font.GothamBlack,
			Text = "S★",
			TextColor3 = Theme.PurpleGlow,
			TextSize = isLarge and 22 or 13
		})
	end

	return holder
end

local function CreateUserIcon(parent)
	local circle = Create("Frame", {
		Parent = parent,
		BackgroundColor3 = Theme.TextWhite,
		Size = UDim2.new(0, 18, 0, 18),
		Position = UDim2.new(0, 14, 0.5, -9)
	}, {
		Create("UICorner", { CornerRadius = UDim.new(1, 0) })
	})
	Create("Frame", {
		Parent = circle,
		BackgroundColor3 = Theme.ElementBg,
		Size = UDim2.new(0, 6, 0, 6),
		Position = UDim2.new(0.5, -3, 0, 3)
	}, {
		Create("UICorner", { CornerRadius = UDim.new(1, 0) })
	})
	Create("Frame", {
		Parent = circle,
		BackgroundColor3 = Theme.ElementBg,
		Size = UDim2.new(0, 10, 0, 6),
		Position = UDim2.new(0.5, -5, 0, 10)
	}, {
		Create("UICorner", { CornerRadius = UDim.new(1, 0) })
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

	local guiParent = (gethui and gethui()) or CoreGui
	pcall(function()
		if guiParent:FindFirstChild("StarHubUI") then
			guiParent.StarHubUI:Destroy()
		end
	end)

	local ScreenGui = Create("ScreenGui", {
		Name = "StarHubUI",
		ResetOnSpawn = false,
		ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
		DisplayOrder = 999
	})
	CustomInstances[ScreenGui] = true

	local ok = pcall(function() ScreenGui.Parent = guiParent end)
	if not ok then
		ScreenGui.Parent = Players.LocalPlayer:WaitForChild("PlayerGui")
	end

	local MainFrame = Create("Frame", {
		Name = "MainFrame",
		Parent = ScreenGui,
		BackgroundColor3 = Theme.MainBg,
		Position = UDim2.new(0.5, -260, 0.5, -170),
		Size = UDim2.new(0, 520, 0, 340),
		BorderSizePixel = 0,
		Visible = true
	}, {
		Create("UICorner", { CornerRadius = UDim.new(0, 6) }),
		Create("UIStroke", { Color = Color3.fromRGB(82, 54, 128), Thickness = 1.2 })
	})

	local OpenToggleBtn = Create("TextButton", {
		Name = "StarHubOpenButton",
		Parent = ScreenGui,
		BackgroundColor3 = Theme.LogoBg,
		Position = UDim2.new(0, 20, 0.25, 0),
		Size = UDim2.new(0, 54, 0, 54),
		AutoButtonColor = false,
		Text = "",
		ClipsDescendants = true
	}, {
		Create("UICorner", { CornerRadius = UDim.new(0, 12) }),
		Create("UIStroke", {
			Color = Theme.PurpleGlow,
			Thickness = 1.8
		})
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

		UserInputService.InputChanged:Connect(function(input)
			if btnDragging and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
				local delta = input.Position - btnDragStart
				if delta.Magnitude > 6 then
					btnMoved = true
				end
				if btnMoved then
					OpenToggleBtn.Position = UDim2.new(
						btnStartPos.X.Scale, btnStartPos.X.Offset + delta.X,
						btnStartPos.Y.Scale, btnStartPos.Y.Offset + delta.Y
					)
				end
			end
		end)

		UserInputService.InputEnded:Connect(function(input)
			if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
				if btnDragging then
					btnDragging = false
					if not btnMoved then
						MainFrame.Visible = not MainFrame.Visible
						TweenService:Create(OpenToggleBtn, TweenInfo.new(0.1), { Size = UDim2.new(0, 48, 0, 48) }):Play()
						task.delay(0.1, function()
							TweenService:Create(OpenToggleBtn, TweenInfo.new(0.15), { Size = UDim2.new(0, 54, 0, 54) }):Play()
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
		Size = UDim2.new(1, 0, 0, 38)
	})

	Create("TextLabel", {
		Parent = TopBar,
		BackgroundTransparency = 1,
		Position = UDim2.new(0, 14, 0, 0),
		Size = UDim2.new(0, 310, 1, 0),
		Font = Enum.Font.GothamBold,
		RichText = true,
		Text = string.format(
			'<font color="rgb(245,240,255)">%s</font> <font color="rgb(192,130,255)">%s</font>  <font color="rgb(140,126,165)" size="12">[ RightControl ]</font>',
			firstWord, restWords
		),
		TextSize = 15,
		TextXAlignment = Enum.TextXAlignment.Left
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
		TextYAlignment = Enum.TextYAlignment.Center
	})

	CreateLogoIcon(TopBar, UDim2.new(0, 26, 0, 26), UDim2.new(1, -38, 0.5, -13), ActiveLogo, 6, false)

	local dragging, dragInput, dragStart, startPos
	TopBar.InputBegan:Connect(function(input)
		if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
			dragging = true
			dragStart = input.Position
			startPos = MainFrame.Position
			input.Changed:Connect(function()
				if input.UserInputState == Enum.UserInputState.End then
					dragging = false
				end
			end)
		end
	end)
	TopBar.InputChanged:Connect(function(input)
		if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then
			dragInput = input
		end
	end)
	UserInputService.InputChanged:Connect(function(input)
		if input == dragInput and dragging then
			local delta = input.Position - dragStart
			MainFrame.Position = UDim2.new(
				startPos.X.Scale, startPos.X.Offset + delta.X,
				startPos.Y.Scale, startPos.Y.Offset + delta.Y
			)
		end
	end)

	UserInputService.InputBegan:Connect(function(input, gameProcessed)
		if not gameProcessed and input.KeyCode == Enum.KeyCode.RightControl then
			MainFrame.Visible = not MainFrame.Visible
		end
	end)

	local TabBar = Create("Frame", {
		Name = "TabBar",
		Parent = MainFrame,
		BackgroundColor3 = Theme.TabBarBg,
		Position = UDim2.new(0, 12, 0, 40),
		Size = UDim2.new(1, -24, 0, 30)
	}, {
		Create("UICorner", { CornerRadius = UDim.new(0, 6) }),
		Create("UIStroke", { Color = Color3.fromRGB(58, 40, 90), Thickness = 1 }),
		Create("UIPadding", { PaddingLeft = UDim.new(0, 14), PaddingRight = UDim.new(0, 14) }),
		Create("UIListLayout", {
			FillDirection = Enum.FillDirection.Horizontal,
			SortOrder = Enum.SortOrder.LayoutOrder,
			Padding = UDim.new(0, 18),
			VerticalAlignment = Enum.VerticalAlignment.Center
		})
	})

	local ContentHolder = Create("Frame", {
		Name = "ContentHolder",
		Parent = MainFrame,
		BackgroundColor3 = Theme.ContentBg,
		Position = UDim2.new(0, 12, 0, 78),
		Size = UDim2.new(1, -24, 1, -90)
	}, {
		Create("UICorner", { CornerRadius = UDim.new(0, 6) })
	})

	local WindowObj = {
		Tabs = {},
		FirstTab = true
	}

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
			TextSize = 13
		})

		local MenuContainer = Create("Frame", {
			Name = menuName .. "_Container",
			Parent = ContentHolder,
			BackgroundTransparency = 1,
			Size = UDim2.new(1, 0, 1, 0),
			Visible = WindowObj.FirstTab
		}, {
			Create("UIPadding", {
				PaddingTop = UDim.new(0, 10),
				PaddingBottom = UDim.new(0, 10),
				PaddingLeft = UDim.new(0, 10),
				PaddingRight = UDim.new(0, 10)
			}),
			Create("UIListLayout", {
				FillDirection = Enum.FillDirection.Horizontal,
				SortOrder = Enum.SortOrder.LayoutOrder,
				Padding = UDim.new(0, 10)
			})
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
				Size = UDim2.new(0.49, 0, 1, 0)
			}, {
				Create("UICorner", { CornerRadius = UDim.new(0, 8) }),
				Create("UIStroke", { Color = Color3.fromRGB(54, 38, 84), Thickness = 1 })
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
				BorderSizePixel = 0
			}, {
				Create("UIPadding", {
					PaddingTop = UDim.new(0, 8),
					PaddingBottom = UDim.new(0, 8),
					PaddingLeft = UDim.new(0, 10),
					PaddingRight = UDim.new(0, 10)
				}),
				Create("UIListLayout", {
					SortOrder = Enum.SortOrder.LayoutOrder,
					Padding = UDim.new(0, 8)
				})
			})

			local PageObj = {}

			function PageObj:Label(text)
				return Create("TextLabel", {
					Parent = Scroll,
					BackgroundTransparency = 1,
					Size = UDim2.new(1, 0, 0, 22),
					Font = Enum.Font.GothamBold,
					Text = tostring(text or "Label"),
					TextColor3 = Theme.TextWhite,
					TextSize = 13,
					TextTruncate = Enum.TextTruncate.AtEnd
				})
			end

			function PageObj:Button(text, arg2, callback)
				if type(arg2) == "function" then
					callback = arg2
				end
				callback = callback or function() end

				local Btn = Create("TextButton", {
					Parent = Scroll,
					BackgroundColor3 = Theme.ElementBg,
					Size = UDim2.new(1, 0, 0, 34),
					AutoButtonColor = false,
					Text = ""
				}, {
					Create("UICorner", { CornerRadius = UDim.new(0, 6) }),
					Create("UIStroke", { Color = Theme.Accent, Thickness = 1.2 })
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
					TextTruncate = Enum.TextTruncate.AtEnd
				})

				Btn.MouseButton1Click:Connect(function()
					TweenService:Create(Btn, TweenInfo.new(0.1), { BackgroundColor3 = Color3.fromRGB(58, 42, 84) }):Play()
					task.delay(0.1, function()
						TweenService:Create(Btn, TweenInfo.new(0.15), { BackgroundColor3 = Theme.ElementBg }):Play()
					end)
					task.spawn(callback)
				end)

				return {
					Button = Btn,
					SetText = function(newText)
						BtnLabel.Text = tostring(newText)
					end,
					SetActive = function(isActive)
						Btn.BackgroundColor3 = isActive and Color3.fromRGB(64, 40, 98) or Theme.ElementBg
						BtnLabel.TextColor3 = isActive and Theme.TextWhite or Theme.PurpleGlow
					end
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
					Text = ""
				}, {
					Create("UICorner", { CornerRadius = UDim.new(0, 6) })
				})

				local Stroke = Create("UIStroke", {
					Parent = ToggleBtn,
					Color = state and Theme.Accent or Theme.RedAccent,
					Thickness = 1.2
				})

				CreateUserIcon(ToggleBtn)

				Create("TextLabel", {
					Parent = ToggleBtn,
					BackgroundTransparency = 1,
					Position = UDim2.new(0, 38, 0, 0),
					Size = UDim2.new(1, -88, 1, 0),
					Font = Enum.Font.GothamMedium,
					Text = tostring(text or "Toggle"),
					TextColor3 = Theme.TextWhite,
					TextSize = 12,
					TextXAlignment = Enum.TextXAlignment.Left,
					TextTruncate = Enum.TextTruncate.AtEnd
				})

				local SwitchPill = Create("Frame", {
					Parent = ToggleBtn,
					BackgroundColor3 = Theme.SwitchBg,
					Size = UDim2.new(0, 38, 0, 18),
					Position = UDim2.new(1, -46, 0.5, -9)
				}, {
					Create("UICorner", { CornerRadius = UDim.new(1, 0) })
				})

				local Knob = Create("Frame", {
					Parent = SwitchPill,
					BackgroundColor3 = state and Theme.Accent or Theme.RedAccent,
					Size = UDim2.new(0, 14, 0, 14),
					Position = state and UDim2.new(1, -16, 0.5, -7) or UDim2.new(0, 2, 0.5, -7)
				}, {
					Create("UICorner", { CornerRadius = UDim.new(1, 0) })
				})

				local function UpdateToggle(newState, silent)
					state = newState
					local info = TweenInfo.new(0.18, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
					TweenService:Create(Stroke, info, {
						Color = state and Theme.Accent or Theme.RedAccent
					}):Play()
					TweenService:Create(Knob, info, {
						BackgroundColor3 = state and Theme.Accent or Theme.RedAccent,
						Position = state and UDim2.new(1, -16, 0.5, -7) or UDim2.new(0, 2, 0.5, -7)
					}):Play()
					if not silent then
						task.spawn(callback, state)
					end
				end

				ToggleBtn.MouseButton1Click:Connect(function()
					UpdateToggle(not state, false)
				end)

				return { Set = UpdateToggle }
			end

			function PageObj:Slider(text, min, max, default, callback)
				min = tonumber(min) or 1
				max = tonumber(max) or 100
				local currentVal = math.clamp(tonumber(default) or min, min, max)
				callback = callback or function() end

				local SliderBox = Create("Frame", {
					Parent = Scroll,
					BackgroundColor3 = Theme.ElementBg,
					Size = UDim2.new(1, 0, 0, 60)
				}, {
					Create("UICorner", { CornerRadius = UDim.new(0, 6) }),
					Create("UIStroke", { Color = Theme.Accent, Thickness = 1.2 })
				})

				Create("TextLabel", {
					Parent = SliderBox,
					BackgroundTransparency = 1,
					Position = UDim2.new(0, 12, 0, 8),
					Size = UDim2.new(1, -76, 0, 20),
					Font = Enum.Font.GothamMedium,
					Text = tostring(text or "Slider"),
					TextColor3 = Theme.TextWhite,
					TextSize = 12,
					TextXAlignment = Enum.TextXAlignment.Left,
					TextTruncate = Enum.TextTruncate.AtEnd
				})

				local ValueFrame = Create("Frame", {
					Parent = SliderBox,
					BackgroundColor3 = Theme.ValueBoxBg,
					Position = UDim2.new(1, -56, 0, 8),
					Size = UDim2.new(0, 46, 0, 20)
				}, {
					Create("UICorner", { CornerRadius = UDim.new(0, 4) }),
					Create("UIStroke", { Color = Theme.Accent, Thickness = 1 })
				})

				local ValueLabel = Create("TextLabel", {
					Parent = ValueFrame,
					BackgroundTransparency = 1,
					Size = UDim2.new(1, 0, 1, 0),
					Font = Enum.Font.GothamMedium,
					Text = tostring(currentVal),
					TextColor3 = Theme.TextWhite,
					TextSize = 11
				})

				local MinusBtn = Create("TextButton", {
					Parent = SliderBox,
					BackgroundTransparency = 1,
					Position = UDim2.new(0, 8, 0, 34),
					Size = UDim2.new(0, 20, 0, 20),
					Font = Enum.Font.GothamBold,
					Text = "-",
					TextColor3 = Theme.PurpleGlow,
					TextSize = 18
				})

				local PlusBtn = Create("TextButton", {
					Parent = SliderBox,
					BackgroundTransparency = 1,
					Position = UDim2.new(1, -28, 0, 34),
					Size = UDim2.new(0, 20, 0, 20),
					Font = Enum.Font.GothamBold,
					Text = "+",
					TextColor3 = Theme.PurpleGlow,
					TextSize = 16
				})

				local TrackHitbox = Create("TextButton", {
					Parent = SliderBox,
					BackgroundTransparency = 1,
					Position = UDim2.new(0, 32, 0, 34),
					Size = UDim2.new(1, -64, 0, 20),
					Text = ""
				})

				local TrackBg = Create("Frame", {
					Parent = TrackHitbox,
					BackgroundColor3 = Theme.SwitchBg,
					Position = UDim2.new(0, 0, 0.5, -2),
					Size = UDim2.new(1, 0, 0, 4)
				}, {
					Create("UICorner", { CornerRadius = UDim.new(1, 0) })
				})

				local initialAlpha = (currentVal - min) / math.max(max - min, 1)

				local FillBar = Create("Frame", {
					Parent = TrackBg,
					BackgroundColor3 = Theme.Accent,
					Size = UDim2.new(initialAlpha, 0, 1, 0)
				}, {
					Create("UICorner", { CornerRadius = UDim.new(1, 0) })
				})

				local Thumb = Create("Frame", {
					Parent = TrackBg,
					BackgroundColor3 = Theme.PurpleGlow,
					AnchorPoint = Vector2.new(0.5, 0.5),
					Position = UDim2.new(initialAlpha, 0, 0.5, 0),
					Size = UDim2.new(0, 13, 0, 13)
				}, {
					Create("UICorner", { CornerRadius = UDim.new(1, 0) })
				})

				local function SetValue(val, silent)
					val = math.clamp(math.floor(val + 0.5), min, max)
					currentVal = val
					local alpha = (val - min) / math.max(max - min, 1)
					ValueLabel.Text = tostring(val)
					FillBar.Size = UDim2.new(alpha, 0, 1, 0)
					Thumb.Position = UDim2.new(alpha, 0, 0.5, 0)
					if not silent then
						task.spawn(callback, val)
					end
				end

				local sliding = false
				local function UpdateFromInput(input)
					local relX = math.clamp((input.Position.X - TrackBg.AbsolutePosition.X) / TrackBg.AbsoluteSize.X, 0, 1)
					SetValue(min + (max - min) * relX, false)
				end

				TrackHitbox.InputBegan:Connect(function(input)
					if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
						sliding = true
						UpdateFromInput(input)
					end
				end)

				UserInputService.InputChanged:Connect(function(input)
					if sliding and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
						UpdateFromInput(input)
					end
				end)

				UserInputService.InputEnded:Connect(function(input)
					if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
						sliding = false
					end
				end)

				MinusBtn.MouseButton1Click:Connect(function()
					SetValue(currentVal - 1, false)
				end)

				PlusBtn.MouseButton1Click:Connect(function()
					SetValue(currentVal + 1, false)
				end)

				return { Set = SetValue }
			end

			return PageObj
		end

		return MenuObj
	end

	return WindowObj
end

-- ============================================================================
-- 14. สร้างหน้าต่างเมนู STAR HUB UI
-- ============================================================================
local function buildStarHubUI()
	local Main = StarUi:create("STAR HUB", "Powered by\nStarHub")

	-- แท็บ 1: ต่อสู้ (Combat)
	local CombatMenu = Main:Menu("Combat")
	local CombatLeft = CombatMenu:Page()
	local CombatRight = CombatMenu:Page()

	CombatLeft:Label("ไม้คริ 100% & อีโมร้อย")
	local quickTakedownToggle = CombatLeft:Toggle("Knife Takedown (อีโมร้อย) [F11]", false, KnifeTakedownConfig.Enabled, false, function(state)
		KnifeTakedownConfig.Enabled = state
		if not state then stopKnifeTakedown() end
		if updateUIState then updateUIState() end
	end)

	local crit100Toggle = CombatLeft:Toggle("ไม้คริ 100% (ตีโดนตาย) [F1]", false, BatCombatConfig.Crit100InstantKill, false, function(state)
		BatCombatConfig.Crit100InstantKill = state
	end)

	local forceHeadToggle = CombatLeft:Toggle("บังคับจุดคริหัว (Headshot)", false, BatCombatConfig.ForceHeadshot, false, function(state)
		BatCombatConfig.ForceHeadshot = state
	end)

	local critBurstSlider = CombatLeft:Slider("จำนวนฮิตคริซ้อน (Burst)", 1, 15, BatCombatConfig.CritBurstHits, function(val)
		BatCombatConfig.CritBurstHits = val
	end)

	local softLockToggle = CombatLeft:Toggle("ล็อกเป้าไม้ตี [F2]", false, BatCombatConfig.SoftLockEnabled, false, function(state)
		BatCombatConfig.SoftLockEnabled = state
	end)

	local lockRangeSlider = CombatLeft:Slider("ระยะล็อกเป้า (Studs)", 5, 25, BatCombatConfig.SoftLockRange, function(val)
		BatCombatConfig.SoftLockRange = val
	end)

	CombatRight:Label("ระยะปะทะและความเร็ว")
	local hitboxBtn = CombatRight:Button("Hitbox ไม้ตี: x" .. tostring(BatCombatConfig.HitboxMultiplier) .. " [F3]", function()
		HitboxStepIdx = (HitboxStepIdx % #HitboxSteps) + 1
		BatCombatConfig.HitboxMultiplier = HitboxSteps[HitboxStepIdx]
		refreshCharacterWeapons()
		if updateUIState then updateUIState() end
	end)

	local speedBtn = CombatRight:Button("ความเร็วฟาด: x" .. tostring(BatCombatConfig.SwingSpeed) .. " [F4]", function()
		SpeedStepIdx = (SpeedStepIdx % #SpeedSteps) + 1
		BatCombatConfig.SwingSpeed = SpeedSteps[SpeedStepIdx]
		if updateUIState then updateUIState() end
	end)

	CombatRight:Button("รีเฟรชอาวุธและ Hitbox", function()
		refreshCharacterWeapons()
		notify("รีเฟรชอาวุธ", "อัปเดตโมเดลสกินและ Hitbox เรียบร้อย")
	end)

	-- แท็บ 2: สกิน (Skins)
	local SkinsMenu = Main:Menu("Skins")
	local SkinsLeft = SkinsMenu:Page()
	local SkinsRight = SkinsMenu:Page()

	local batHeaderLbl = SkinsLeft:Label("ไม้พลู: " .. getSkinDisplayName("bat", EquippedSkins.bat))
	SkinsLeft:Button("สกินไม้พลูถัดไป [F6]", function()
		local list = WeaponOrders.bat
		OrderIdx.bat = (OrderIdx.bat % #list) + 1
		EquippedSkins.bat = list[OrderIdx.bat]
		refreshCharacterWeapons()
		if updateUIState then updateUIState() end
	end)

	local batSkinButtons = {}
	for idx, sid in ipairs(WeaponOrders.bat or { "default" }) do
		local b = SkinsLeft:Button(getSkinDisplayName("bat", sid), function()
			OrderIdx.bat = idx
			EquippedSkins.bat = sid
			refreshCharacterWeapons()
			if updateUIState then updateUIState() end
		end)
		table.insert(batSkinButtons, { btn = b, sid = sid })
	end

	local knifeHeaderLbl = SkinsRight:Label("ปากฉลาม: " .. getSkinDisplayName("knife", EquippedSkins.knife))
	SkinsRight:Button("สกินปากฉลามถัดไป [F7]", function()
		local list = WeaponOrders.knife
		OrderIdx.knife = (OrderIdx.knife % #list) + 1
		EquippedSkins.knife = list[OrderIdx.knife]
		refreshCharacterWeapons()
		if updateUIState then updateUIState() end
	end)

	local knifeSkinButtons = {}
	for idx, sid in ipairs(WeaponOrders.knife or { "default" }) do
		local b = SkinsRight:Button(getSkinDisplayName("knife", sid), function()
			OrderIdx.knife = idx
			EquippedSkins.knife = sid
			refreshCharacterWeapons()
			if updateUIState then updateUIState() end
		end)
		table.insert(knifeSkinButtons, { btn = b, sid = sid })
	end

	local flipToggle = SkinsRight:Toggle("กลับด้าน 180° [F8]", false, FlipState.bat, false, function(state)
		FlipState.bat = state
		FlipState.knife = state
		refreshCharacterWeapons()
	end)

	local scaleBtn = SkinsRight:Button("ขนาดอาวุธ: x" .. tostring(ScaleMultiplier.bat) .. " [F9]", function()
		ScaleMultiplier.bat = ScaleMultiplier.bat >= 1.4 and 0.8 or (math.floor((ScaleMultiplier.bat + 0.2) * 10 + 0.5) / 10)
		ScaleMultiplier.knife = ScaleMultiplier.bat
		refreshCharacterWeapons()
		if updateUIState then updateUIState() end
	end)

	-- แท็บ 3: เอฟเฟกต์ (VFX)
	local VfxMenu = Main:Menu("VFX")
	local VfxLeft = VfxMenu:Page()
	local VfxRight = VfxMenu:Page()

	VfxLeft:Label("ตั้งค่าเอฟเฟกต์การตี/สังหาร")
	local hitOnDeathToggle = VfxLeft:Toggle("Hit VFX ตอนตาย", false, DeathHitVfxConfig.UseHitVfxOnDeath, false, function(state)
		DeathHitVfxConfig.UseHitVfxOnDeath = state
	end)

	local disableAliveToggle = VfxLeft:Toggle("ปิด Hit VFX ตอนยังไม่ตาย", false, DeathHitVfxConfig.DisableHitVfxOnAlive, false, function(state)
		DeathHitVfxConfig.DisableHitVfxOnAlive = state
	end)

	local keepFinisherToggle = VfxLeft:Toggle("เล่น Finisher เดิม", false, DeathHitVfxConfig.KeepKillFinisher, false, function(state)
		DeathHitVfxConfig.KeepKillFinisher = state
	end)

	VfxRight:Label("ทดสอบระบบ")
	VfxRight:Button("ทดสอบเอฟเฟกต์ [F10]", function()
		runVfxTest()
	end)

	VfxRight:Button("รีเฟรชสกินทั้งหมด", function()
		refreshCharacterWeapons()
		notify("รีเฟรชสกิน", "อัปเดตสกินและเอฟเฟกต์เรียบร้อย")
	end)

	-- แท็บ 4: Knife Takedown / อีโมร้อย (Takedown)
	local TakedownMenu = Main:Menu("Takedown")
	local TakedownLeft = TakedownMenu:Page()
	local TakedownRight = TakedownMenu:Page()

	TakedownLeft:Label("ตั้งค่า Knife Takedown (อีโมร้อย)")
	local takedownMainToggle = TakedownLeft:Toggle("เปิดอีโมร้อย (กดตีแล้วอีโมเลย) [F11]", false, KnifeTakedownConfig.Enabled, false, function(state)
		KnifeTakedownConfig.Enabled = state
		if not state then stopKnifeTakedown() end
		if updateUIState then updateUIState() end
	end)

	local takedownSwingToggle = TakedownLeft:Toggle("กดตีปุ๊บอีโมปั๊บ (Trigger on Swing)", false, KnifeTakedownConfig.TriggerOnSwing, false, function(state)
		KnifeTakedownConfig.TriggerOnSwing = state
	end)

	local takedownHitToggle = TakedownLeft:Toggle("ตีโดนตัวแล้วอีโม (Trigger on Hit)", false, KnifeTakedownConfig.TriggerOnHit, false, function(state)
		KnifeTakedownConfig.TriggerOnHit = state
	end)

	local takedownKnifeOnlyToggle = TakedownLeft:Toggle("เฉพาะตอนถือปากฉลาม (Knife Only)", false, KnifeTakedownConfig.RequireKnife, false, function(state)
		KnifeTakedownConfig.RequireKnife = state
	end)

	local takedownFaceToggle = TakedownLeft:Toggle("หันหน้าล็อกเป้าอัตโนมัติ", false, KnifeTakedownConfig.AutoFaceTarget, false, function(state)
		KnifeTakedownConfig.AutoFaceTarget = state
	end)

	local takedownRangeSlider = TakedownLeft:Slider("ระยะตรวจจับเป้าหมาย (Studs)", 5, 25, KnifeTakedownConfig.TargetRange, function(val)
		KnifeTakedownConfig.TargetRange = val
	end)

	local takedownDurationSlider = TakedownLeft:Slider("เวลาเล่นท่า (x0.1 วิ | 0=จนจบ)", 0, 40, math.floor(KnifeTakedownConfig.AutoStopDelay * 10 + 0.5), function(val)
		KnifeTakedownConfig.AutoStopDelay = val / 10
	end)

	local takedownActiveLbl = TakedownRight:Label("ท่า: " .. getActiveTakedownEntry().name)
	TakedownRight:Button("ทดสอบท่า Knife Takedown ทันที", function()
		triggerKnifeTakedown(nil)
		notify("Knife Takedown", "เล่นท่า: " .. getActiveTakedownEntry().name)
	end)

	TakedownRight:Button("เปลี่ยนท่า Takedown / Emote ถัดไป", function()
		if #TakedownEmoteList > 0 then
			TakedownEmoteIndex = (TakedownEmoteIndex % #TakedownEmoteList) + 1
			KnifeTakedownConfig.SelectedEmoteKey = TakedownEmoteList[TakedownEmoteIndex].key
		end
		if updateUIState then updateUIState() end
		notify("เปลี่ยนท่าอีโมร้อย", getActiveTakedownEntry().name)
	end)

	TakedownRight:Button("รีเซ็ตเป็น Knife Takedown อัตโนมัติ", function()
		KnifeTakedownConfig.SelectedEmoteKey = "auto"
		TakedownEmoteIndex = 1
		if updateUIState then updateUIState() end
		notify("Knife Takedown", "เลือกท่า: " .. getActiveTakedownEntry().name)
	end)

	TakedownRight:Button("หยุดเล่นท่า (Stop Emote)", function()
		stopKnifeTakedown()
	end)

	updateUIState = function()
		pcall(function()
			quickTakedownToggle.Set(KnifeTakedownConfig.Enabled, true)
			crit100Toggle.Set(BatCombatConfig.Crit100InstantKill, true)
			forceHeadToggle.Set(BatCombatConfig.ForceHeadshot, true)
			critBurstSlider.Set(BatCombatConfig.CritBurstHits, true)
			softLockToggle.Set(BatCombatConfig.SoftLockEnabled, true)
			lockRangeSlider.Set(BatCombatConfig.SoftLockRange, true)
			hitboxBtn.SetText("Hitbox ไม้ตี: x" .. tostring(BatCombatConfig.HitboxMultiplier) .. " [F3]")
			speedBtn.SetText("ความเร็วฟาด: x" .. tostring(BatCombatConfig.SwingSpeed) .. " [F4]")

			batHeaderLbl.Text = "ไม้พลู: " .. getSkinDisplayName("bat", EquippedSkins.bat)
			for _, item in ipairs(batSkinButtons) do
				item.btn.SetActive(item.sid == EquippedSkins.bat)
			end

			knifeHeaderLbl.Text = "ปากฉลาม: " .. getSkinDisplayName("knife", EquippedSkins.knife)
			for _, item in ipairs(knifeSkinButtons) do
				item.btn.SetActive(item.sid == EquippedSkins.knife)
			end

			flipToggle.Set(FlipState.bat, true)
			scaleBtn.SetText("ขนาดอาวุธ: x" .. tostring(ScaleMultiplier.bat) .. " [F9]")

			hitOnDeathToggle.Set(DeathHitVfxConfig.UseHitVfxOnDeath, true)
			disableAliveToggle.Set(DeathHitVfxConfig.DisableHitVfxOnAlive, true)
			keepFinisherToggle.Set(DeathHitVfxConfig.KeepKillFinisher, true)

			takedownMainToggle.Set(KnifeTakedownConfig.Enabled, true)
			takedownSwingToggle.Set(KnifeTakedownConfig.TriggerOnSwing, true)
			takedownHitToggle.Set(KnifeTakedownConfig.TriggerOnHit, true)
			takedownKnifeOnlyToggle.Set(KnifeTakedownConfig.RequireKnife, true)
			takedownFaceToggle.Set(KnifeTakedownConfig.AutoFaceTarget, true)
			takedownRangeSlider.Set(KnifeTakedownConfig.TargetRange, true)
			takedownDurationSlider.Set(math.floor(KnifeTakedownConfig.AutoStopDelay * 10 + 0.5), true)
			takedownActiveLbl.Text = "ท่า: " .. getActiveTakedownEntry().name
		end)
	end

	updateUIState()
end

pcall(buildStarHubUI)
notify("STAR HUB พร้อมใช้งาน", "เปิดโหมด Knife Takedown (อีโมร้อย) [F11] และไม้คริ 100% เรียบร้อย")
