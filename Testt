local locals = {}

local temporaryValue94, supportedAttackAnimations, list, instance3, temporaryValue96, count, count2, now, count3, recentModelActionTimes, now2, temporaryValue98, instance4,
  autoRotate, temporaryValue99, instance5, lookVector, temporaryValue100, temporaryValue101, temporaryValue102, temporaryValue103, list2, batMovesWithoutCrit, temporaryValue105, temporaryValue106, temporaryValue107,
  temporaryValue108, temporaryValue109, hiddenSkinInstances, skinHideConnections, weaponScaleConnections, weaponScaleUpdateCounts, temporaryValue112, temporaryValue113, skinHideRenderStepName, flag, movementStateCache, helperFunction25, list3, batMoveDefinitions, temporaryValue182,
  saimaiTownWindow, knifeTab, fistKickTab, defenseUtilityTab, batSection, batSpinBoostToggle, temporaryValue358,
  closeReviveToggle, textButtonCleanup, skinSpawnerToggle, skinCatalog, defenseUtilitySection, list19, descendantCache, originalTextCache,
  processedTextCache, originalImageCache, processedImageCache, originalDisplayNameCache, humanoidDescriptionCache, seen6, displayNameCache, setAntiAdminLeave, orig

do
  local guiService = game:GetService("GuiService")
  local players = game:GetService("Players")
  local replicatedStorage = game:GetService("ReplicatedStorage")
  local runService = game:GetService("RunService")
  local userInputService = game:GetService("UserInputService")
  local workspaceService = game:GetService("Workspace")
  locals.coreGui = game:GetService("CoreGui")

  local function helperFunction1(...)
    local gameInstance = _G["game"]

    if not gameInstance["IsLoaded"](gameInstance) then
      local gameLoadedEvent = _G["game"]["Loaded"]
      gameLoadedEvent["Wait"](gameLoadedEvent)
    end

    local gameInstance2 = _G["game"]
    local playersServiceName = "Players"
    local playersService = gameInstance2["GetService"](gameInstance2, playersServiceName)

    while not playersService["LocalPlayer"] do
      _G["task"]["wait"]()
    end

    local localPlayer = playersService["LocalPlayer"]
    local playerGuiName = "PlayerGui"
    localPlayer:WaitForChild(playerGuiName, 30)
    local replicatedStorageServiceName = "ReplicatedStorage"
    local gameInstance3 = _G["game"]
    local replicatedStorageService = gameInstance3:GetService(replicatedStorageServiceName)
    local combatRemoteName = "CombatRemote"
    local combatRemoteInstance = replicatedStorageService:WaitForChild(combatRemoteName, 30)
    local sharedFolderName = "Shared"
    local sharedFolder = replicatedStorageService:WaitForChild(sharedFolderName, 30)

    if sharedFolder then
      local animationPackName = "SaimaiAnimPack"
      sharedFolder:WaitForChild(animationPackName, 30)
      local motorPlayerModuleName = "SaimaiMotorPlayer"
      sharedFolder:WaitForChild(motorPlayerModuleName, 30)
    end

    local currentCharacter = localPlayer["Character"]
    local characterModel = currentCharacter

    if not currentCharacter then
      local characterAddedSignal = localPlayer["CharacterAdded"]
      characterModel = characterAddedSignal["Wait"](characterAddedSignal)
    end

    local characterToWaitFor = characterModel

    if characterToWaitFor then
      local waitForChildMethodName = "WaitForChild"
      local humanoidRootPartName = "HumanoidRootPart"
      characterToWaitFor[waitForChildMethodName](characterToWaitFor, humanoidRootPartName, 15)
    end

    local connectionCheckEnabled = combatRemoteInstance

    if combatRemoteInstance then
      local getConnectionsFunctionName = "getconnections"
      connectionCheckEnabled = _G["typeof"](_G[getConnectionsFunctionName]) == "function"
    end

    if connectionCheckEnabled then
      local connectionWaitStartTime = _G["os"]["clock"]()

      while #_G["getconnections"](combatRemoteInstance["OnClientEvent"])
          == 0
        and _G["os"]["clock"]() - connectionWaitStartTime
          < 10 do
        _G["task"]["wait"](0.1)
      end
    end

    _G["task"]["wait"](0.5)
  end

  helperFunction1()

  if getgenv().SaimaiExecCleanup then
    pcall(getgenv().SaimaiExecCleanup)
    getgenv().SaimaiExecCleanup = nil
  end

  locals.guiService = guiService
  locals.players = players
  locals.replicatedStorage = replicatedStorage
  locals.runService = runService
  locals.userInputService = userInputService
  locals.workspace = workspaceService
end

locals.localPlayer = locals.players.LocalPlayer
locals.combatRemote = locals.replicatedStorage:WaitForChild("CombatRemote")
locals.temporaryValue83 = (if typeof(locals.combatRemote.FireServer) == "function" then locals.combatRemote.FireServer else nil)
locals.temporaryValue84 = locals.replicatedStorage:WaitForChild("Shared")
locals.temporaryValue85 = require(locals.temporaryValue84:WaitForChild("SaimaiAnimPack"))
locals.temporaryValue86 = require(locals.temporaryValue84:WaitForChild("SaimaiMotorPlayer"))

locals.temporaryValue87 = typeof(hookmetamethod) == "function" and typeof(getnamecallmethod) == "function"
  and typeof(checkcaller) == "function"

locals.temporaryValue88 = typeof(getconnections) == "function" and typeof(hookfunction) == "function"
locals.temporaryValue89 = (if typeof(newcclosure) == "function" then newcclosure else function(p2, ...) return p2 end)
locals.temporaryValue90 = (if typeof(iscclosure) == "function" then iscclosure else nil)
locals.temporaryValue91 = (if typeof(setnamecallmethod) == "function" then setnamecallmethod else nil)

if isfile and (readfile or loadfile) then
  for _, value2 in ipairs({ "SaimaiTown/SBBLib.lua", "SBBLib.lua" }) do
    local ok, result = pcall(function(...)
      if isfile(value2) then
        if readfile then
          return loadstring(readfile(value2))()
        end

        return loadfile(value2)()
      end
    end)

    if ok and result then
      locals.temporaryValue92 = result
      break
    end
  end
end

if not locals.temporaryValue92 then
  local ok2, result2 = pcall(function(...)
    return loadstring(game:HttpGet("https://raw.githubusercontent.com/sixbabyboyxz-creator/SBBUI/refs/heads/main/SBBui.lua"))()
  end)

  if ok2 and result2 then
    locals.temporaryValue92 = result2
  end
end

assert(locals.temporaryValue92, "[SaimaiExec] Failed to load SBBLib!")

if getgenv then
  getgenv().SBBLib = locals.temporaryValue92
end

locals.saimaiExecConfig = getgenv().SaimaiExecConfig or {
  BatHeadLock = false,
  HeadCritRange = 5.8,
  HeadCritChance = 100,
  BatSpinBoost = false,
  BatAntiHealM90 = false,
  BatSelectedMove = "BatShortM180",
  BatMoveMode = "Single",
  BatMacroList = { "BatRunAttack", "BatShortM180" },
  BatPercentWeights = { BatShortM180 = 60, BatShort180 = 40 },
  BatFastRecovery = false,
  EasyKnifeEmo = false,
  KnifeAutoExec = false,
  ForceKnifeExec = false,
  AutoKnife = false,
  FastFistLock = false,
  AutoFastFist = false,
  AntiHeadCrit = false,
  AutoDodge = false,
  InfStamina = false,
  AntiStun = false,
  MultiTargetRetarget = false,
  AutoGuardBreak = false,
  HeavyKickLock = false,
  AutoHeavyKick = false,
  SmartCombat = false,
  BatHeadMagnet = false,
  BatCamHeadLock = false,
  IgnoreFriends = false,
  ClientSkinEnabled = false,
  ClientBatSkin = "default",
  ClientKnifeSkin = "default",
  StreamerMode = false,
  StreamerPrefix = "SIXBABYBOYHUB",
  StreamerFakeRoom = "00",
  AntiAdminLeave = false,
  BlockGuardFlags = false,
  AutoHeal = false,
  AutoHealAbove = false,
  AutoHealThreshold = 60,
  AutoArmor = false,
  AutoArmorAbove = false,
  AutoArmorThreshold = 50,
  NoHealArmorAnim = false,
}

locals.saimaiExecConfig.HeadCritRange = locals.saimaiExecConfig.HeadCritRange or 5.8

locals.saimaiExecConfig.HeadCritChance = math.clamp(tonumber(locals.saimaiExecConfig.HeadCritChance)
  or 100, 0, 100)

locals.saimaiExecConfig.BatSpinBoost = locals.saimaiExecConfig.BatSpinBoost or false
locals.saimaiExecConfig.BatAntiHealM90 = locals.saimaiExecConfig.BatAntiHealM90 or false

locals.saimaiExecConfig.BatSelectedMove = locals.saimaiExecConfig.BatSelectedMove
  or "BatShortM180"

locals.saimaiExecConfig.BatMoveMode = locals.saimaiExecConfig.BatMoveMode or "Single"

if type(locals.saimaiExecConfig.BatMacroList) ~= "table" then
  locals.saimaiExecConfig.BatMacroList = { "BatRunAttack", "BatShortM180" }
end

if type(locals.saimaiExecConfig.BatPercentWeights) ~= "table" then
  locals.saimaiExecConfig.BatPercentWeights = { BatShortM180 = 60, BatShort180 = 40 }
end

locals.saimaiExecConfig.BatFastRecovery = locals.saimaiExecConfig.BatFastRecovery or false
locals.saimaiExecConfig.EasyKnifeEmo = locals.saimaiExecConfig.EasyKnifeEmo or false
locals.saimaiExecConfig.KnifeAutoExec = locals.saimaiExecConfig.KnifeAutoExec or false
locals.saimaiExecConfig.ForceKnifeExec = locals.saimaiExecConfig.ForceKnifeExec or false
locals.saimaiExecConfig.AutoKnife = locals.saimaiExecConfig.AutoKnife or false
locals.saimaiExecConfig.FastFistLock = locals.saimaiExecConfig.FastFistLock or false
locals.saimaiExecConfig.AutoFastFist = locals.saimaiExecConfig.AutoFastFist or false
locals.saimaiExecConfig.AntiHeadCrit = locals.saimaiExecConfig.AntiHeadCrit or false
locals.saimaiExecConfig.AutoDodge = locals.saimaiExecConfig.AutoDodge or false
locals.saimaiExecConfig.InfStamina = locals.saimaiExecConfig.InfStamina or false
locals.saimaiExecConfig.AntiStun = locals.saimaiExecConfig.AntiStun or false

locals.saimaiExecConfig.MultiTargetRetarget = locals.saimaiExecConfig.MultiTargetRetarget
  or false

locals.saimaiExecConfig.AutoGuardBreak = locals.saimaiExecConfig.AutoGuardBreak or false
locals.saimaiExecConfig.HeavyKickLock = locals.saimaiExecConfig.HeavyKickLock or false
locals.saimaiExecConfig.AutoHeavyKick = locals.saimaiExecConfig.AutoHeavyKick or false
locals.saimaiExecConfig.SmartCombat = locals.saimaiExecConfig.SmartCombat or false
locals.saimaiExecConfig.BatHeadMagnet = locals.saimaiExecConfig.BatHeadMagnet or false
locals.saimaiExecConfig.BatCamHeadLock = locals.saimaiExecConfig.BatCamHeadLock or false
locals.saimaiExecConfig.IgnoreFriends = locals.saimaiExecConfig.IgnoreFriends or false
locals.saimaiExecConfig.ClientSkinEnabled = locals.saimaiExecConfig.ClientSkinEnabled or false
locals.saimaiExecConfig.ClientBatSkin = locals.saimaiExecConfig.ClientBatSkin or "default"
locals.saimaiExecConfig.ClientKnifeSkin = locals.saimaiExecConfig.ClientKnifeSkin or "default"
locals.saimaiExecConfig.StreamerMode = locals.saimaiExecConfig.StreamerMode or false
locals.saimaiExecConfig.StreamerPrefix = "SIXBABYBOYHUB"
locals.saimaiExecConfig.StreamerFakeRoom = "00"
locals.saimaiExecConfig.AntiAdminLeave = locals.saimaiExecConfig.AntiAdminLeave or false
locals.saimaiExecConfig.BlockGuardFlags = locals.saimaiExecConfig.BlockGuardFlags or false
locals.saimaiExecConfig.AutoHeal = locals.saimaiExecConfig.AutoHeal or false
locals.saimaiExecConfig.AutoHealAbove = locals.saimaiExecConfig.AutoHealAbove or false

locals.saimaiExecConfig.AutoHealThreshold = math.clamp(tonumber(locals.saimaiExecConfig.AutoHealThreshold)
  or 60, 1, 100)

locals.saimaiExecConfig.AutoArmor = locals.saimaiExecConfig.AutoArmor or false
locals.saimaiExecConfig.AutoArmorAbove = locals.saimaiExecConfig.AutoArmorAbove or false

locals.saimaiExecConfig.AutoArmorThreshold = math.clamp(tonumber(locals.saimaiExecConfig.AutoArmorThreshold)
  or 50, 0, 100)

locals.saimaiExecConfig.NoHealArmorAnim = locals.saimaiExecConfig.NoHealArmorAnim or false

getgenv().SaimaiExecConfig = locals.saimaiExecConfig
locals.temporaryValue93 = 22
temporaryValue94 = 27

supportedAttackAnimations = {
  KnifeRunAttack = true,
  KnifeLowRun = true,
  KnifeWalkAttack = true,
  BatRunAttack = true,
  BatRunAttackLong = true,
  BatShortM90 = true,
}

list = {}
instance3 = nil
temporaryValue96 = nil
count = 0
count2 = 0
now = 0
count3 = 0
recentModelActionTimes = setmetatable({}, { __mode = "k" })
now2 = 0
temporaryValue98 = nil
instance4 = nil
autoRotate = nil
temporaryValue99 = nil
instance5 = nil
lookVector = nil
temporaryValue100 = {}
local seen = {}
temporaryValue101 = nil
temporaryValue102 = nil
temporaryValue103 = {}
list2 = {}

batMovesWithoutCrit = {
  BatLow = true,
  BatCounterL = true,
  BatCounterR = true,
  BatAntiAs = true,
  BatCounterHitL = true,
  BatCounterHitR = true,
}

temporaryValue105 = 0
temporaryValue106 = 0
temporaryValue107 = 0
temporaryValue108 = 0
temporaryValue109 = 0
hiddenSkinInstances = setmetatable({}, { __mode = "k" })
skinHideConnections = setmetatable({}, { __mode = "k" })
weaponScaleConnections = setmetatable({}, { __mode = "k" })
weaponScaleUpdateCounts = setmetatable({}, { __mode = "k" })
temporaryValue112 = setmetatable({}, { __mode = "k" })
temporaryValue113 = nil
skinHideRenderStepName = "SaimaiExecSkinHideLtm"
flag = false

local function helperFunction5(...)
  local flag2 = false

  for key2 in pairs(skinHideConnections) do
    if key2 and key2.Parent and hiddenSkinInstances[key2] then
      flag2 = true
      break
    end

    skinHideConnections[key2] = nil
  end

  if flag2 and not flag then
    flag = true
    pcall(function(...) locals.runService:UnbindFromRenderStep(skinHideRenderStepName) end)

    locals.runService:BindToRenderStep(skinHideRenderStepName, Enum.RenderPriority.Camera.Value + 10, function(...)
      local flag3 = false

      for key3 in pairs(skinHideConnections) do
        if key3 and key3.Parent and locals.saimaiExecConfig.ClientSkinEnabled and hiddenSkinInstances[key3] then
          key3.LocalTransparencyModifier = 1
          flag3 = true
        else
          skinHideConnections[key3] = nil
        end
      end

      if not flag3 then
        flag = false
        pcall(function(...) locals.runService:UnbindFromRenderStep(skinHideRenderStepName) end)
      end
    end)
  elseif not flag2 and flag then
    flag = false
    pcall(function(...) locals.runService:UnbindFromRenderStep(skinHideRenderStepName) end)
  end
end

local function getCharacter(...)
  local character = locals.localPlayer.Character

  if not character then
    return nil
  end

  local humanoid = character:FindFirstChildOfClass("Humanoid")
  local humanoidRootPart = character:FindFirstChild("HumanoidRootPart")

  if not humanoid or humanoid.Health <= 0 or not humanoidRootPart then
    return nil
  end

  return character, humanoid, humanoidRootPart
end

local function helperFunction6(instance6, ...)
  local temporaryValue115 = (if locals.localPlayer then tonumber(locals.localPlayer:GetAttribute("Stamina")) else nil)

  if temporaryValue115 ~= nil then
    return temporaryValue115
  end

  return (if instance6 then tonumber(instance6:GetAttribute("SaimaiStamina")) else nil)
end

local function helperFunction7(_, p3, p4, ...)
  if not p3 then
    return false
  end

  local getState = p3:GetState()

  if getState == Enum.HumanoidStateType.Jumping or getState == Enum.HumanoidStateType.Freefall
    or p3.Jump then
    return true
  end

  if p4 and p3.FloorMaterial == Enum.Material.Air
    and math.abs(p4.AssemblyLinearVelocity.Y) > 2.5 then
    return true
  end

  return false
end

local function helperFunction8(instance7, character2, ...)
  local saimai5v5MatchId = (if instance7 then instance7:GetAttribute("Saimai5v5MatchId") else nil)

  if (saimai5v5MatchId == nil or saimai5v5MatchId == "") and character2 then
    saimai5v5MatchId = character2:GetAttribute("Saimai5v5MatchId")
  end

  local saimai5v5Team = (if instance7 then instance7:GetAttribute("Saimai5v5Team") else nil)

  if (saimai5v5Team == nil or saimai5v5Team == "") and character2 then
    saimai5v5Team = character2:GetAttribute("Saimai5v5Team")
  end

  return saimai5v5MatchId, saimai5v5Team
end

local function helperFunction9(player, ...)
  if not player or player == locals.localPlayer then
    return
  end

  local userId = player.UserId

  if not userId or temporaryValue100[userId] ~= nil or seen[userId] then
    return
  end

  seen[userId] = true

  task.spawn(function(...)
    local ok3, result3 = pcall(function(...) return locals.localPlayer:IsFriendsWith(userId) end)
    seen[userId] = nil

    if ok3 then
      temporaryValue100[userId] = result3 == true
    end
  end)
end

local function helperFunction10(...)
  for _, value3 in ipairs(locals.players:GetPlayers()) do
    helperFunction9(value3)
  end
end

table.insert(list, locals.players.PlayerAdded:Connect(function(player2, ...)
  if locals.saimaiExecConfig.IgnoreFriends then
    helperFunction9(player2)
  end
end))

local function helperFunction11(target, ...)
  if not target or not target.Parent then
    return true
  end

  if target:GetAttribute("SaimaiInvisible") == true
    or target:GetAttribute("SaimaiSpawnProtected") == true
    or target:GetAttribute("Saimai5v5Safe") == true
    or target:GetAttribute("SaimaiRelaxSafe") == true
    or target:GetAttribute("SaimaiDead") == true or target:GetAttribute("SaimaiGod") == true then
    return true
  end

  local getPlayerFromCharacter = locals.players:GetPlayerFromCharacter(target)

  if getPlayerFromCharacter then
    if getPlayerFromCharacter:GetAttribute("Saimai5v5Safe") == true
      or getPlayerFromCharacter:GetAttribute("SaimaiRelaxSafe") == true
      or getPlayerFromCharacter:GetAttribute("SaimaiInLobby") == true
      or getPlayerFromCharacter:GetAttribute("SaimaiDead") == true
      or getPlayerFromCharacter:GetAttribute("SaimaiGod") == true then
      return true
    end

    if locals.localPlayer:GetAttribute("Saimai5v5InMatch") == true then
      local temporaryValue116 = helperFunction8(locals.localPlayer, locals.localPlayer.Character)
      local temporaryValue117 = helperFunction8(getPlayerFromCharacter, target)

      if temporaryValue116 ~= nil and temporaryValue116 ~= "" and temporaryValue117 ~= temporaryValue116 then
        return true
      end
    end
  end

  return false
end

local function helperFunction12(instance8, ...)
  if not instance8 or instance8 == locals.localPlayer.Character then
    return true
  end

  local getPlayerFromCharacter2 = locals.players:GetPlayerFromCharacter(instance8)

  if getPlayerFromCharacter2 and getPlayerFromCharacter2 == locals.localPlayer then
    return true
  end

  local saimai5v5MatchId2, saimai5v5Team2 = helperFunction8(locals.localPlayer, locals.localPlayer.Character)

  if saimai5v5MatchId2 ~= nil and saimai5v5MatchId2 ~= "" and saimai5v5Team2 ~= nil
    and saimai5v5Team2 ~= "" then
    local saimai5v5MatchId3, saimai5v5Team3 = helperFunction8(getPlayerFromCharacter2, instance8)

    if saimai5v5MatchId3 == saimai5v5MatchId2 and saimai5v5Team3 ~= nil and saimai5v5Team3 ~= ""
      and saimai5v5Team3 == saimai5v5Team2 then
      return true
    end
  elseif locals.localPlayer:GetAttribute("Saimai5v5InMatch") == true then
    local saimaiMatchShirtApplied = locals.localPlayer.Character
      and locals.localPlayer.Character:GetAttribute("SaimaiMatchShirtApplied")

    local saimaiMatchShirtApplied2 = instance8:GetAttribute("SaimaiMatchShirtApplied")

    if type(saimaiMatchShirtApplied) == "string" and saimaiMatchShirtApplied ~= ""
      and saimaiMatchShirtApplied == saimaiMatchShirtApplied2 then
      return true
    end
  end

  if getPlayerFromCharacter2 and locals.localPlayer.Team ~= nil
    and getPlayerFromCharacter2.Team == locals.localPlayer.Team then
    return true
  end

  if locals.saimaiExecConfig.IgnoreFriends and getPlayerFromCharacter2
    and temporaryValue100[getPlayerFromCharacter2.UserId] == true then
    return true
  end

  return false
end

local function helperFunction13(anim, ...)
  if type(anim) ~= "string" or anim == "" then
    return false
  end

  local temporaryValue118 = string.sub(anim, 1, 3) == "Bat" or string.sub(anim, 1, 5) == "Knife"
    or string.sub(anim, 1, 4) == "Fist" or string.sub(anim, 1, 4) == "Kick"

  if not temporaryValue118 then
    return false
  end

  if string.find(anim, "Counter", 1, true) ~= nil or string.find(anim, "Exec", 1, true) ~= nil
    or string.find(anim, "Stealth", 1, true) ~= nil or string.find(anim, "Aim", 1, true) ~= nil
    or string.find(anim, "Idle", 1, true) ~= nil or string.find(anim, "Hit", 1, true) ~= nil
    or string.find(anim, "Strafe", 1, true) ~= nil or anim == "KnifeWalk" or anim == "KnifeRun"
    or anim == "BatWalk" or anim == "BatRun" or string.sub(anim, -1) == "V" then
    return false
  end

  return true
end

movementStateCache = {
  moving = false,
  stealth = false,
  locoMode = "still",
  updatedAt = 0,
}

local function helperFunction14(aiming, ...)
  pcall(function(...)
    local instance9, temporaryValue120, temporaryValue121 = getCharacter()
    local temporaryValue122 = false
    local stealth = false
    local locoMode = "still"

    if instance9 and temporaryValue120 and temporaryValue121 then
      local magnitude = (temporaryValue121.AssemblyLinearVelocity * Vector3.new(1, 0, 1)).Magnitude
      temporaryValue122 = temporaryValue120.MoveDirection.Magnitude > 0.05 or magnitude > 1.5
      stealth = instance9:GetAttribute("SaimaiStealth") == true
      local now3 = os.clock()

      if now3 - movementStateCache.updatedAt <= 0.65 and movementStateCache.moving == temporaryValue122 and movementStateCache.locoMode ~= nil
        and (not temporaryValue122 or movementStateCache.locoMode ~= "still") then
        locoMode = movementStateCache.locoMode
        stealth = movementStateCache.stealth == true
      elseif helperFunction7(instance9, temporaryValue120, temporaryValue121) then
        if temporaryValue121.AssemblyLinearVelocity.Y > 2 then
          locoMode = (if temporaryValue122 then "jumpRun" else "jump")
        else
          locoMode = "fall"
        end
      elseif temporaryValue122 then
        local walkSpeed = temporaryValue120.WalkSpeed

        if walkSpeed >= 18 then
          locoMode = "sprint"
        elseif walkSpeed >= 13 then
          locoMode = "run"
        else
          locoMode = "walk"
        end
      end
    end

    locals.combatRemote:FireServer("stance", {
      aiming = aiming,
      moving = temporaryValue122,
      stealth = stealth,
      locoMode = locoMode,
    })
  end)
end

local function helperFunction15(...)
  if instance4 and instance4.Parent and autoRotate ~= nil then
    pcall(function(...) instance4.AutoRotate = autoRotate end)
  end

  instance4 = nil
  autoRotate = nil
end

local function helperFunction16(p5, humanoidRootPart2, ...)
  local rightVector = p5.CFrame.RightVector
  local vector = Vector3.new(rightVector.X, 0, rightVector.Z)

  if vector.Magnitude < 0.01 then
    count3 = count3 + 1
    local temporaryValue123 = (if count3 % 2 == 0 then "L" else "R")
    return temporaryValue123, (if temporaryValue123 == "R" then 1 else -1)
  end

  local unit = vector.Unit
  local lookVector2 = humanoidRootPart2.CFrame.LookVector
  local vector2 = Vector3.new(lookVector2.X, 0, lookVector2.Z)

  local temporaryValue124 = humanoidRootPart2.Position
    + (if vector2.Magnitude > 0.01 then vector2.Unit * 2.5 else Vector3.zero)

  local temporaryValue125 = p5.Position + unit * 4.5
  local temporaryValue126 = p5.Position - unit * 4.5
  local magnitude2 = Vector3.new(temporaryValue125.X - temporaryValue124.X, 0, temporaryValue125.Z - temporaryValue124.Z).Magnitude
  local magnitude3 = Vector3.new(temporaryValue126.X - temporaryValue124.X, 0, temporaryValue126.Z - temporaryValue124.Z).Magnitude

  if math.abs(magnitude2 - magnitude3) > 0.25 then
    if magnitude2 > magnitude3 then
      return "R", 1
    end

    return "L", -1
  end

  count3 = count3 + 1

  if count3 % 2 == 0 then
    return "L", -1
  end

  return "R", 1
end

local function helperFunction17(instance10, p6, ...)
  if not locals.saimaiExecConfig.AntiHeadCrit then
    return
  end

  if locals.localPlayer:GetAttribute("Saimai5v5Safe") == true
    or locals.localPlayer:GetAttribute("SaimaiRelaxSafe") == true then
    return
  end

  if not instance10 or not instance10:IsA("Model") or not instance10.Parent then
    return
  end

  if helperFunction11(instance10) or helperFunction12(instance10) then
    return
  end

  local temporaryValue127, _, temporaryValue128 = getCharacter()

  if not temporaryValue127 or instance10 == temporaryValue127 then
    return
  end

  local humanoidRootPart3 = instance10:FindFirstChild("HumanoidRootPart")
  local humanoid2 = instance10:FindFirstChildOfClass("Humanoid")

  if not humanoidRootPart3 or not humanoid2 or humanoid2.Health <= 0 then
    return
  end

  local temporaryValue129 = temporaryValue128.Position - humanoidRootPart3.Position

  if math.abs(temporaryValue129.Y) > 5.5 then
    return
  end

  local vector3 = Vector3.new(temporaryValue129.X, 0, temporaryValue129.Z)
  local magnitude4 = vector3.Magnitude

  if magnitude4 > 10.5 then
    return
  end

  if magnitude4 > 6.5 and humanoidRootPart3.CFrame.LookVector:Dot(vector3.Unit) < 0.05 then
    return
  end

  local now4 = os.clock()

  if temporaryValue98 and temporaryValue98.model == instance10 and now4 < temporaryValue98.expiresAt then
    return
  end

  local clip = locals.temporaryValue86.getClip(p6)
  local temporaryValue130 = tonumber(clip and clip.hit) or 0.35
  local _, turnSign = helperFunction16(temporaryValue128, humanoidRootPart3)

  temporaryValue98 = {
    model = instance10,
    expiresAt = now4 + math.clamp(temporaryValue130 + 0.14, 0.28, 0.65),
    turnSign = turnSign,
  }
end

local function helperFunction18(model, anim2, ...)
  if locals.saimaiExecConfig.AntiHeadCrit then
    helperFunction17(model, anim2)
  end

  if not locals.saimaiExecConfig.AutoDodge
    or locals.localPlayer:GetAttribute("Saimai5v5Safe") == true
    or locals.localPlayer:GetAttribute("SaimaiRelaxSafe") == true then
    return
  end

  if not model or not model:IsA("Model") or not model.Parent then
    return
  end

  if helperFunction11(model) or helperFunction12(model) then
    return
  end

  local instance11, temporaryValue131, temporaryValue132 = getCharacter()

  if not instance11 or model == instance11 then
    return
  end

  if helperFunction7(instance11, temporaryValue131, temporaryValue132) then
    return
  end

  if not locals.saimaiExecConfig.InfStamina then
    local temporaryValue133 = helperFunction6(instance11)

    if temporaryValue133 and temporaryValue133 < 10 then
      return
    end
  end

  if instance11:GetAttribute("SaimaiRagdoll") == true then
    return
  end

  if instance11:GetAttribute("SaimaiHealing") == true
    and instance11:GetAttribute("SaimaiHealFreeMove") ~= true then
    return
  end

  local now5 = os.clock()

  if now5 - (recentModelActionTimes[model] or 0) < 0.6 then
    return
  end

  if now5 - now < 0.85 then
    return
  end

  local humanoid3 = model:FindFirstChildOfClass("Humanoid")
  local humanoidRootPart4 = model:FindFirstChild("HumanoidRootPart")

  if not humanoid3 or humanoid3.Health <= 0 or not humanoidRootPart4 then
    return
  end

  local temporaryValue134 = temporaryValue132.Position - humanoidRootPart4.Position

  if math.abs(temporaryValue134.Y) > 6 then
    return
  end

  local vector4 = Vector3.new(temporaryValue134.X, 0, temporaryValue134.Z)
  local magnitude5 = vector4.Magnitude

  if magnitude5 > 14 then
    return
  end

  if magnitude5 > 7.5 and humanoidRootPart4.CFrame.LookVector:Dot(vector4.Unit) < 0.2 then
    return
  end

  local activeActionName = locals.temporaryValue86.getActiveActionName(instance11)

  if activeActionName == "DodgeL" or activeActionName == "DodgeR"
    or activeActionName == "DodgeC" or helperFunction13(activeActionName) then
    return
  end

  recentModelActionTimes[model] = now5
  local clip2 = locals.temporaryValue86.getClip(anim2)
  local temporaryValue135 = tonumber(clip2 and clip2.hit) or 0.35
  local clamped = math.clamp(temporaryValue135 - 0.27, (if magnitude5 <= 6.5 then 0.02 else 0.05), 0.5)

  if magnitude5 > 6.5 then
    clamped = clamped + math.random() * 0.035
  end

  local temporaryValue136 = count2

  local function helperFunction19(...)
    if not locals.saimaiExecConfig.AutoDodge or temporaryValue136 ~= count2
      or locals.localPlayer:GetAttribute("Saimai5v5Safe") == true
      or locals.localPlayer:GetAttribute("SaimaiRelaxSafe") == true then
      return
    end

    if helperFunction11(model) or helperFunction12(model) then
      return
    end

    if os.clock() - now < 0.85 then
      return
    end

    local instance12, temporaryValue137, temporaryValue138 = getCharacter()

    if not instance12 or not temporaryValue137 or temporaryValue137.Health <= 0 or not model.Parent then
      return
    end

    if locals.localPlayer:GetAttribute("SaimaiDead") == true
      or locals.localPlayer:GetAttribute("SaimaiInLobby") == true
      or instance12:GetAttribute("SaimaiDead") == true
      or instance12:GetAttribute("SaimaiRagdoll") == true
      or instance12:GetAttribute("SaimaiCarried") == true
      or instance12:GetAttribute("SaimaiArmoring") == true
      or instance12:GetAttribute("SaimaiReviving") == true
      or instance12:GetAttribute("SaimaiStunned") == true
      or instance12:GetAttribute("SaimaiAttacking") == true
      or (tonumber(locals.localPlayer:GetAttribute("SaimaiClientSwapLock")) or 0) > os.clock() then
      return
    end

    if instance12:GetAttribute("SaimaiHealing") == true
      and instance12:GetAttribute("SaimaiHealFreeMove") ~= true then
      return
    end

    if helperFunction7(instance12, temporaryValue137, temporaryValue138) then
      return
    end

    if not locals.saimaiExecConfig.InfStamina then
      local temporaryValue139 = helperFunction6(instance12)

      if temporaryValue139 and temporaryValue139 < 10 then
        return
      end
    end

    local humanoid4 = model:FindFirstChildOfClass("Humanoid")
    local humanoidRootPart5 = model:FindFirstChild("HumanoidRootPart")

    if not humanoid4 or humanoid4.Health <= 0 or not humanoidRootPart5 then
      return
    end

    if ((humanoidRootPart5.Position - temporaryValue138.Position) * Vector3.new(1, 0, 1)).Magnitude > 14.5 then
      return
    end

    local activeActionName2 = locals.temporaryValue86.getActiveActionName(instance12)

    if activeActionName2 == "DodgeL" or activeActionName2 == "DodgeR"
      or activeActionName2 == "DodgeC" or helperFunction13(activeActionName2) then
      return
    end

    now = os.clock()
    local side = helperFunction16(temporaryValue138, humanoidRootPart5)

    pcall(function(...)
      if instance12:GetAttribute("SaimaiAiming") ~= true then
        locals.combatRemote:FireServer("stance", {
          aiming = true,
          moving = false,
          stealth = false,
          locoMode = "still",
        })
      end

      locals.combatRemote:FireServer("dodgeHold", { active = true, side = side })
      locals.combatRemote:FireServer("dodge", { side = side, target = model })
    end)

    task.delay(0.18, function(...)
      if temporaryValue136 == count2 then
        pcall(function(...)
          locals.combatRemote:FireServer("dodgeHold", { active = false, side = "C" })
        end)
      end
    end)

    task.delay(0.5, function(...)
      if temporaryValue136 == count2 and not locals.saimaiExecConfig.AntiHeadCrit then
        helperFunction14(false)
      end
    end)
  end

  if clamped <= 0.02 then
    task.defer(helperFunction19)
  else
    task.delay(clamped, helperFunction19)
  end
end

local function helperFunction20(p7, ...)
  if type(p7) ~= "string" then
    return false
  end

  return string.sub(p7, 1, 7) == "Stagger" or string.sub(p7, 1, 3) == "Dmg"
    or string.sub(p7, 1, 7) == "FistHit" or string.find(p7, "CounterHit", 1, true) ~= nil
end

local function helperFunction21(rmClip, ...)
  if type(rmClip) ~= "string" then
    return false
  end

  return string.sub(rmClip, 1, 3) == "Bat" and rmClip ~= "BatCounterHitL"
    and rmClip ~= "BatCounterHitR"
end

local temporaryValue140 = 0

local function helperFunction22(...)
  local instance13, temporaryValue141 = getCharacter()

  if not instance13 or not temporaryValue141 or temporaryValue141.Health <= 0 then
    return false
  end

  if locals.localPlayer:GetAttribute("SaimaiDead") == true
    or locals.localPlayer:GetAttribute("SaimaiInLobby") == true
    or locals.localPlayer:GetAttribute("Saimai5v5Safe") == true
    or locals.localPlayer:GetAttribute("SaimaiRelaxSafe") == true
    or instance13:GetAttribute("SaimaiDead") == true
    or instance13:GetAttribute("SaimaiRagdoll") == true
    or instance13:GetAttribute("SaimaiCarried") == true then
    return false
  end

  return true
end

local function helperFunction23(...)
  if not helperFunction22() then
    return
  end

  local now6 = os.clock()

  if now6 - temporaryValue140 >= 0.28 then
    temporaryValue140 = now6

    task.defer(function(...)
      pcall(function(...) locals.combatRemote:FireServer("stunRecover", {}) end)
    end)
  end
end

local function helperFunction24(key4, p8, ...)
  if not key4 or not p8 then
    return
  end

  if not temporaryValue103[key4] then
    table.insert(list2, key4)

    if #list2 > 20 then
      local removed = table.remove(list2, 1)

      if removed ~= nil then
        temporaryValue103[removed] = nil
      end
    end
  end

  temporaryValue103[key4] = p8
end

local function helperFunction26(p9, p10, ...)
  if p9 == "actionLock" and type(p10) == "table" and p10.swingNonce ~= nil then
    temporaryValue96 = tonumber(p10.swingNonce)
    count = count + 1
    local character3 = locals.localPlayer.Character
    local temporaryValue142 = (if type(p10.rmClip) == "string" and p10.rmClip ~= "" then p10.rmClip else nil)

    local temporaryValue143 = temporaryValue142
      or (if character3 then locals.temporaryValue86.getActiveActionName(character3) else nil)

    if temporaryValue102 and os.clock() - temporaryValue102.startedAt <= 0.5 then
      temporaryValue102.swingNonce = temporaryValue96

      if temporaryValue143 and temporaryValue143 ~= "" then
        temporaryValue102.clipName = temporaryValue143

        if batMovesWithoutCrit[temporaryValue143] then
          temporaryValue102.critAllowed = false
        end
      end

      helperFunction24(temporaryValue96, temporaryValue102)
    end

    if temporaryValue101 and os.clock() - temporaryValue101.startedAt <= 0.45 then
      temporaryValue101.swingNonce = temporaryValue96

      if temporaryValue143 and temporaryValue143 ~= "" then
        temporaryValue101.clip = temporaryValue143
      end
    elseif locals.saimaiExecConfig.MultiTargetRetarget and character3 then
      local saimaiWeapon = character3:GetAttribute("SaimaiWeapon")

      if saimaiWeapon == "bat" or saimaiWeapon == "knife" then
        temporaryValue101 = {
          weapon = saimaiWeapon,
          target1 = nil,
          hitTargets = {},
          clip = temporaryValue143 or "",
          startedAt = os.clock(),
          swingNonce = temporaryValue96,
          retargetCount = 0,
          retargetedTo = nil,
          retargetEndAt = 0,
        }
      end
    end
  elseif p9 == "animSync" and type(p10) == "table" and p10.layer == "action"
    and typeof(p10.model) == "Instance" then
    if locals.saimaiExecConfig.AntiStun and p10.model == locals.localPlayer.Character
      and p10.stop ~= true and helperFunction20(p10.anim) then
      pcall(locals.temporaryValue86.stop, p10.model, "action", 0.05)
      helperFunction23()
    elseif (locals.saimaiExecConfig.AutoDodge or locals.saimaiExecConfig.AntiHeadCrit)
      and helperFunction13(p10.anim) then
      helperFunction18(p10.model, p10.anim)
    elseif locals.saimaiExecConfig.ClientSkinEnabled
      and p10.stop ~= true
      and p10.model ~= locals.localPlayer.Character
      and type(p10.anim) == "string"
      and (p10.anim == "KnifeStealthKillV"
        or string.sub(p10.anim, 1, 9) == "KnifeExec" and string.sub(p10.anim, -1) == "V") then
      local instance14, _, temporaryValue144 = getCharacter()
      local humanoidRootPart6 = p10.model:FindFirstChild("HumanoidRootPart")

      if instance14
        and instance14:GetAttribute("SaimaiWeapon") == "knife"
        and temporaryValue144
        and humanoidRootPart6
        and ((humanoidRootPart6.Position - temporaryValue144.Position) * Vector3.new(1, 0, 1)).Magnitude
          <= 14
        and not helperFunction12(p10.model) then
        pcall(helperFunction25, p10.model, "knife")
      end
    end
  end
end

table.insert(list, locals.combatRemote.OnClientEvent:Connect(helperFunction26))

local function helperFunction27(instance15, p11, position, p12, ...)
  if not instance15 or instance15 == p11 or not instance15.Parent then
    return false
  end

  if helperFunction11(instance15) or helperFunction12(instance15) then
    return false
  end

  local humanoid5 = instance15:FindFirstChildOfClass("Humanoid")
  local humanoidRootPart7 = instance15:FindFirstChild("HumanoidRootPart")

  if not humanoid5 or humanoid5.Health <= 0 or not humanoidRootPart7 then
    return false
  end

  local magnitude6 = (humanoidRootPart7.Position - position).Magnitude

  if magnitude6 > (p12 or locals.temporaryValue93) then
    return false
  end

  return true, magnitude6
end

local function helperFunction28(fn, ...)
  for _, value4 in ipairs(locals.players:GetPlayers()) do
    if value4 ~= locals.localPlayer and value4.Character then
      fn(value4.Character)
    end
  end

  for _, value5 in ipairs({ "SaimaiDummies", "SaimaiBots" }) do
    local findFirstChild = locals.workspace:FindFirstChild(value5)

    if findFirstChild then
      for _, value6 in ipairs(findFirstChild:GetChildren()) do
        fn(value6)
      end
    end
  end
end

local function helperFunction29(p13, p14, ...)
  local temporaryValue145, _, temporaryValue146 = getCharacter()

  if not temporaryValue145 then
    return nil, nil
  end

  local position2 = temporaryValue146.Position
  local temporaryValue147 = p13 or locals.temporaryValue93
  local temporaryValue148, temporaryValue149 = nil, temporaryValue147 + 1

  helperFunction28(function(p15, ...)
    local temporaryValue150, temporaryValue151 = helperFunction27(p15, temporaryValue145, position2, temporaryValue147)

    if temporaryValue150 and temporaryValue151 < temporaryValue149 and (not p14 or p14(p15, temporaryValue151)) then
      temporaryValue149 = temporaryValue151
      temporaryValue148 = p15
    end
  end)

  return temporaryValue148, (if temporaryValue148 then temporaryValue149 else nil)
end

local function helperFunction30(...)
  local temporaryValue152, _, temporaryValue153 = getCharacter()

  if not temporaryValue152 then
    return nil
  end

  local position3 = temporaryValue153.Position
  local currentCamera = locals.workspace.CurrentCamera
  local temporaryValue154 = (if currentCamera then currentCamera.CFrame.LookVector * Vector3.new(1, 0, 1) else temporaryValue153.CFrame.LookVector)
  local temporaryValue155 = (if temporaryValue154.Magnitude > 0.01 then temporaryValue154.Unit else Vector3.new(0, 0, -1))
  local temporaryValue156, huge = nil, math.huge

  helperFunction28(function(instance16, ...)
    local temporaryValue157, temporaryValue158 = helperFunction27(instance16, temporaryValue152, position3)

    if not temporaryValue157 then
      return
    end

    local humanoidRootPart8 = instance16:FindFirstChild("HumanoidRootPart")

    if not humanoidRootPart8 then
      return
    end

    local temporaryValue159 = (humanoidRootPart8.Position - position3) * Vector3.new(1, 0, 1)
    local temporaryValue160 = (if temporaryValue159.Magnitude > 0.01 then temporaryValue155:Dot(temporaryValue159.Unit) else 1)
    local temporaryValue161 = temporaryValue158 - temporaryValue160 * 5

    if temporaryValue161 < huge then
      huge = temporaryValue161
      temporaryValue156 = instance16
    end
  end)

  return temporaryValue156
end

local function helperFunction31(instance17, p16, ...)
  if not instance17 or not p16 or p16.Health <= 0 then
    return false
  end

  if locals.localPlayer:GetAttribute("SaimaiDead") == true
    or locals.localPlayer:GetAttribute("SaimaiInLobby") == true
    or locals.localPlayer:GetAttribute("Saimai5v5Safe") == true
    or locals.localPlayer:GetAttribute("SaimaiRelaxSafe") == true then
    return false
  end

  if p16.PlatformStand then
    return false
  end

  if instance17:GetAttribute("SaimaiRagdoll") == true
    or instance17:GetAttribute("SaimaiDead") == true
    or instance17:GetAttribute("SaimaiCarried") == true
    or instance17:GetAttribute("SaimaiHealing") == true
    or instance17:GetAttribute("SaimaiArmoring") == true
    or instance17:GetAttribute("SaimaiReviving") == true
    or instance17:GetAttribute("SaimaiStunned") == true then
    return false
  end

  return true
end

local function helperFunction32(weapon, target1, id, ...)
  temporaryValue101 = {
    weapon = weapon,
    target1 = target1,
    hitTargets = {},
    clip = id or "",
    startedAt = os.clock(),
    swingNonce = nil,
    retargetCount = 0,
    retargetedTo = nil,
    retargetEndAt = 0,
  }
end

local function helperFunction33(hitTargets, p17, ...)
  local temporaryValue162, _, temporaryValue163 = getCharacter()

  if not temporaryValue162 then
    return nil
  end

  local position4 = temporaryValue163.Position
  local temporaryValue164 = p17 or 16
  local temporaryValue165, temporaryValue166 = nil, temporaryValue164 + 1

  helperFunction28(function(key5, ...)
    if hitTargets and hitTargets[key5] then
      return
    end

    local temporaryValue167, temporaryValue168 = helperFunction27(key5, temporaryValue162, position4, temporaryValue164)

    if not temporaryValue167 then
      return
    end

    local humanoidRootPart9 = key5:FindFirstChild("HumanoidRootPart")

    if not humanoidRootPart9 or math.abs(humanoidRootPart9.Position.Y - position4.Y) > 7 then
      return
    end

    if temporaryValue168 < temporaryValue166 then
      temporaryValue166 = temporaryValue168
      temporaryValue165 = key5
    end
  end)

  return temporaryValue165
end

local function helperFunction34(target12, p18, ...)
  if not locals.saimaiExecConfig.MultiTargetRetarget then
    return false
  end

  local instance18, temporaryValue169, temporaryValue170 = getCharacter()

  if not helperFunction31(instance18, temporaryValue169) then
    return false
  end

  local saimaiWeapon2 = instance18:GetAttribute("SaimaiWeapon")

  if saimaiWeapon2 ~= "bat" and saimaiWeapon2 ~= "knife" then
    return false
  end

  local now7 = os.clock()

  if not temporaryValue101 or now7 - temporaryValue101.startedAt > 1.35 then
    if instance18:GetAttribute("SaimaiAttacking") ~= true then
      return false
    end

    temporaryValue101 = {
      weapon = saimaiWeapon2,
      target1 = target12,
      hitTargets = {},
      clip = locals.temporaryValue86.getActiveActionName(instance18) or "",
      startedAt = now7,
      swingNonce = temporaryValue96,
      retargetCount = 0,
      retargetedTo = nil,
      retargetEndAt = 0,
    }
  end

  if target12 then
    temporaryValue101.hitTargets[target12] = true

    if temporaryValue101.retargetedTo == target12 then
      temporaryValue101.retargetedTo = nil
      return false
    end
  end

  if temporaryValue101.retargetCount >= 1 then
    return false
  end

  local clip3 = locals.temporaryValue86.getActiveActionName(instance18) or temporaryValue101.clip or ""

  if clip3 ~= "" then
    temporaryValue101.clip = clip3
  end

  local temporaryValue171 = supportedAttackAnimations[clip3] == true
  local temporaryValue172 = (if temporaryValue171 then 19.5 else 16)
  local temporaryValue173 = helperFunction33(temporaryValue101.hitTargets, temporaryValue172)

  if not temporaryValue173 then
    return false
  end

  temporaryValue101.retargetCount = temporaryValue101.retargetCount + 1
  temporaryValue101.retargetedTo = temporaryValue173
  temporaryValue101.retargetEndAt = now7 + 0.55

  task.defer(function(...)
    pcall(function(...)
      locals.combatRemote:FireServer("retargetBoost", {
        target = temporaryValue173,
        friendBoost = temporaryValue171,
        knifeRunBoost = temporaryValue171,
      })
    end)
  end)

  return true
end

local function helperFunction35(instance19, p19, p20, ...)
  if not (locals.saimaiExecConfig.AutoGuardBreak or p20) then
    return false
  end

  local now8 = os.clock()

  if now8 - temporaryValue105 < 0.9 then
    return false
  end

  local instance20, temporaryValue174, temporaryValue175 = getCharacter()

  if not helperFunction31(instance20, temporaryValue174) then
    return false
  end

  if instance20:GetAttribute("SaimaiWeapon") ~= "fist" then
    return false
  end

  if instance20:GetAttribute("SaimaiAttacking") == true then
    return false
  end

  local temporaryValue176 = helperFunction6(instance20)

  if not locals.saimaiExecConfig.InfStamina and temporaryValue176 and temporaryValue176 < 6 then
    return false
  end

  local temporaryValue177 = (if instance19 then 8.5 else 8)
  local instance21 = nil

  if instance19 then
    local temporaryValue178 = helperFunction27(instance19, instance20, temporaryValue175.Position, temporaryValue177)

    if temporaryValue178 and instance19:GetAttribute("SaimaiAiming") == true then
      instance21 = instance19
    end
  end

  if not instance21 then
    instance21 = helperFunction29(temporaryValue177, function(instance22, ...)
      return instance22:GetAttribute("SaimaiAiming") == true
    end)
  end

  if not instance21 then
    return false
  end

  local humanoidRootPart10 = instance21:FindFirstChild("HumanoidRootPart")

  if not humanoidRootPart10 or math.abs(humanoidRootPart10.Position.Y - temporaryValue175.Position.Y) > 5 then
    return false
  end

  temporaryValue105 = now8

  temporaryValue175.CFrame = CFrame.lookAt(temporaryValue175.Position, Vector3.new(
    humanoidRootPart10.Position.X, temporaryValue175.Position.Y, humanoidRootPart10.Position.Z
  ))

  if p19 ~= false then
    task.defer(function(...)
      pcall(function(...) locals.combatRemote:FireServer("fistGuardBreak", {}) end)
    end)
  end

  return true
end

local function helperFunction36(map, instance23, p21, ...)
  local temporaryValue179 = {}

  if type(map) == "table" then
    for key6, value7 in pairs(map) do
      temporaryValue179[key6] = value7
    end
  end

  local magnitude7 = 0
  local humanoidRootPart11 = instance23 and instance23:FindFirstChild("HumanoidRootPart")

  if humanoidRootPart11 and p21 then
    local temporaryValue180 = (humanoidRootPart11.Position - p21.Position) * Vector3.new(1, 0, 1)
    magnitude7 = temporaryValue180.Magnitude
    local camLook = (if magnitude7 > 0.01 then temporaryValue180.Unit else p21.CFrame.LookVector)

    p21.CFrame = CFrame.lookAt(p21.Position, Vector3.new(
      humanoidRootPart11.Position.X, p21.Position.Y, humanoidRootPart11.Position.Z
    ))

    temporaryValue179.target = instance23
    temporaryValue179.camLook = camLook

    if magnitude7 > 7 then
      temporaryValue179.moveState = "running"
      temporaryValue179.keyDir = "W"
    else
      temporaryValue179.moveState = "strafing"
      temporaryValue179.keyDir = ""
    end
  end

  return temporaryValue179, magnitude7
end

list3 = {
  "BatAimStand", "BatCounterL", "BatCounterR", "BatLow", "BatGroundSpot", "BatWalkAttack",
  "BatRunAttack", "BatRunAttackLong", "BatShortM90", "BatShort180", "BatShortM180",
}

batMoveDefinitions = {
  BatAimStand = {
    id = "BatAimStand",
    label = "ท่ายืนเล็ง",
    labelEn = "Aim Stand",
    badge = "ท่ายืนถือไม้",
    badgeEn = "Aim Stance",
    critLabel = "Crit 0% · ท่ายืน",
    critLabelEn = "Crit 0% · Idle",
    cond = "พรีวิวท่ายืน คลิกตีจะฟาดปกติ",
    condEn = "Stance preview; click swings normally",
    aiming = true,
    shiftHeld = false,
    stealth = false,
    spinDir = "",
    boostSpin = false,
    moveState = "still",
  },
  BatCounterL = {
    id = "BatCounterL",
    label = "เคาน์เตอร์ซ้าย",
    labelEn = "Counter Left",
    badge = "สวนกลับซ้าย",
    badgeEn = "Left Counter",
    critLabel = "Crit 0% · สวนกลับ",
    critLabelEn = "Crit 0% · Counter",
    cond = "ออกเมื่อสวนกลับสำเร็จ",
    condEn = "Triggers on successful counter",
    aiming = false,
    shiftHeld = false,
    stealth = false,
    spinDir = "",
    boostSpin = false,
    moveState = "still",
  },
  BatCounterR = {
    id = "BatCounterR",
    label = "เคาน์เตอร์ขวา",
    labelEn = "Counter Right",
    badge = "สวนกลับขวา",
    badgeEn = "Right Counter",
    critLabel = "Crit 0% · สวนกลับ",
    critLabelEn = "Crit 0% · Counter",
    cond = "ออกเมื่อสวนกลับสำเร็จ",
    condEn = "Triggers on successful counter",
    aiming = false,
    shiftHeld = false,
    stealth = false,
    spinDir = "",
    boostSpin = false,
    moveState = "still",
  },
  BatLow = {
    id = "BatLow",
    label = "ถีบ",
    labelEn = "Low Sweep",
    badge = "กวาดล่าง",
    badgeEn = "Low Hit",
    critLabel = "Crit 0% · ไม่คริหัว",
    critLabelEn = "Crit 0% · No Head-Crit",
    aiming = false,
    shiftHeld = false,
    stealth = true,
    spinDir = "",
    boostSpin = false,
    moveState = "still",
  },
  BatGroundSpot = {
    id = "BatGroundSpot",
    label = "ปิดตัวชุบ",
    labelEn = "Ground Finish",
    badge = "ฟาดซ้ำบนพื้น",
    badgeEn = "Downed Hit",
    critLabel = "Crit 0.98 · ซ้ำคนล้ม",
    critLabelEn = "Crit 0.98 · Downed",
    cond = "ออกเมื่อตีซ้ำเป้าที่ล้ม",
    condEn = "Triggers on downed target",
    aiming = false,
    shiftHeld = false,
    stealth = true,
    spinDir = "",
    boostSpin = false,
    moveState = "still",
  },
  BatWalkAttack = {
    id = "BatWalkAttack",
    label = "เดินฟาดตรง",
    labelEn = "Walk Swing",
    badge = "ฟาดปกติ",
    badgeEn = "Standard",
    critLabel = "Crit 0.98 · ปกติ",
    critLabelEn = "Crit 0.98 · Standard",
    aiming = false,
    shiftHeld = false,
    stealth = false,
    spinDir = "",
    boostSpin = false,
    moveState = "walking",
  },
  BatRunAttack = {
    id = "BatRunAttack",
    label = "ไม้คลาสสิค",
    labelEn = "Run Swing",
    badge = "พุ่งฟาดไว",
    badgeEn = "Fast Dash",
    critLabel = "Crit 0.98 · ปกติ",
    critLabelEn = "Crit 0.98 · Standard",
    aiming = false,
    shiftHeld = true,
    stealth = false,
    spinDir = "",
    boostSpin = false,
    moveState = "running",
  },
  BatRunAttackLong = {
    id = "BatRunAttackLong",
    label = "วิ่งไม้คลาสสิค",
    labelEn = "Long Dash Swing",
    badge = "พุ่งชาร์จไกล",
    badgeEn = "Long Charge",
    critLabel = "Crit 0.98 · พุ่งไกล",
    critLabelEn = "Crit 0.98 · Long Dash",
    cond = "ออกเมื่อวิ่งชาร์จเป้าระยะไกล",
    condEn = "Triggers on sprint charge from range",
    aiming = false,
    shiftHeld = true,
    stealth = false,
    spinDir = "",
    boostSpin = false,
    moveState = "running",
  },
  BatShortM90 = {
    id = "BatShortM90",
    label = "ปิดตัวชุบ -90°",
    labelEn = "Spin Left -90°",
    badge = "ฟาดข้าง + ชิ่งดูด",
    badgeEn = "Side + Lunge",
    critLabel = "Crit 0.98 · ชิ่งดูด",
    critLabelEn = "Crit 0.98 · Lunge",
    aiming = true,
    shiftHeld = false,
    stealth = false,
    spinDir = "M90",
    boostSpin = true,
    moveState = "strafing",
  },
  BatShort180 = {
    id = "BatShort180",
    label = "หมุนขวา 180°",
    labelEn = "Spin Right 180°",
    badge = "หมุนไว + ชิ่งไกล",
    badgeEn = "Fast Spin + Lunge",
    critLabel = "Crit 1.02 · สูง",
    critLabelEn = "Crit 1.02 · High",
    aiming = true,
    shiftHeld = false,
    stealth = false,
    spinDir = "180",
    boostSpin = true,
    moveState = "strafing",
  },
  BatShortM180 = {
    id = "BatShortM180",
    label = "ไม้ยก -180°",
    labelEn = "Spin Left -180°",
    badge = "คริหัวดีสุด + ชิ่งดูด",
    badgeEn = "Best Head-Crit + Lunge",
    critLabel = "Crit 1.08 · สูงสุด",
    critLabelEn = "Crit 1.08 · Max",
    aiming = true,
    shiftHeld = false,
    stealth = false,
    spinDir = "M180",
    boostSpin = true,
    moveState = "strafing",
  },
}

temporaryValue182 = 1

local function helperFunction37(target2, ...)
  local activeActionName3 = locals.temporaryValue86.getActiveActionName(target2)

  if not activeActionName3 or activeActionName3 == "" then
    return false
  end

  return activeActionName3 == "DodgeL" or activeActionName3 == "DodgeR"
    or activeActionName3 == "DodgeC" or activeActionName3 == "BatCounterL"
    or activeActionName3 == "BatCounterR" or activeActionName3 == "KnifeCounterL"
    or activeActionName3 == "KnifeCounterR" or activeActionName3 == "FistCounterL"
    or activeActionName3 == "FistCounterR"
end

local function helperFunction38(p22, p23, ...)
  local flag4 = false

  helperFunction28(function(instance24, ...)
    if flag4 or not instance24 or instance24 == p22 or not instance24.Parent then
      return
    end

    if helperFunction11(instance24) or helperFunction12(instance24) then
      return
    end

    local humanoid6 = instance24:FindFirstChildOfClass("Humanoid")
    local humanoidRootPart12 = instance24:FindFirstChild("HumanoidRootPart")

    if not humanoid6 or humanoid6.Health <= 0 or not humanoidRootPart12 then
      return
    end

    local temporaryValue183 = p23.Position - humanoidRootPart12.Position

    if math.abs(temporaryValue183.Y) > 6 then
      return
    end

    local vector5 = Vector3.new(temporaryValue183.X, 0, temporaryValue183.Z)
    local magnitude8 = vector5.Magnitude

    if magnitude8 > 13.5 then
      return
    end

    local activeActionName4 = locals.temporaryValue86.getActiveActionName(instance24)

    if activeActionName4 and helperFunction13(activeActionName4) then
      if magnitude8 <= 8.5
        or magnitude8 > 0.01 and humanoidRootPart12.CFrame.LookVector:Dot(vector5.Unit) >= 0.15 then
        flag4 = true
      end
    end
  end)

  return flag4
end

local function helperFunction39(instance25, ...)
  if not instance25 then
    return false
  end

  if instance25:GetAttribute("SaimaiHealing") == true
    or instance25:GetAttribute("SaimaiReviving") == true then
    return true
  end

  local saimaiIdleAnim = instance25:GetAttribute("Saimai_IdleAnim")

  if saimaiIdleAnim == "HealKneel" or saimaiIdleAnim == "ReviveCPR" then
    return true
  end

  local activeActionName5 = locals.temporaryValue86.getActiveActionName(instance25)
  return activeActionName5 == "HealKneel" or activeActionName5 == "ReviveCPR"
end

local function helperFunction40(p24, ...)
  local temporaryValue184, _, temporaryValue185 = getCharacter()

  if not temporaryValue184 then
    return nil
  end

  local position5 = temporaryValue185.Position
  local temporaryValue186 = p24 or locals.temporaryValue93
  local currentCamera2 = locals.workspace.CurrentCamera
  local temporaryValue187 = (if currentCamera2 then currentCamera2.CFrame.LookVector * Vector3.new(1, 0, 1) else temporaryValue185.CFrame.LookVector)
  local temporaryValue188 = (if temporaryValue187.Magnitude > 0.01 then temporaryValue187.Unit else Vector3.new(0, 0, -1))
  local temporaryValue189, huge2 = nil, math.huge

  helperFunction28(function(instance26, ...)
    local temporaryValue190, temporaryValue191 = helperFunction27(instance26, temporaryValue184, position5, temporaryValue186)

    if not temporaryValue190 then
      return
    end

    if not helperFunction39(instance26) then
      return
    end

    local humanoidRootPart13 = instance26:FindFirstChild("HumanoidRootPart")

    if not humanoidRootPart13 then
      return
    end

    if math.abs(humanoidRootPart13.Position.Y - position5.Y) > 7 then
      return
    end

    local temporaryValue192 = (humanoidRootPart13.Position - position5) * Vector3.new(1, 0, 1)
    local temporaryValue193 = (if temporaryValue192.Magnitude > 0.01 then temporaryValue188:Dot(temporaryValue192.Unit) else 1)

    local temporaryValue194 = (if instance26:GetAttribute("SaimaiReviving") == true
      or instance26:GetAttribute("Saimai_IdleAnim") == "ReviveCPR" then 2 else 0)

    local temporaryValue195 = temporaryValue191 - temporaryValue193 * 4 - temporaryValue194

    if temporaryValue195 < huge2 then
      huge2 = temporaryValue195
      temporaryValue189 = instance26
    end
  end)

  return temporaryValue189
end

local function helperFunction41(instance27, p25, p26, ...)
  local position6 = p25.Position
  local temporaryValue196 = p26 or 19.5
  local temporaryValue197, temporaryValue198, huge3 = nil, 0, math.huge

  helperFunction28(function(instance28, ...)
    local temporaryValue199, temporaryValue200 = helperFunction27(instance28, instance27, position6, temporaryValue196)

    if not temporaryValue199 then
      return
    end

    local humanoidRootPart14 = instance28:FindFirstChild("HumanoidRootPart")
    local humanoid7 = instance28:FindFirstChildOfClass("Humanoid")

    if not humanoidRootPart14 or not humanoid7 then
      return
    end

    if math.abs(humanoidRootPart14.Position.Y - position6.Y) > 7 then
      return
    end

    if helperFunction37(instance28) then
      return
    end

    local magnitude9 = ((humanoidRootPart14.Position - position6)
      * Vector3.new(1, 0, 1)).Magnitude

    local temporaryValue201 = magnitude9

    if humanoid7.Health <= 80 then
      temporaryValue201 = temporaryValue201 - 5
    elseif humanoid7.Health <= 35 then
      temporaryValue201 = temporaryValue201 - 8
    end

    if instance28:GetAttribute("SaimaiRagdoll") == true or helperFunction39(instance28) then
      temporaryValue201 = temporaryValue201 - 6
    end

    if instance28:GetAttribute("SaimaiAiming") == true then
      temporaryValue201 = temporaryValue201 + (if instance27:GetAttribute("SaimaiWeapon") == "fist" then -3 else 2)
    end

    if temporaryValue201 < huge3 then
      huge3 = temporaryValue201
      temporaryValue197 = instance28
      temporaryValue198 = magnitude9
    end
  end)

  return temporaryValue197, temporaryValue198
end

local function helperFunction42(instance29, magnitude10, p27, ...)
  if locals.saimaiExecConfig.BatAntiHealM90 and (p27 or helperFunction39(instance29)) then
    return batMoveDefinitions.BatShortM90
  end

  if instance29:GetAttribute("SaimaiRagdoll") == true and magnitude10 <= 10 then
    return batMoveDefinitions.BatGroundSpot
  end

  if magnitude10 > 16.5 then
    return batMoveDefinitions.BatRunAttackLong
  end

  if magnitude10 > 12.5 then
    return batMoveDefinitions.BatShort180
  end

  local humanoid8 = instance29:FindFirstChildOfClass("Humanoid")

  if magnitude10 <= 6 and humanoid8 and humanoid8.Health <= 35 then
    return batMoveDefinitions.BatRunAttack
  end

  return batMoveDefinitions.BatShortM180
end

local function helperFunction43(...)
  local batMoveMode = locals.saimaiExecConfig.BatMoveMode or "Single"

  if batMoveMode == "Macro" then
    local batMacroList = locals.saimaiExecConfig.BatMacroList

    if type(batMacroList) == "table" and #batMacroList > 0 then
      if temporaryValue182 < 1 or temporaryValue182 > #batMacroList then
        temporaryValue182 = 1
      end

      local temporaryValue202 = batMacroList[temporaryValue182]
      temporaryValue182 = temporaryValue182 % #batMacroList + 1
      local temporaryValue203 = batMoveDefinitions[temporaryValue202]

      if temporaryValue203 then
        return temporaryValue203
      end
    end
  elseif batMoveMode == "Percent" then
    local batPercentWeights = locals.saimaiExecConfig.BatPercentWeights

    if type(batPercentWeights) == "table" then
      local total = 0
      local list4 = {}

      for _, value8 in ipairs(list3) do
        local temporaryValue204 = tonumber(batPercentWeights[value8]) or 0

        if temporaryValue204 > 0 and batMoveDefinitions[value8] then
          total = total + temporaryValue204
          table.insert(list4, { spec = batMoveDefinitions[value8], cum = total })
        end
      end

      if total > 0 and #list4 > 0 then
        local temporaryValue205 = math.random() * total

        for _, value9 in ipairs(list4) do
          if temporaryValue205 <= value9.cum then
            return value9.spec
          end
        end

        return list4[#list4].spec
      end
    end
  end

  return batMoveDefinitions[locals.saimaiExecConfig.BatSelectedMove] or batMoveDefinitions.BatShortM180
end

local function helperFunction44(map2, instance30, p28, ...)
  local _, _, temporaryValue206 = getCharacter()

  if not temporaryValue206 then
    return map2, nil
  end

  local temporaryValue207 = {}

  if type(map2) == "table" then
    for key7, value10 in pairs(map2) do
      temporaryValue207[key7] = value10
    end
  end

  local currentCamera3 = locals.workspace.CurrentCamera
  local temporaryValue208 = (if currentCamera3 then currentCamera3.CFrame.LookVector * Vector3.new(1, 0, 1) else temporaryValue206.CFrame.LookVector)
  local unit2 = (if temporaryValue208.Magnitude > 0.01 then temporaryValue208.Unit else Vector3.new(0, 0, -1))

  if instance30 then
    local humanoidRootPart15 = instance30:FindFirstChild("HumanoidRootPart")

    if humanoidRootPart15 then
      local temporaryValue209 = (humanoidRootPart15.Position - temporaryValue206.Position) * Vector3.new(1, 0, 1)

      if temporaryValue209.Magnitude > 0.01 then
        unit2 = temporaryValue209.Unit
      end

      temporaryValue207.target = instance30
      temporaryValue207.camLook = unit2
    end
  end

  local batShortM90 = nil

  if p28 then
    batShortM90 = batMoveDefinitions.BatShortM90
  elseif locals.saimaiExecConfig.BatSpinBoost then
    batShortM90 = helperFunction43()
  end

  if batShortM90 then
    temporaryValue207.aiming = nil
    temporaryValue207.rmbHeld = batShortM90.aiming
    temporaryValue207.shiftHeld = batShortM90.shiftHeld
    temporaryValue207.stealth = batShortM90.stealth == true
    temporaryValue207.spinDir = batShortM90.spinDir
    temporaryValue207.boostSpin = batShortM90.boostSpin
    temporaryValue207.moveState = batShortM90.moveState
    temporaryValue207.camLook = unit2
    temporaryValue207.moveDir = unit2
  end

  return temporaryValue207, batShortM90
end

local function helperFunction45(map3, instance31, ...)
  local _, _, temporaryValue210 = getCharacter()

  if not temporaryValue210 then
    return map3
  end

  local temporaryValue211 = {}

  if type(map3) == "table" then
    for key8, value11 in pairs(map3) do
      temporaryValue211[key8] = value11
    end
  end

  local currentCamera4 = locals.workspace.CurrentCamera
  local temporaryValue212 = (if currentCamera4 then currentCamera4.CFrame.LookVector * Vector3.new(1, 0, 1) else temporaryValue210.CFrame.LookVector)
  local unit3 = (if temporaryValue212.Magnitude > 0.01 then temporaryValue212.Unit else Vector3.new(0, 0, -1))
  local humanoid9 = nil

  if instance31 then
    local humanoidRootPart16 = instance31:FindFirstChild("HumanoidRootPart")
    humanoid9 = instance31:FindFirstChildOfClass("Humanoid")

    if humanoidRootPart16 then
      local temporaryValue213 = (humanoidRootPart16.Position - temporaryValue210.Position) * Vector3.new(1, 0, 1)

      if temporaryValue213.Magnitude > 0.01 then
        unit3 = temporaryValue213.Unit
      end

      temporaryValue211.target = instance31
    end
  end

  temporaryValue211.camLook = unit3

  if locals.saimaiExecConfig.ForceKnifeExec
    or locals.saimaiExecConfig.KnifeAutoExec and humanoid9 and humanoid9.Health <= 80 then
    temporaryValue211.aiming = nil
    temporaryValue211.rmbHeld = false
    temporaryValue211.shiftHeld = true
    temporaryValue211.stealth = false
    temporaryValue211.spinDir = ""
    temporaryValue211.boostSpin = false
    temporaryValue211.moveState = "running"
    temporaryValue211.moveDir = unit3
  elseif locals.saimaiExecConfig.EasyKnifeEmo then
    temporaryValue211.aiming = nil
    temporaryValue211.rmbHeld = true
    temporaryValue211.shiftHeld = false
    temporaryValue211.stealth = false
    temporaryValue211.spinDir = "M180"
    temporaryValue211.boostSpin = true
    temporaryValue211.moveState = "strafing"
    temporaryValue211.moveDir = unit3
  end

  return temporaryValue211
end

local function helperFunction46(...)
  local temporaryValue214, _, temporaryValue215 = getCharacter()

  if not temporaryValue214 then
    instance3 = nil
    return nil
  end

  if instance3 then
    if instance3.Parent and not helperFunction11(instance3) and not helperFunction12(instance3) then
      local humanoid10 = instance3:FindFirstChildOfClass("Humanoid")
      local humanoidRootPart17 = instance3:FindFirstChild("HumanoidRootPart")

      if humanoid10 and humanoid10.Health > 0 and humanoidRootPart17 then
        local magnitude11 = (humanoidRootPart17.Position - temporaryValue215.Position).Magnitude

        if magnitude11 <= temporaryValue94 then
          return instance3
        end
      end
    end

    instance3 = nil
  end

  instance3 = helperFunction29()
  return instance3
end

local function helperFunction47(map4, instance32, ...)
  local _, _, temporaryValue216 = getCharacter()

  if not temporaryValue216 then
    return map4
  end

  local humanoidRootPart18 = instance32:FindFirstChild("HumanoidRootPart")

  if not humanoidRootPart18 then
    return map4
  end

  local temporaryValue217 = (humanoidRootPart18.Position - temporaryValue216.Position) * Vector3.new(1, 0, 1)
  local temporaryValue218 = (if temporaryValue217.Magnitude > 0.01 then temporaryValue217.Unit else temporaryValue216.CFrame.LookVector)

  temporaryValue216.CFrame = CFrame.lookAt(temporaryValue216.Position, Vector3.new(
    humanoidRootPart18.Position.X, temporaryValue216.Position.Y, humanoidRootPart18.Position.Z
  ))

  local temporaryValue219 = {}

  if type(map4) == "table" then
    for key9, value12 in pairs(map4) do
      temporaryValue219[key9] = value12
    end
  end

  temporaryValue219.target = nil
  temporaryValue219.camLook = temporaryValue218
  temporaryValue219.shiftHeld = true
  temporaryValue219.aiming = nil
  temporaryValue219.rmbHeld = false
  temporaryValue219.stealth = false
  temporaryValue219.spinDir = ""
  temporaryValue219.boostSpin = false
  temporaryValue219.moveState = "running"
  temporaryValue219.moveDir = temporaryValue218

  return temporaryValue219
end

local function helperFunction48(key10, ...)
  if key10 and batMovesWithoutCrit[key10] then
    return false
  end

  local clamped2 = math.clamp(tonumber(locals.saimaiExecConfig.HeadCritChance) or 100, 0, 100)

  if clamped2 <= 0 then
    return false
  elseif clamped2 >= 100 then
    return true
  end

  return math.random() * 100 <= clamped2
end

local function helperFunction49(id2, ...)
  local temporaryValue220 = {
    startedAt = os.clock(),
    swingNonce = nil,
    clipName = id2 or "",
    critAllowed = helperFunction48(id2),
    headCritSent = false,
    sentTargets = {},
  }

  temporaryValue102 = temporaryValue220
  return temporaryValue220
end

local function helperFunction50(key11, p29, ...)
  if key11 and temporaryValue103[key11] then
    return temporaryValue103[key11]
  end

  local now9 = os.clock()

  if temporaryValue102 and now9 - temporaryValue102.startedAt <= 1.25
    and (not key11 or not temporaryValue102.swingNonce or temporaryValue102.swingNonce == key11) then
    if key11 and not temporaryValue102.swingNonce then
      temporaryValue102.swingNonce = key11
      helperFunction24(key11, temporaryValue102)
    end

    return temporaryValue102
  end

  local temporaryValue221 = {
    startedAt = now9,
    swingNonce = key11,
    clipName = p29 or "",
    critAllowed = helperFunction48(p29),
    headCritSent = false,
    sentTargets = {},
  }

  if key11 then
    helperFunction24(key11, temporaryValue221)
  end

  return temporaryValue221
end

local function helperFunction51(instance33, p30, ...)
  local saimaiBat = instance33:FindFirstChild("SaimaiBat")

  if not saimaiBat then
    return p30.Position, p30.Position
  end

  local handle = saimaiBat:FindFirstChild("Handle")
  local mid = saimaiBat:FindFirstChild("Mid") or saimaiBat:FindFirstChild("Barrel")

  local knob = saimaiBat:FindFirstChild("Knob") or saimaiBat:FindFirstChild("Butt")
    or saimaiBat:FindFirstChild("Barrel")

  local temporaryValue222 = (if handle and handle:IsA("BasePart") and mid and mid:IsA("BasePart") then handle.Position:Lerp(mid.Position, 0.5) elseif mid and mid:IsA("BasePart") then mid.Position else p30.Position)
  local temporaryValue223 = (if knob and knob:IsA("BasePart") then knob.Position else temporaryValue222)
  return temporaryValue222, temporaryValue223
end

local function getLowest(p31, p32, target3, p33, ...)
  if not target3 or not target3.Parent then
    return nil
  end

  local humanoidRootPart19 = target3:FindFirstChild("HumanoidRootPart")
  local humanoid11 = target3:FindFirstChildOfClass("Humanoid")

  if not humanoidRootPart19 or not humanoid11 or humanoid11.Health <= 0 then
    return nil
  end

  local head = target3:FindFirstChild("Head")
  local temporaryValue224 = (if head and head:IsA("BasePart") then head else humanoidRootPart19)
  local clamped3 = math.clamp(p33 or 0.04, 0, 0.12)
  local assemblyLinearVelocity = temporaryValue224.AssemblyLinearVelocity

  local temporaryValue225 = Vector3.new(
    assemblyLinearVelocity.X, assemblyLinearVelocity.Y * 0.4, assemblyLinearVelocity.Z
  ) * clamped3

  if temporaryValue225.Magnitude > 1.4 then
    temporaryValue225 = temporaryValue225.Unit * 1.4
  end

  local temporaryValue226 = temporaryValue224.Position + Vector3.new(0, 0.02, 0)
  local temporaryValue227 = temporaryValue226 + temporaryValue225
  local temporaryValue228, temporaryValue229 = helperFunction51(p31, p32)
  local temporaryValue230 = temporaryValue228 - p32.Position

  if temporaryValue230.Magnitude > 5.8 then
    temporaryValue228 = p32.Position + temporaryValue230.Unit * 5.8
  end

  local temporaryValue231 = temporaryValue229 - p32.Position

  if temporaryValue231.Magnitude > 5.8 then
    temporaryValue229 = p32.Position + temporaryValue231.Unit * 5.8
  end

  local temporaryValue232 = temporaryValue229 - temporaryValue228
  local dot = temporaryValue232:Dot(temporaryValue232)
  local temporaryValue233 = (if dot > 0.000001 then math.clamp((temporaryValue227 - temporaryValue228):Dot(temporaryValue232) / dot, 0, 1) else 0)
  local temporaryValue234 = temporaryValue228 + temporaryValue232 * temporaryValue233

  local lowest = math.min(
    (temporaryValue227 - temporaryValue234).Magnitude, (temporaryValue226 - temporaryValue234).Magnitude, (temporaryValue226 - p32.Position).Magnitude
  )

  local temporaryValue235 = temporaryValue234 - temporaryValue226
  local temporaryValue236 = (if temporaryValue235.Magnitude > 0.01 then temporaryValue235.Unit * math.min(temporaryValue235.Magnitude, 0.34) else Vector3.new(0, 0, 0))
  local vector6 = Vector3.new(temporaryValue236.X, 0, temporaryValue236.Z)

  if vector6.Magnitude > 0.34 then
    vector6 = vector6.Unit * 0.34
  end

  local clamped4 = math.clamp(temporaryValue226.Y + temporaryValue236.Y, temporaryValue226.Y - 0.4, temporaryValue226.Y + 0.78)
  local vector7 = Vector3.new(temporaryValue226.X + vector6.X, clamped4, temporaryValue226.Z + vector6.Z)
  local distance = math.abs(temporaryValue226.Y - p32.Position.Y)

  local magnitude12 = ((humanoidRootPart19.Position - p32.Position)
    * Vector3.new(1, 0, 1)).Magnitude

  local temporaryValue237 = humanoidRootPart19.Position.Y - p32.Position.Y
  local vector8 = Vector3.new(temporaryValue224.CFrame.LookVector.X, 0, temporaryValue224.CFrame.LookVector.Z)

  if vector8.Magnitude <= 0.001 then
    vector8 = Vector3.new(
      humanoidRootPart19.CFrame.LookVector.X, 0, humanoidRootPart19.CFrame.LookVector.Z
    )
  end

  local vector9 = Vector3.new(
    p32.Position.X - humanoidRootPart19.Position.X, 0,
    p32.Position.Z - humanoidRootPart19.Position.Z
  )

  local temporaryValue238 = (if vector8.Magnitude > 0.001 and vector9.Magnitude > 0.1 then vector8.Unit:Dot(vector9.Unit) else 1)
  return lowest, distance, vector7, temporaryValue224, magnitude12, temporaryValue237, temporaryValue238
end

local function helperFunction52(p34, p35, p36, headCritRange, clipName, ...)
  local temporaryValue239 = (if clipName == "BatShortM180" then 5.8 else 5.5)
  local clamped5 = math.clamp(tonumber(headCritRange) or temporaryValue239, 1, temporaryValue239)
  local temporaryValue240 = (if clipName == "BatShort180" or clipName == "BatShortM180" then 4 else 2.05)
  local temporaryValue241, huge4, temporaryValue242, temporaryValue243, temporaryValue244, temporaryValue245, temporaryValue246 = nil, math.huge, nil, nil, nil, nil, nil

  local function helperFunction53(retargetedTo, p37, ...)
    if not retargetedTo or not retargetedTo.Parent or retargetedTo == p35 then
      return
    end

    if helperFunction11(retargetedTo) or helperFunction12(retargetedTo) or helperFunction37(retargetedTo) then
      return
    end

    if retargetedTo:GetAttribute("SaimaiHealing") == true
      and retargetedTo:GetAttribute("SaimaiHealFreeMove") ~= true
      and retargetedTo:GetAttribute("SaimaiHealInCombat") ~= true
      and not locals.saimaiExecConfig.BatAntiHealM90 then
      return
    end

    local temporaryValue247, temporaryValue248, temporaryValue249, _, temporaryValue250, temporaryValue251, temporaryValue252 = getLowest(p35, p36, retargetedTo, 0.045)

    if not temporaryValue247 or temporaryValue248 > 4.6 or temporaryValue251 < -2.6 or temporaryValue251 > temporaryValue240 or temporaryValue250 > clamped5
      or temporaryValue252 < 0.173648 then
      return
    end

    local temporaryValue253 = temporaryValue247 + p37 - 3

    if retargetedTo:GetAttribute("SaimaiAiming") == true then
      temporaryValue253 = temporaryValue253 + 3.5
    end

    if locals.saimaiExecConfig.BatAntiHealM90 and helperFunction39(retargetedTo) then
      temporaryValue253 = temporaryValue253 - 4
    end

    if temporaryValue253 < huge4 then
      huge4 = temporaryValue253
      temporaryValue241 = retargetedTo
      temporaryValue242 = temporaryValue247
      temporaryValue243 = temporaryValue248
      temporaryValue244 = temporaryValue249
      temporaryValue245 = temporaryValue250
      temporaryValue246 = temporaryValue252
    end
  end

  if locals.saimaiExecConfig.MultiTargetRetarget and temporaryValue101 and temporaryValue101.retargetedTo then
    helperFunction53(temporaryValue101.retargetedTo, -2)
  end

  helperFunction53(p34, -0.75)

  helperFunction28(function(p38, ...)
    if p38 ~= p34 then
      helperFunction53(p38, 0)
    end
  end)

  return temporaryValue241, temporaryValue242, temporaryValue243, temporaryValue244, temporaryValue245, temporaryValue246
end

local function helperFunction54(p39, p40, p41, ...)
  local temporaryValue254 = p41 or temporaryValue102

  if temporaryValue254 and (not temporaryValue254.critAllowed or temporaryValue254.headCritSent) then
    return
  end

  local temporaryValue255 = count

  task.spawn(function(...)
    local now10 = os.clock()
    local swingNonce = temporaryValue254 and temporaryValue254.swingNonce or nil
    local now11 = (if swingNonce then now10 else nil)
    local lowest2 = 1.15

    while os.clock() - now10 < 1.65 do
      if not (locals.saimaiExecConfig.BatHeadLock or locals.saimaiExecConfig.SmartCombat) then
        return
      end

      local instance34, _, temporaryValue256 = getCharacter()

      if not instance34 or instance34:GetAttribute("SaimaiWeapon") ~= "bat" then
        return
      end

      if not swingNonce and count > temporaryValue255 and temporaryValue96 then
        swingNonce = temporaryValue96
        now11 = os.clock()
        temporaryValue254 = temporaryValue103[swingNonce] or temporaryValue254

        if temporaryValue254 and (not temporaryValue254.critAllowed or temporaryValue254.headCritSent) then
          return
        end
      end

      local temporaryValue257 = swingNonce and temporaryValue103[swingNonce] or temporaryValue254

      if temporaryValue257 and (not temporaryValue257.critAllowed or temporaryValue257.headCritSent) then
        return
      end

      if swingNonce and now11 then
        local clipName2 = temporaryValue257 and temporaryValue257.clipName ~= "" and temporaryValue257.clipName or p40
          or locals.temporaryValue86.getActiveActionName(instance34) or ""

        if batMovesWithoutCrit[clipName2] then
          return
        end

        local temporaryValue258 = (if clipName2 ~= "" then locals.temporaryValue86.getClip(clipName2) else nil)
        local temporaryValue259 = tonumber(temporaryValue258 and temporaryValue258.hit) or 0.5
        local temporaryValue260 = tonumber(temporaryValue258 and temporaryValue258.dur) or 1.45
        local highest = math.max(0.1, temporaryValue259 - 0.18)
        lowest2 = math.min(temporaryValue260 * 0.92, temporaryValue259 + 0.2)
        local now12 = os.clock()
        local temporaryValue261 = now12 - now11

        if temporaryValue261 > lowest2 then
          return
        end

        if temporaryValue261 >= highest then
          local temporaryValue262, _, _, hitPt, temporaryValue263, temporaryValue264 = helperFunction52(
            p39, instance34, temporaryValue256, locals.saimaiExecConfig.HeadCritRange, clipName2
          )

          local temporaryValue265 = (if clipName2 == "BatShortM180" then 5.8 else 5.5)

          local clamped6 = math.clamp(
            tonumber(locals.saimaiExecConfig.HeadCritRange) or temporaryValue265, 1, temporaryValue265
          )

          if temporaryValue262 and hitPt and (temporaryValue263 or 99) <= clamped6 and (temporaryValue264 or 0) >= 0.173648 then
            locals.combatRemote:FireServer("batHeadCrit", {
              target = temporaryValue262,
              swingNonce = swingNonce,
              hitPt = hitPt,
            })

            if temporaryValue257 then
              temporaryValue257.headCritSent = true
            end

            if locals.saimaiExecConfig.MultiTargetRetarget then
              helperFunction34(temporaryValue262, "batHeadCrit")
            end

            return
          end
        end
      end

      task.wait(0.02)
    end
  end)
end

saimaiTownWindow = locals.temporaryValue92:CreateWindow({
  Title = "Saimai Town",
  Subtitle = "SIXBABYBOYHUB",
  Theme = "Crimson",
  Language = "English",
  ConfigFolder = "SBB_SaimaiTown",
  ToggleKey = Enum.KeyCode.RightControl,
  MobileToggle = true,
  LockMouseOnClose = not locals.userInputService.TouchEnabled,
  OnlineCountUrl = "https://sbb-counter.sixbabyboyxz.workers.dev/",
})

local function getGetLanguage(...)
  return locals.temporaryValue92 and locals.temporaryValue92.GetLanguage and locals.temporaryValue92:GetLanguage() == "ไทย"
end

do
  locals.temporaryValue92:RegisterTranslations("English", {
    Bat = "Bat",
    Knife = "Knife",
    ["Fist & Kick"] = "Fist & Kick",
    ["Defense & Utility"] = "Defense & Utility",
    ["Enhance bat targeting, spin-boost moves and skins."] = "Enhance bat targeting, spin-boost moves and skins.",
    ["Enhance knife targeting, animations and skins."] = "Enhance knife targeting, animations and skins.",
    ["Enhance fast punch and heavy kick combat."] = "Enhance fast punch and heavy kick combat.",
    ["Automated defense, stamina, dodge and client visuals."] = "Automated defense, stamina, dodge and client visuals.",
    ["Auto Save Settings"] = "Auto Save Settings",
    ["Reset to Default"] = "Reset to Default",
    ["Reset Window Size"] = "Reset Window Size",
    ["Auto Save Manager"] = "Auto Save Manager",
    ["Interface & Display Scale"] = "Interface & Display Scale",
    ["UI Scale"] = "UI Scale",
  })

  local function helperFunction55(...)
    local temporaryValue266 = {
      ")", ').SLnju]MT.05TK:jOf"', ")k9k(!9FLu", ")Y0Zr\\]7S6&.MuGo8d",
      ")&LIT8,E0t22b7+gtLhI!hC", ")$X+7b1,",
      ')<7dWD/CE%B$M4jt\'"?1VRF1%]S7\'"@LJ"ru_5o)Y$PWmqlj)LaEq',
      ")o>L9JPM&W-&#)a8Wsb)N)UQ\\-n&.=Ub&", ")G)5Yde?/K(^kX=",
      ")iuS3Js%<chgTR(Z)%/$\\-qJR,fC_d\"FO!]&2Nd:s(Bh+Hk!QZXLSO5Si/aSV\\Tcpc15H6nu@lGN'_j&/\\P#N##B<o(0L@$1bjaj.gZ'E]GHHp*CE)%,Sb9H3@-QQ]?T)PBdnlD0VEo(Q>:\"uCm`+O>2;k5",
      ")#Y]OS:Iq+S4i!b)rZ5c$FLc",
      ')m[-rb@Vi^Z^Q"qb9RJ6FF[6[F!7.8&kMVP*^UD?h/nC`>a>To>dAU9Eli(boLVu8kZsn].N"^AQdE[#9(W42,)O?JL2R31hk\'QDBDjH")ju?/p)D1b>BYL]:3*4CcFN46qd>V5Wd7+u9?Ro',
      ")LaSJSEtosVqqJG-2a(TDWW9d0!]IhacakWhL`e0-\",'KODo=ku[Y/[)Sb",
      ")aNd\\YglF:DBpF47c21YRSe=3D'@)k*X0p[/`XDu3a!&NBJ$cTK+eBtGJQ7]!m<5",
      ")UUFY4EYQI&n?A,V^DfTYVJjT2dl\\,mB]]:k-Z8/G.NQT_J-kMu*[@n/u9?GV85Zj$>d0ML\\%R^GmZij*7#8;1u`J54:*Il_I#:q>52hcejX['Y5s.^>%M_YXIIZdE0FuileW/f%hY<`!TGs9jSKBGuKB400YUQ13N4GsP+TU;8jL[",
      ")eM7NoXo7e*%G?Y(4supnn$oZ@u1jT=", ")'qX8c%i", ")G)5D2EVdp",
      ')X6U\'"9RH03.;g"&sBaPWG`_"PqcB]G`TQcgKYe_#e74"]"@!5C\'2LB?s4]i#"aLqF>s_M_9lU0pAFrD`U//lJ:/O\\6,TY\\',
      ")N:F$*S>#E`T$Q[k59/=/@Z\"6lf?n1'b'k\"6XDX$]5LR\\eX\\^H^5i3ru1(jkaqaD", ")'-m1%Pj8o#",
      ")uoP&>@X+", ")DmJh", ")>NXIPa`0eMHF>B[*N?jT>f`$*", ")YL4_[G&", ")/1*\\!=E$OZcIfr",
      ')k?s-5L?Wte6D0:$NcQFk.@R5JRae2A;R6UU>qEFeRZ@uAcF7+6!g*J\\A-p)"fJ?iMV^U',
      ')7XbG/<kmSh,U*s%J1@q[;P"<Pd/LQrU86@IZBZd!qA!AJ.DpMMc7BE?d0]\\AloD0cqrb2$.f;:bq-eU`;&-r_`)-25"h&NDkqT.l0YND\'B`.ma2jFf',
      ')BijJLHQ`@UQ";)RFa!nc3Q)9suI$pIdS\'bBDi1srDcCqN)ltt>HS,GBGM/\\<&uXni[uN"7JjdLpghW,!4LZEeUCfMZ',
      ")Xf=,#IAo+gt-", ")t$Vd'", ")E$bqgEr:[N?M:-cF[X:j",
      ')7ic(Fdd%2V6=uSt?*Yl9BsK/2O")A0NG>*Hf(8]C^-Ap03uiRXFe!MRG6^OR-%/.',
      ")jX1=A.E,F@DCsW89VEMobrLpr2Wdp:?\\(tD0)Yi=2(STI!CJUu]hO`JCjgDc#3]J3='F,BTCCAK!ID7+g;&HcE'MPg51^2S&A4/_b^FlGFIK[&:WEsR/(c-9E@sT7C_P'ZgQs6qXhjLLNSP?8L_dl:[s9]$CP^euZ0V4",
      ")c:@#NgMbU1k_1Ai_Z@G##DN[Sei-?J&WsYPGkEqqg!B\\^aR!u7TDGN5h:2>%YQ\\lpB+", ")RgJGg2c@4giB",
      ")spCi?(`U+>9JRW(eKGjg:U`u7.U^co2UF)aj(p6.g\\<6e\\X^^<TWnl\\t6C3Otbrm)RGub",
      ")ojQI/B:]?En?LD:Z_f#ToS!IMN)PbN,u'l?:!dN\"I)-=[:N:=njkrk)2WSds'P[-3!\\UUV=,",
      "):6pP3JKZ9T\\R0<=DDg[*/Z(72.\"8AF9=U3?rcM,#)F10r^'o4M8.C[", ")^)0F-",
      ")ql!(\\l&hqA4\\RD:Z\\OA)J8VfG'mgErG8CR5Ia+U\\D1C1$[i1FbcI5qo)dH-$`>,&FRfLnnAUC,rC;6cP<f]Q)35q[&TN[?DZ`Y6ZIdeZk65K`u35,pY&C2<YX7#B;,^P=V'E>IJ^kOaN;Y`r>k3a)'=ZRmL?oj)*.=93U^@\"o`E-",
      ")670o_KMXT#:g1a('_WB7+i", ")Gm&<b", ")!%[p$s[X",
      ")#7_79R6T,lRIlVNX:f'l1QZrPZo@(kS?'*ml1%j/&u<2k`qk'GS2RsXXNmM[DP&$kU@:",
      ")B`Bc6b(`C8?j!0i,PG4g%dT(3A:ScjK/R-^$g&3j`Vl#?A:#g>,Y/t,6nXf%VBc3d@9\\NSLes-C6\\uI2WFHX-(]KD'*+ei5F?BAHlJG4P2f1.na,-@0qSgM>DN3\\R/jY[8d_\\_ea,Me,!X[M'<(ptV#MY>m?2'",
      ")*A'6QD?EG:6qR3KU;#^?;3GHMA3l:0OS+U1C./cSW&<^aN9a<,j!0r*i\\o", ")u2`ATC.?", ")^]dRs",
      ")abE;)]Vo5hUK", ")GpgjO:+CD", ")Ej,?ruJ", ")<15oS*Bh-ej'14YT`NSg5X",
      ")[:'5O?L)h-id$$+[,bX.\\FYVEKPp`B['3fQQ\\#XQ$X'p^3#3J,&UZmG8BMa`&apN[1.LN+U%RODVuY^p$$j8_Zs@fbmG#PnS-`39=2g,%+n/*^-<?ud0(D%e0Cb-<DU'6pH/8pY1KWbiJf^70P7#GBT7$JB7<a@s7E",
    }

    for _, value13 in ipairs({ { 1, 54 }, { 1, 11 }, { 12, 54 } }) do
      while value13[1] < value13[2] do
        temporaryValue266[value13[1]], temporaryValue266[value13[2]], value13[1], value13[2] = temporaryValue266[value13[2]], temporaryValue266[value13[1]], value13[1] + 1, value13[2] - 1
      end
    end

    local function helperFunction56(index2, ...)
      return temporaryValue266[index2 + 13382]
    end

    do
      local concat2 = table.concat
      local char2 = string.char
      local temporaryValue267 = type

      local temporaryValue268 = {
        ["4"] = 46,
        ["<"] = 41,
        D = 44,
        ["'"] = 75,
        F = 6,
        ["/"] = 33,
        ["8"] = 43,
        ["+"] = 2,
        u = 36,
        ["%"] = 47,
        N = 20,
        S = 14,
        P = 63,
        C = 38,
        h = 68,
        ["`"] = 15,
        d = 60,
        M = 83,
        _ = 5,
        b = 66,
        ["["] = 27,
        q = 39,
        p = 84,
        [";"] = 71,
        X = 69,
        [">"] = 81,
        ["?"] = 34,
        U = 28,
        j = 78,
        [":"] = 49,
        ["*"] = 12,
        Z = 58,
        ["2"] = 65,
        ["="] = 51,
        ["9"] = 19,
        s = 74,
        ["7"] = 79,
        O = 82,
        ["$"] = 73,
        ["-"] = 11,
        e = 37,
        ["1"] = 42,
        ["#"] = 70,
        l = 29,
        c = 57,
        B = 17,
        V = 22,
        t = 59,
        f = 13,
        ["\\"] = 62,
        E = 32,
        [")"] = 55,
        ["5"] = 40,
        ["@"] = 35,
        A = 9,
        i = 48,
        ["]"] = 80,
        a = 67,
        ["!"] = 23,
        K = 24,
        H = 61,
        G = 30,
        L = 77,
        m = 16,
        Q = 21,
        ["6"] = 26,
        ["^"] = 31,
        o = 64,
        ["("] = 1,
        I = 76,
        r = 7,
        ["0"] = 18,
        J = 54,
        [","] = 8,
        T = 10,
        n = 52,
        ["."] = 4,
        ['"'] = 3,
        k = 53,
        R = 25,
        g = 0,
        Y = 56,
        ["3"] = 45,
        ["&"] = 72,
        W = 50,
      }

      local sub2 = string.sub
      local len2 = string.len
      local insert2 = table.insert

      local temporaryValue269 = {
        a = 43,
        R = 5,
        A = 6,
        T = 0,
        j = 39,
        t = 60,
        U = 16,
        X = 40,
        k = 29,
        ["1"] = 42,
        p = 50,
        O = 19,
        D = 54,
        Z = 52,
        n = 33,
        ["2"] = 9,
        Q = 59,
        K = 37,
        s = 47,
        v = 10,
        z = 17,
        g = 41,
        M = 18,
        b = 25,
        J = 32,
        S = 22,
        m = 26,
        ["9"] = 53,
        ["4"] = 57,
        C = 44,
        N = 2,
        q = 38,
        I = 46,
        y = 36,
        W = 24,
        Y = 49,
        H = 27,
        d = 55,
        ["/"] = 31,
        f = 3,
        l = 34,
        u = 23,
        E = 51,
        V = 1,
        ["6"] = 15,
        G = 35,
        F = 13,
        ["3"] = 12,
        r = 56,
        ["5"] = 61,
        ["+"] = 63,
        P = 20,
        ["7"] = 28,
        c = 45,
        L = 62,
        B = 11,
        ["8"] = 7,
        ["0"] = 21,
        x = 8,
        w = 30,
        i = 4,
        e = 48,
        h = 14,
        o = 58,
      }

      local floor2 = math.floor

      for n = 1, #temporaryValue266 do
        local temporaryValue270 = temporaryValue266[n]

        if temporaryValue267(temporaryValue270) == "string" then
          local temporaryValue271 = sub2(temporaryValue270, 1, 1)

          if temporaryValue271 == "^" then
            temporaryValue270 = sub2(temporaryValue270, 2)
            local temporaryValue272 = len2(temporaryValue270)
            local temporaryValue273 = {}
            local temporaryValue274 = 1
            local temporaryValue275 = 0
            local temporaryValue276 = 0

            while temporaryValue274 <= temporaryValue272 do
              local temporaryValue277 = sub2(temporaryValue270, temporaryValue274, temporaryValue274)
              local temporaryValue278 = temporaryValue269[temporaryValue277]

              if temporaryValue278 then
                temporaryValue275 = temporaryValue275 + temporaryValue278 * 64 ^ (3 - temporaryValue276)
                temporaryValue276 = temporaryValue276 + 1

                if temporaryValue276 == 4 then
                  temporaryValue276 = 0
                  local temporaryValue279 = floor2(temporaryValue275 / 65536)
                  local temporaryValue280 = floor2(temporaryValue275 % 65536 / 256)
                  local temporaryValue281 = temporaryValue275 % 256
                  insert2(temporaryValue273, char2(temporaryValue279, temporaryValue280, temporaryValue281))
                  temporaryValue275 = 0
                end
              elseif temporaryValue277 == "=" then
                insert2(temporaryValue273, char2(floor2(temporaryValue275 / 65536)))

                if temporaryValue274 >= temporaryValue272 or sub2(temporaryValue270, temporaryValue274 + 1, temporaryValue274 + 1) ~= "=" then
                  insert2(temporaryValue273, char2(floor2(temporaryValue275 % 65536 / 256)))
                end

                break
              end

              temporaryValue274 = temporaryValue274 + 1
            end

            temporaryValue266[n] = concat2(temporaryValue273)
          elseif temporaryValue271 == ")" then
            temporaryValue270 = sub2(temporaryValue270, 2)
            local temporaryValue282 = len2(temporaryValue270)
            local temporaryValue283 = {}
            local temporaryValue284 = 1

            while temporaryValue284 <= temporaryValue282 do
              local temporaryValue285 = temporaryValue282 - temporaryValue284 + 1
              local temporaryValue286 = temporaryValue285 >= 5 and 5 or temporaryValue285
              local temporaryValue287 = 0
              local temporaryValue288 = temporaryValue286 > 1

              for i6 = 0, 4 do
                local temporaryValue289

                if i6 < temporaryValue286 then
                  local temporaryValue290 = sub2(temporaryValue270, temporaryValue284 + i6, temporaryValue284 + i6)
                  temporaryValue289 = temporaryValue268[temporaryValue290]

                  if not temporaryValue289 then
                    temporaryValue288 = false
                    break
                  end
                else
                  temporaryValue289 = 84
                end

                temporaryValue287 = temporaryValue287 * 85 + temporaryValue289
              end

              if temporaryValue288 then
                local temporaryValue291 = floor2(temporaryValue287 / 16777216) % 256
                local temporaryValue292 = floor2(temporaryValue287 / 65536) % 256
                local temporaryValue293 = floor2(temporaryValue287 / 256) % 256
                local temporaryValue294 = temporaryValue287 % 256

                if temporaryValue286 == 5 then
                  insert2(temporaryValue283, char2(temporaryValue291, temporaryValue292, temporaryValue293, temporaryValue294))
                elseif temporaryValue286 == 4 then
                  insert2(temporaryValue283, char2(temporaryValue291, temporaryValue292, temporaryValue293))
                elseif temporaryValue286 == 3 then
                  insert2(temporaryValue283, char2(temporaryValue291, temporaryValue292))
                elseif temporaryValue286 == 2 then
                  insert2(temporaryValue283, char2(temporaryValue291))
                end
              end

              temporaryValue284 = temporaryValue284 + temporaryValue286
            end

            temporaryValue266[n] = concat2(temporaryValue283)
          end
        end
      end
    end

    local temporaryValue295, helperFunction57

    do
      local temporaryValue296 = {}
      local temporaryValue297 = string[helperFunction56(-13376)]
      local temporaryValue298 = math[helperFunction56(-13349)]
      local temporaryValue299 = 2
      local temporaryValue300 = 0
      local temporaryValue301 = math[helperFunction56(-13373)]
      local temporaryValue302 = table[helperFunction56(-13377)]
      local temporaryValue303 = {}

      for i7 = 1, 256 do
        temporaryValue296[i7] = i7
      end

      repeat
        local temporaryValue304 = temporaryValue298(1, #temporaryValue296)
        local temporaryValue305 = temporaryValue302(temporaryValue296, temporaryValue304)
        temporaryValue303[temporaryValue305] = temporaryValue297(temporaryValue305 - 1)
      until #temporaryValue296 == 0

      local temporaryValue306 = {}

      local function helperFunction58(...)
        if #temporaryValue306 == 0 then
          temporaryValue300 = (temporaryValue300 * 253 + 12527728176531) % 35184372088832

          repeat
            temporaryValue299 = temporaryValue299 * 27 % 257
          until temporaryValue299 ~= 1

          local temporaryValue307 = temporaryValue299 % 32
          local temporaryValue308 = 13 - (temporaryValue299 - temporaryValue307) / 32
          local temporaryValue309 = temporaryValue301(temporaryValue300 / 2 ^ temporaryValue308) % 4294967296 / 2 ^ temporaryValue307
          local temporaryValue310 = temporaryValue301(temporaryValue309 % 1 * 4294967296) + temporaryValue301(temporaryValue309)
          local temporaryValue311 = temporaryValue310 % 65536
          local temporaryValue312 = (temporaryValue310 - temporaryValue311) / 65536

          temporaryValue306 = {
            temporaryValue311 % 256, (temporaryValue311 - temporaryValue311 % 256) / 256, temporaryValue312 % 256, (temporaryValue312 - temporaryValue312 % 256) / 256,
          }
        end

        local temporaryValue313 = #temporaryValue306
        local temporaryValue314 = temporaryValue306[temporaryValue313]
        temporaryValue306[temporaryValue313] = nil
        return temporaryValue314
      end

      local temporaryValue315 = {}
      temporaryValue295 = setmetatable({}, { [helperFunction56(-13353)] = temporaryValue315, [helperFunction56(-13362)] = nil })

      function helperFunction57(p42, key12, ...)
        if temporaryValue315[key12] then
          return key12
        end

        temporaryValue306 = {}
        temporaryValue300 = key12 % 35184372088832
        temporaryValue299 = key12 % 255 + 2
        local temporaryValue316 = #p42
        temporaryValue315[key12] = helperFunction56(-13370)
        local temporaryValue317 = 227
        local temporaryValue318 = helperFunction56(-13370)

        for i8 = 1, temporaryValue316 do
          temporaryValue317 = (string[helperFunction56(-13331)](p42, i8) + helperFunction58() + temporaryValue317) % 256
          temporaryValue318 = temporaryValue318 .. temporaryValue303[temporaryValue317 + 1]
        end

        temporaryValue315[key12] = temporaryValue318
        return key12
      end
    end

    local temporaryValue319 = temporaryValue295[helperFunction57(helperFunction56(-13378), 15315247019959)]
    local temporaryValue320 = temporaryValue295[helperFunction57(helperFunction56(-13380), 25384031378520)]
    local temporaryValue321 = temporaryValue295[helperFunction57(helperFunction56(-13342), 1140348617766)]
    local temporaryValue322 = temporaryValue295[helperFunction57(helperFunction56(-13332), 9714438742871)]
    local temporaryValue323 = temporaryValue295[helperFunction57(helperFunction56(-13354), 16192520862440)]
    local temporaryValue324 = temporaryValue295[helperFunction57(helperFunction56(-13344), 11539855550971)]
    local temporaryValue325 = temporaryValue295[helperFunction57(helperFunction56(-13333), 16458816961504)]
    local temporaryValue326 = temporaryValue295[helperFunction57(helperFunction56(-13358), 10859082459009)]
    local temporaryValue327 = temporaryValue295[helperFunction57(helperFunction56(-13345), 1270275343519)]
    local temporaryValue328 = temporaryValue295[helperFunction57(helperFunction56(-13343), 17995388404087)]
    local temporaryValue329 = temporaryValue295[helperFunction57(helperFunction56(-13375), 13683109638599)]
    local temporaryValue330 = temporaryValue295[helperFunction57(helperFunction56(-13352), 18137126650363)]
    local temporaryValue331 = temporaryValue295[helperFunction57(helperFunction56(-13355), 12341965171942)]
    local temporaryValue332 = temporaryValue295[helperFunction57(helperFunction56(-13350), 7904054779073)]
    local temporaryValue333 = temporaryValue295[helperFunction57(helperFunction56(-13360), 31282275217869)]
    local temporaryValue334 = temporaryValue295[helperFunction57(helperFunction56(-13336), 9204395811196)]
    local temporaryValue335 = temporaryValue295[helperFunction57(helperFunction56(-13334), 30764715864043)]
    local temporaryValue336 = temporaryValue295[helperFunction57(helperFunction56(-13363), 30338427350622)]
    local temporaryValue337 = temporaryValue295[helperFunction57(helperFunction56(-13356), 30570362662710)]
    local temporaryValue338 = temporaryValue295[helperFunction57(helperFunction56(-13341), 3241725496267)]
    local temporaryValue339 = temporaryValue295[helperFunction57(helperFunction56(-13348), 25742672092582)]
    local temporaryValue340 = temporaryValue295[helperFunction57(helperFunction56(-13351), 9471765684853)]
    local temporaryValue341 = temporaryValue295[helperFunction57(helperFunction56(-13338), 22358134575446)]
    local temporaryValue342 = temporaryValue295[helperFunction57(helperFunction56(-13371), 2050909472630)]
    local temporaryValue343 = temporaryValue295[helperFunction57(helperFunction56(-13369), 12296866639036)]
    local temporaryValue344 = temporaryValue295[helperFunction57(helperFunction56(-13339), 32479533889064)]
    local temporaryValue345 = temporaryValue295[helperFunction57(helperFunction56(-13330), 34528295812508)]
    local temporaryValue346 = a41
    local temporaryValue347 = temporaryValue295[helperFunction57(helperFunction56(-13335), 21379925921223)]
    local temporaryValue348 = temporaryValue295[helperFunction57(helperFunction56(-13359), 14469112640675)]
    local temporaryValue349 = temporaryValue295[helperFunction57(helperFunction56(-13379), 6910813280548)]
    local temporaryValue350 = temporaryValue295[helperFunction57(helperFunction56(-13366), 772043932367)]
    local temporaryValue351 = temporaryValue295[helperFunction57(helperFunction56(-13372), 6859272100084)]
    local temporaryValue352 = temporaryValue295[helperFunction57(helperFunction56(-13337), 22823078974215)]
    local temporaryValue353 = temporaryValue295[helperFunction57(helperFunction56(-13357), 3701301022071)]
    local temporaryValue354 = temporaryValue295[helperFunction57(helperFunction56(-13347), 20229913332120)]
    local temporaryValue355 = temporaryValue295[helperFunction57(helperFunction56(-13364), 9507200246422)]
    local temporaryValue356 = temporaryValue295[helperFunction57(helperFunction56(-13361), 17709764362349)]
    local temporaryValue357 = temporaryValue295[helperFunction57(helperFunction56(-13329), 15843544119715)]

    temporaryValue346[temporaryValue354](temporaryValue346, temporaryValue347, {
      [temporaryValue339] = temporaryValue338,
      [temporaryValue323] = temporaryValue329,
      [temporaryValue327] = temporaryValue331,
      [temporaryValue350] = temporaryValue326,
      [temporaryValue353] = temporaryValue345,
      [temporaryValue319] = temporaryValue352,
      [temporaryValue355] = temporaryValue356,
      [temporaryValue334] = temporaryValue337,
      [temporaryValue333] = temporaryValue330,
      [temporaryValue344] = temporaryValue341,
      [temporaryValue357] = temporaryValue324,
      [temporaryValue351] = temporaryValue325,
      [temporaryValue336] = temporaryValue321,
      [temporaryValue332] = temporaryValue343,
      [temporaryValue320] = temporaryValue349,
      [temporaryValue335] = temporaryValue348,
      [temporaryValue322] = temporaryValue342,
      [temporaryValue340] = temporaryValue328,
    })
  end

  helperFunction55(locals.temporaryValue92)

  local batTab = saimaiTownWindow:CreateTab({
    Name = "Bat",
    Icon = "Sword",
    Subtitle = "Enhance bat targeting, spin-boost moves and skins.",
    Locales = { EN = "Bat", TH = "ไม้" },
  })

  knifeTab = saimaiTownWindow:CreateTab({
    Name = "Knife",
    Icon = "Zap",
    Subtitle = "Enhance knife targeting, animations and skins.",
    Locales = { EN = "Knife", TH = "มีด" },
  })

  fistKickTab = saimaiTownWindow:CreateTab({
    Name = "Fist & Kick",
    Icon = "Shield",
    Subtitle = "Enhance fast punch and heavy kick combat.",
    Locales = { EN = "Fist & Kick", TH = "หมัด & เตะ" },
  })

  defenseUtilityTab = saimaiTownWindow:CreateTab({
    Name = "Defense & Utility",
    Icon = "Wrench",
    Subtitle = "Automated defense, stamina, dodge and client visuals.",
    Locales = { EN = "Defense & Utility", TH = "ป้องกัน & ตัวช่วย" },
  })

  batSection = batTab:CreateSection({ Name = "Bat", Locales = { EN = "Bat", TH = "ไม้" } })

  batSection:CreateToggle({
    Name = "New Critical",
    Locales = { EN = "New Critical", TH = "เพิ่มอัตราการคริ" },
    Description = "Increase critical hit chance when swinging bat",
    DescLocales = {
      EN = "Increase crit rate when using bat",
      TH = "เพิ่มอัตราการคริเมื่อใช้ไม้",
    },
    Default = locals.saimaiExecConfig.BatHeadLock,
    Flag = "BatHeadLock",
    Callback = function(value14, ...) locals.saimaiExecConfig.BatHeadLock = value14 end,
  })

  batSection:CreateSlider({
    Name = "Crit Hitbox",
    Locales = { EN = "Crit Hitbox", TH = "ระยะคริหัว" },
    Description = "Adjust bat head-crit pull range",
    DescLocales = {
      EN = "Adjust bat head-crit pull range",
      TH = "ระยะคริหัว · ปรับระยะดูดโดนหัวของไม้",
    },
    Min = 1,
    Max = 7.5,
    Default = locals.saimaiExecConfig.HeadCritRange,
    Increment = 0.5,
    Flag = "HeadCritRange",
    Callback = function(value15, ...) locals.saimaiExecConfig.HeadCritRange = value15 end,
  })

  batSection:CreateSlider({
    Name = "Crit Rate",
    Locales = { EN = "Crit Rate", TH = "โอกาสติดคริ (%)" },
    Description = "Adjust bat head-crit probability per swing (0% - 100%)",
    DescLocales = {
      EN = "Adjust bat head-crit probability per swing (0% - 100%)",
      TH = "โอกาสติดคริ · ปรับเปอร์เซ็นต์การออกคริหัวต่อ 1 ครั้งที่ตี (0% - 100%)",
    },
    Min = 0,
    Max = 100,
    Default = locals.saimaiExecConfig.HeadCritChance,
    Increment = 5,
    ValueName = "%",
    Flag = "HeadCritChance",
    Callback = function(value16, ...)
      locals.saimaiExecConfig.HeadCritChance = math.clamp(tonumber(value16) or 100, 0, 100)
    end,
  })

  batSpinBoostToggle = batSection:CreateToggle({
    Name = "Bat Spin-Boost",
    Locales = { EN = "Bat Spin-Boost", TH = "คลิกออกท่าหมุน" },
    Description = "Execute selected spin move and lunge on swing",
    DescLocales = {
      EN = "Execute selected spin move and lunge on swing",
      TH = "คลิกออกท่าหมุน · คลิกตีออกท่าที่ตั้งไว้พร้อมพุ่งดูด",
    },
    Default = locals.saimaiExecConfig.BatSpinBoost,
    Flag = "BatSpinBoost",
    Callback = function(value17, ...) locals.saimaiExecConfig.BatSpinBoost = value17 end,
  })
end

do
  temporaryValue358 = nil

  closeReviveToggle = batSection:CreateToggle({
    Name = "Close Revive",
    Locales = { EN = "Close Revive", TH = "ปิดตัวชุบ" },
    Description = "Force BatShortM90 (-90° left) on next swing when enemy heals/revives, then restore mode",
    DescLocales = {
      EN = "Force BatShortM90 (-90° left) on next swing when enemy heals/revives, then restore mode",
      TH = "กันปั๊มยา/ชุบ (-90°) · พบคนปั๊มยาหรือชุบเพื่อน คลิกต่อไปบังคับ ท่าเหวี่ยงล่าง แล้วคืนโหมดเดิม",
    },
    Default = locals.saimaiExecConfig.BatAntiHealM90,
    Flag = "BatAntiHealM90",
    Callback = function(value18, ...)
      locals.saimaiExecConfig.BatAntiHealM90 = value18

      if temporaryValue358 then
        pcall(temporaryValue358)
      end
    end,
  })

  batSection:CreateToggle({
    Name = "Bat Head Magnet",
    Locales = { EN = "Bat Head Magnet", TH = "หัวดูดไม้" },
    Description = "Smoothly pull & snap onto enemy head during swings",
    DescLocales = { EN = "Head Bat", TH = "หัวดูดไม้" },
    Default = locals.saimaiExecConfig.BatHeadMagnet,
    Flag = "BatHeadMagnet",
    Callback = function(value19, ...)
      locals.saimaiExecConfig.BatHeadMagnet = value19

      if not value19 then
        temporaryValue99 = nil
      end
    end,
  })

  batSection:CreateToggle({
    Name = "Head Camera Lock",
    Locales = { EN = "Head Camera Lock", TH = "ล็อคกล้องหัว" },
    Description = "Lock camera onto nearest enemy head with bat",
    DescLocales = {
      EN = "Lock camera onto nearest enemy head with bat",
      TH = "ล็อคกล้องหัว · หันกล้องเกาะหัวศัตรูตอนถือไม้ เช็คฝั่งไม่ล็อคเพื่อน",
    },
    Default = locals.saimaiExecConfig.BatCamHeadLock,
    Flag = "BatCamHeadLock",
    Callback = function(value20, ...)
      locals.saimaiExecConfig.BatCamHeadLock = value20

      if not value20 then
        instance5 = nil
        lookVector = nil
      end
    end,
  })

  textButtonCleanup = nil
  skinSpawnerToggle = nil

  local temporaryValue360 = {
    ["ธรรมดา"] = "Common",
    ["หายาก"] = "Rare",
    ["เอพิก"] = "Epic",
    ["ตำนาน"] = "Legendary",
    ["ลิมิเตด"] = "Limited",
    ["พิเศษ"] = "Special",
  }

  skinCatalog = {
    bat = {
      label = "ไม้พลู",
      labelEn = "Bat",
      modelName = "SaimaiBat",
      meshKind = "Poolcue",
      baseCenterY = 1.04385,
      order = {
        "default", "firered", "purple", "y2k", "chicken", "stlsaimai", "shadowchain", "hakuro",
      },
      skins = {
        default = {
          id = "default",
          name = "ปกติ",
          nameEn = "Default",
          rarity = "ธรรมดา",
          rarityEn = "Common",
          desc = "ไม้พลูสีรุ้งพาสเทล โมเดลมาตรฐานของเกม",
          descEn = "Pastel rainbow poolcue standard game model.",
          templateName = "SaimaiTown_Poolcue",
          scale = 1,
          hitFx = nil,
          accent = Color3.fromRGB(190, 150, 255),
        },
        firered = {
          id = "firered",
          name = "Firered",
          nameEn = "Firered",
          rarity = "เอพิก",
          rarityEn = "Epic",
          desc = "ไม้พลูแดงดำพันโซ่เงิน ตีตายมีไฟแดงลุกและสายฟ้า",
          descEn = "Crimson-black poolcue wrapped in silver chains with fire & lightning FX.",
          templateName = "Firered_Poolcue",
          scale = 1.4,
          center = Vector3.new(0.00001, 0.73314, 0.00335),
          posOffset = Vector3.zero,
          rotOffsetDeg = Vector3.zero,
          hitFx = "firered",
          accent = Color3.fromRGB(255, 60, 60),
        },
        purple = {
          id = "purple",
          name = "Purple",
          nameEn = "Purple",
          rarity = "เอพิ���",
          rarityEn = "Epic",
          desc = "ไม้พลูม่วงดำพันโซ่เงิน ตีตายมีไฟม่วงลุกและสายฟ้า",
          descEn = "Violet-black poolcue wrapped in silver chains with purple flame & lightning FX.",
          templateName = "Purple_Poolcue",
          scale = 1.4,
          center = Vector3.new(0.00001, 0.73314, 0.00335),
          posOffset = Vector3.zero,
          rotOffsetDeg = Vector3.zero,
          hitFx = "purple",
          accent = Color3.fromRGB(170, 70, 255),
        },
        y2k = {
          id = "y2k",
          name = "Y2K Set",
          nameEn = "Y2K Set",
          rarity = "ตำนาน",
          rarityEn = "Legendary",
          desc = "ไม้พลูหัวใจ Y2K มีหัวใจลอยรอบไม้ ตีตายมีหัวใจเด้ง + เสียง",
          descEn = "Y2K heart poolcue with floating heart aura and kill burst + sound FX.",
          templateName = "DzY2k_Poolcue",
          scale = 1.357,
          center = Vector3.new(-0.01203, 0.62192, -0.00116),
          posOffset = Vector3.zero,
          rotOffsetDeg = Vector3.zero,
          hitFx = "fm_y2k",
          accent = Color3.fromRGB(255, 24, 126),
        },
        chicken = {
          id = "chicken",
          name = "Rubber Chicken",
          nameEn = "Rubber Chicken",
          rarity = "ลิมิเตด",
          rarityEn = "Limited",
          desc = "ไม้พลูไก่ยาง (ลิมิเตด) มีหัวไก่ลอยรอบไม้ ตีตายหัวไก่แตกกระจาย + เสียงไก่ + กรอบจอ",
          descEn = "Limited rubber chicken poolcue with floating chicken aura, kill burst, squeak SFX & screen frame.",
          templateName = "RubberChicken_Poolcue",
          scale = 1.325,
          center = Vector3.new(0.02024, 0.6934, -0.00427),
          posOffset = Vector3.zero,
          rotOffsetDeg = Vector3.new(0, 240, 0),
          hitFx = "fm_chicken",
          accent = Color3.fromRGB(255, 214, 40),
        },
        stlsaimai = {
          id = "stlsaimai",
          name = "Saimai Town",
          nameEn = "Saimai Town",
          rarity = "ตำนาน",
          rarityEn = "Legendary",
          desc = "ไม้พลูชมพูฟ้า Saimai Town ตีตายมีโลโก้เล็กๆ เด้งกระจาย",
          descEn = "Pink-blue Saimai Town poolcue with logo kill burst FX.",
          templateName = "StlSaimai_Poolcue",
          scale = 1.35,
          center = Vector3.new(-0.07221, 0.64926, -0.03127),
          posOffset = Vector3.zero,
          rotOffsetDeg = Vector3.zero,
          hitFx = "fm_stlsaimai",
          accent = Color3.fromRGB(255, 120, 210),
        },
        shadowchain = {
          id = "shadowchain",
          name = "Shadow Chain",
          nameEn = "Shadow Chain",
          rarity = "ตำนาน",
          rarityEn = "Legendary",
          desc = "ไม้พลูเงามืดพันโซ่ต้องสาป ตีตายระเบิดพลังแดง สายฟ้าฟาด สะเก็ดโซ่กระเด็น",
          descEn = "Shadow-chained poolcue with cursed crimson burst, lightning & chain sparks.",
          templateName = "ShadowChain_Poolcue",
          scale = 1,
          center = Vector3.new(0, 0.964, 0),
          posOffset = Vector3.zero,
          rotOffsetDeg = Vector3.zero,
          hitFx = "fm_cursedchain",
          accent = Color3.fromRGB(140, 90, 255),
        },
        hakuro = {
          id = "hakuro",
          name = "Hakuro",
          nameEn = "Hakuro",
          rarity = "ตำนาน",
          rarityEn = "Legendary",
          desc = "ไม้พลูเขี้ยวหมาป่าขาว ด้ามดำลายสายฟ้า ด้ามจับพันผ้าขาว ปลายหัวหอกเงิน",
          descEn = "White wolf fang poolcue with silver spearhead and Hakuro slash FX.",
          templateName = "Hakuro_Poolcue",
          scale = 1,
          center = Vector3.new(0, -0.012, 1.1153),
          posOffset = Vector3.new(-0.02, -0.076, 0.214),
          rotOffsetDeg = Vector3.new(-90, 0, 180),
          hitFx = "hk_hakuro",
          accent = Color3.fromRGB(190, 215, 255),
        },
      },
    },
    knife = {
      label = "ปากฉลาม",
      labelEn = "Knife",
      modelName = "SaimaiKnife",
      meshKind = "Bottle",
      baseCenterY = 0.53735,
      order = { "default", "firered", "purple", "y2k", "hakuro" },
      skins = {
        default = {
          id = "default",
          name = "ปกติ",
          nameEn = "Default",
          rarity = "ธรรมดา",
          rarityEn = "Common",
          desc = "ปากฉลามขวดแก้วสีรุ้ง โมเดลมาตรฐานของเกม",
          descEn = "Rainbow glass bottle standard game model.",
          templateName = "SaimaiTown_Bottle",
          scale = 1,
          hitFx = nil,
          accent = Color3.fromRGB(120, 230, 220),
        },
        firered = {
          id = "firered",
          name = "Firered",
          nameEn = "Firered",
          rarity = "เอพิก",
          rarityEn = "Epic",
          desc = "มีดแดงพันโซ่เงิน แทงตายมีไฟแดงลุกและสายฟ้า",
          descEn = "Crimson-chained bottle with red flame & lightning kill FX.",
          templateName = "Firered_Bottle",
          scale = 1.6,
          center = Vector3.new(0.12826, 0.30464, -0.00003),
          posOffset = Vector3.zero,
          rotOffsetDeg = Vector3.zero,
          hitFx = "firered",
          accent = Color3.fromRGB(255, 60, 60),
        },
        purple = {
          id = "purple",
          name = "Purple",
          nameEn = "Purple",
          rarity = "เอพิก",
          rarityEn = "Epic",
          desc = "มีดม่วงพันโซ่เงิน แทงตายมีไฟม่วงลุกและสายฟ้า",
          descEn = "Violet-chained bottle with purple flame & lightning kill FX.",
          templateName = "Purple_Bottle",
          scale = 1.6,
          center = Vector3.new(0.12826, 0.30464, -0.00003),
          posOffset = Vector3.zero,
          rotOffsetDeg = Vector3.zero,
          hitFx = "purple",
          accent = Color3.fromRGB(170, 70, 255),
        },
        y2k = {
          id = "y2k",
          name = "Y2K Set",
          nameEn = "Y2K Set",
          rarity = "ตำนาน",
          rarityEn = "Legendary",
          desc = "ปากฉลามหัวใจ Y2K มีหัวใจลอยรอบมีด แทงตายมีหัวใจเด้ง + เสียง",
          descEn = "Y2K heart bottle with floating heart aura and kill burst + sound FX.",
          templateName = "DzY2k_Bottle",
          scale = 2.213,
          center = Vector3.new(-0.13124, 0.24021, -0.00769),
          posOffset = Vector3.zero,
          rotOffsetDeg = Vector3.zero,
          hitFx = "fm_y2k",
          accent = Color3.fromRGB(237, 59, 149),
        },
        hakuro = {
          id = "hakuro",
          name = "Hakuro",
          nameEn = "Hakuro",
          rarity = "ตำนาน",
          rarityEn = "Legendary",
          desc = "คุไนหมาป่าขาว ใบดำลายเพชร พันโซ่เงิน ด้ามพันผ้าขาว เซ็ตเดียวกับไม้พลู Hakuro",
          descEn = "White wolf kunai wrapped in silver chains with Hakuro slash FX.",
          templateName = "Hakuro_Kunai",
          scale = 1,
          center = Vector3.new(0, 0.6, 0),
          posOffset = Vector3.new(0, 0, 0.2),
          rotOffsetDeg = Vector3.zero,
          hitFx = "hk_hakuro",
          accent = Color3.fromRGB(190, 215, 255),
        },
      },
    },
  }

  local function helperFunction59(...)
    pcall(function(...)
      local saimaiWeaponMeshData = locals.temporaryValue84:FindFirstChild("SaimaiWeaponMeshData")

      if saimaiWeaponMeshData and saimaiWeaponMeshData:IsA("ModuleScript") then
        local ok4, temporaryValue361 = pcall(require, saimaiWeaponMeshData)

        if ok4 and type(temporaryValue361) == "table" and type(temporaryValue361.Meshes) == "table" then
          for _, value21 in pairs(skinCatalog) do
            local meshKind = value21.meshKind and temporaryValue361.Meshes[value21.meshKind]

            if type(meshKind) == "table" and type(meshKind.centerY) == "number" then
              value21.baseCenterY = meshKind.centerY
            end
          end
        end
      end

      local temporaryValue362 = {}
      local saimaiUI = locals.replicatedStorage:FindFirstChild("SaimaiUI")
      local pages = saimaiUI and saimaiUI:FindFirstChild("Pages")
      local skin = pages and pages:FindFirstChild("Skin")
      local skinData = skin and skin:FindFirstChild("SkinData")

      if skinData and skinData:IsA("ModuleScript") then
        local ok5, temporaryValue363 = pcall(require, skinData)

        if ok5 and type(temporaryValue363) == "table" and type(temporaryValue363.Weapons) == "table" then
          for _, value22 in ipairs(temporaryValue363.Weapons) do
            if type(value22) == "table" and type(value22.id) == "string"
              and type(value22.skins) == "table" then
              local temporaryValue364 = {}

              for _, value23 in ipairs(value22.skins) do
                if type(value23) == "table" and type(value23.id) == "string" then
                  temporaryValue364[value23.id] = value23
                end
              end

              temporaryValue362[value22.id] = temporaryValue364
            end
          end
        end
      end

      local rainbowUI = locals.replicatedStorage:FindFirstChild("RainbowUI")
        or locals.temporaryValue84:FindFirstChild("RainbowUI")

      local weaponSkins = rainbowUI and rainbowUI:FindFirstChild("WeaponSkins")

      if not (weaponSkins and weaponSkins:IsA("ModuleScript")) then
        return
      end

      local ok6, temporaryValue365 = pcall(require, weaponSkins)

      if not (ok6 and type(temporaryValue365) == "table" and type(temporaryValue365.Weapons) == "table") then
        return
      end

      local temporaryValue366 = {}

      if type(temporaryValue365.SkinItems) == "table" then
        for _, value24 in ipairs(temporaryValue365.SkinItems) do
          if type(value24) == "table" and type(value24.weapon) == "string"
            and type(value24.skin) == "string" then
            temporaryValue366[value24.weapon] = temporaryValue366[value24.weapon] or {}
            temporaryValue366[value24.weapon][value24.skin] = value24
          end
        end
      end

      for key13, value25 in pairs(skinCatalog) do
        local temporaryValue367 = temporaryValue365.Weapons[key13]

        if type(temporaryValue367) == "table" and type(temporaryValue367.Skins) == "table" then
          local list5 = (if type(temporaryValue367.Order) == "table" then temporaryValue367.Order else value25.order)
          local seen4 = {}
          local order = {}

          for _, value26 in ipairs(list5) do
            if type(value26) == "string" and not seen4[value26] then
              local temporaryValue368 = temporaryValue367.Skins[value26]

              if type(temporaryValue368) == "table" then
                local temporaryValue369 = temporaryValue362[key13] and temporaryValue362[key13][value26]
                local temporaryValue370 = temporaryValue366[key13] and temporaryValue366[key13][value26]

                local temporaryValue371 = (if type(temporaryValue368.TemplateName) == "string" and temporaryValue368.TemplateName ~= "" then temporaryValue368.TemplateName else nil)
                  or (if temporaryValue369 and type(temporaryValue369.templateName) == "string" and temporaryValue369.templateName ~= "" then temporaryValue369.templateName else nil)
                  or (if temporaryValue370 and type(temporaryValue370.templateName) == "string" and temporaryValue370.templateName ~= "" then temporaryValue370.templateName else nil)

                local rarity = temporaryValue369 and temporaryValue369.rarity or temporaryValue370 and temporaryValue370.rarity
                  or (if value26 == "default" then "ธรรมดา" else "พิเศษ")

                local temporaryValue372 = value25.skins[value26]

                if temporaryValue372 then
                  if temporaryValue371 then
                    temporaryValue372.templateName = temporaryValue371
                  end

                  if tonumber(temporaryValue368.MeshScale) then
                    temporaryValue372.scale = tonumber(temporaryValue368.MeshScale)
                  end

                  if typeof(temporaryValue368.Center) == "Vector3" then
                    temporaryValue372.center = temporaryValue368.Center
                  end

                  if typeof(temporaryValue368.PosOffset) == "Vector3" then
                    temporaryValue372.posOffset = temporaryValue368.PosOffset
                  end

                  if typeof(temporaryValue368.RotOffsetDeg) == "Vector3" then
                    temporaryValue372.rotOffsetDeg = temporaryValue368.RotOffsetDeg
                  end

                  if temporaryValue368.HitFx ~= nil then
                    temporaryValue372.hitFx = temporaryValue368.HitFx
                  end

                  if typeof(temporaryValue368.Accent) == "Color3" then
                    temporaryValue372.accent = temporaryValue368.Accent
                  end

                  if type(temporaryValue368.Name) == "string" and temporaryValue368.Name ~= "" then
                    temporaryValue372.name = temporaryValue368.Name
                  end

                  if type(temporaryValue368.Desc) == "string" and temporaryValue368.Desc ~= "" then
                    temporaryValue372.desc = temporaryValue368.Desc
                  end

                  if type(rarity) == "string" and rarity ~= "" then
                    temporaryValue372.rarity = rarity
                  end
                else
                  local name = (if type(temporaryValue368.Name) == "string" and temporaryValue368.Name ~= "" then temporaryValue368.Name else nil)
                    or temporaryValue369 and temporaryValue369.name or value26

                  local desc = (if type(temporaryValue368.Desc) == "string" and temporaryValue368.Desc ~= "" then temporaryValue368.Desc else nil)
                    or temporaryValue369 and temporaryValue369.desc or ""

                  value25.skins[value26] = {
                    id = value26,
                    name = name,
                    nameEn = name,
                    rarity = rarity,
                    rarityEn = temporaryValue360[rarity] or rarity,
                    desc = desc,
                    descEn = desc,
                    templateName = temporaryValue371 or "",
                    scale = tonumber(temporaryValue368.MeshScale) or 1,
                    center = (if typeof(temporaryValue368.Center) == "Vector3" then temporaryValue368.Center else nil),
                    posOffset = (if typeof(temporaryValue368.PosOffset) == "Vector3" then temporaryValue368.PosOffset else Vector3.zero),
                    rotOffsetDeg = (if typeof(temporaryValue368.RotOffsetDeg) == "Vector3" then temporaryValue368.RotOffsetDeg else Vector3.zero),
                    hitFx = temporaryValue368.HitFx,
                    accent = (if typeof(temporaryValue368.Accent) == "Color3" then temporaryValue368.Accent else nil)
                      or (if temporaryValue369 and typeof(temporaryValue369.accent) == "Color3" then temporaryValue369.accent else nil)
                      or Color3.fromRGB(255, 120, 210),
                  }
                end

                seen4[value26] = true
                table.insert(order, value26)
              end
            end
          end

          for _, value27 in ipairs(value25.order) do
            if not seen4[value27] and value25.skins[value27] then
              seen4[value27] = true
              table.insert(order, value27)
            end
          end

          value25.order = order
        end
      end
    end)
  end

  helperFunction59()
end

local function helperFunction60(...)
  if temporaryValue113 ~= nil then
    return temporaryValue113 or nil
  end

  local rainbowUI2 = locals.replicatedStorage:FindFirstChild("RainbowUI")
    or locals.temporaryValue84:FindFirstChild("RainbowUI")

  local skinHitFx = rainbowUI2 and rainbowUI2:FindFirstChild("SkinHitFx")

  if skinHitFx and skinHitFx:IsA("ModuleScript") then
    local ok7, temporaryValue373 = pcall(require, skinHitFx)

    if ok7 and type(temporaryValue373) == "table" and type(temporaryValue373.play) == "function" then
      temporaryValue113 = temporaryValue373
      return temporaryValue373
    end
  end

  temporaryValue113 = false
  return nil
end

local temporaryValue374 = nil

local function helperFunction61(...)
  if temporaryValue374 ~= nil then
    return temporaryValue374 or nil
  end

  local hakuroVFX = locals.replicatedStorage:FindFirstChild("HAKURO_VFX")
  local effects = hakuroVFX and hakuroVFX:FindFirstChild("Effects")
  local impactEffects = effects and effects:FindFirstChild("ImpactEffects")

  if impactEffects and impactEffects:IsA("ModuleScript") then
    local ok8, temporaryValue375 = pcall(require, impactEffects)

    if ok8 and type(temporaryValue375) == "table" and type(temporaryValue375.play) == "function" then
      temporaryValue374 = temporaryValue375
      return temporaryValue375
    end
  end

  temporaryValue374 = false
  return nil
end

local function helperFunction62(hitFx, position7, p43, ...)
  if not hitFx or not position7 then
    return
  end

  if hitFx == "hk_hakuro" then
    local temporaryValue376 = helperFunction61()

    if temporaryValue376 then
      pcall(temporaryValue376.play, position7, {
        isKill = p43 == true,
        attacker = locals.localPlayer and locals.localPlayer.Character,
        variant = "kill",
      })
    end

    return
  end

  local temporaryValue377 = helperFunction60()

  if temporaryValue377 then
    pcall(temporaryValue377.play, hitFx, position7, p43 == true)
  end
end

local function makeModel(key14, key15, scale, p44, ...)
  local temporaryValue378 = skinCatalog[key14]
  local temporaryValue379 = temporaryValue378 and temporaryValue378.skins[key15]

  if not temporaryValue379 then
    return nil, nil
  end

  local saimaiWeaponModels = locals.replicatedStorage:FindFirstChild("SaimaiWeaponModels")

  local findFirstChild2 = saimaiWeaponModels
    and saimaiWeaponModels:FindFirstChild(temporaryValue379.templateName)

  if not findFirstChild2 then
    return nil, nil
  end

  local scale2 = scale or temporaryValue379.scale or 1

  local clientSkinOverlay = Instance.new("Model")
  clientSkinOverlay.Name = "ClientSkinOverlay"

  local list6 = {}

  local function helperFunction63(clientVisualMesh, ...)
    local transparency = (if clientVisualMesh.Transparency < 0.9 then clientVisualMesh.Transparency else 0)

    clientVisualMesh.Size = clientVisualMesh.Size * scale2
    clientVisualMesh.Anchored = p44 == true
    clientVisualMesh.CanCollide = false
    clientVisualMesh.CanQuery = false
    clientVisualMesh.CanTouch = false
    clientVisualMesh.Massless = true
    clientVisualMesh.CastShadow = true
    clientVisualMesh.Transparency = transparency
    clientVisualMesh.LocalTransparencyModifier = 0

    if not p44 then
      clientVisualMesh.Name = "ClientVisualMesh"
      clientVisualMesh:SetAttribute("SaimaiExecSkinPart", true)

      local flag5 = false

      local function helperFunction64(...)
        if flag5 or not clientVisualMesh.Parent then
          return
        end

        flag5 = true

        if clientVisualMesh.Transparency ~= transparency then
          clientVisualMesh.Transparency = transparency
        end

        if clientVisualMesh.LocalTransparencyModifier ~= 0 then
          clientVisualMesh.LocalTransparencyModifier = 0
        end

        if not clientVisualMesh.CastShadow then
          clientVisualMesh.CastShadow = true
        end

        flag5 = false
      end

      table.insert(
        list6, clientVisualMesh:GetPropertyChangedSignal("Transparency"):Connect(helperFunction64)
      )

      table.insert(
        list6,
        clientVisualMesh:GetPropertyChangedSignal("LocalTransparencyModifier"):Connect(helperFunction64)
      )

      table.insert(list6, clientVisualMesh:GetPropertyChangedSignal("CastShadow"):Connect(helperFunction64))
    end
  end

  local clientSkinModel = findFirstChild2:Clone()
  local instance35 = nil

  if clientSkinModel:IsA("BasePart") then
    helperFunction63(clientSkinModel)

    clientSkinModel.CFrame = CFrame.identity
    clientSkinModel.Parent = clientSkinOverlay

    instance35 = clientSkinModel
  elseif clientSkinModel:IsA("Model") then
    if not p44 then
      clientSkinModel.Name = "ClientSkinModel"
    end

    local getBoundingBox = clientSkinModel:GetBoundingBox()
    local temporaryValue380 = -1

    for _, value28 in ipairs(clientSkinModel:GetDescendants()) do
      if value28:IsA("JointInstance") or value28:IsA("Script") or value28:IsA("LocalScript") then
        value28:Destroy()
      elseif value28:IsA("BasePart") then
        local toObjectSpace = getBoundingBox:ToObjectSpace(value28.CFrame)
        helperFunction63(value28)
        value28.CFrame = CFrame.new(toObjectSpace.Position * scale2) * toObjectSpace.Rotation
        local temporaryValue381 = value28.Size.X * value28.Size.Y * value28.Size.Z

        if temporaryValue381 > temporaryValue380 then
          temporaryValue380 = temporaryValue381
          instance35 = value28
        end
      end
    end

    clientSkinModel.Parent = clientSkinOverlay
  else
    clientSkinModel:Destroy()
    clientSkinOverlay:Destroy()
    return nil, nil
  end

  clientSkinOverlay.PrimaryPart = instance35

  if not p44 and instance35 then
    if key15 == "y2k" or temporaryValue379.hitFx == "fm_y2k" then
      local clientY2kAura = Instance.new("ParticleEmitter")
      clientY2kAura.Name = "ClientY2kAura"
      clientY2kAura.Texture = "rbxassetid://106149070257663"
      clientY2kAura.FlipbookLayout = Enum.ParticleFlipbookLayout.Grid2x2
      clientY2kAura.FlipbookMode = Enum.ParticleFlipbookMode.Random
      clientY2kAura.Color = ColorSequence.new(Color3.fromRGB(255, 150, 215))
      clientY2kAura.LightEmission = 1
      clientY2kAura.LightInfluence = 0
      clientY2kAura.Brightness = 1.6

      clientY2kAura.Size = NumberSequence.new({
        NumberSequenceKeypoint.new(0, 0.14), NumberSequenceKeypoint.new(0.25, 0.3),
        NumberSequenceKeypoint.new(1, 0.21),
      })

      clientY2kAura.Transparency = NumberSequence.new({
        NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(0.2, 0.05),
        NumberSequenceKeypoint.new(0.7, 0.15), NumberSequenceKeypoint.new(1, 1),
      })

      clientY2kAura.Lifetime = NumberRange.new(0.75, 1.1)
      clientY2kAura.Rate = 4
      clientY2kAura.Speed = NumberRange.new(0.1, 0.4)
      clientY2kAura.SpreadAngle = Vector2.new(180, 180)
      clientY2kAura.Acceleration = Vector3.new(0, 0.7, 0)
      clientY2kAura.Drag = 1.5
      clientY2kAura.Rotation = NumberRange.new(-30, 30)
      clientY2kAura.RotSpeed = NumberRange.new(-40, 40)
      clientY2kAura.ZOffset = 0.2
      clientY2kAura.Parent = instance35
    elseif key15 == "chicken" or temporaryValue379.hitFx == "fm_chicken" then
      local clientChickenAura = Instance.new("ParticleEmitter")
      clientChickenAura.Name = "ClientChickenAura"
      clientChickenAura.Texture = "rbxassetid://121258886564612"
      clientChickenAura.Color = ColorSequence.new(Color3.new(1, 1, 1))
      clientChickenAura.LightEmission = 0
      clientChickenAura.LightInfluence = 0
      clientChickenAura.Brightness = 1

      clientChickenAura.Size = NumberSequence.new({
        NumberSequenceKeypoint.new(0, 0.128), NumberSequenceKeypoint.new(0.25, 0.32),
        NumberSequenceKeypoint.new(1, 0.224),
      })

      clientChickenAura.Transparency = NumberSequence.new({
        NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(0.2, 0.05),
        NumberSequenceKeypoint.new(0.7, 0.15), NumberSequenceKeypoint.new(1, 1),
      })

      clientChickenAura.Lifetime = NumberRange.new(0.77, 1.1)
      clientChickenAura.Rate = 2.8
      clientChickenAura.Speed = NumberRange.new(0.1, 0.4)
      clientChickenAura.SpreadAngle = Vector2.new(180, 180)
      clientChickenAura.Acceleration = Vector3.new(0, 0.7, 0)
      clientChickenAura.Drag = 1.5
      clientChickenAura.Rotation = NumberRange.new(-30, 30)
      clientChickenAura.RotSpeed = NumberRange.new(-50, 50)
      clientChickenAura.Shape = Enum.ParticleEmitterShape.Box
      clientChickenAura.ShapeStyle = Enum.ParticleEmitterShapeStyle.Volume
      clientChickenAura.LockedToPart = false
      clientChickenAura.ZOffset = 0.2
      clientChickenAura.Parent = instance35
    elseif key15 == "shadowchain" or temporaryValue379.hitFx == "fm_cursedchain" then
      local clientShadowChainAura = Instance.new("ParticleEmitter")
      clientShadowChainAura.Name = "ClientShadowChainAura"
      clientShadowChainAura.Texture = "rbxassetid://137561090330115"
      clientShadowChainAura.FlipbookLayout = Enum.ParticleFlipbookLayout.Grid2x2
      clientShadowChainAura.FlipbookMode = Enum.ParticleFlipbookMode.Random

      clientShadowChainAura.Color = ColorSequence.new(
        Color3.fromRGB(205, 16, 38), Color3.fromRGB(140, 90, 255)
      )

      clientShadowChainAura.LightEmission = 1
      clientShadowChainAura.LightInfluence = 0
      clientShadowChainAura.Brightness = 1.5

      clientShadowChainAura.Size = NumberSequence.new({
        NumberSequenceKeypoint.new(0, 0.12), NumberSequenceKeypoint.new(0.3, 0.26),
        NumberSequenceKeypoint.new(1, 0),
      })

      clientShadowChainAura.Transparency = NumberSequence.new({
        NumberSequenceKeypoint.new(0, 0.15), NumberSequenceKeypoint.new(1, 1),
      })

      clientShadowChainAura.Lifetime = NumberRange.new(0.55, 0.9)
      clientShadowChainAura.Rate = 5
      clientShadowChainAura.Speed = NumberRange.new(0.2, 0.6)
      clientShadowChainAura.SpreadAngle = Vector2.new(180, 180)
      clientShadowChainAura.Acceleration = Vector3.new(0, 0.7, 0)
      clientShadowChainAura.ZOffset = 0.2
      clientShadowChainAura.Parent = instance35
    elseif key15 == "hakuro" or temporaryValue379.hitFx == "hk_hakuro" then
      local clientHakuroAura = Instance.new("ParticleEmitter")
      clientHakuroAura.Name = "ClientHakuroAura"
      clientHakuroAura.Texture = "rbxassetid://99618418682232"

      clientHakuroAura.Color = ColorSequence.new(
        Color3.fromRGB(255, 255, 255), Color3.fromRGB(222, 212, 255)
      )

      clientHakuroAura.LightEmission = 1
      clientHakuroAura.LightInfluence = 0
      clientHakuroAura.Brightness = 1.5

      clientHakuroAura.Size = NumberSequence.new({
        NumberSequenceKeypoint.new(0, 0.1), NumberSequenceKeypoint.new(0.3, 0.24),
        NumberSequenceKeypoint.new(1, 0),
      })

      clientHakuroAura.Transparency = NumberSequence.new({
        NumberSequenceKeypoint.new(0, 0.15), NumberSequenceKeypoint.new(1, 1),
      })

      clientHakuroAura.Lifetime = NumberRange.new(0.5, 0.85)
      clientHakuroAura.Rate = 4.5
      clientHakuroAura.Speed = NumberRange.new(0.15, 0.5)
      clientHakuroAura.SpreadAngle = Vector2.new(180, 180)
      clientHakuroAura.Acceleration = Vector3.new(0, 0.6, 0)
      clientHakuroAura.ZOffset = 0.2
      clientHakuroAura.Parent = instance35
    elseif key15 == "firered" or key15 == "purple" then
      local clientGlowAura = Instance.new("ParticleEmitter")
      clientGlowAura.Name = "ClientGlowAura"
      clientGlowAura.Texture = "rbxassetid://137561090330115"
      clientGlowAura.FlipbookLayout = Enum.ParticleFlipbookLayout.Grid2x2
      clientGlowAura.FlipbookMode = Enum.ParticleFlipbookMode.Random
      clientGlowAura.Color = ColorSequence.new(temporaryValue379.accent)
      clientGlowAura.LightEmission = 1
      clientGlowAura.LightInfluence = 0
      clientGlowAura.Brightness = 1.4

      clientGlowAura.Size = NumberSequence.new({
        NumberSequenceKeypoint.new(0, 0.1), NumberSequenceKeypoint.new(0.3, 0.22),
        NumberSequenceKeypoint.new(1, 0),
      })

      clientGlowAura.Transparency = NumberSequence.new({
        NumberSequenceKeypoint.new(0, 0.2), NumberSequenceKeypoint.new(1, 1),
      })

      clientGlowAura.Lifetime = NumberRange.new(0.5, 0.85)
      clientGlowAura.Rate = 5
      clientGlowAura.Speed = NumberRange.new(0.2, 0.6)
      clientGlowAura.SpreadAngle = Vector2.new(180, 180)
      clientGlowAura.Acceleration = Vector3.new(0, 0.8, 0)
      clientGlowAura.ZOffset = 0.2
      clientGlowAura.Parent = instance35
    end

    if key15 ~= "default" then
      local clientSkinLight = Instance.new("PointLight")
      clientSkinLight.Name = "ClientSkinLight"
      clientSkinLight.Color = temporaryValue379.accent
      clientSkinLight.Range = 6
      clientSkinLight.Brightness = 1.2
      clientSkinLight.Shadows = false
      clientSkinLight.Parent = instance35

      table.insert(list6, clientSkinLight:GetPropertyChangedSignal("Enabled"):Connect(function(...)
        if not clientSkinLight.Enabled and instance35.Parent then
          clientSkinLight.Enabled = true
        end
      end))
    end
  end

  if #list6 > 0 then
    local temporaryValue382 = (if not p44 and instance35 then instance35 else clientSkinOverlay)

    temporaryValue382.Destroying:Connect(function(...)
      for _, value29 in ipairs(list6) do
        if value29.Connected then
          value29:Disconnect()
        end
      end

      table.clear(list6)
    end)
  end

  return clientSkinOverlay, temporaryValue379
end

local function helperFunction65(key16, ...)
  if not key16 then
    return
  end

  weaponScaleUpdateCounts[key16] = (weaponScaleUpdateCounts[key16] or 0) + 1
  local clientSkinOverlay2 = key16:FindFirstChild("ClientSkinOverlay")

  if clientSkinOverlay2 then
    clientSkinOverlay2:Destroy()
  end

  for _, value30 in ipairs(key16:GetChildren()) do
    if value30:GetAttribute("SaimaiExecSkinPart") == true then
      value30:Destroy()
    end
  end

  for _, value31 in ipairs(key16:GetDescendants()) do
    skinHideConnections[value31] = nil
    local temporaryValue383 = hiddenSkinInstances[value31]

    if temporaryValue383 then
      if value31:IsA("BasePart") then
        pcall(function(...)
          value31.Transparency = temporaryValue383.trans
          value31.LocalTransparencyModifier = temporaryValue383.ltm

          if temporaryValue383.castShadow ~= nil then
            value31.CastShadow = temporaryValue383.castShadow
          end
        end)
      elseif value31:IsA("Light") or value31:IsA("ParticleEmitter") then
        pcall(function(...) value31.Enabled = temporaryValue383.enabled end)
      end

      hiddenSkinInstances[value31] = nil
    end
  end

  helperFunction5()
end

local function helperFunction66(descendant, ...)
  if not descendant or not descendant.Parent then
    return
  end

  if descendant.Name == "ClientSkinOverlay" or descendant:FindFirstAncestor("ClientSkinOverlay")
    or descendant:GetAttribute("SaimaiExecSkinPart") == true then
    return
  end

  if descendant:IsA("BasePart") then
    local temporaryValue384 = hiddenSkinInstances[descendant]

    if not temporaryValue384 then
      temporaryValue384 = {
        trans = descendant.Transparency,
        ltm = descendant.LocalTransparencyModifier,
        castShadow = descendant.CastShadow,
      }

      hiddenSkinInstances[descendant] = temporaryValue384
    end

    descendant.CastShadow = false
    descendant.LocalTransparencyModifier = 1

    skinHideConnections[descendant] = true
    helperFunction5()
  elseif descendant:IsA("Light") or descendant:IsA("ParticleEmitter") then
    if not hiddenSkinInstances[descendant] then
      hiddenSkinInstances[descendant] = { enabled = descendant.Enabled }
    end

    descendant.Enabled = false
  end
end

local function makeWeld(key17, ...)
  if not key17 or not key17.Parent then
    return
  end

  local temporaryValue385 = (if key17.Name == "SaimaiBat" then "bat" elseif key17.Name == "SaimaiKnife" then "knife" else nil)

  if not temporaryValue385 then
    return
  end

  local temporaryValue386 = (if temporaryValue385 == "bat" then locals.saimaiExecConfig.ClientBatSkin or "default" else locals.saimaiExecConfig.ClientKnifeSkin or "default")
  local weaponSkin = key17:GetAttribute("WeaponSkin") or "default"

  if not locals.saimaiExecConfig.ClientSkinEnabled
    or temporaryValue386 == "default" and weaponSkin == "default" then
    helperFunction65(key17)
    return
  end

  local temporaryValue387 = (weaponScaleUpdateCounts[key17] or 0) + 1
  weaponScaleUpdateCounts[key17] = temporaryValue387

  if not weaponScaleConnections[key17] then
    weaponScaleConnections[key17] = true

    table.insert(list, key17:GetAttributeChangedSignal("WeaponScale"):Connect(function(...)
      if locals.saimaiExecConfig.ClientSkinEnabled and key17.Parent then
        task.defer(function(...)
          if key17.Parent then
            makeWeld(key17)
          end
        end)
      end
    end))

    table.insert(list, key17.DescendantAdded:Connect(function(descendant2, ...)
      if descendant2.Name == "MeshAnchor" and descendant2:IsA("BasePart")
        and locals.saimaiExecConfig.ClientSkinEnabled then
        task.defer(function(...)
          if key17.Parent then
            makeWeld(key17)
          end
        end)

        return
      end

      if locals.saimaiExecConfig.ClientSkinEnabled then
        local temporaryValue388 = (if temporaryValue385 == "bat" then locals.saimaiExecConfig.ClientBatSkin or "default" else locals.saimaiExecConfig.ClientKnifeSkin or "default")
        local weaponSkin2 = key17:GetAttribute("WeaponSkin") or "default"

        if temporaryValue388 ~= "default" or weaponSkin2 ~= "default" then
          helperFunction66(descendant2)
        end
      end
    end))

    table.insert(list, key17.ChildRemoved:Connect(function(child, ...)
      if (child:GetAttribute("SaimaiExecSkinPart") == true or child.Name == "ClientSkinOverlay")
        and locals.saimaiExecConfig.ClientSkinEnabled and key17.Parent then
        local temporaryValue389 = (if temporaryValue385 == "bat" then locals.saimaiExecConfig.ClientBatSkin or "default" else locals.saimaiExecConfig.ClientKnifeSkin or "default")

        if temporaryValue389 ~= "default" then
          local temporaryValue390 = weaponScaleUpdateCounts[key17]

          task.defer(function(...)
            if locals.saimaiExecConfig.ClientSkinEnabled and key17.Parent
              and weaponScaleUpdateCounts[key17] == temporaryValue390 then
              local flag6 = false

              for _, value32 in ipairs(key17:GetChildren()) do
                if value32:GetAttribute("SaimaiExecSkinPart") == true then
                  flag6 = true
                  break
                end
              end

              if not flag6 then
                makeWeld(key17)
              end
            end
          end)
        end
      end
    end))
  end

  task.spawn(function(...)
    local meshAnchor = key17:FindFirstChild("MeshAnchor") or key17:WaitForChild("MeshAnchor", 2)

    if weaponScaleUpdateCounts[key17] ~= temporaryValue387 then
      return
    end

    if not meshAnchor or not meshAnchor:IsA("BasePart") or not key17.Parent then
      return
    end

    task.wait(0.05)

    if weaponScaleUpdateCounts[key17] ~= temporaryValue387 or not key17.Parent or not meshAnchor.Parent then
      return
    end

    local temporaryValue391 = (if temporaryValue385 == "bat" then locals.saimaiExecConfig.ClientBatSkin or "default" else locals.saimaiExecConfig.ClientKnifeSkin or "default")
    local weaponSkin3 = key17:GetAttribute("WeaponSkin") or "default"

    if not locals.saimaiExecConfig.ClientSkinEnabled
      or temporaryValue391 == "default" and weaponSkin3 == "default" then
      helperFunction65(key17)
      return
    end

    local clientSkinOverlay3 = key17:FindFirstChild("ClientSkinOverlay")

    if clientSkinOverlay3 then
      clientSkinOverlay3:Destroy()
    end

    for _, value33 in ipairs(key17:GetChildren()) do
      if value33:GetAttribute("SaimaiExecSkinPart") == true then
        value33:Destroy()
      end
    end

    for _, value34 in ipairs(key17:GetDescendants()) do
      helperFunction66(value34)
    end

    local temporaryValue392 = skinCatalog[temporaryValue385]
    local temporaryValue393 = temporaryValue392 and temporaryValue392.skins[temporaryValue391]

    if not temporaryValue393 then
      return
    end

    local temporaryValue394 = tonumber(key17:GetAttribute("WeaponScale")) or 1
    local scale3 = temporaryValue393.scale or 1
    local temporaryValue395 = scale3 * temporaryValue394
    local model2 = makeModel(temporaryValue385, temporaryValue391, temporaryValue395, false)

    if not model2 then
      return
    end

    local identity = CFrame.identity

    if typeof(temporaryValue393.rotOffsetDeg) == "Vector3" and temporaryValue393.rotOffsetDeg.Magnitude > 0 then
      identity = CFrame.Angles(
        math.rad(temporaryValue393.rotOffsetDeg.X), math.rad(temporaryValue393.rotOffsetDeg.Y),
        math.rad(temporaryValue393.rotOffsetDeg.Z)
      )
    end

    local zero = Vector3.zero

    if typeof(temporaryValue393.center) == "Vector3" and temporaryValue392.baseCenterY then
      local vectorToWorldSpace = identity:VectorToWorldSpace(temporaryValue393.center * scale3)
      zero = (vectorToWorldSpace - Vector3.new(0, temporaryValue392.baseCenterY, 0)) * temporaryValue394
    end

    if typeof(temporaryValue393.posOffset) == "Vector3" then
      zero = zero + temporaryValue393.posOffset * temporaryValue394
    end

    local temporaryValue396 = CFrame.new(zero) * identity
    local cframe = meshAnchor.CFrame
    local list7 = {}

    for _, value35 in ipairs(model2:GetDescendants()) do
      if value35:IsA("BasePart") then
        local c0 = temporaryValue396 * value35.CFrame

        value35.CFrame = cframe * c0
        value35.Parent = key17

        local clientSkinWeld = Instance.new("Weld")
        clientSkinWeld.Name = "ClientSkinWeld"
        clientSkinWeld.Part0 = meshAnchor
        clientSkinWeld.Part1 = value35
        clientSkinWeld.C0 = c0
        clientSkinWeld.C1 = CFrame.identity
        clientSkinWeld.Parent = value35

        table.insert(list7, value35)
      end
    end

    model2:Destroy()

    task.defer(function(...)
      if weaponScaleUpdateCounts[key17] ~= temporaryValue387 or not key17.Parent then
        return
      end

      for _, value36 in ipairs(list7) do
        if value36.Parent == key17 then
          if value36.Transparency >= 0.9 then
            value36.Transparency = 0
          end

          value36.LocalTransparencyModifier = 0
          value36.CastShadow = true

          for _, value37 in ipairs(value36:GetDescendants()) do
            if value37:IsA("Light") then
              value37.Enabled = true
            end
          end
        end
      end
    end)
  end)
end

local function helperFunction67(...)
  local character4 = locals.localPlayer and locals.localPlayer.Character

  if not character4 then
    return
  end

  for _, value38 in ipairs({ "SaimaiBat", "SaimaiKnife" }) do
    local findFirstChild3 = character4:FindFirstChild(value38)

    if findFirstChild3 and findFirstChild3:IsA("Model") then
      makeWeld(findFirstChild3)
    end
  end
end

do
  local function helperFunction68(character5, ...)
    if not character5 then
      return
    end

    helperFunction67()
    temporaryValue98 = nil
    helperFunction15()

    if locals.saimaiExecConfig.AntiHeadCrit then
      task.delay(0.25, function(...)
        if locals.saimaiExecConfig.AntiHeadCrit and locals.localPlayer.Character == character5 then
          now2 = os.clock()
          helperFunction14(true)
        end
      end)
    end

    table.insert(list, character5.ChildAdded:Connect(function(child2, ...)
      if child2:IsA("Model") and (child2.Name == "SaimaiBat" or child2.Name == "SaimaiKnife") then
        makeWeld(child2)
      end
    end))

    table.insert(list, character5:GetAttributeChangedSignal("SaimaiWeapon"):Connect(function(...)
      if locals.saimaiExecConfig.ClientSkinEnabled
        and locals.localPlayer.Character == character5 then
        task.defer(helperFunction67)
      end
    end))

    table.insert(list, character5:GetAttributeChangedSignal("SaimaiDead"):Connect(function(...)
      if locals.saimaiExecConfig.ClientSkinEnabled
        and locals.localPlayer.Character == character5
        and character5:GetAttribute("SaimaiDead") ~= true then
        task.defer(helperFunction67)
      end
    end))
  end

  if locals.localPlayer.Character then
    helperFunction68(locals.localPlayer.Character)
  end

  table.insert(list, locals.localPlayer.CharacterAdded:Connect(helperFunction68))

  table.insert(list, locals.localPlayer:GetAttributeChangedSignal("SaimaiDead"):Connect(function(...)
    if locals.saimaiExecConfig.ClientSkinEnabled
      and locals.localPlayer:GetAttribute("SaimaiDead") ~= true then
      task.defer(helperFunction67)
    end
  end))

  function helperFunction25(instance36, key18, p45, ...)
    if not locals.saimaiExecConfig.ClientSkinEnabled or not instance36 or not instance36.Parent then
      return
    end

    if key18 ~= "bat" and key18 ~= "knife" then
      return
    end

    local temporaryValue397 = (if key18 == "bat" then locals.saimaiExecConfig.ClientBatSkin or "default" else locals.saimaiExecConfig.ClientKnifeSkin or "default")
    local temporaryValue398 = skinCatalog[key18] and skinCatalog[key18].skins[temporaryValue397]

    if not temporaryValue398 or not temporaryValue398.hitFx then
      return
    end

    local humanoid12 = instance36:FindFirstChildOfClass("Humanoid")
    local humanoidRootPart20 = instance36:FindFirstChild("HumanoidRootPart")

    if not humanoid12 or not humanoidRootPart20 then
      return
    end

    local now13 = os.clock()
    local temporaryValue399 = temporaryValue112[humanoid12]

    if temporaryValue399 then
      if temporaryValue399.played then
        return
      end

      temporaryValue399.expireAt = now13 + 2
      temporaryValue399.hitFx = temporaryValue398.hitFx

      if p45 then
        temporaryValue399.played = true

        if humanoidRootPart20 and humanoidRootPart20.Parent then
          helperFunction62(temporaryValue399.hitFx, humanoidRootPart20.Position, true)
        end
      end

      return
    end

    local temporaryValue400 = { expireAt = now13 + 2, hitFx = temporaryValue398.hitFx, played = false }
    temporaryValue112[humanoid12] = temporaryValue400

    local function helperFunction69(...)
      if temporaryValue400.played or not locals.saimaiExecConfig.ClientSkinEnabled then
        return
      end

      if os.clock() > temporaryValue400.expireAt then
        return
      end

      if humanoid12.Health <= 0 or p45 then
        temporaryValue400.played = true

        if humanoidRootPart20 and humanoidRootPart20.Parent then
          helperFunction62(temporaryValue400.hitFx, humanoidRootPart20.Position, true)
        end
      end
    end

    if humanoid12.Health <= 0 or p45 then
      helperFunction69()
      return
    end

    local connect

    connect = humanoid12.HealthChanged:Connect(function(p46, ...)
      if p46 <= 0 then
        helperFunction69()

        if connect then
          connect:Disconnect()
        end
      elseif os.clock() > temporaryValue400.expireAt then
        if connect then
          connect:Disconnect()
        end
      end
    end)

    table.insert(list, connect)

    task.delay(2.1, function(...)
      if connect and connect.Connected then
        connect:Disconnect()
      end
    end)
  end

  local function helperFunction70(...)
    local temporaryValue401 = {
      "6G_CVXQ]", "6!=6O#dgj", "6B;?8CTp@&_:Rhkl>E9", "6o`7U,8)p", "6!Q_;:Yfl", "6^STkm",
      "6=11#@", "6sGWj>!I", "6Wq>b&!0", "6?T/r_EeHh<EW-(-!fLf?2D'fL", "6\"FP('", '6?+L"!K5"m',
      "6iF$pO(a", "6JAB,n9_l;!)a_DOII", "6[?ajU'`F", "6WZGT!@Oe*,F]lUZ", "6,2R`?X:\\,cgf",
      '6Sr#U=A^dt<+"CP4Yn', "6qZ5NfL'9DT", "6k(Wt`aRW+t", "6pR7@`Z/#f@0-Vu@!:", "6[If#JM9",
      "6\\SKiX<j[PV^$fc", "6QtK/`,d`Iu`d", "633eJOsP'", "6^HX@h", "6c>Y/", "6fm/iQ\\^h[",
      '6GV&=q[Y"DOk[4@+HDBPPf_', '6e*""(994EY\\Vh[2:4]p->[', "6+NK=rJ\\hdnbE3,B", "6\\SKb=seXn",
      '6;Fd+J%"', "6#dWU)le:#H", "6TZ=S", '6g"79[U20\\', "605[.4", "6", "65%o%%Hl",
      '61Pg;;3"BHT@H8J!$I3', "6r;B?38X", "6R?dN[=:O]N*=\\:", '6MgI"pSk,', "6T.F8+K-m",
      "6C3HD9^7jT3U9", "6>>2h3,*f",
    }

    for _, value39 in ipairs({ { 1, 46 }, { 1, 6 }, { 7, 46 } }) do
      while value39[1] < value39[2] do
        temporaryValue401[value39[1]], temporaryValue401[value39[2]], value39[1], value39[2] = temporaryValue401[value39[2]], temporaryValue401[value39[1]], value39[1] + 1, value39[2] - 1
      end
    end

    local function helperFunction71(index3, ...)
      return temporaryValue401[index3 - 38203]
    end

    do
      local insert3 = table.insert

      local temporaryValue402 = {
        ["<"] = 37,
        B = 79,
        c = 51,
        ["^"] = 31,
        ["`"] = 68,
        R = 58,
        E = 12,
        ["*"] = 16,
        ["-"] = 43,
        i = 56,
        ["&"] = 52,
        W = 8,
        d = 38,
        N = 39,
        ["="] = 65,
        ["["] = 33,
        b = 44,
        [":"] = 81,
        A = 21,
        U = 57,
        T = 18,
        V = 1,
        g = 4,
        ['"'] = 14,
        ["$"] = 53,
        r = 5,
        u = 67,
        ["]"] = 23,
        [","] = 20,
        ["?"] = 26,
        K = 40,
        D = 83,
        ["/"] = 19,
        j = 34,
        ["."] = 49,
        _ = 63,
        o = 46,
        h = 74,
        ["3"] = 77,
        ["'"] = 13,
        I = 54,
        H = 80,
        J = 70,
        f = 69,
        Q = 64,
        M = 48,
        ["2"] = 62,
        a = 45,
        ["1"] = 75,
        ["%"] = 76,
        ["("] = 3,
        Y = 35,
        p = 73,
        X = 60,
        L = 59,
        G = 78,
        ["9"] = 17,
        ["6"] = 15,
        ["4"] = 28,
        m = 11,
        [">"] = 7,
        ["0"] = 27,
        F = 82,
        [")"] = 71,
        e = 22,
        ["5"] = 50,
        ["\\"] = 30,
        n = 84,
        ["#"] = 10,
        ["!"] = 36,
        Z = 47,
        C = 66,
        q = 42,
        l = 2,
        ["@"] = 25,
        ["+"] = 41,
        O = 9,
        t = 29,
        P = 24,
        S = 55,
        ["7"] = 0,
        [";"] = 72,
        s = 32,
        k = 6,
        ["8"] = 61,
      }

      local temporaryValue403 = {
        P = 28,
        K = 38,
        Y = 63,
        Q = 13,
        v = 31,
        F = 14,
        f = 60,
        z = 8,
        C = 19,
        k = 2,
        ["+"] = 39,
        H = 43,
        R = 35,
        r = 56,
        ["2"] = 23,
        g = 33,
        i = 47,
        ["1"] = 7,
        ["3"] = 55,
        M = 49,
        X = 16,
        U = 5,
        ["0"] = 27,
        e = 46,
        u = 30,
        ["/"] = 32,
        Z = 22,
        c = 42,
        n = 10,
        T = 17,
        V = 58,
        o = 54,
        d = 61,
        O = 37,
        y = 21,
        ["6"] = 59,
        q = 15,
        ["7"] = 6,
        b = 29,
        w = 36,
        j = 26,
        h = 40,
        m = 25,
        ["5"] = 4,
        S = 34,
        I = 50,
        s = 11,
        G = 41,
        x = 48,
        ["9"] = 52,
        ["8"] = 12,
        D = 1,
        N = 0,
        A = 9,
        W = 44,
        B = 45,
        a = 24,
        l = 20,
        ["4"] = 57,
        L = 18,
        t = 3,
        E = 62,
        J = 53,
        p = 51,
      }

      local len3 = string.len
      local floor3 = math.floor
      local char3 = string.char
      local temporaryValue404 = type
      local sub3 = string.sub
      local concat3 = table.concat

      for i9 = 1, #temporaryValue401 do
        local temporaryValue405 = temporaryValue401[i9]

        if temporaryValue404(temporaryValue405) == "string" then
          local temporaryValue406 = sub3(temporaryValue405, 1, 1)

          if temporaryValue406 == "o" then
            temporaryValue405 = sub3(temporaryValue405, 2)
            local temporaryValue407 = len3(temporaryValue405)
            local temporaryValue408 = {}
            local temporaryValue409 = 1
            local temporaryValue410 = 0
            local temporaryValue411 = 0

            while temporaryValue409 <= temporaryValue407 do
              local temporaryValue412 = sub3(temporaryValue405, temporaryValue409, temporaryValue409)
              local temporaryValue413 = temporaryValue403[temporaryValue412]

              if temporaryValue413 then
                temporaryValue410 = temporaryValue410 + temporaryValue413 * 64 ^ (3 - temporaryValue411)
                temporaryValue411 = temporaryValue411 + 1

                if temporaryValue411 == 4 then
                  temporaryValue411 = 0
                  local temporaryValue414 = floor3(temporaryValue410 / 65536)
                  local temporaryValue415 = floor3(temporaryValue410 % 65536 / 256)
                  local temporaryValue416 = temporaryValue410 % 256
                  insert3(temporaryValue408, char3(temporaryValue414, temporaryValue415, temporaryValue416))
                  temporaryValue410 = 0
                end
              elseif temporaryValue412 == "=" then
                insert3(temporaryValue408, char3(floor3(temporaryValue410 / 65536)))

                if temporaryValue409 >= temporaryValue407 or sub3(temporaryValue405, temporaryValue409 + 1, temporaryValue409 + 1) ~= "=" then
                  insert3(temporaryValue408, char3(floor3(temporaryValue410 % 65536 / 256)))
                end

                break
              end

              temporaryValue409 = temporaryValue409 + 1
            end

            temporaryValue401[i9] = concat3(temporaryValue408)
          elseif temporaryValue406 == "6" then
            temporaryValue405 = sub3(temporaryValue405, 2)
            local temporaryValue417 = len3(temporaryValue405)
            local temporaryValue418 = {}
            local temporaryValue419 = 1

            while temporaryValue419 <= temporaryValue417 do
              local temporaryValue420 = temporaryValue417 - temporaryValue419 + 1
              local temporaryValue421 = temporaryValue420 >= 5 and 5 or temporaryValue420
              local temporaryValue422 = 0
              local temporaryValue423 = temporaryValue421 > 1

              for i10 = 0, 4 do
                local temporaryValue424

                if i10 < temporaryValue421 then
                  local temporaryValue425 = sub3(temporaryValue405, temporaryValue419 + i10, temporaryValue419 + i10)
                  temporaryValue424 = temporaryValue402[temporaryValue425]

                  if not temporaryValue424 then
                    temporaryValue423 = false
                    break
                  end
                else
                  temporaryValue424 = 84
                end

                temporaryValue422 = temporaryValue422 * 85 + temporaryValue424
              end

              if temporaryValue423 then
                local temporaryValue426 = floor3(temporaryValue422 / 16777216) % 256
                local temporaryValue427 = floor3(temporaryValue422 / 65536) % 256
                local temporaryValue428 = floor3(temporaryValue422 / 256) % 256
                local temporaryValue429 = temporaryValue422 % 256

                if temporaryValue421 == 5 then
                  insert3(temporaryValue418, char3(temporaryValue426, temporaryValue427, temporaryValue428, temporaryValue429))
                elseif temporaryValue421 == 4 then
                  insert3(temporaryValue418, char3(temporaryValue426, temporaryValue427, temporaryValue428))
                elseif temporaryValue421 == 3 then
                  insert3(temporaryValue418, char3(temporaryValue426, temporaryValue427))
                elseif temporaryValue421 == 2 then
                  insert3(temporaryValue418, char3(temporaryValue426))
                end
              end

              temporaryValue419 = temporaryValue419 + temporaryValue421
            end

            temporaryValue401[i9] = concat3(temporaryValue418)
          end
        end
      end
    end

    local temporaryValue430, helperFunction72

    do
      local temporaryValue431 = 0
      local temporaryValue432 = table[helperFunction71(38211)]
      local temporaryValue433 = math[helperFunction71(38217)]
      local temporaryValue434 = {}
      local temporaryValue435 = string[helperFunction71(38235)]
      local temporaryValue436 = {}
      local temporaryValue437 = math[helperFunction71(38214)]
      local temporaryValue438 = 2

      for i11 = 1, 256 do
        temporaryValue436[i11] = i11
      end

      repeat
        local temporaryValue439 = temporaryValue437(1, #temporaryValue436)
        local temporaryValue440 = temporaryValue432(temporaryValue436, temporaryValue439)
        temporaryValue434[temporaryValue440] = temporaryValue435(temporaryValue440 - 1)
      until #temporaryValue436 == 0

      local temporaryValue441 = {}

      local function helperFunction73(...)
        if #temporaryValue441 == 0 then
          temporaryValue431 = (temporaryValue431 * 93 + 23526401332629) % 35184372088832

          repeat
            temporaryValue438 = temporaryValue438 * 45 % 257
          until temporaryValue438 ~= 1

          local temporaryValue442 = temporaryValue438 % 32
          local temporaryValue443 = 13 - (temporaryValue438 - temporaryValue442) / 32
          local temporaryValue444 = temporaryValue433(temporaryValue431 / 2 ^ temporaryValue443) % 4294967296 / 2 ^ temporaryValue442
          local temporaryValue445 = temporaryValue433(temporaryValue444 % 1 * 4294967296) + temporaryValue433(temporaryValue444)
          local temporaryValue446 = temporaryValue445 % 65536
          local temporaryValue447 = (temporaryValue445 - temporaryValue446) / 65536

          temporaryValue441 = {
            temporaryValue446 % 256, (temporaryValue446 - temporaryValue446 % 256) / 256, temporaryValue447 % 256, (temporaryValue447 - temporaryValue447 % 256) / 256,
          }
        end

        local temporaryValue448 = #temporaryValue441
        local temporaryValue449 = temporaryValue441[temporaryValue448]
        temporaryValue441[temporaryValue448] = nil
        return temporaryValue449
      end

      local temporaryValue450 = {}
      temporaryValue430 = setmetatable({}, { [helperFunction71(38241)] = temporaryValue450, [helperFunction71(38232)] = nil })

      function helperFunction72(p47, key19, ...)
        if temporaryValue450[key19] then
          return key19
        end

        temporaryValue441 = {}
        temporaryValue431 = key19 % 35184372088832
        temporaryValue438 = key19 % 255 + 2
        local temporaryValue451 = #p47
        temporaryValue450[key19] = helperFunction71(38247)
        local temporaryValue452 = 114
        local temporaryValue453 = helperFunction71(38247)

        for i12 = 1, temporaryValue451 do
          temporaryValue452 = (string[helperFunction71(38215)](p47, i12) + helperFunction73() + temporaryValue452) % 256
          temporaryValue453 = temporaryValue453 .. temporaryValue434[temporaryValue452 + 1]
        end

        temporaryValue450[key19] = temporaryValue453
        return key19
      end
    end

    local temporaryValue454 = ({ ... })[5]
    local temporaryValue455 = ({ ... })[4]
    local temporaryValue456 = ({ ... })[3]
    local temporaryValue457 = ({ ... })[6]
    local temporaryValue458 = ({ ... })[2]
    local temporaryValue459 = ({ ... })[1]

    local temporaryValue460 = temporaryValue458[temporaryValue430[helperFunction72(helperFunction71(38212), 31071815397641)]](
      temporaryValue458, temporaryValue430[helperFunction72(helperFunction71(38219), 12243177909386)]
    )

    local temporaryValue461 = temporaryValue460

    if temporaryValue460 then
      local temporaryValue462 = temporaryValue430[helperFunction72(helperFunction71(38205), 9342912733693)]
      temporaryValue461 = temporaryValue460[temporaryValue430[helperFunction72(helperFunction71(38244), 31684940690244)]](temporaryValue460, temporaryValue462)
    end

    if temporaryValue461 then
      local temporaryValue463 = temporaryValue430[helperFunction72(helperFunction71(38222), 29571752291220)]
      local temporaryValue464 = temporaryValue430[helperFunction72(helperFunction71(38223), 35014715703137)]
      local temporaryValue465 = temporaryValue430[helperFunction72(helperFunction71(38237), 25468859571367)]
      local temporaryValue466 = temporaryValue430[helperFunction72(helperFunction71(38234), 25426982362240)]
      local temporaryValue467 = temporaryValue460[temporaryValue464]

      _G[temporaryValue463][temporaryValue466](temporaryValue455, temporaryValue467[temporaryValue465](temporaryValue467, function(p48)
        if not temporaryValue456[temporaryValue430[helperFunction72(helperFunction71(38239), 8735156314055)]]
          or _G[temporaryValue430[helperFunction72(helperFunction71(38220), 20262126569910)]](p48)
            ~= temporaryValue430[helperFunction72(helperFunction71(38204), 11919971756893)] then
          return
        end

        local temporaryValue468 = temporaryValue430[helperFunction72(helperFunction71(38243), 25556909087993)]
        local temporaryValue469 = p48[temporaryValue430[helperFunction72(helperFunction71(38208), 24948078893762)]]
        local temporaryValue470 = temporaryValue430[helperFunction72(helperFunction71(38228), 2400959989948)]
        local temporaryValue471 = temporaryValue430[helperFunction72(helperFunction71(38233), 15115524945661)]
        local env = _G[temporaryValue468](temporaryValue469)
        local env2 = _G[temporaryValue470](p48[temporaryValue471]) or 0

        if (env or 0) ~= temporaryValue454[temporaryValue430[helperFunction72(helperFunction71(38207), 15699658324253)]] or env2 == 0
          or env2 == temporaryValue454[temporaryValue430[helperFunction72(helperFunction71(38206), 22903612068690)]] then
          return
        end

        local temporaryValue472 = temporaryValue430[helperFunction72(helperFunction71(38209), 4654812860655)]
        local temporaryValue473 = temporaryValue430[helperFunction72(helperFunction71(38231), 7421929986816)]
        local temporaryValue474 = temporaryValue430[helperFunction72(helperFunction71(38229), 17078384901665)]
        local temporaryValue475 = temporaryValue430[helperFunction72(helperFunction71(38224), 5759726916852)]
        local temporaryValue476 = _G[temporaryValue472][temporaryValue473](_G[temporaryValue474](p48[temporaryValue475] or temporaryValue430[helperFunction72(helperFunction71(38247), 901970658120)]))

        if temporaryValue476 ~= temporaryValue430[helperFunction72(helperFunction71(38248), 1531202569618)]
          and temporaryValue476 ~= temporaryValue430[helperFunction72(helperFunction71(38236), 13441510355174)] then
          return
        end

        local temporaryValue477 = temporaryValue459[temporaryValue430[helperFunction72(helperFunction71(38238), 12029496765379)]](temporaryValue459, env2)
        local temporaryValue478

        if temporaryValue477 then
          temporaryValue478 = temporaryValue477[temporaryValue430[helperFunction72(helperFunction71(38226), 29068152007103)]]
        else
          temporaryValue478 = nil
        end

        local temporaryValue479 = temporaryValue478

        if temporaryValue479 then
          _G[temporaryValue430[helperFunction72(helperFunction71(38218), 10735598380814)]](temporaryValue457, temporaryValue479, temporaryValue476, true)
        end
      end))
    end
  end

  helperFunction70(locals.players, locals.replicatedStorage, locals.saimaiExecConfig, list, locals.localPlayer, helperFunction25)
end

local function getSbbLibInterface(...)
  local list8 = {}

  if gethui then
    local ok9, hui = pcall(gethui)

    if ok9 and hui then
      table.insert(list8, hui)
    end
  end

  pcall(function(...) table.insert(list8, locals.coreGui) end)
  local playerGui = locals.localPlayer and locals.localPlayer:FindFirstChild("PlayerGui")

  if playerGui then
    table.insert(list8, playerGui)
  end

  for _, value40 in ipairs(list8) do
    local sbbLibInterface = value40:FindFirstChild("SBBLib_Interface")

    if sbbLibInterface then
      return sbbLibInterface
    end
  end

  return nil
end

do
  local function addScale(parent, p49, p50, list9, ...)
    local responsiveModalScale = Instance.new("UIScale")
    responsiveModalScale.Name = "ResponsiveModalScale"
    responsiveModalScale.Parent = parent

    local connect2 = nil

    local function helperFunction74(...)
      local currentCamera5 = locals.workspace.CurrentCamera

      if not currentCamera5 then
        return
      end

      local viewportSize = currentCamera5.ViewportSize

      if viewportSize.X <= 0 or viewportSize.Y <= 0 then
        return
      end

      local temporaryValue480 = (viewportSize.X - 20) / p49
      local temporaryValue481 = (viewportSize.Y - 20) / p50
      responsiveModalScale.Scale = math.clamp(math.min(temporaryValue480, temporaryValue481), 0.36, 1)
    end

    local function helperFunction75(...)
      if connect2 and connect2.Connected then
        connect2:Disconnect()
      end

      local currentCamera6 = locals.workspace.CurrentCamera

      if currentCamera6 then
        connect2 = currentCamera6:GetPropertyChangedSignal("ViewportSize"):Connect(helperFunction74)
        table.insert(list9, connect2)
      end

      helperFunction74()
    end

    table.insert(list9, locals.workspace:GetPropertyChangedSignal("CurrentCamera"):Connect(helperFunction75))
    helperFunction75()
  end

  local function makeTextButton(...)
    if textButtonCleanup then
      pcall(textButtonCleanup)
      textButtonCleanup = nil
    end

    local getLanguage = getGetLanguage()
    local parent2 = getSbbLibInterface()

    if not parent2 then
      saimaiTownWindow:Notify({
        Title = "Bat Moves",
        Content = (if getLanguage then "ไม่พบหน้าต่าง UI" else "UI window not found"),
        Duration = 2,
      })

      return
    end

    local batMoveMode2 = locals.saimaiExecConfig.BatMoveMode or "Single"

    if batMoveMode2 ~= "Single" and batMoveMode2 ~= "Macro" and batMoveMode2 ~= "Percent" then
      batMoveMode2 = "Single"
    end

    local list10 = {}

    if type(locals.saimaiExecConfig.BatMacroList) == "table" then
      for _, value41 in ipairs(locals.saimaiExecConfig.BatMacroList) do
        if batMoveDefinitions[value41] then
          table.insert(list10, value41)
        end
      end
    end

    local temporaryValue482 = {}

    if type(locals.saimaiExecConfig.BatPercentWeights) == "table" then
      for _, value42 in ipairs(list3) do
        local temporaryValue483 = tonumber(locals.saimaiExecConfig.BatPercentWeights[value42]) or 0

        if temporaryValue483 > 0 then
          temporaryValue482[value42] = temporaryValue483
        end
      end
    end

    local batSelectedMove = batMoveDefinitions[locals.saimaiExecConfig.BatSelectedMove]
        and locals.saimaiExecConfig.BatSelectedMove
      or "BatShortM180"

    if batMoveMode2 == "Macro" and #list10 > 0 and batMoveDefinitions[list10[1]] then
      batSelectedMove = list10[1]
    end

    local clip4 = locals.temporaryValue86.getClip(batSelectedMove)
    local now14 = os.clock()
    local list11 = {}

    local batMovePopupBackdrop = Instance.new("TextButton")
    batMovePopupBackdrop.Name = "BatMovePopupBackdrop"
    batMovePopupBackdrop.Size = UDim2.new(1, 0, 1, 0)
    batMovePopupBackdrop.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
    batMovePopupBackdrop.BackgroundTransparency = 0.42
    batMovePopupBackdrop.BorderSizePixel = 0
    batMovePopupBackdrop.Text = ""
    batMovePopupBackdrop.AutoButtonColor = false
    batMovePopupBackdrop.ZIndex = 240
    batMovePopupBackdrop.Parent = parent2

    local batMovePopup = Instance.new("TextButton")
    batMovePopup.Name = "BatMovePopup"
    batMovePopup.Size = UDim2.new(0, 740, 0, 536)
    batMovePopup.Position = UDim2.new(0.5, 0, 0.5, 0)
    batMovePopup.AnchorPoint = Vector2.new(0.5, 0.5)
    batMovePopup.BackgroundColor3 = Color3.fromRGB(10, 12, 18)
    batMovePopup.BorderSizePixel = 0
    batMovePopup.Text = ""
    batMovePopup.AutoButtonColor = false
    batMovePopup.Active = true
    batMovePopup.ZIndex = 245
    batMovePopup.Parent = batMovePopupBackdrop

    addScale(batMovePopup, 740, 536, list11)
    Instance.new("UICorner", batMovePopup).CornerRadius = UDim.new(0, 10)

    local instance37 = Instance.new("UIStroke", batMovePopup)
    instance37.Thickness = 1
    instance37.Color = Color3.fromRGB(36, 41, 58)

    local frame = Instance.new("Frame")
    frame.Size = UDim2.new(1, 0, 0, 48)
    frame.BackgroundColor3 = Color3.fromRGB(14, 16, 24)
    frame.BorderSizePixel = 0
    frame.ZIndex = 246
    frame.Parent = batMovePopup

    Instance.new("UICorner", frame).CornerRadius = UDim.new(0, 10)

    local frame2 = Instance.new("Frame")
    frame2.Size = UDim2.new(1, 0, 0, 12)
    frame2.Position = UDim2.new(0, 0, 1, -12)
    frame2.BackgroundColor3 = Color3.fromRGB(14, 16, 24)
    frame2.BorderSizePixel = 0
    frame2.ZIndex = 246
    frame2.Parent = frame

    local frame3 = Instance.new("Frame")
    frame3.Size = UDim2.new(1, 0, 0, 1)
    frame3.Position = UDim2.new(0, 0, 1, -1)
    frame3.BackgroundColor3 = Color3.fromRGB(30, 35, 48)
    frame3.BorderSizePixel = 0
    frame3.ZIndex = 247
    frame3.Parent = frame

    local textLabel = Instance.new("TextLabel")
    textLabel.Size = UDim2.new(1, -76, 1, 0)
    textLabel.Position = UDim2.new(0, 18, 0, 0)
    textLabel.BackgroundTransparency = 1
    textLabel.Font = Enum.Font.GothamBold
    textLabel.TextSize = 15
    textLabel.TextXAlignment = Enum.TextXAlignment.Left
    textLabel.TextTruncate = Enum.TextTruncate.AtEnd
    textLabel.TextColor3 = Color3.fromRGB(246, 248, 255)
    textLabel.Text = (if getLanguage then "เลือกท่าไม้" else "Bat Move Selector")
    textLabel.ZIndex = 247
    textLabel.Parent = frame

    local textButton = Instance.new("TextButton")
    textButton.Size = UDim2.new(0, 30, 0, 30)
    textButton.Position = UDim2.new(1, -44, 0.5, -15)
    textButton.BackgroundColor3 = Color3.fromRGB(24, 28, 38)
    textButton.Font = Enum.Font.GothamBold
    textButton.TextSize = 13
    textButton.TextColor3 = Color3.fromRGB(205, 212, 230)
    textButton.Text = "X"
    textButton.AutoButtonColor = false
    textButton.ZIndex = 248
    textButton.Parent = frame

    Instance.new("UICorner", textButton).CornerRadius = UDim.new(0, 7)

    local instance38 = Instance.new("UIStroke", textButton)
    instance38.Thickness = 1
    instance38.Color = Color3.fromRGB(46, 52, 70)

    table.insert(list11, textButton.MouseEnter:Connect(function(...)
      textButton.BackgroundColor3 = Color3.fromRGB(62, 24, 34)
      textButton.TextColor3 = Color3.fromRGB(255, 255, 255)
    end))

    table.insert(list11, textButton.MouseLeave:Connect(function(...)
      textButton.BackgroundColor3 = Color3.fromRGB(24, 28, 38)
      textButton.TextColor3 = Color3.fromRGB(205, 212, 230)
    end))

    local frame4 = Instance.new("Frame")
    frame4.Size = UDim2.new(1, -32, 0, 34)
    frame4.Position = UDim2.new(0, 16, 0, 60)
    frame4.BackgroundTransparency = 1
    frame4.ZIndex = 246
    frame4.Parent = batMovePopup

    local frame5 = Instance.new("Frame")
    frame5.Size = UDim2.new(0, 396, 1, 0)
    frame5.Position = UDim2.new(0, 0, 0, 0)
    frame5.BackgroundTransparency = 1
    frame5.ZIndex = 246
    frame5.Parent = frame4

    local instance39 = Instance.new("UIListLayout", frame5)
    instance39.FillDirection = Enum.FillDirection.Horizontal
    instance39.Padding = UDim.new(0, 10)

    local list12 = {
      { id = "Single", text = (if getLanguage then "ท่าเดียว" else "Single") },
      { id = "Macro", text = (if getLanguage then "วนคิว Macro" else "Macro Queue") },
      { id = "Percent", text = (if getLanguage then "สุ่มตาม %" else "Percent") },
    }

    local map6 = {}

    for _, value43 in ipairs(list12) do
      local textButton2 = Instance.new("TextButton")
      textButton2.Size = UDim2.new(0, 125, 1, 0)
      textButton2.BackgroundColor3 = Color3.fromRGB(18, 21, 30)
      textButton2.Font = Enum.Font.GothamBold
      textButton2.TextSize = 12
      textButton2.TextColor3 = Color3.fromRGB(185, 192, 215)
      textButton2.Text = value43.text
      textButton2.AutoButtonColor = false
      textButton2.ZIndex = 247
      textButton2.Parent = frame5

      Instance.new("UICorner", textButton2).CornerRadius = UDim.new(0, 7)

      local instance40 = Instance.new("UIStroke", textButton2)
      instance40.Thickness = 1
      instance40.Color = Color3.fromRGB(34, 39, 54)

      map6[value43.id] = { btn = textButton2, stroke = instance40 }
    end

    local textButton3 = Instance.new("TextButton")
    textButton3.Size = UDim2.new(0, 226, 1, 0)
    textButton3.Position = UDim2.new(1, -226, 0, 0)
    textButton3.BackgroundColor3 = Color3.fromRGB(20, 23, 33)
    textButton3.Font = Enum.Font.GothamBold
    textButton3.TextSize = 11
    textButton3.TextColor3 = Color3.fromRGB(185, 192, 215)
    textButton3.Text = ""
    textButton3.AutoButtonColor = false
    textButton3.ZIndex = 247
    textButton3.Parent = frame4

    Instance.new("UICorner", textButton3).CornerRadius = UDim.new(0, 7)

    local instance41 = Instance.new("UIStroke", textButton3)
    instance41.Thickness = 1
    instance41.Color = Color3.fromRGB(40, 46, 64)

    local function helperFunction76(...)
      local temporaryValue484 = locals.saimaiExecConfig.BatAntiHealM90 == true

      textButton3.BackgroundColor3 = (if temporaryValue484 then Color3.fromRGB(44, 18, 27) else Color3.fromRGB(20, 23, 33))
      textButton3.TextColor3 = (if temporaryValue484 then Color3.fromRGB(255, 155, 172) else Color3.fromRGB(185, 192, 215))

      instance41.Color = (if temporaryValue484 then Color3.fromRGB(210, 42, 72) else Color3.fromRGB(40, 46, 64))
      textButton3.Text = (if getLanguage then (if temporaryValue484 then "กันปั๊ม/ชุบ -90°: เปิด" else "กันปั๊ม/ชุบ -90°: ปิด") elseif temporaryValue484 then "Anti-Heal -90°: ON" else "Anti-Heal -90°: OFF")
    end

    helperFunction76()

    temporaryValue358 = helperFunction76

    table.insert(list11, textButton3.MouseButton1Click:Connect(function(...)
      locals.saimaiExecConfig.BatAntiHealM90 = not (locals.saimaiExecConfig.BatAntiHealM90 == true)
      pcall(closeReviveToggle.Set, locals.saimaiExecConfig.BatAntiHealM90, false)
      helperFunction76()

      if saimaiTownWindow.TriggerAutoSave then
        pcall(saimaiTownWindow.TriggerAutoSave)
      end
    end))

    local scrollingFrame = Instance.new("ScrollingFrame")
    scrollingFrame.Size = UDim2.new(0, 294, 1, -124)
    scrollingFrame.Position = UDim2.new(0, 16, 0, 108)
    scrollingFrame.BackgroundTransparency = 1
    scrollingFrame.ScrollBarThickness = 4
    scrollingFrame.ScrollBarImageColor3 = Color3.fromRGB(64, 70, 92)
    scrollingFrame.AutomaticCanvasSize = Enum.AutomaticSize.Y
    scrollingFrame.CanvasSize = UDim2.new(0, 0, 0, 0)
    scrollingFrame.ZIndex = 246
    scrollingFrame.Parent = batMovePopup

    local instance42 = Instance.new("UIListLayout", scrollingFrame)
    instance42.Padding = UDim.new(0, 8)

    local instance43 = Instance.new("UIPadding", scrollingFrame)
    instance43.PaddingTop = UDim.new(0, 2)
    instance43.PaddingLeft = UDim.new(0, 2)
    instance43.PaddingRight = UDim.new(0, 8)
    instance43.PaddingBottom = UDim.new(0, 2)

    local frame6 = Instance.new("Frame")
    frame6.Size = UDim2.new(1, -342, 1, -124)
    frame6.Position = UDim2.new(0, 326, 0, 108)
    frame6.BackgroundColor3 = Color3.fromRGB(15, 17, 25)
    frame6.BorderSizePixel = 0
    frame6.ZIndex = 246
    frame6.Parent = batMovePopup

    Instance.new("UICorner", frame6).CornerRadius = UDim.new(0, 10)

    local instance44 = Instance.new("UIStroke", frame6)
    instance44.Thickness = 1
    instance44.Color = Color3.fromRGB(30, 34, 48)

    local viewportFrame = Instance.new("ViewportFrame")
    viewportFrame.Size = UDim2.new(1, -24, 0, 150)
    viewportFrame.Position = UDim2.new(0, 12, 0, 12)
    viewportFrame.BackgroundColor3 = Color3.fromRGB(9, 11, 16)
    viewportFrame.BorderSizePixel = 0
    viewportFrame.LightColor = Color3.fromRGB(255, 255, 255)
    viewportFrame.Ambient = Color3.fromRGB(175, 180, 195)
    viewportFrame.ZIndex = 247
    viewportFrame.Parent = frame6

    Instance.new("UICorner", viewportFrame).CornerRadius = UDim.new(0, 8)

    local instance45 = Instance.new("UIStroke", viewportFrame)
    instance45.Thickness = 1
    instance45.Color = Color3.fromRGB(28, 32, 46)

    local worldModel = Instance.new("WorldModel")
    worldModel.Parent = viewportFrame

    local camera = Instance.new("Camera")
    camera.FieldOfView = 42
    camera.CFrame = CFrame.lookAt(Vector3.new(4.8, 2.5, -6.8), Vector3.new(0, 0.35, 0))
    camera.Parent = viewportFrame

    viewportFrame.CurrentCamera = camera

    local textLabel2 = Instance.new("TextLabel")
    textLabel2.Size = UDim2.new(1, -28, 0, 40)
    textLabel2.Position = UDim2.new(0, 14, 0, 170)
    textLabel2.BackgroundTransparency = 1
    textLabel2.Font = Enum.Font.GothamMedium
    textLabel2.TextSize = 12
    textLabel2.TextWrapped = true
    textLabel2.TextXAlignment = Enum.TextXAlignment.Left
    textLabel2.TextYAlignment = Enum.TextYAlignment.Top
    textLabel2.TextColor3 = Color3.fromRGB(218, 222, 236)
    textLabel2.ZIndex = 247
    textLabel2.Parent = frame6

    local frame7 = Instance.new("Frame")
    frame7.Size = UDim2.new(1, -24, 0, 134)
    frame7.Position = UDim2.new(0, 12, 0, 218)
    frame7.BackgroundColor3 = Color3.fromRGB(11, 13, 20)
    frame7.BorderSizePixel = 0
    frame7.ZIndex = 247
    frame7.Parent = frame6

    Instance.new("UICorner", frame7).CornerRadius = UDim.new(0, 8)

    local instance46 = Instance.new("UIStroke", frame7)
    instance46.Thickness = 1
    instance46.Color = Color3.fromRGB(30, 34, 48)

    local textLabel3 = Instance.new("TextLabel")
    textLabel3.Size = UDim2.new(1, -28, 1, -16)
    textLabel3.Position = UDim2.new(0, 14, 0, 8)
    textLabel3.BackgroundTransparency = 1
    textLabel3.Font = Enum.Font.GothamMedium
    textLabel3.TextSize = 12
    textLabel3.TextWrapped = true
    textLabel3.TextXAlignment = Enum.TextXAlignment.Left
    textLabel3.TextYAlignment = Enum.TextYAlignment.Center
    textLabel3.TextColor3 = Color3.fromRGB(168, 175, 198)

    textLabel3.Text = (if getLanguage then "เลือกท่าฝั่งซ้ายแล้วกด ใช้ท่านี้ เพื่อฟาดท่าเดียวทุกครั้ง\nสลับแท็บด้านบนเพื่อตั้งคิว Macro หรือสุ่มแบบเปอร์เซ็นต์" else [[
Pick a move on the left and press Apply Move to swing it on every click.
Switch tabs above to configure a Macro queue or Percent weights.]])

    textLabel3.ZIndex = 248
    textLabel3.Parent = frame7

    local frame8 = Instance.new("Frame")
    frame8.Size = UDim2.new(1, -20, 1, -20)
    frame8.Position = UDim2.new(0, 10, 0, 10)
    frame8.BackgroundTransparency = 1
    frame8.ZIndex = 248
    frame8.Parent = frame7

    local textLabel4 = Instance.new("TextLabel")
    textLabel4.Size = UDim2.new(1, -184, 0, 26)
    textLabel4.Position = UDim2.new(0, 2, 0, 0)
    textLabel4.BackgroundTransparency = 1
    textLabel4.Font = Enum.Font.GothamBold
    textLabel4.TextSize = 11
    textLabel4.TextXAlignment = Enum.TextXAlignment.Left
    textLabel4.TextColor3 = Color3.fromRGB(235, 238, 250)
    textLabel4.Text = (if getLanguage then "คิว Macro (0 ท่า)" else "Macro Queue (0)")
    textLabel4.ZIndex = 249
    textLabel4.Parent = frame8

    local textButton4 = Instance.new("TextButton")
    textButton4.Size = UDim2.new(0, 92, 0, 26)
    textButton4.Position = UDim2.new(1, -172, 0, 0)
    textButton4.BackgroundColor3 = Color3.fromRGB(44, 18, 27)
    textButton4.Font = Enum.Font.GothamBold
    textButton4.TextSize = 11
    textButton4.TextColor3 = Color3.fromRGB(255, 148, 168)
    textButton4.Text = (if getLanguage then "+ เพิ่มท่านี้" else "+ Add Move")
    textButton4.AutoButtonColor = false
    textButton4.ZIndex = 249
    textButton4.Parent = frame8

    Instance.new("UICorner", textButton4).CornerRadius = UDim.new(0, 6)

    local textButton5 = Instance.new("TextButton")
    textButton5.Size = UDim2.new(0, 70, 0, 26)
    textButton5.Position = UDim2.new(1, -70, 0, 0)
    textButton5.BackgroundColor3 = Color3.fromRGB(26, 29, 42)
    textButton5.Font = Enum.Font.GothamBold
    textButton5.TextSize = 11
    textButton5.TextColor3 = Color3.fromRGB(195, 202, 220)
    textButton5.Text = (if getLanguage then "ล้างคิว" else "Clear")
    textButton5.AutoButtonColor = false
    textButton5.ZIndex = 249
    textButton5.Parent = frame8

    Instance.new("UICorner", textButton5).CornerRadius = UDim.new(0, 6)

    local scrollingFrame2 = Instance.new("ScrollingFrame")
    scrollingFrame2.Size = UDim2.new(1, 0, 1, -34)
    scrollingFrame2.Position = UDim2.new(0, 0, 0, 34)
    scrollingFrame2.BackgroundTransparency = 1
    scrollingFrame2.ScrollBarThickness = 4
    scrollingFrame2.ScrollBarImageColor3 = Color3.fromRGB(64, 70, 92)
    scrollingFrame2.AutomaticCanvasSize = Enum.AutomaticSize.Y
    scrollingFrame2.CanvasSize = UDim2.new(0, 0, 0, 0)
    scrollingFrame2.ZIndex = 248
    scrollingFrame2.Parent = frame8

    local instance47 = Instance.new("UIListLayout", scrollingFrame2)
    instance47.Padding = UDim.new(0, 5)

    local frame9 = Instance.new("Frame")
    frame9.Size = UDim2.new(1, -20, 1, -20)
    frame9.Position = UDim2.new(0, 10, 0, 10)
    frame9.BackgroundTransparency = 1
    frame9.ZIndex = 248
    frame9.Parent = frame7

    local textLabel5 = Instance.new("TextLabel")
    textLabel5.Size = UDim2.new(0.55, 0, 0, 20)
    textLabel5.Position = UDim2.new(0, 2, 0, 0)
    textLabel5.BackgroundTransparency = 1
    textLabel5.Font = Enum.Font.GothamBold
    textLabel5.TextSize = 11
    textLabel5.TextXAlignment = Enum.TextXAlignment.Left
    textLabel5.TextColor3 = Color3.fromRGB(220, 225, 240)
    textLabel5.Text = (if getLanguage then "น้ำหนักสุ่ม (%)" else "Move Weight (%)")
    textLabel5.ZIndex = 249
    textLabel5.Parent = frame9

    local textLabel6 = Instance.new("TextLabel")
    textLabel6.Size = UDim2.new(0.45, -2, 0, 20)
    textLabel6.Position = UDim2.new(0.55, 0, 0, 0)
    textLabel6.BackgroundTransparency = 1
    textLabel6.Font = Enum.Font.GothamBold
    textLabel6.TextSize = 11
    textLabel6.TextXAlignment = Enum.TextXAlignment.Right
    textLabel6.TextColor3 = Color3.fromRGB(160, 235, 180)
    textLabel6.Text = (if getLanguage then "รวม 0%" else "Total 0%")
    textLabel6.ZIndex = 249
    textLabel6.Parent = frame9

    local function makeTextButton2(text, p51, p52, ...)
      local textButton6 = Instance.new("TextButton")
      textButton6.Size = UDim2.new(0, p52, 0, 26)
      textButton6.Position = UDim2.new(0, p51, 0, 26)
      textButton6.BackgroundColor3 = Color3.fromRGB(24, 28, 40)
      textButton6.Font = Enum.Font.GothamBold
      textButton6.TextSize = 11
      textButton6.TextColor3 = Color3.fromRGB(230, 235, 248)
      textButton6.Text = text
      textButton6.AutoButtonColor = false
      textButton6.ZIndex = 249
      textButton6.Parent = frame9

      Instance.new("UICorner", textButton6).CornerRadius = UDim.new(0, 6)

      local instance48 = Instance.new("UIStroke", textButton6)
      instance48.Thickness = 1
      instance48.Color = Color3.fromRGB(40, 45, 62)

      return textButton6
    end

    local textButton7 = makeTextButton2("-10", 0, 42)
    local textButton8 = makeTextButton2("-5", 50, 38)

    local textBox = Instance.new("TextBox")
    textBox.Size = UDim2.new(0, 54, 0, 26)
    textBox.Position = UDim2.new(0, 96, 0, 26)
    textBox.BackgroundColor3 = Color3.fromRGB(18, 21, 31)
    textBox.Font = Enum.Font.GothamBold
    textBox.TextSize = 12
    textBox.TextColor3 = Color3.fromRGB(255, 120, 140)
    textBox.PlaceholderText = "0"
    textBox.Text = "0"
    textBox.ClearTextOnFocus = false
    textBox.ZIndex = 249
    textBox.Parent = frame9

    Instance.new("UICorner", textBox).CornerRadius = UDim.new(0, 6)

    local instance49 = Instance.new("UIStroke", textBox)
    instance49.Thickness = 1
    instance49.Color = Color3.fromRGB(52, 58, 78)

    local textButton9 = makeTextButton2("+5", 158, 38)
    local textButton10 = makeTextButton2("+10", 204, 42)

    local textButton11 = Instance.new("TextButton")
    textButton11.Size = UDim2.new(0, 76, 0, 26)
    textButton11.Position = UDim2.new(1, -76, 0, 26)
    textButton11.BackgroundColor3 = Color3.fromRGB(38, 20, 28)
    textButton11.Font = Enum.Font.GothamBold
    textButton11.TextSize = 11
    textButton11.TextColor3 = Color3.fromRGB(255, 140, 158)
    textButton11.Text = (if getLanguage then "ล้าง %" else "Clear %")
    textButton11.AutoButtonColor = false
    textButton11.ZIndex = 249
    textButton11.Parent = frame9

    Instance.new("UICorner", textButton11).CornerRadius = UDim.new(0, 6)

    local scrollingFrame3 = Instance.new("ScrollingFrame")
    scrollingFrame3.Size = UDim2.new(1, 0, 1, -58)
    scrollingFrame3.Position = UDim2.new(0, 0, 0, 58)
    scrollingFrame3.BackgroundTransparency = 1
    scrollingFrame3.ScrollBarThickness = 4
    scrollingFrame3.ScrollBarImageColor3 = Color3.fromRGB(64, 70, 92)
    scrollingFrame3.AutomaticCanvasSize = Enum.AutomaticSize.Y
    scrollingFrame3.CanvasSize = UDim2.new(0, 0, 0, 0)
    scrollingFrame3.ZIndex = 248
    scrollingFrame3.Parent = frame9

    local instance50 = Instance.new("UIListLayout", scrollingFrame3)
    instance50.Padding = UDim.new(0, 5)

    local frame10 = Instance.new("Frame")
    frame10.Size = UDim2.new(1, -24, 0, 36)
    frame10.Position = UDim2.new(0, 12, 1, -48)
    frame10.BackgroundTransparency = 1
    frame10.ZIndex = 247
    frame10.Parent = frame6

    local textButton12 = Instance.new("TextButton")
    textButton12.Size = UDim2.new(0.44, -7, 1, 0)
    textButton12.Position = UDim2.new(0, 0, 0, 0)
    textButton12.BackgroundColor3 = Color3.fromRGB(26, 30, 44)
    textButton12.Font = Enum.Font.GothamBold
    textButton12.TextSize = 12
    textButton12.TextColor3 = Color3.fromRGB(232, 236, 248)
    textButton12.Text = (if getLanguage then "ลองเล่นบนตัวจริง" else "Test on Character")
    textButton12.AutoButtonColor = false
    textButton12.ZIndex = 248
    textButton12.Parent = frame10

    Instance.new("UICorner", textButton12).CornerRadius = UDim.new(0, 8)

    local instance51 = Instance.new("UIStroke", textButton12)
    instance51.Thickness = 1
    instance51.Color = Color3.fromRGB(44, 50, 68)

    local textButton13 = Instance.new("TextButton")
    textButton13.Size = UDim2.new(0.56, -7, 1, 0)
    textButton13.Position = UDim2.new(0.44, 7, 0, 0)
    textButton13.BackgroundColor3 = Color3.fromRGB(225, 38, 68)
    textButton13.Font = Enum.Font.GothamBold
    textButton13.TextSize = 13
    textButton13.TextColor3 = Color3.fromRGB(255, 255, 255)
    textButton13.Text = (if getLanguage then "ใช้ท่านี้" else "Apply Move")
    textButton13.AutoButtonColor = false
    textButton13.ZIndex = 248
    textButton13.Parent = frame10

    Instance.new("UICorner", textButton13).CornerRadius = UDim.new(0, 8)
    local instance52 = nil
    local humanoidRootPart21 = nil
    local temporaryValue485 = {}
    local temporaryValue486 = {}
    local list13 = {}
    local list14 = {}
    local cframe2 = CFrame.new(0, 0, 0)

    local function makeModel2(parent3, rightHand, ...)
      local previewBatFallback = Instance.new("Model")
      previewBatFallback.Name = "PreviewBatFallback"
      previewBatFallback.Parent = parent3

      local cframe3 = CFrame.new(
        -0.031, -0.23, -0.175, -0.2588, -0.9659, 0, -0.0842, 0.0226, 0.9962, -0.9623, 0.2578,
        -0.0872
      )

      local grip = Instance.new("Part")
      grip.Name = "Grip"
      grip.Shape = Enum.PartType.Cylinder
      grip.Size = Vector3.new(1.1, 0.14, 0.14)
      grip.Color = Color3.fromRGB(28, 30, 38)
      grip.Material = Enum.Material.SmoothPlastic
      grip.Anchored = true
      grip.CanCollide = false
      grip.Parent = previewBatFallback

      local barrel = Instance.new("Part")
      barrel.Name = "Barrel"
      barrel.Shape = Enum.PartType.Cylinder
      barrel.Size = Vector3.new(2.25, 0.22, 0.22)
      barrel.Color = Color3.fromRGB(196, 150, 96)
      barrel.Material = Enum.Material.Wood
      barrel.Anchored = true
      barrel.CanCollide = false
      barrel.Parent = previewBatFallback

      local relToRightHand = cframe3 * CFrame.new(0.42, 0, 0)
      local relToRightHand2 = cframe3 * CFrame.new(2.05, 0, 0)

      table.insert(list14, { part = grip, relToRightHand = relToRightHand })
      table.insert(list14, { part = barrel, relToRightHand = relToRightHand2 })

      if rightHand then
        grip.CFrame = rightHand.CFrame * relToRightHand
        barrel.CFrame = rightHand.CFrame * relToRightHand2
      end
    end

    local function helperFunction77(...)
      local character6 = locals.localPlayer.Character

      if not character6 then
        return
      end

      local archivable = character6.Archivable
      character6.Archivable = true
      local ok10, result4 = pcall(function(...) return character6:Clone() end)
      character6.Archivable = archivable

      if not ok10 or not result4 then
        return
      end

      local temporaryValue487 = {}
      local seen5 = { HumanoidRootPart = true }

      for index4, value44 in ipairs(locals.temporaryValue85.JointOrder) do
        temporaryValue487[value44] = index4
        seen5[value44] = true
      end

      local rightHand2 = result4:FindFirstChild("RightHand")
      local saimaiBat2 = result4:FindFirstChild("SaimaiBat")

      if saimaiBat2 and rightHand2 and rightHand2:IsA("BasePart") then
        local findFirstChild4 = saimaiBat2:FindFirstChild("HandWeld", true)
        local handle2 = saimaiBat2:FindFirstChild("Handle")
        local temporaryValue488 = nil

        if findFirstChild4 and findFirstChild4:IsA("Weld")
          and findFirstChild4.Part0 == rightHand2 and findFirstChild4.Part1 == handle2 then
          temporaryValue488 = findFirstChild4.C0 * findFirstChild4.C1:Inverse()
        end

        for _, value45 in ipairs(saimaiBat2:GetDescendants()) do
          if value45:IsA("BasePart") then
            local relToRightHand3

            if temporaryValue488 and handle2 then
              relToRightHand3 = temporaryValue488 * (handle2.CFrame:Inverse() * value45.CFrame)
            else
              relToRightHand3 = rightHand2.CFrame:Inverse() * value45.CFrame
            end

            table.insert(list14, { part = value45, relToRightHand = relToRightHand3 })
          end
        end
      end

      for _, value46 in ipairs(result4:GetDescendants()) do
        if value46:IsA("AnimationConstraint") and value46.Attachment0 and value46.Attachment1
          and value46.Attachment0.Parent and value46.Attachment1.Parent then
          local temporaryValue489 = temporaryValue487[value46.Attachment1.Parent.Name]

          if temporaryValue489 and not temporaryValue486[temporaryValue489] then
            temporaryValue486[temporaryValue489] = {
              kind = "AC",
              part = value46.Attachment1.Parent,
              parentName = value46.Attachment0.Parent.Name,
              a0Cf = value46.Attachment0.CFrame,
              a1CfInv = value46.Attachment1.CFrame:Inverse(),
            }
          end
        elseif value46:IsA("Motor6D") and value46.Part0 and value46.Part1 then
          local temporaryValue490 = temporaryValue487[value46.Part1.Name]

          if temporaryValue490 and not temporaryValue486[temporaryValue490] then
            temporaryValue486[temporaryValue490] = {
              kind = "M6D",
              part = value46.Part1,
              parentName = value46.Part0.Name,
              c0 = value46.C0,
              c1Inv = value46.C1:Inverse(),
            }
          end
        elseif value46:IsA("RigidConstraint") and value46.Attachment0
          and value46.Attachment1 and value46.Attachment0.Parent and value46.Attachment1.Parent then
          local parent4 = value46.Attachment0.Parent
          local parent5 = value46.Attachment1.Parent

          if seen5[parent5.Name] and parent4:IsA("BasePart") then
            table.insert(list13, {
              part = parent4,
              limbName = parent5.Name,
              limbAttCf = value46.Attachment1.CFrame,
              accAttInv = value46.Attachment0.CFrame:Inverse(),
            })
          elseif seen5[parent4.Name] and parent5:IsA("BasePart") then
            table.insert(list13, {
              part = parent5,
              limbName = parent4.Name,
              limbAttCf = value46.Attachment0.CFrame,
              accAttInv = value46.Attachment1.CFrame:Inverse(),
            })
          end
        end
      end

      for _, value47 in ipairs(result4:GetDescendants()) do
        if value47:IsA("Script") or value47:IsA("LocalScript") or value47:IsA("Animator") then
          value47:Destroy()
        elseif value47:IsA("BasePart") then
          value47.Anchored = true
          value47.CanCollide = false
        end
      end

      result4.Parent = worldModel
      result4:PivotTo(cframe2)

      instance52 = result4
      humanoidRootPart21 = result4:FindFirstChild("HumanoidRootPart")

      for _, value48 in ipairs(locals.temporaryValue85.JointOrder) do
        local findFirstChild5 = result4:FindFirstChild(value48)

        if findFirstChild5 and findFirstChild5:IsA("BasePart") then
          temporaryValue485[value48] = findFirstChild5
        end
      end

      if #list14 == 0 then
        makeModel2(result4, temporaryValue485.RightHand)
      end
    end

    helperFunction77()

    local map7 = {}
    local helperFunction78

    local function helperFunction79(key20, ...)
      if not batMoveDefinitions[key20] then
        return
      end

      batSelectedMove = key20
      clip4 = locals.temporaryValue86.getClip(key20)
      now14 = os.clock()

      if helperFunction78 then
        helperFunction78()
      end
    end

    local function makeTextButton3(...)
      for _, value49 in ipairs(scrollingFrame2:GetChildren()) do
        if not value49:IsA("UIListLayout") then
          value49:Destroy()
        end
      end

      textLabel4.Text = (if getLanguage then string.format("คิว Macro (%d ท่า)", #list10) else string.format("Macro Queue (%d)", #list10))

      if #list10 == 0 then
        local textLabel7 = Instance.new("TextLabel")
        textLabel7.Size = UDim2.new(1, -6, 0, 40)
        textLabel7.BackgroundTransparency = 1
        textLabel7.Font = Enum.Font.GothamMedium
        textLabel7.TextSize = 11
        textLabel7.TextColor3 = Color3.fromRGB(138, 144, 165)
        textLabel7.Text = (if getLanguage then "ยังไม่มีท่าในคิว กด + คิว ทางซ้ายหรือ + เพิ่มท่านี้" else "Queue empty. Press + Queue on the left or + Add Move")
        textLabel7.ZIndex = 249
        textLabel7.Parent = scrollingFrame2

        return
      end

      for index5, value50 in ipairs(list10) do
        local temporaryValue491 = batMoveDefinitions[value50]

        local frame11 = Instance.new("Frame")
        frame11.Size = UDim2.new(1, -6, 0, 26)
        frame11.BackgroundColor3 = Color3.fromRGB(19, 22, 31)
        frame11.ZIndex = 249
        frame11.Parent = scrollingFrame2

        Instance.new("UICorner", frame11).CornerRadius = UDim.new(0, 6)

        local textButton14 = Instance.new("TextButton")
        textButton14.Size = UDim2.new(1, -108, 1, 0)
        textButton14.Position = UDim2.new(0, 8, 0, 0)
        textButton14.BackgroundTransparency = 1
        textButton14.Font = Enum.Font.GothamMedium
        textButton14.TextSize = 11
        textButton14.TextXAlignment = Enum.TextXAlignment.Left
        textButton14.TextTruncate = Enum.TextTruncate.AtEnd
        textButton14.TextColor3 = (if value50 == batSelectedMove then Color3.fromRGB(255, 148, 168) else Color3.fromRGB(224, 228, 242))

        local temporaryValue492 = (if getLanguage then temporaryValue491 and temporaryValue491.label or value50 else temporaryValue491 and (temporaryValue491.labelEn or temporaryValue491.label) or value50)

        textButton14.Text = string.format("%d. %s", index5, temporaryValue492)
        textButton14.ZIndex = 250
        textButton14.Parent = frame11
        textButton14.MouseButton1Click:Connect(function(...) helperFunction79(value50) end)

        local textButton15 = Instance.new("TextButton")
        textButton15.Size = UDim2.new(0, 24, 0, 20)
        textButton15.Position = UDim2.new(1, -90, 0.5, -10)
        textButton15.BackgroundColor3 = Color3.fromRGB(28, 32, 46)
        textButton15.Font = Enum.Font.GothamBold
        textButton15.TextSize = 11
        textButton15.TextColor3 = (if index5 > 1 then Color3.fromRGB(225, 230, 245) else Color3.fromRGB(85, 90, 110))
        textButton15.Text = "^"
        textButton15.AutoButtonColor = false
        textButton15.ZIndex = 250
        textButton15.Parent = frame11

        Instance.new("UICorner", textButton15).CornerRadius = UDim.new(0, 4)

        textButton15.MouseButton1Click:Connect(function(...)
          if index5 > 1 then
            list10[index5], list10[index5 - 1] = list10[index5 - 1], list10[index5]
            helperFunction78()
          end
        end)

        local textButton16 = Instance.new("TextButton")
        textButton16.Size = UDim2.new(0, 24, 0, 20)
        textButton16.Position = UDim2.new(1, -60, 0.5, -10)
        textButton16.BackgroundColor3 = Color3.fromRGB(28, 32, 46)
        textButton16.Font = Enum.Font.GothamBold
        textButton16.TextSize = 10
        textButton16.TextColor3 = (if index5 < #list10 then Color3.fromRGB(225, 230, 245) else Color3.fromRGB(85, 90, 110))
        textButton16.Text = "v"
        textButton16.AutoButtonColor = false
        textButton16.ZIndex = 250
        textButton16.Parent = frame11

        Instance.new("UICorner", textButton16).CornerRadius = UDim.new(0, 4)

        textButton16.MouseButton1Click:Connect(function(...)
          if index5 < #list10 then
            list10[index5], list10[index5 + 1] = list10[index5 + 1], list10[index5]
            helperFunction78()
          end
        end)

        local textButton17 = Instance.new("TextButton")
        textButton17.Size = UDim2.new(0, 24, 0, 20)
        textButton17.Position = UDim2.new(1, -30, 0.5, -10)
        textButton17.BackgroundColor3 = Color3.fromRGB(50, 21, 31)
        textButton17.Font = Enum.Font.GothamBold
        textButton17.TextSize = 11
        textButton17.TextColor3 = Color3.fromRGB(255, 138, 155)
        textButton17.Text = "X"
        textButton17.AutoButtonColor = false
        textButton17.ZIndex = 250
        textButton17.Parent = frame11

        Instance.new("UICorner", textButton17).CornerRadius = UDim.new(0, 4)

        textButton17.MouseButton1Click:Connect(function(...)
          table.remove(list10, index5)
          helperFunction78()
        end)
      end
    end

    local function getTotal(...)
      local total2 = 0

      for _, value51 in ipairs(list3) do
        total2 = total2 + (tonumber(temporaryValue482[value51]) or 0)
      end

      return total2
    end

    local function makeTextButton4(...)
      for _, value52 in ipairs(scrollingFrame3:GetChildren()) do
        if not value52:IsA("UIListLayout") then
          value52:Destroy()
        end
      end

      local total3 = getTotal()

      textLabel6.Text = (if getLanguage then (if total3 == 100 then "รวม 100%" else string.format("รวม %d%%", total3)) elseif total3 == 100 then "Total 100%" else string.format("Total %d%%", total3))
      textLabel6.TextColor3 = (if total3 == 100 then Color3.fromRGB(130, 235, 165) elseif total3 > 0 then Color3.fromRGB(255, 205, 110) else Color3.fromRGB(255, 115, 135))

      local temporaryValue493 = tonumber(temporaryValue482[batSelectedMove]) or 0

      if not textBox:IsFocused() then
        textBox.Text = tostring(temporaryValue493)
      end

      local count4 = 0

      for _, value53 in ipairs(list3) do
        local temporaryValue494 = tonumber(temporaryValue482[value53]) or 0

        if temporaryValue494 > 0 then
          count4 = count4 + 1
          local temporaryValue495 = total3 > 0 and math.floor(temporaryValue494 / total3 * 1000 + 0.5) / 10 or 0

          local frame12 = Instance.new("Frame")
          frame12.Size = UDim2.new(1, -6, 0, 26)
          frame12.BackgroundColor3 = Color3.fromRGB(19, 22, 31)
          frame12.ZIndex = 249
          frame12.Parent = scrollingFrame3

          Instance.new("UICorner", frame12).CornerRadius = UDim.new(0, 6)

          local textButton18 = Instance.new("TextButton")
          textButton18.Size = UDim2.new(1, -44, 1, 0)
          textButton18.Position = UDim2.new(0, 8, 0, 0)
          textButton18.BackgroundTransparency = 1
          textButton18.Font = Enum.Font.GothamMedium
          textButton18.TextSize = 11
          textButton18.TextXAlignment = Enum.TextXAlignment.Left
          textButton18.TextTruncate = Enum.TextTruncate.AtEnd
          textButton18.TextColor3 = (if value53 == batSelectedMove then Color3.fromRGB(255, 148, 168) else Color3.fromRGB(224, 228, 242))

          local temporaryValue496 = (if total3 == 100 then temporaryValue494 .. "%" else string.format(
            (if getLanguage then "%d%% (จริง %.1f%%)" else "%d%% (Eff. %.1f%%)"), temporaryValue494,
            temporaryValue495
          ))

          textButton18.Text = string.format("%s - %s", value53, temporaryValue496)
          textButton18.ZIndex = 250
          textButton18.Parent = frame12
          textButton18.MouseButton1Click:Connect(function(...) helperFunction79(value53) end)

          local textButton19 = Instance.new("TextButton")
          textButton19.Size = UDim2.new(0, 24, 0, 20)
          textButton19.Position = UDim2.new(1, -28, 0.5, -10)
          textButton19.BackgroundColor3 = Color3.fromRGB(50, 21, 31)
          textButton19.Font = Enum.Font.GothamBold
          textButton19.TextSize = 11
          textButton19.TextColor3 = Color3.fromRGB(255, 138, 155)
          textButton19.Text = "X"
          textButton19.AutoButtonColor = false
          textButton19.ZIndex = 250
          textButton19.Parent = frame12

          Instance.new("UICorner", textButton19).CornerRadius = UDim.new(0, 4)

          textButton19.MouseButton1Click:Connect(function(...)
            temporaryValue482[value53] = nil
            helperFunction78()
          end)
        end
      end

      if count4 == 0 then
        local textLabel8 = Instance.new("TextLabel")
        textLabel8.Size = UDim2.new(1, -6, 0, 36)
        textLabel8.BackgroundTransparency = 1
        textLabel8.Font = Enum.Font.GothamMedium
        textLabel8.TextSize = 11
        textLabel8.TextColor3 = Color3.fromRGB(138, 144, 165)
        textLabel8.Text = (if getLanguage then "ยังไม่ได้ตั้งค่า % เลือกท่าทางซ้ายแล้วปรับด้านบน" else "No weights set. Pick a move on the left and adjust above.")
        textLabel8.ZIndex = 249
        textLabel8.Parent = scrollingFrame3
      end
    end

    function helperFunction78(...)
      for key21, value54 in pairs(map6) do
        local temporaryValue497 = key21 == batMoveMode2

        value54.btn.BackgroundColor3 = (if temporaryValue497 then Color3.fromRGB(46, 18, 28) else Color3.fromRGB(18, 21, 30))
        value54.btn.TextColor3 = (if temporaryValue497 then Color3.fromRGB(255, 255, 255) else Color3.fromRGB(178, 185, 208))
        value54.stroke.Color = (if temporaryValue497 then Color3.fromRGB(220, 42, 72) else Color3.fromRGB(34, 39, 54))
      end

      textLabel3.Visible = batMoveMode2 == "Single"
      frame8.Visible = batMoveMode2 == "Macro"
      frame9.Visible = batMoveMode2 == "Percent"
      local temporaryValue498 = batMoveDefinitions[batSelectedMove]

      if temporaryValue498 then
        local temporaryValue499 = (if getLanguage then temporaryValue498.label else temporaryValue498.labelEn or temporaryValue498.label)
        local text2 = (if getLanguage then temporaryValue498.critLabel else temporaryValue498.critLabelEn or temporaryValue498.critLabel)
        local temporaryValue500 = (if getLanguage then temporaryValue498.cond else temporaryValue498.condEn or temporaryValue498.cond)
        local gsub = text2:gsub(" · ", " | ")
        local temporaryValue501 = (if temporaryValue500 then " | " .. temporaryValue500 else "")

        textLabel2.Text = string.format([[
%s
%s | Spin-Boost: %s%s]], temporaryValue499, gsub, (if getLanguage then (if temporaryValue498.boostSpin then "เปิด" else "ปิด") elseif temporaryValue498.boostSpin then "ON" else "OFF"), temporaryValue501)
      end

      if batMoveMode2 == "Single" then
        textButton13.Text = (if locals.saimaiExecConfig.BatMoveMode == "Single"
          and locals.saimaiExecConfig.BatSelectedMove == batSelectedMove then (if getLanguage then "ใช้อยู่แล้ว" else "Equipped") elseif getLanguage then "ใช้ท่านี้" else "Apply Move")
      elseif batMoveMode2 == "Macro" then
        textButton13.Text = (if getLanguage then string.format("ใช้ Macro (%d ท่า)", #list10) else string.format("Apply Macro (%d)", #list10))
        makeTextButton3()
      else
        textButton13.Text = (if getLanguage then string.format(
          "ใช้โหมดสุ่ม (%d%%)", getTotal()
        ) else string.format("Apply Weights (%d%%)", getTotal()))

        makeTextButton4()
      end

      local temporaryValue502 = {}

      for _, value55 in ipairs(list10) do
        temporaryValue502[value55] = (temporaryValue502[value55] or 0) + 1
      end

      for key22, value56 in pairs(map7) do
        local temporaryValue503 = key22 == batSelectedMove

        value56.frame.BackgroundColor3 = (if temporaryValue503 then Color3.fromRGB(34, 17, 24) else Color3.fromRGB(16, 18, 26))
        value56.stroke.Color = (if temporaryValue503 then Color3.fromRGB(220, 42, 72) else Color3.fromRGB(30, 34, 48))

        if batMoveMode2 == "Single" then
          local temporaryValue504 = locals.saimaiExecConfig.BatMoveMode == "Single"
            and locals.saimaiExecConfig.BatSelectedMove == key22

          value56.actionBtn.Text = (if temporaryValue504 then (if getLanguage then "ใช้งานอยู่" else "Active") elseif getLanguage then "พรีวิว" else "Preview")
          value56.actionBtn.BackgroundColor3 = (if temporaryValue504 then Color3.fromRGB(54, 20, 32) else Color3.fromRGB(24, 28, 40))
          value56.actionBtn.TextColor3 = (if temporaryValue504 then Color3.fromRGB(255, 148, 168) else Color3.fromRGB(190, 196, 218))
        elseif batMoveMode2 == "Macro" then
          local temporaryValue505 = temporaryValue502[key22] or 0

          value56.actionBtn.Text = (if temporaryValue505 > 0 then string.format(
            (if getLanguage then "+ คิว (%d)" else "+ Queue (%d)"), temporaryValue505
          ) elseif getLanguage then "+ คิว" else "+ Queue")

          value56.actionBtn.BackgroundColor3 = (if temporaryValue505 > 0 then Color3.fromRGB(54, 20, 32) else Color3.fromRGB(28, 32, 46))
          value56.actionBtn.TextColor3 = (if temporaryValue505 > 0 then Color3.fromRGB(255, 148, 168) else Color3.fromRGB(225, 230, 245))
        else
          local temporaryValue506 = tonumber(temporaryValue482[key22]) or 0

          value56.actionBtn.Text = tostring(temporaryValue506) .. "%"
          value56.actionBtn.BackgroundColor3 = (if temporaryValue506 > 0 then Color3.fromRGB(54, 20, 32) else Color3.fromRGB(24, 28, 40))
          value56.actionBtn.TextColor3 = (if temporaryValue506 > 0 then Color3.fromRGB(255, 148, 168) else Color3.fromRGB(145, 152, 175))
        end
      end
    end

    for _, value57 in ipairs(list3) do
      local temporaryValue507 = batMoveDefinitions[value57]

      local textButton20 = Instance.new("TextButton")
      textButton20.Size = UDim2.new(1, -4, 0, 54)
      textButton20.BackgroundColor3 = Color3.fromRGB(16, 18, 26)
      textButton20.Text = ""
      textButton20.AutoButtonColor = false
      textButton20.ZIndex = 247
      textButton20.Parent = scrollingFrame

      Instance.new("UICorner", textButton20).CornerRadius = UDim.new(0, 8)

      local instance53 = Instance.new("UIStroke", textButton20)
      instance53.Thickness = 1
      instance53.Color = Color3.fromRGB(30, 34, 48)

      local textLabel9 = Instance.new("TextLabel")
      textLabel9.Size = UDim2.new(1, -104, 0, 20)
      textLabel9.Position = UDim2.new(0, 12, 0, 8)
      textLabel9.BackgroundTransparency = 1
      textLabel9.Font = Enum.Font.GothamBold
      textLabel9.TextSize = 12
      textLabel9.TextXAlignment = Enum.TextXAlignment.Left
      textLabel9.TextTruncate = Enum.TextTruncate.AtEnd
      textLabel9.TextColor3 = Color3.fromRGB(246, 248, 255)
      textLabel9.Text = (if getLanguage then temporaryValue507.label else temporaryValue507.labelEn or temporaryValue507.label)
      textLabel9.ZIndex = 248
      textLabel9.Parent = textButton20

      local textLabel10 = Instance.new("TextLabel")
      textLabel10.Size = UDim2.new(1, -104, 0, 18)
      textLabel10.Position = UDim2.new(0, 12, 0, 29)
      textLabel10.BackgroundTransparency = 1
      textLabel10.Font = Enum.Font.GothamMedium
      textLabel10.TextSize = 10
      textLabel10.TextXAlignment = Enum.TextXAlignment.Left
      textLabel10.TextTruncate = Enum.TextTruncate.AtEnd
      textLabel10.TextColor3 = Color3.fromRGB(152, 158, 180)

      local temporaryValue508 = (if getLanguage then temporaryValue507.badge else temporaryValue507.badgeEn or temporaryValue507.badge)

      local gsub2 = (if getLanguage then temporaryValue507.critLabel else temporaryValue507.critLabelEn or temporaryValue507.critLabel):gsub(
        " · ", " "
      )

      textLabel10.Text = temporaryValue508 .. " | " .. gsub2
      textLabel10.ZIndex = 248
      textLabel10.Parent = textButton20

      local textButton21 = Instance.new("TextButton")
      textButton21.Size = UDim2.new(0, 74, 0, 28)
      textButton21.Position = UDim2.new(1, -84, 0.5, -14)
      textButton21.BackgroundColor3 = Color3.fromRGB(24, 28, 40)
      textButton21.Font = Enum.Font.GothamBold
      textButton21.TextSize = 11
      textButton21.TextColor3 = Color3.fromRGB(220, 225, 240)
      textButton21.Text = (if getLanguage then "พรีวิว" else "Preview")
      textButton21.AutoButtonColor = false
      textButton21.ZIndex = 249
      textButton21.Parent = textButton20

      Instance.new("UICorner", textButton21).CornerRadius = UDim.new(0, 6)
      map7[value57] = { frame = textButton20, stroke = instance53, actionBtn = textButton21 }

      table.insert(
        list11, textButton20.MouseButton1Click:Connect(function(...) helperFunction79(value57) end)
      )

      table.insert(list11, textButton21.MouseButton1Click:Connect(function(...)
        helperFunction79(value57)

        if batMoveMode2 == "Macro" then
          table.insert(list10, value57)
          helperFunction78()
        end
      end))
    end

    for key23, value58 in pairs(map6) do
      table.insert(list11, value58.btn.MouseButton1Click:Connect(function(...)
        batMoveMode2 = key23
        helperFunction78()
      end))
    end

    table.insert(list11, textButton4.MouseButton1Click:Connect(function(...)
      table.insert(list10, batSelectedMove)
      helperFunction78()
    end))

    table.insert(list11, textButton5.MouseButton1Click:Connect(function(...)
      table.clear(list10)
      helperFunction78()
    end))

    local function helperFunction80(p53, ...)
      local clamped7 = math.clamp(math.floor((tonumber(p53) or 0) + 0.5), 0, 100)

      if clamped7 > 0 then
        temporaryValue482[batSelectedMove] = clamped7
      else
        temporaryValue482[batSelectedMove] = nil
      end

      textBox.Text = tostring(clamped7)
      helperFunction78()
    end

    table.insert(list11, textButton7.MouseButton1Click:Connect(function(...)
      helperFunction80((tonumber(temporaryValue482[batSelectedMove]) or 0) - 10)
    end))

    table.insert(list11, textButton8.MouseButton1Click:Connect(function(...)
      helperFunction80((tonumber(temporaryValue482[batSelectedMove]) or 0) - 5)
    end))

    table.insert(list11, textButton9.MouseButton1Click:Connect(function(...)
      helperFunction80((tonumber(temporaryValue482[batSelectedMove]) or 0) + 5)
    end))

    table.insert(list11, textButton10.MouseButton1Click:Connect(function(...)
      helperFunction80((tonumber(temporaryValue482[batSelectedMove]) or 0) + 10)
    end))

    table.insert(list11, textBox.FocusLost:Connect(function(...)
      local temporaryValue509 = tonumber(textBox.Text)

      if temporaryValue509 then
        helperFunction80(temporaryValue509)
      else
        textBox.Text = tostring(tonumber(temporaryValue482[batSelectedMove]) or 0)
      end
    end))

    table.insert(list11, textButton11.MouseButton1Click:Connect(function(...)
      table.clear(temporaryValue482)
      textBox.Text = "0"
      helperFunction78()
    end))

    helperFunction78()

    table.insert(list11, locals.runService.RenderStepped:Connect(function(...)
      if not instance52 or not clip4 or not clip4.frames or clip4.n < 1 then
        return
      end

      local highest2 = math.max(0.1, clip4.dur or 1)
      local temporaryValue510 = (os.clock() - now14) % highest2
      local temporaryValue511 = temporaryValue510 / highest2 * math.max(1, clip4.n - 1)
      local temporaryValue512 = math.floor(temporaryValue511) + 1
      local lowest3 = math.min(temporaryValue512 + 1, clip4.n)
      local temporaryValue513 = temporaryValue511 - (temporaryValue512 - 1)
      local temporaryValue514 = clip4.frames[temporaryValue512]
      local temporaryValue515 = clip4.frames[lowest3]

      if not temporaryValue514 or not temporaryValue515 then
        return
      end

      local rmYaw = temporaryValue514.rmYaw or 0
      local rmYaw2 = temporaryValue515.rmYaw or 0
      local temporaryValue516 = rmYaw + (rmYaw2 - rmYaw) * temporaryValue513
      local temporaryValue517 = cframe2 * CFrame.Angles(0, math.rad(temporaryValue516), 0)
      local temporaryValue518 = { HumanoidRootPart = temporaryValue517 }

      if humanoidRootPart21 then
        humanoidRootPart21.CFrame = temporaryValue517
      end

      for index6, value59 in ipairs(locals.temporaryValue85.JointOrder) do
        local temporaryValue519 = temporaryValue486[index6]

        if temporaryValue519 then
          local temporaryValue520 = temporaryValue518[temporaryValue519.parentName]
          local identity2 = temporaryValue514.cfs[index6] or CFrame.identity
          local identity3 = temporaryValue515.cfs[index6] or CFrame.identity
          local lerp = identity2:Lerp(identity3, temporaryValue513)

          if index6 == 1 and temporaryValue514.pelvisPos and temporaryValue515.pelvisPos then
            local lerp2 = temporaryValue514.pelvisPos:Lerp(temporaryValue515.pelvisPos, temporaryValue513)

            if lerp2.Y < -0.24 then
              lerp2 = Vector3.new(lerp2.X, -0.24, lerp2.Z)
            end

            lerp = CFrame.new(lerp2) * lerp
          end

          if temporaryValue520 then
            local cframe4

            if temporaryValue519.kind == "AC" then
              cframe4 = temporaryValue520 * temporaryValue519.a0Cf * lerp * temporaryValue519.a1CfInv
            else
              cframe4 = temporaryValue520 * temporaryValue519.c0 * lerp * temporaryValue519.c1Inv
            end

            temporaryValue518[value59] = cframe4

            if temporaryValue519.part then
              temporaryValue519.part.CFrame = cframe4
            end
          end
        end
      end

      for _, value60 in ipairs(list13) do
        local temporaryValue521 = temporaryValue518[value60.limbName]

        if temporaryValue521 and value60.part then
          value60.part.CFrame = temporaryValue521 * value60.limbAttCf * value60.accAttInv
        end
      end

      local rightHand3 = temporaryValue518.RightHand or temporaryValue485.RightHand and temporaryValue485.RightHand.CFrame

      if rightHand3 then
        for _, value61 in ipairs(list14) do
          if value61.part then
            value61.part.CFrame = rightHand3 * value61.relToRightHand
          end
        end
      end
    end))

    local function helperFunction81(...)
      for _, value62 in ipairs(list11) do
        if value62 and value62.Connected then
          value62:Disconnect()
        end
      end

      table.clear(list11)

      if instance52 then
        pcall(function(...) instance52:Destroy() end)
        instance52 = nil
      end

      if batMovePopupBackdrop then
        pcall(function(...) batMovePopupBackdrop:Destroy() end)
      end

      temporaryValue358 = nil

      if textButtonCleanup == helperFunction81 then
        textButtonCleanup = nil
      end
    end

    textButtonCleanup = helperFunction81

    table.insert(list11, textButton12.MouseButton1Click:Connect(function(...)
      if locals.localPlayer.Character then
        pcall(function(...)
          locals.temporaryValue86.play(locals.localPlayer.Character, "action", batSelectedMove, {
            loop = false,
          })
        end)
      end
    end))

    table.insert(list11, textButton13.MouseButton1Click:Connect(function(...)
      locals.saimaiExecConfig.BatMoveMode = batMoveMode2
      local content = ""

      if batMoveMode2 == "Macro" then
        if #list10 == 0 then
          table.insert(list10, batSelectedMove)
        end

        locals.saimaiExecConfig.BatMacroList = table.clone(list10)
        temporaryValue182 = 1

        content = (if getLanguage then string.format(
          "เปิดโหมด Macro %d ท่า: %s",
          #locals.saimaiExecConfig.BatMacroList,
          table.concat(locals.saimaiExecConfig.BatMacroList, " -> ")
        ) else string.format(
          "Macro active (%d moves): %s", #locals.saimaiExecConfig.BatMacroList,
          table.concat(locals.saimaiExecConfig.BatMacroList, " -> ")
        ))
      elseif batMoveMode2 == "Percent" then
        local total4 = 0
        local batPercentWeights2 = {}
        local list15 = {}

        for _, value63 in ipairs(list3) do
          local temporaryValue522 = tonumber(temporaryValue482[value63]) or 0

          if temporaryValue522 > 0 then
            batPercentWeights2[value63] = temporaryValue522
            total4 = total4 + temporaryValue522
            table.insert(list15, value63 .. " " .. temporaryValue522 .. "%")
          end
        end

        if total4 <= 0 then
          batPercentWeights2[batSelectedMove] = 100
          list15 = { batSelectedMove .. " 100%" }
        end

        locals.saimaiExecConfig.BatPercentWeights = batPercentWeights2

        content = (if getLanguage then "เปิดโหมด Percent: " else "Percent active: ")
          .. table.concat(list15, " | ")
      else
        locals.saimaiExecConfig.BatSelectedMove = batSelectedMove
        content = (if getLanguage then "เลือกท่า " .. batSelectedMove .. " แล้ว" else "Selected move: " .. batSelectedMove)
      end

      locals.saimaiExecConfig.BatSpinBoost = true
      pcall(batSpinBoostToggle.Set, true, true)

      if saimaiTownWindow.TriggerAutoSave then
        pcall(saimaiTownWindow.TriggerAutoSave)
      end

      saimaiTownWindow:Notify({ Title = "Bat Mode", Content = content, Duration = 3 })
      helperFunction81()
    end))

    table.insert(list11, textButton.MouseButton1Click:Connect(helperFunction81))
    table.insert(list11, batMovePopupBackdrop.MouseButton1Click:Connect(helperFunction81))
  end

  local function makeTextButton5(p54, ...)
    if textButtonCleanup then
      pcall(textButtonCleanup)
      textButtonCleanup = nil
    end

    local getLanguage2 = getGetLanguage()
    local parent6 = getSbbLibInterface()

    if not parent6 then
      saimaiTownWindow:Notify({
        Title = "Weapon Skins",
        Content = (if getLanguage2 then "ไม่พบหน้าต่าง UI" else "UI window not found"),
        Duration = 2,
      })

      return
    end

    local temporaryValue523 = (if p54 == "knife" then "knife" else "bat")
    local temporaryValue524 = (if temporaryValue523 == "bat" then locals.saimaiExecConfig.ClientBatSkin or "default" else locals.saimaiExecConfig.ClientKnifeSkin or "default")

    if not skinCatalog[temporaryValue523].skins[temporaryValue524] then
      temporaryValue524 = "default"
    end

    local list16 = {}
    local instance54 = nil

    local weaponSkinPopupBackdrop = Instance.new("TextButton")
    weaponSkinPopupBackdrop.Name = "WeaponSkinPopupBackdrop"
    weaponSkinPopupBackdrop.Size = UDim2.new(1, 0, 1, 0)
    weaponSkinPopupBackdrop.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
    weaponSkinPopupBackdrop.BackgroundTransparency = 0.42
    weaponSkinPopupBackdrop.BorderSizePixel = 0
    weaponSkinPopupBackdrop.Text = ""
    weaponSkinPopupBackdrop.AutoButtonColor = false
    weaponSkinPopupBackdrop.ZIndex = 240
    weaponSkinPopupBackdrop.Parent = parent6

    local weaponSkinPopup = Instance.new("TextButton")
    weaponSkinPopup.Name = "WeaponSkinPopup"
    weaponSkinPopup.Size = UDim2.new(0, 720, 0, 496)
    weaponSkinPopup.Position = UDim2.new(0.5, 0, 0.5, 0)
    weaponSkinPopup.AnchorPoint = Vector2.new(0.5, 0.5)
    weaponSkinPopup.BackgroundColor3 = Color3.fromRGB(10, 12, 18)
    weaponSkinPopup.BorderSizePixel = 0
    weaponSkinPopup.Text = ""
    weaponSkinPopup.AutoButtonColor = false
    weaponSkinPopup.Active = true
    weaponSkinPopup.ZIndex = 245
    weaponSkinPopup.Parent = weaponSkinPopupBackdrop

    addScale(weaponSkinPopup, 720, 496, list16)
    Instance.new("UICorner", weaponSkinPopup).CornerRadius = UDim.new(0, 10)

    local instance55 = Instance.new("UIStroke", weaponSkinPopup)
    instance55.Thickness = 1
    instance55.Color = Color3.fromRGB(36, 41, 58)

    local frame13 = Instance.new("Frame")
    frame13.Size = UDim2.new(1, 0, 0, 48)
    frame13.BackgroundColor3 = Color3.fromRGB(14, 16, 24)
    frame13.BorderSizePixel = 0
    frame13.ZIndex = 246
    frame13.Parent = weaponSkinPopup

    Instance.new("UICorner", frame13).CornerRadius = UDim.new(0, 10)

    local frame14 = Instance.new("Frame")
    frame14.Size = UDim2.new(1, 0, 0, 12)
    frame14.Position = UDim2.new(0, 0, 1, -12)
    frame14.BackgroundColor3 = Color3.fromRGB(14, 16, 24)
    frame14.BorderSizePixel = 0
    frame14.ZIndex = 246
    frame14.Parent = frame13

    local frame15 = Instance.new("Frame")
    frame15.Size = UDim2.new(1, 0, 0, 1)
    frame15.Position = UDim2.new(0, 0, 1, -1)
    frame15.BackgroundColor3 = Color3.fromRGB(30, 35, 48)
    frame15.BorderSizePixel = 0
    frame15.ZIndex = 247
    frame15.Parent = frame13

    local textLabel11 = Instance.new("TextLabel")
    textLabel11.Size = UDim2.new(1, -76, 1, 0)
    textLabel11.Position = UDim2.new(0, 18, 0, 0)
    textLabel11.BackgroundTransparency = 1
    textLabel11.Font = Enum.Font.GothamBold
    textLabel11.TextSize = 15
    textLabel11.TextXAlignment = Enum.TextXAlignment.Left
    textLabel11.TextColor3 = Color3.fromRGB(246, 248, 255)
    textLabel11.Text = (if getLanguage2 then "สกินอาวุธ" else "Weapon Skins")
    textLabel11.ZIndex = 247
    textLabel11.Parent = frame13

    local textButton22 = Instance.new("TextButton")
    textButton22.Size = UDim2.new(0, 30, 0, 30)
    textButton22.Position = UDim2.new(1, -44, 0.5, -15)
    textButton22.BackgroundColor3 = Color3.fromRGB(24, 28, 38)
    textButton22.Font = Enum.Font.GothamBold
    textButton22.TextSize = 13
    textButton22.TextColor3 = Color3.fromRGB(205, 212, 230)
    textButton22.Text = "X"
    textButton22.AutoButtonColor = false
    textButton22.ZIndex = 248
    textButton22.Parent = frame13

    Instance.new("UICorner", textButton22).CornerRadius = UDim.new(0, 7)

    local instance56 = Instance.new("UIStroke", textButton22)
    instance56.Thickness = 1
    instance56.Color = Color3.fromRGB(46, 52, 70)

    table.insert(list16, textButton22.MouseEnter:Connect(function(...)
      textButton22.BackgroundColor3 = Color3.fromRGB(62, 24, 34)
      textButton22.TextColor3 = Color3.fromRGB(255, 255, 255)
    end))

    table.insert(list16, textButton22.MouseLeave:Connect(function(...)
      textButton22.BackgroundColor3 = Color3.fromRGB(24, 28, 38)
      textButton22.TextColor3 = Color3.fromRGB(205, 212, 230)
    end))

    local frame16 = Instance.new("Frame")
    frame16.Size = UDim2.new(1, -32, 0, 34)
    frame16.Position = UDim2.new(0, 16, 0, 60)
    frame16.BackgroundTransparency = 1
    frame16.ZIndex = 246
    frame16.Parent = weaponSkinPopup

    local instance57 = Instance.new("UIListLayout", frame16)
    instance57.FillDirection = Enum.FillDirection.Horizontal
    instance57.Padding = UDim.new(0, 12)

    local list17 = {
      { id = "bat", text = (if getLanguage2 then "ไม้พลู " else "Bat ") },
      { id = "knife", text = (if getLanguage2 then "ปากฉลาม " else "Knife ") },
    }

    local map8 = {}

    for _, value64 in ipairs(list17) do
      local textButton23 = Instance.new("TextButton")
      textButton23.Size = UDim2.new(0.5, -6, 1, 0)
      textButton23.BackgroundColor3 = Color3.fromRGB(18, 21, 30)
      textButton23.Font = Enum.Font.GothamBold
      textButton23.TextSize = 12
      textButton23.TextColor3 = Color3.fromRGB(185, 192, 215)
      textButton23.Text = value64.text
      textButton23.AutoButtonColor = false
      textButton23.ZIndex = 247
      textButton23.Parent = frame16

      Instance.new("UICorner", textButton23).CornerRadius = UDim.new(0, 7)

      local instance58 = Instance.new("UIStroke", textButton23)
      instance58.Thickness = 1
      instance58.Color = Color3.fromRGB(34, 39, 54)

      map8[value64.id] = { btn = textButton23, stroke = instance58 }
    end

    local scrollingFrame4 = Instance.new("ScrollingFrame")
    scrollingFrame4.Size = UDim2.new(0, 272, 1, -124)
    scrollingFrame4.Position = UDim2.new(0, 16, 0, 108)
    scrollingFrame4.BackgroundTransparency = 1
    scrollingFrame4.ScrollBarThickness = 4
    scrollingFrame4.ScrollBarImageColor3 = Color3.fromRGB(64, 70, 92)
    scrollingFrame4.AutomaticCanvasSize = Enum.AutomaticSize.Y
    scrollingFrame4.CanvasSize = UDim2.new(0, 0, 0, 0)
    scrollingFrame4.ZIndex = 246
    scrollingFrame4.Parent = weaponSkinPopup

    local instance59 = Instance.new("UIListLayout", scrollingFrame4)
    instance59.Padding = UDim.new(0, 8)

    local instance60 = Instance.new("UIPadding", scrollingFrame4)
    instance60.PaddingTop = UDim.new(0, 2)
    instance60.PaddingLeft = UDim.new(0, 2)
    instance60.PaddingRight = UDim.new(0, 8)
    instance60.PaddingBottom = UDim.new(0, 2)

    local frame17 = Instance.new("Frame")
    frame17.Size = UDim2.new(1, -320, 1, -124)
    frame17.Position = UDim2.new(0, 304, 0, 108)
    frame17.BackgroundColor3 = Color3.fromRGB(15, 17, 25)
    frame17.BorderSizePixel = 0
    frame17.ZIndex = 246
    frame17.Parent = weaponSkinPopup

    Instance.new("UICorner", frame17).CornerRadius = UDim.new(0, 10)

    local instance61 = Instance.new("UIStroke", frame17)
    instance61.Thickness = 1
    instance61.Color = Color3.fromRGB(30, 34, 48)

    local viewportFrame2 = Instance.new("ViewportFrame")
    viewportFrame2.Size = UDim2.new(1, -24, 0, 214)
    viewportFrame2.Position = UDim2.new(0, 12, 0, 12)
    viewportFrame2.BackgroundColor3 = Color3.fromRGB(9, 11, 16)
    viewportFrame2.BorderSizePixel = 0
    viewportFrame2.LightColor = Color3.fromRGB(255, 255, 255)
    viewportFrame2.Ambient = Color3.fromRGB(190, 195, 210)
    viewportFrame2.ZIndex = 247
    viewportFrame2.Parent = frame17

    Instance.new("UICorner", viewportFrame2).CornerRadius = UDim.new(0, 8)

    local instance62 = Instance.new("UIStroke", viewportFrame2)
    instance62.Thickness = 1
    instance62.Color = Color3.fromRGB(34, 38, 54)

    local worldModel2 = Instance.new("WorldModel")
    worldModel2.Parent = viewportFrame2

    local camera2 = Instance.new("Camera")
    camera2.FieldOfView = 38
    camera2.Parent = viewportFrame2

    viewportFrame2.CurrentCamera = camera2

    local textLabel12 = Instance.new("TextLabel")
    textLabel12.Size = UDim2.new(1, -28, 0, 22)
    textLabel12.Position = UDim2.new(0, 14, 0, 234)
    textLabel12.BackgroundTransparency = 1
    textLabel12.Font = Enum.Font.GothamBold
    textLabel12.TextSize = 14
    textLabel12.TextXAlignment = Enum.TextXAlignment.Left
    textLabel12.TextColor3 = Color3.fromRGB(255, 255, 255)
    textLabel12.ZIndex = 247
    textLabel12.Parent = frame17

    local textLabel13 = Instance.new("TextLabel")
    textLabel13.Size = UDim2.new(1, -28, 0, 38)
    textLabel13.Position = UDim2.new(0, 14, 0, 260)
    textLabel13.BackgroundTransparency = 1
    textLabel13.Font = Enum.Font.GothamMedium
    textLabel13.TextSize = 11
    textLabel13.TextWrapped = true
    textLabel13.TextXAlignment = Enum.TextXAlignment.Left
    textLabel13.TextYAlignment = Enum.TextYAlignment.Top
    textLabel13.TextColor3 = Color3.fromRGB(185, 192, 215)
    textLabel13.ZIndex = 247
    textLabel13.Parent = frame17

    local textLabel14 = Instance.new("TextLabel")
    textLabel14.Size = UDim2.new(1, -28, 0, 16)
    textLabel14.Position = UDim2.new(0, 14, 0, 300)
    textLabel14.BackgroundTransparency = 1
    textLabel14.Font = Enum.Font.GothamMedium
    textLabel14.TextSize = 10
    textLabel14.TextXAlignment = Enum.TextXAlignment.Left
    textLabel14.TextColor3 = Color3.fromRGB(130, 138, 162)
    textLabel14.Text = (if getLanguage2 then "แสดงเฉพาะหน้าจอเรา ไม่มีผลต่อดาเมจหรือคนอื่น" else "Client-side only (no server unlock or damage change)")
    textLabel14.ZIndex = 247
    textLabel14.Parent = frame17

    local frame18 = Instance.new("Frame")
    frame18.Size = UDim2.new(1, -24, 0, 36)
    frame18.Position = UDim2.new(0, 12, 1, -48)
    frame18.BackgroundTransparency = 1
    frame18.ZIndex = 247
    frame18.Parent = frame17

    local textButton24 = Instance.new("TextButton")
    textButton24.Size = UDim2.new(0.4, -7, 1, 0)
    textButton24.Position = UDim2.new(0, 0, 0, 0)
    textButton24.BackgroundColor3 = Color3.fromRGB(26, 30, 44)
    textButton24.Font = Enum.Font.GothamBold
    textButton24.TextSize = 12
    textButton24.TextColor3 = Color3.fromRGB(232, 236, 248)
    textButton24.Text = (if getLanguage2 then "ทดสอบ FX" else "Test FX")
    textButton24.AutoButtonColor = false
    textButton24.ZIndex = 248
    textButton24.Parent = frame18

    Instance.new("UICorner", textButton24).CornerRadius = UDim.new(0, 8)

    local instance63 = Instance.new("UIStroke", textButton24)
    instance63.Thickness = 1
    instance63.Color = Color3.fromRGB(44, 50, 68)

    local textButton25 = Instance.new("TextButton")
    textButton25.Size = UDim2.new(0.6, -7, 1, 0)
    textButton25.Position = UDim2.new(0.4, 7, 0, 0)
    textButton25.BackgroundColor3 = Color3.fromRGB(225, 38, 68)
    textButton25.Font = Enum.Font.GothamBold
    textButton25.TextSize = 13
    textButton25.TextColor3 = Color3.fromRGB(255, 255, 255)
    textButton25.Text = (if getLanguage2 then "ใช้สกินนี้" else "Apply Skin")
    textButton25.AutoButtonColor = false
    textButton25.ZIndex = 248
    textButton25.Parent = frame18

    Instance.new("UICorner", textButton25).CornerRadius = UDim.new(0, 8)
    local list18 = {}
    local temporaryValue525 = 0.45

    local function helperFunction82(...)
      if instance54 then
        pcall(function(...) instance54:Destroy() end)
        instance54 = nil
      end

      local temporaryValue526 = skinCatalog[temporaryValue523]
      local temporaryValue527 = temporaryValue526 and temporaryValue526.skins[temporaryValue524]

      if not temporaryValue527 then
        return
      end

      local model3 = makeModel(temporaryValue523, temporaryValue524, temporaryValue527.scale or 1, true)

      if not model3 then
        return
      end

      model3.Parent = worldModel2
      instance54 = model3
      local _, temporaryValue528 = model3:GetBoundingBox()
      local highest3 = math.max(temporaryValue528.X, temporaryValue528.Y, temporaryValue528.Z, 1)
      local temporaryValue529 = highest3 * 1.45
      camera2.CFrame = CFrame.lookAt(Vector3.new(0, 0.05, temporaryValue529), Vector3.new(0, 0, 0))
    end

    local function makeTextButton6(...)
      for key24, value65 in pairs(map8) do
        local temporaryValue530 = key24 == temporaryValue523

        value65.btn.BackgroundColor3 = (if temporaryValue530 then Color3.fromRGB(46, 18, 28) else Color3.fromRGB(18, 21, 30))
        value65.btn.TextColor3 = (if temporaryValue530 then Color3.fromRGB(255, 255, 255) else Color3.fromRGB(178, 185, 208))
        value65.stroke.Color = (if temporaryValue530 then Color3.fromRGB(220, 42, 72) else Color3.fromRGB(34, 39, 54))
      end

      for _, value66 in ipairs(list18) do
        value66:Destroy()
      end

      table.clear(list18)
      local temporaryValue531 = skinCatalog[temporaryValue523]
      local temporaryValue532 = (if temporaryValue523 == "bat" then locals.saimaiExecConfig.ClientBatSkin or "default" else locals.saimaiExecConfig.ClientKnifeSkin or "default")
      local temporaryValue533 = temporaryValue531.skins[temporaryValue524]

      if temporaryValue533 then
        local temporaryValue534 = (if getLanguage2 then temporaryValue533.name else temporaryValue533.nameEn or temporaryValue533.name)
        local temporaryValue535 = (if getLanguage2 then temporaryValue533.rarity else temporaryValue533.rarityEn or temporaryValue533.rarity)
        local text3 = (if getLanguage2 then temporaryValue533.desc else temporaryValue533.descEn or temporaryValue533.desc)

        textLabel12.Text = string.format("%s (%s)", temporaryValue534, temporaryValue535)
        textLabel12.TextColor3 = temporaryValue533.accent

        textLabel13.Text = text3
        instance62.Color = temporaryValue533.accent
        local clientSkinEnabled = locals.saimaiExecConfig.ClientSkinEnabled and temporaryValue532 == temporaryValue524
        textButton25.Text = (if clientSkinEnabled then (if getLanguage2 then "ใช้อยู่แล้ว" else "Equipped") elseif getLanguage2 then "ใช้สกินนี้" else "Apply Skin")
        local visible = temporaryValue533.hitFx ~= nil
        textButton24.Visible = visible

        if visible then
          textButton25.Size = UDim2.new(0.6, -7, 1, 0)
          textButton25.Position = UDim2.new(0.4, 7, 0, 0)
        else
          textButton25.Size = UDim2.new(1, 0, 1, 0)
          textButton25.Position = UDim2.new(0, 0, 0, 0)
        end
      end

      for _, value67 in ipairs(temporaryValue531.order) do
        local temporaryValue536 = temporaryValue531.skins[value67]

        if not temporaryValue536 then
          continue
        end

        local text4 = (if getLanguage2 then temporaryValue536.name else temporaryValue536.nameEn or temporaryValue536.name)
        local temporaryValue537 = (if getLanguage2 then temporaryValue536.rarity else temporaryValue536.rarityEn or temporaryValue536.rarity)
        local temporaryValue538 = value67 == temporaryValue524
        local clientSkinEnabled2 = value67 == temporaryValue532 and locals.saimaiExecConfig.ClientSkinEnabled

        local textButton26 = Instance.new("TextButton")
        textButton26.Size = UDim2.new(1, -4, 0, 54)
        textButton26.BackgroundColor3 = (if temporaryValue538 then Color3.fromRGB(34, 17, 24) else Color3.fromRGB(16, 18, 26))
        textButton26.Text = ""
        textButton26.AutoButtonColor = false
        textButton26.ZIndex = 247
        textButton26.Parent = scrollingFrame4

        Instance.new("UICorner", textButton26).CornerRadius = UDim.new(0, 8)

        local instance64 = Instance.new("UIStroke", textButton26)
        instance64.Thickness = 1
        instance64.Color = (if temporaryValue538 then temporaryValue536.accent else Color3.fromRGB(30, 34, 48))

        local frame19 = Instance.new("Frame")
        frame19.Size = UDim2.new(0, 3, 1, -16)
        frame19.Position = UDim2.new(0, 8, 0, 8)
        frame19.BackgroundColor3 = temporaryValue536.accent
        frame19.BorderSizePixel = 0
        frame19.ZIndex = 248
        frame19.Parent = textButton26

        Instance.new("UICorner", frame19).CornerRadius = UDim.new(0, 2)

        local textLabel15 = Instance.new("TextLabel")
        textLabel15.Size = UDim2.new(1, -102, 0, 20)
        textLabel15.Position = UDim2.new(0, 18, 0, 7)
        textLabel15.BackgroundTransparency = 1
        textLabel15.Font = Enum.Font.GothamBold
        textLabel15.TextSize = 13
        textLabel15.TextXAlignment = Enum.TextXAlignment.Left
        textLabel15.TextTruncate = Enum.TextTruncate.AtEnd
        textLabel15.TextColor3 = Color3.fromRGB(246, 248, 255)
        textLabel15.Text = text4
        textLabel15.ZIndex = 248
        textLabel15.Parent = textButton26

        local textLabel16 = Instance.new("TextLabel")
        textLabel16.Size = UDim2.new(1, -102, 0, 18)
        textLabel16.Position = UDim2.new(0, 18, 0, 29)
        textLabel16.BackgroundTransparency = 1
        textLabel16.Font = Enum.Font.GothamMedium
        textLabel16.TextSize = 11
        textLabel16.TextTruncate = Enum.TextTruncate.AtEnd
        textLabel16.TextXAlignment = Enum.TextXAlignment.Left
        textLabel16.TextColor3 = Color3.fromRGB(152, 158, 180)

        textLabel16.Text = temporaryValue537 .. " | "
          .. (if getLanguage2 then (if temporaryValue536.hitFx then "มีเอฟเฟกต์" else "มาตรฐาน") elseif temporaryValue536.hitFx then "Has FX" else "Standard")

        textLabel16.ZIndex = 248
        textLabel16.Parent = textButton26

        local textLabel17 = Instance.new("TextLabel")
        textLabel17.Size = UDim2.new(0, 68, 0, 24)
        textLabel17.Position = UDim2.new(1, -78, 0.5, -12)
        textLabel17.BackgroundColor3 = (if clientSkinEnabled2 then Color3.fromRGB(54, 20, 32) else Color3.fromRGB(24, 28, 40))
        textLabel17.Font = Enum.Font.GothamBold
        textLabel17.TextSize = 10
        textLabel17.TextColor3 = (if clientSkinEnabled2 then Color3.fromRGB(255, 148, 168) else Color3.fromRGB(185, 192, 215))
        textLabel17.Text = (if clientSkinEnabled2 then (if getLanguage2 then "ใช้งาน" else "Active") elseif getLanguage2 then "พรีวิว" else "Preview")
        textLabel17.ZIndex = 248
        textLabel17.Parent = textButton26

        Instance.new("UICorner", textLabel17).CornerRadius = UDim.new(0, 6)

        textButton26.MouseButton1Click:Connect(function(...)
          temporaryValue524 = value67
          helperFunction82()
          makeTextButton6()
        end)

        table.insert(list18, textButton26)
      end
    end

    for key25, value68 in pairs(map8) do
      table.insert(list16, value68.btn.MouseButton1Click:Connect(function(...)
        if temporaryValue523 ~= key25 then
          temporaryValue523 = key25
          temporaryValue524 = (if temporaryValue523 == "bat" then locals.saimaiExecConfig.ClientBatSkin or "default" else locals.saimaiExecConfig.ClientKnifeSkin or "default")

          if not skinCatalog[temporaryValue523].skins[temporaryValue524] then
            temporaryValue524 = "default"
          end

          helperFunction82()
          makeTextButton6()
        end
      end))
    end

    table.insert(list16, locals.runService.RenderStepped:Connect(function(delta, ...)
      if not instance54 or not instance54.Parent then
        return
      end

      temporaryValue525 = (temporaryValue525 + (delta or 0.016) * 1.15) % (math.pi * 2)
      local cframe5 = CFrame.Angles(0, temporaryValue525, math.rad(18))
      instance54:PivotTo(cframe5)
    end))

    helperFunction82()
    makeTextButton6()

    local function helperFunction83(...)
      for _, value69 in ipairs(list16) do
        if value69 and value69.Connected then
          value69:Disconnect()
        end
      end

      table.clear(list16)

      if instance54 then
        pcall(function(...) instance54:Destroy() end)
        instance54 = nil
      end

      if weaponSkinPopupBackdrop then
        pcall(function(...) weaponSkinPopupBackdrop:Destroy() end)
      end

      if textButtonCleanup == helperFunction83 then
        textButtonCleanup = nil
      end
    end

    textButtonCleanup = helperFunction83

    table.insert(list16, textButton24.MouseButton1Click:Connect(function(...)
      local temporaryValue539 = skinCatalog[temporaryValue523]
      local temporaryValue540 = temporaryValue539 and temporaryValue539.skins[temporaryValue524]
      local _, _, temporaryValue541 = getCharacter()

      if temporaryValue540 and temporaryValue540.hitFx and temporaryValue541 then
        helperFunction62(temporaryValue540.hitFx, temporaryValue541.Position + temporaryValue541.CFrame.LookVector * 3.5, false)
      end
    end))

    table.insert(list16, textButton25.MouseButton1Click:Connect(function(...)
      if temporaryValue523 == "bat" then
        locals.saimaiExecConfig.ClientBatSkin = temporaryValue524
      else
        locals.saimaiExecConfig.ClientKnifeSkin = temporaryValue524
      end

      locals.saimaiExecConfig.ClientSkinEnabled = true

      if skinSpawnerToggle then
        pcall(skinSpawnerToggle.Set, true, true)
      else
        helperFunction67()
      end

      if saimaiTownWindow.TriggerAutoSave then
        pcall(saimaiTownWindow.TriggerAutoSave)
      end

      local temporaryValue542 = skinCatalog[temporaryValue523]
      local temporaryValue543 = temporaryValue542 and temporaryValue542.skins[temporaryValue524]
      local temporaryValue544 = (if getLanguage2 then temporaryValue542.label else temporaryValue542.labelEn or temporaryValue542.label)
      local temporaryValue545 = (if temporaryValue543 then (if getLanguage2 then temporaryValue543.name else temporaryValue543.nameEn or temporaryValue543.name) else temporaryValue524)

      saimaiTownWindow:Notify({
        Title = "Weapon Skin",
        Content = string.format(
          (if getLanguage2 then "ตั้งสกิน %s เป็น %s แล้ว" else "Equipped %s skin: %s"),
          temporaryValue544, temporaryValue545
        ),
        Duration = 3,
      })

      helperFunction83()
    end))

    table.insert(list16, textButton22.MouseButton1Click:Connect(helperFunction83))
    table.insert(list16, weaponSkinPopupBackdrop.MouseButton1Click:Connect(helperFunction83))
  end

  batSection:CreateButton({
    Name = "Bat Preview",
    Locales = { EN = "Bat Preview", TH = "เลือกท่าไม้" },
    Description = "Select bat move",
    DescLocales = {
      EN = "Select bat swing and preferred mode",
      TH = "เลือกท่าการเหวี่ยงไม้รวมถึงโหมดที่ต้องการ",
    },
    Callback = function(...) makeTextButton() end,
  })

  batSection:CreateButton({
    Name = "Bat Skins",
    Locales = { EN = "Bat Skins", TH = "เสกสกินไม้พลู" },
    Description = "Preview & equip",
    DescLocales = {
      EN = "Preview & equip poolcue skins",
      TH = "ดูตัวอย่างและสวมใส่สกินไม้คิว",
    },
    Callback = function(...) makeTextButton5("bat") end,
  })

  batSection:CreateToggle({
    Name = "Fast Recovery",
    Locales = { EN = "Fast Recovery", TH = "รีตัวไว" },
    Description = "Move or dodge faster right after swinging bat",
    DescLocales = {
      EN = "Move or dodge faster right after swinging bat",
      TH = "รีตัวไว · ขยับหรือหลบต่อได้เร็วขึ้นหลังตี",
    },
    Default = locals.saimaiExecConfig.BatFastRecovery,
    Flag = "BatFastRecovery",
    Callback = function(value70, ...) locals.saimaiExecConfig.BatFastRecovery = value70 end,
  })

  batSection:CreateToggle({
    Name = "Double Swing",
    Locales = { EN = "Double Swing", TH = "ไม้เบิ้ล" },
    Description = "Snap onto next nearby target after hit or knockdown",
    DescLocales = {
      EN = "Snap onto next nearby target after hit or knockdown",
      TH = "เบิ้ลไม้ถัดไปในระยะ",
    },
    Default = locals.saimaiExecConfig.MultiTargetRetarget,
    Flag = "MultiTargetRetarget",
    Callback = function(value71, ...)
      locals.saimaiExecConfig.MultiTargetRetarget = value71

      if not value71 and temporaryValue101 then
        temporaryValue101.retargetedTo = nil
      end
    end,
  })

  local knifeSection = knifeTab:CreateSection({
    Name = "Knife",
    Locales = { EN = "Knife", TH = "มีด" },
  })

  knifeSection:CreateToggle({
    Name = "Knife Lock",
    Locales = { EN = "Knife Lock", TH = "ล็อคเป้ามีด" },
    Description = "Track nearest target and exec finish on low HP",
    DescLocales = {
      EN = "Track nearest target and exec finish on low HP",
      TH = "ล็อคเป้ามีด · ล็อคเป้าและปิดท่าแรงตอนเป้าเลือดน้อย",
    },
    Default = locals.saimaiExecConfig.KnifeAutoExec,
    Flag = "KnifeAutoExec",
    Callback = function(value72, ...) locals.saimaiExecConfig.KnifeAutoExec = value72 end,
  })

  knifeSection:CreateToggle({
    Name = "Force Exec",
    Locales = { EN = "Force Exec", TH = "บังคับอีโม" },
    Description = "Always force heavy execution attack when clicking",
    DescLocales = {
      EN = "Always force heavy execution attack when clicking",
      TH = "บังคับอีโม · กดคลิกแล้วอีโมทันที",
    },
    Default = locals.saimaiExecConfig.ForceKnifeExec,
    Flag = "ForceKnifeExec",
    Callback = function(value73, ...) locals.saimaiExecConfig.ForceKnifeExec = value73 end,
  })

  knifeSection:CreateToggle({
    Name = "Easy Emo",
    Locales = { EN = "Easy Emo", TH = "หมุนแทงง่าย" },
    Description = "Perform magnetic spin-stab dash on click with knife",
    DescLocales = {
      EN = "Perform magnetic spin-stab dash on click with knife",
      TH = "หมุนแทงง่าย · ถือมีดแล้วคลิกออกท่าหมุนดูดเป้าได้เลย",
    },
    Default = locals.saimaiExecConfig.EasyKnifeEmo,
    Flag = "EasyKnifeEmo",
    Callback = function(value74, ...)
      locals.saimaiExecConfig.EasyKnifeEmo = value74

      if not value74 then
        pcall(function(...) locals.combatRemote:FireServer("autoEmoHold", { active = false }) end)
      end
    end,
  })

  knifeSection:CreateToggle({
    Name = "Auto Knife",
    Locales = { EN = "Auto Knife", TH = "แทงอัตโนมัติ" },
    Description = "Automatically stab enemies in range without clicking",
    DescLocales = {
      EN = "Automatically stab enemies in range without clicking",
      TH = "แทงอัตโนมัติ · ถือมีดเข้าใกล้แล้วแทงเองไม่ต้องคลิก",
    },
    Default = locals.saimaiExecConfig.AutoKnife,
    Flag = "AutoKnife",
    Callback = function(value75, ...) locals.saimaiExecConfig.AutoKnife = value75 end,
  })

  knifeSection:CreateButton({
    Name = "Knife Skins",
    Locales = { EN = "Knife Skins", TH = "สกินมีด" },
    Description = "Preview & equip client-side bottle skins",
    DescLocales = { EN = "Preview & equip", TH = "พรีวิวสกินมีด" },
    Callback = function(...) makeTextButton5("knife") end,
  })
end

do
  local fistKickSection = fistKickTab:CreateSection({
    Name = "Fist & Kick",
    Locales = { EN = "Fist & Kick", TH = "หมัด & เตะ" },
  })

  fistKickSection:CreateToggle({
    Name = "Fast Punch Lock",
    Locales = { EN = "Fast Punch Lock", TH = "ต่อยไวล็อคเป้า" },
    Description = "Aim lock and stick to target during fast punches",
    DescLocales = {
      EN = "Aim lock and stick to target during fast punches",
      TH = "ต่อยไวล็อคเป้า · คลิกต่อยท่าไวและเกาะเป้าหมายเดิม",
    },
    Default = locals.saimaiExecConfig.FastFistLock,
    Flag = "FastFistLock",
    Callback = function(value76, ...)
      locals.saimaiExecConfig.FastFistLock = value76

      if not value76 then
        instance3 = nil
      end
    end,
  })

  fistKickSection:CreateToggle({
    Name = "Auto Fast Punch",
    Locales = {
      EN = "Auto Fast Punch",
      TH = "ต่อยรัวอัตโนมัติ",
    },
    Description = "Continuously throw fast punches near enemies",
    DescLocales = {
      EN = "Continuously throw fast punches near enemies",
      TH = "ต่อยรัวอัตโนมัติ · ถือหมัดเข้าใกล้แล้วต่อยเองต่อเนื่อง",
    },
    Default = locals.saimaiExecConfig.AutoFastFist,
    Flag = "AutoFastFist",
    Callback = function(value77, ...)
      locals.saimaiExecConfig.AutoFastFist = value77

      if not value77 then
        instance3 = nil
      end
    end,
  })

  fistKickSection:CreateToggle({
    Name = "Auto Guard Break",
    Locales = {
      EN = "Auto Guard Break",
      TH = "ทลายการ์ดอัตโนมัติ",
    },
    Description = "Automatically break blocking guards in melee range",
    DescLocales = {
      EN = "Automatically break blocking guards in melee range",
      TH = "ทลายการ์ดอัตโนมัติ · ถือหมัดใกล้คนที่ตั้งการ์ดจะต่อยแตกให้เอง",
    },
    Default = locals.saimaiExecConfig.AutoGuardBreak,
    Flag = "AutoGuardBreak",
    Callback = function(value78, ...) locals.saimaiExecConfig.AutoGuardBreak = value78 end,
  })

  fistKickSection:CreateToggle({
    Name = "Heavy Kick Lock",
    Locales = { EN = "Heavy Kick Lock", TH = "เตะ" },
    Description = "Lock onto closest enemy when pressing Q heavy kick",
    DescLocales = {
      EN = "Lock onto closest enemy when pressing Q heavy kick",
      TH = "ล็อคเป้าเตะ",
    },
    Default = locals.saimaiExecConfig.HeavyKickLock,
    Flag = "HeavyKickLock",
    Callback = function(value79, ...) locals.saimaiExecConfig.HeavyKickLock = value79 end,
  })

  fistKickSection:CreateToggle({
    Name = "Auto Heavy Kick",
    Locales = { EN = "Auto Heavy Kick", TH = "เตะอัตโนมัติ" },
    Description = "Automatically trigger aimed heavy kick near targets",
    DescLocales = {
      EN = "Automatically trigger aimed heavy kick near targets",
      TH = "เตะอัตโนมัติ",
    },
    Default = locals.saimaiExecConfig.AutoHeavyKick,
    Flag = "AutoHeavyKick",
    Callback = function(value80, ...) locals.saimaiExecConfig.AutoHeavyKick = value80 end,
  })

  defenseUtilitySection = defenseUtilityTab:CreateSection({
    Name = "Defense & Utility",
    Locales = { EN = "Defense & Utility", TH = "ป้องกัน & ตัวช่วย" },
  })

  defenseUtilitySection:CreateToggle({
    Name = "Anti Head-Crit",
    Locales = { EN = "Anti Head-Crit", TH = "หัวแข็ง" },
    Description = "Keep guard stance synced & smoothly turn aside on close swings",
    DescLocales = {
      EN = "Keep guard stance synced & smoothly turn aside on close swings",
      TH = "กันโดนตีหัว · รีท่าเล็งอัตโนมัติและเบี่ยงมุมหัวหลบแบบเนียน",
    },
    Default = locals.saimaiExecConfig.AntiHeadCrit,
    Flag = "AntiHeadCrit",
    Callback = function(value81, ...)
      locals.saimaiExecConfig.AntiHeadCrit = value81

      if value81 then
        now2 = os.clock()
      else
        temporaryValue98 = nil
        helperFunction15()
      end

      helperFunction14(value81)
    end,
  })

  defenseUtilitySection:CreateToggle({
    Name = "Auto Dodge",
    Locales = { EN = "Auto Dodge", TH = "หลบอัตโนมัติ" },
    Description = "Directionally dodge away from close incoming swing path",
    DescLocales = {
      EN = "Directionally dodge away from close incoming swing path",
      TH = "หลบอัตโนมัติ · อ่านทิศไม้แล้วหลบออกด้านข้างแบบเนียน",
    },
    Default = locals.saimaiExecConfig.AutoDodge,
    Flag = "AutoDodge",
    Callback = function(value82, ...)
      locals.saimaiExecConfig.AutoDodge = value82
      count2 = count2 + 1

      if not value82 then
        pcall(function(...)
          locals.combatRemote:FireServer("dodgeHold", { active = false, side = "C" })
        end)
      end
    end,
  })

  defenseUtilitySection:CreateToggle({
    Name = "Infinite Stamina",
    Locales = { EN = "Infinite Stamina", TH = "สเตมิน่าไม่ลด" },
    Description = "Keep stamina full while running and dodging",
    DescLocales = {
      EN = "Keep stamina full while running and dodging",
      TH = "สเตมิน่าไม่ลด",
    },
    Default = locals.saimaiExecConfig.InfStamina,
    Flag = "InfStamina",
    Callback = function(value83, ...)
      locals.saimaiExecConfig.InfStamina = value83
      pcall(function(...) locals.localPlayer:SetAttribute("SaimaiInfStamina", value83) end)
    end,
  })

  defenseUtilitySection:CreateToggle({
    Name = "Anti Stun",
    Locales = { EN = "Anti Stun", TH = "กันสตั้น" },
    Description = "Move or escape immediately when hit without stun lock",
    DescLocales = {
      EN = "Move or escape immediately when hit without stun lock",
      TH = "กันสตั้น · โดนตีแล้วเดินหรือหนีต่อได้ทันที",
    },
    Default = locals.saimaiExecConfig.AntiStun,
    Flag = "AntiStun",
    Callback = function(value84, ...) locals.saimaiExecConfig.AntiStun = value84 end,
  })

  defenseUtilitySection:CreateToggle({
    Name = "Auto Heal",
    Locales = { EN = "Auto Heal", TH = "ปั๊มยาอัตโนมัติ" },
    Description = "Automatically use heal when HP matches threshold",
    DescLocales = {
      EN = "Automatically use heal when HP matches threshold",
      TH = "ปั๊มยาอัตโนมัติ · ใช้ยาเมื่อเลือดถึงเกณฑ์ที่ตั้งไว้",
    },
    Default = locals.saimaiExecConfig.AutoHeal,
    Flag = "AutoHeal",
    Callback = function(value85, ...) locals.saimaiExecConfig.AutoHeal = value85 end,
  })
end

defenseUtilitySection:CreateToggle({
  Name = "Heal When >= Threshold",
  Locales = {
    EN = "Heal When ≥ Threshold",
    TH = "ปั๊มยาเมื่อเลือด ≥ (ปิด = ≤)",
  },
  Description = "Off: heal when HP <= threshold | On: heal when HP >= threshold",
  DescLocales = {
    EN = "Off: heal when HP <= threshold | On: heal when HP >= threshold",
    TH = "ปิด: ปั๊มเมื่อเลือด <= เกณฑ์ | เปิด: ปั๊มเมื่อเลือด >= เกณฑ์",
  },
  Default = locals.saimaiExecConfig.AutoHealAbove,
  Flag = "AutoHealAbove",
  Callback = function(value86, ...) locals.saimaiExecConfig.AutoHealAbove = value86 end,
})

defenseUtilitySection:CreateSlider({
  Name = "Heal Threshold",
  Locales = { EN = "Heal Threshold", TH = "เกณฑ์เลือดปั๊มยา" },
  Description = "HP threshold for Auto Heal",
  DescLocales = {
    EN = "HP threshold for Auto Heal",
    TH = "เกณฑ์เลือดสำหรับปั๊มยาอัตโนมัติ",
  },
  Min = 1,
  Max = 100,
  Default = locals.saimaiExecConfig.AutoHealThreshold,
  Increment = 1,
  Flag = "AutoHealThreshold",
  Callback = function(value87, ...)
    locals.saimaiExecConfig.AutoHealThreshold = math.clamp(tonumber(value87) or 60, 1, 100)
  end,
})

defenseUtilitySection:CreateToggle({
  Name = "Auto Armor",
  Locales = { EN = "Auto Armor", TH = "ใส่เกราะอัตโนมัติ" },
  Description = "Automatically equip armor when armor matches threshold",
  DescLocales = {
    EN = "Automatically equip armor when armor matches threshold",
    TH = "ใส่เกราะอัตโนมัติ · ใช้เกราะเมื่อเกราะถึงเกณฑ์ที่ตั้งไว้",
  },
  Default = locals.saimaiExecConfig.AutoArmor,
  Flag = "AutoArmor",
  Callback = function(value88, ...) locals.saimaiExecConfig.AutoArmor = value88 end,
})

defenseUtilitySection:CreateToggle({
  Name = "Armor When >= Threshold",
  Locales = {
    EN = "Armor When ≥ Threshold",
    TH = "ใส่เกราะเมื่อ ≥ (ปิด = ≤)",
  },
  Description = "Off: armor when <= threshold | On: armor when >= threshold",
  DescLocales = {
    EN = "Off: armor when <= threshold | On: armor when >= threshold",
    TH = "ปิด: ใส่เมื่อเกราะ <= เกณฑ์ | เปิด: ใส่เมื่อเกราะ >= เกณฑ์",
  },
  Default = locals.saimaiExecConfig.AutoArmorAbove,
  Flag = "AutoArmorAbove",
  Callback = function(value89, ...) locals.saimaiExecConfig.AutoArmorAbove = value89 end,
})

defenseUtilitySection:CreateSlider({
  Name = "Armor Threshold",
  Locales = { EN = "Armor Threshold", TH = "เกณฑ์เกราะ" },
  Description = "Armor threshold for Auto Armor",
  DescLocales = {
    EN = "Armor threshold for Auto Armor",
    TH = "เกณฑ์เกราะสำหรับใส่เกราะอัตโนมัติ",
  },
  Min = 0,
  Max = 100,
  Default = locals.saimaiExecConfig.AutoArmorThreshold,
  Increment = 5,
  Flag = "AutoArmorThreshold",
  Callback = function(value90, ...)
    locals.saimaiExecConfig.AutoArmorThreshold = math.clamp(tonumber(value90) or 50, 0, 100)
  end,
})

defenseUtilitySection:CreateToggle({
  Name = "No Heal/Armor Anim",
  Locales = {
    EN = "No Heal/Armor Anim",
    TH = "ไม่ติดอนิเมชั่นตอนใส่เกราะและยา | ฝั่งเราเท่านั้น",
  },
  Description = "Cancel HealKneel & ArmorEquip animation and movement lock",
  DescLocales = {
    EN = "Cancel HealKneel & ArmorEquip animation and movement lock",
    TH = "ตัดท่าฮิลและปั๊มยา",
  },
  Default = locals.saimaiExecConfig.NoHealArmorAnim,
  Flag = "NoHealArmorAnim",
  Callback = function(value91, ...) locals.saimaiExecConfig.NoHealArmorAnim = value91 end,
})

defenseUtilitySection:CreateToggle({
  Name = "Smart Combat",
  Locales = {
    EN = "Smart Combat",
    TH = "สู้ตามจังหวะอัตโนมัติ",
  },
  Description = "Auto-read range and enemy moves to choose optimal attacks",
  DescLocales = {
    EN = "Auto-read range and enemy moves to choose optimal attacks",
    TH = "สู้ตามจังหวะอัตโนมัติ · อ่านระยะและท่าศัตรูแล้วเลือกออกท่าให้เอง",
  },
  Default = locals.saimaiExecConfig.SmartCombat,
  Flag = "SmartCombat",
  Callback = function(value92, ...) locals.saimaiExecConfig.SmartCombat = value92 end,
})

skinSpawnerToggle = defenseUtilitySection:CreateToggle({
  Name = "Skin Spawner",
  Locales = { EN = "Skin Spawner", TH = "เสกสกิน" },
  Description = "Display selected weapon skin & FX on your screen",
  DescLocales = {
    EN = "Display selected weapon skin & FX on your screen",
    TH = "แสดงโมเดลและเอฟเฟกต์สกินที่เลือกบนจอเรา",
  },
  Default = locals.saimaiExecConfig.ClientSkinEnabled,
  Flag = "ClientSkinEnabled",
  Callback = function(value93, ...)
    locals.saimaiExecConfig.ClientSkinEnabled = value93
    helperFunction67()

    if value93 then
      task.delay(0.1, function(...)
        if locals.saimaiExecConfig.ClientSkinEnabled
          and (locals.saimaiExecConfig.ClientBatSkin or "default") == "default"
          and (locals.saimaiExecConfig.ClientKnifeSkin or "default") == "default" then
          local getLanguage3 = getGetLanguage()

          saimaiTownWindow:Notify({
            Title = (if getLanguage3 then "เสกสกิน" else "Skin Spawner"),
            Content = (if getLanguage3 then "กรุณาเลือกสกินใน Bat Skins / Knife Skins ก่อน แล้วถืออาวุธเพื่อแสดงผล" else "Select a skin in Bat Skins / Knife Skins first, then equip your weapon"),
            Duration = 4,
          })
        end
      end)
    end
  end,
})

defenseUtilitySection:CreateToggle({
  Name = "Ignore Friends",
  Locales = { EN = "Ignore Friends", TH = "กันล็อคเพื่อน" },
  Description = "Never lock, magnet or hit Roblox friends",
  DescLocales = {
    EN = "Never lock, magnet or hit Roblox friends",
    TH = "กันล็อคเพื่อน · ไม่ล็อคเป้าหรือดูดหัวเพื่อนในรายชื่อ Roblox",
  },
  Default = locals.saimaiExecConfig.IgnoreFriends,
  Flag = "IgnoreFriends",
  Callback = function(value94, ...)
    locals.saimaiExecConfig.IgnoreFriends = value94

    if value94 then
      helperFunction10()

      if instance5 and helperFunction12(instance5) then
        instance5 = nil
      end

      if temporaryValue99 and temporaryValue99.target and helperFunction12(temporaryValue99.target) then
        temporaryValue99 = nil
      end
    end
  end,
})

list19 = {}
descendantCache = setmetatable({}, { __mode = "k" })
originalTextCache = setmetatable({}, { __mode = "k" })
processedTextCache = setmetatable({}, { __mode = "k" })
originalImageCache = setmetatable({}, { __mode = "k" })
processedImageCache = setmetatable({}, { __mode = "k" })
originalDisplayNameCache = setmetatable({}, { __mode = "k" })
humanoidDescriptionCache = setmetatable({}, { __mode = "k" })
seen6 = {}
displayNameCache = {}
local temporaryValue553 = {}
local map10 = {}
local temporaryValue554 = 2
local list20 = {}
local temporaryValue555 = {}
local map11 = {}
local temporaryValue556 = {}
local temporaryValue557 = 1

local temporaryValue558 = {
  HP = true,
  RP = true,
  ID = true,
  OK = true,
  EN = true,
  TH = true,
  SW = true,
  NW = true,
  SE = true,
  NE = true,
  N = true,
  S = true,
  E = true,
  W = true,
  FPS = true,
  SBB = true,
  LIVE = true,
  ["1v1"] = true,
  ["2v2"] = true,
  ["3v3"] = true,
  ["5v5"] = true,
}

local temporaryValue559 = {
  Chat = true,
  BubbleChat = true,
  ExperienceChat = true,
  PlayerList = true,
  RobloxGui = true,
  SaimaiScoreboardGui = true,
  Saimai5v5UI = true,
  SaimaiInventoryGui = true,
  SaimaiDeathUI = true,
  SaimaiStreakFX = true,
  SaimaiAdminPublicOverlay = true,
  SaimaiIdCardGui = true,
  AllMenu = true,
  SaimaiRoomBrowser = true,
  SaimaiKillFeed = true,
  SaimaiStreamerFXGui = true,
  RainbowHUD = true,
  HotbarHUD = true,
  SBBLib_Interface = true,
  RankBoardGui = true,
}

local temporaryValue560 = {
  ["บัตรประจำตัวประชาชน"] = true,
  ["IDENTIFICATION CARD"] = true,
  ["FIRSTNAME - LASTNAME"] = true,
  ["DATE OF BIRTH"] = true,
  GENDER = true,
  ["—"] = true,
  ["-"] = true,
}

local function getReplaced(p55, ...)
  return (string.gsub(p55, "([%^%$%(%)%%%.%[%]%*%+%-%?])", "%%%1"))
end

local function getReplaced2(p56, ...)
  return (string.gsub(p56, "%%", "%%%%"))
end

local function getText(slot, ...)
  return string.format("%s%02d", "SIXBABYBOYHUB", slot)
end

local function getText2(slot2, ...)
  return string.format("%04d", slot2)
end

local function helperFunction84(localPlayer2, ...)
  if not localPlayer2 or not localPlayer2:IsA("Player") then
    return nil
  end

  local userId2 = localPlayer2.UserId
  local slot3 = temporaryValue553[userId2]

  if not slot3 then
    if localPlayer2 == locals.localPlayer then
      slot3 = 1
    else
      slot3 = temporaryValue554
      temporaryValue554 = temporaryValue554 + 1
    end

    temporaryValue553[userId2] = slot3
  end

  local uid = localPlayer2:GetAttribute("UID")
  local temporaryValue561 = map10[userId2]

  if not temporaryValue561 then
    temporaryValue561 = {
      slot = slot3,
      userId = userId2,
      userIdStr = tostring(userId2),
      name = localPlayer2.Name,
      displayName = localPlayer2.DisplayName,
      uidStr = (if uid ~= nil then tostring(uid) else nil),
    }

    map10[userId2] = temporaryValue561
  else
    temporaryValue561.name = localPlayer2.Name
    temporaryValue561.displayName = localPlayer2.DisplayName

    if uid ~= nil then
      temporaryValue561.uidStr = tostring(uid)
    end
  end

  return temporaryValue561
end

local function helperFunction85(...)
  helperFunction84(locals.localPlayer)
  local list21 = {}

  for _, value95 in ipairs(locals.players:GetPlayers()) do
    if value95 ~= locals.localPlayer then
      table.insert(list21, value95)
    end
  end

  table.sort(list21, function(p57, p58, ...) return p57.UserId < p58.UserId end)

  for _, value96 in ipairs(list21) do
    helperFunction84(value96)
  end

  table.clear(list20)
  table.clear(temporaryValue555)
  table.clear(map11)

  local seen7 = {}

  local function helperFunction86(key26, fake, p59, ...)
    if type(key26) ~= "string" or #key26 < 2 or seen7[key26] then
      return
    end

    seen7[key26] = true
    local isAsciiWord = string.match(key26, "^[%w_]+$") ~= nil

    table.insert(list20, {
      raw = key26,
      escaped = getReplaced(key26),
      fake = fake,
      fakeRepl = getReplaced2(fake),
      len = #key26,
      isAt = p59 == true,
      isAsciiWord = isAsciiWord,
      isProtectedShort = #key26 <= 3 and temporaryValue558[string.upper(key26)] == true,
    })
  end

  for _, value97 in pairs(map10) do
    local text5 = getText(value97.slot)
    local text6 = getText2(value97.slot)

    if value97.uidStr and value97.uidStr ~= "" then
      temporaryValue555[value97.uidStr] = text6
    end

    if value97.userIdStr and #value97.userIdStr >= 5 then
      map11[value97.userIdStr] = text6
    end

    if value97.name and value97.name ~= "" then
      helperFunction86("@" .. value97.name, "@" .. text5, true)
      helperFunction86(value97.name, text5, false)
    end

    if value97.displayName and value97.displayName ~= "" and value97.displayName ~= value97.name then
      helperFunction86(value97.displayName, text5, false)
    end
  end

  local saimaiTikTokUser = locals.localPlayer
    and locals.localPlayer:GetAttribute("SaimaiTikTokUser")

  if type(saimaiTikTokUser) == "string" and saimaiTikTokUser ~= "" then
    local replaced = string.gsub(saimaiTikTokUser, "^@+", "")

    if replaced ~= "" then
      local temporaryValue562 = "SIXBABYBOYHUB01"
      helperFunction86("@" .. replaced, "@" .. temporaryValue562, true)
      helperFunction86(replaced, "SIXBABYBOYHUB01", false)
    end
  end

  table.sort(list20, function(p60, p61, ...)
    if p60.len ~= p61.len then
      return p60.len > p61.len
    end

    if p60.isAt ~= p61.isAt then
      return p60.isAt
    end

    return p60.raw < p61.raw
  end)
end

local function helperFunction87(p62, ...)
  local parent7 = p62
  local name2 = nil

  while parent7 and parent7 ~= game do
    if parent7:IsA("LayerCollector") or parent7.Name == "RankBoardGui" then
      name2 = parent7.Name
    end

    parent7 = parent7.Parent
  end

  return name2 or ""
end

local function helperFunction88(instance65, p63, ...)
  local parent8 = instance65 and instance65.Parent

  if not parent8 then
    return false
  end

  for _, value98 in ipairs(parent8:GetChildren()) do
    if value98 ~= instance65 and value98:IsA("TextLabel") then
      local text7 = originalTextCache[value98] or value98.Text

      if text7 == p63 then
        return true
      end
    end
  end

  return false
end

local function helperFunction89(instance66, p64, ...)
  if type(p64) ~= "string" or p64 == "" then
    return p64
  end

  if instance66:IsA("TextBox") then
    return p64
  end

  local temporaryValue563 = helperFunction87(instance66)
  local temporaryValue564 = "00"
  local temporaryValue565 = "SIXBABYBOYHUB01"
  local temporaryValue566 = "0001"
  local replaced2 = p64

  local function helperFunction90(key27, p65, ...)
    if p65 then
      return getText(p65)
    end

    for _, value99 in ipairs(list20) do
      if not value99.isAt and key27 == value99.raw then
        return value99.fake
      end
    end

    local temporaryValue567 = temporaryValue556[key27]

    if not temporaryValue567 then
      temporaryValue567 = temporaryValue557
      temporaryValue557 = temporaryValue557 + 1
      temporaryValue556[key27] = temporaryValue567
    end

    return getText(temporaryValue567)
  end

  if instance66.Name == "NameLbl" and temporaryValue563 == "RankBoardGui" then
    local temporaryValue568 = nil
    local parent9 = instance66.Parent

    if parent9 then
      local rankLbl = parent9:FindFirstChild("RankLbl")

      if rankLbl and rankLbl:IsA("TextLabel") then
        temporaryValue568 = tonumber(string.match(rankLbl.Text, "%d+"))
      end
    end

    return helperFunction90(p64, temporaryValue568)
  end

  if temporaryValue563 == "AllMenu" and instance66:IsA("TextLabel")
    and instance66.Position == UDim2.fromOffset(102, 0)
    and instance66:FindFirstAncestor("Leaderboard") then
    return helperFunction90(p64, nil)
  end

  if temporaryValue563 == "SaimaiStreamerFXGui" then
    local temporaryValue569, temporaryValue570, temporaryValue571 = string.match(replaced2, "^(%S+%s+)(%S+)(%s+ส่ง%s+.+)$")

    if not temporaryValue569 then
      temporaryValue569, temporaryValue570, temporaryValue571 = string.match(
        replaced2, "^(%S+%s+)(%S+)(%s+กดติดตามช่องแล้ว!)$"
      )
    end

    if temporaryValue569 and temporaryValue570 and temporaryValue571 then
      return temporaryValue569 .. helperFunction90(temporaryValue570, nil) .. temporaryValue571
    end
  end

  if instance66.Name == "Initials" and (temporaryValue563 == "AllMenu" or temporaryValue563 == "SaimaiRoomBrowser") then
    return "SI"
  end

  if temporaryValue563 == "AllMenu" and instance66:FindFirstAncestor("Profile") then
    if helperFunction88(instance66, "ห้อง") then
      return "#" .. temporaryValue564
    end

    if helperFunction88(instance66, "ID") and string.sub(replaced2, 1, 1) == "#" then
      return "#" .. temporaryValue566
    end
  end

  if (temporaryValue563 == "SaimaiRoomBrowser" or temporaryValue563 == "AllMenu") and replaced2 == "ห้องนี้" then
    return "ว่าง"
  end

  if temporaryValue563 == "SaimaiIdCardGui" and instance66:FindFirstAncestor("IdCard") then
    if instance66:FindFirstAncestor("IdChip") then
      replaced2 = string.gsub(replaced2, "(ID%s*#?%s*)(%d+)", function(p66, key28, ...)
        return p66 .. (temporaryValue555[key28] or temporaryValue566)
      end)

      return replaced2
    end

    if string.sub(replaced2, 1, 1) == "@" then
      for _, value100 in ipairs(list20) do
        if value100.isAt and replaced2 == value100.raw then
          return value100.fake
        end
      end

      return "@" .. temporaryValue565
    end

    if instance66.Parent and instance66.Parent.Name == "InfoCol" then
      if string.match(replaced2, "^%d%d?/%d%d?/%d%d%d?%d?$") then
        return "99/99/99"
      end

      if not temporaryValue560[replaced2] and not string.find(replaced2, "♂", 1, true)
        and not string.find(replaced2, "♀", 1, true) then
        return temporaryValue565
      end
    end
  end

  if string.match(replaced2, "^%d%d?/%d%d?/%d%d%d?%d?$") then
    replaced2 = "99/99/99"
  else
    replaced2 = string.gsub(
      replaced2, "(<font[^>]*>วันที่</font>%s*)%d%d?/%d%d?/%d%d%d?%d?", "%199/99/99"
    )

    replaced2 = string.gsub(
      replaced2, "(วันที่%s*:?%s*)%d%d?/%d%d?/%d%d%d?%d?", "%199/99/99"
    )

    replaced2 = string.gsub(
      replaced2, "([Dd][Aa][Tt][Ee]%s*:?%s*)%d%d?/%d%d?/%d%d%d?%d?", "%199/99/99"
    )
  end

  if (temporaryValue563 == "HotbarHUD" or temporaryValue563 == "PhoneGui") and string.match(replaced2, "^%d%d?:%d%d$") then
    replaced2 = "99:99"
  else
    replaced2 = string.gsub(
      replaced2, "(<font[^>]*>เวลา</font>%s*)%d%d?:%d%d", "%199:99"
    )

    replaced2 = string.gsub(replaced2, "(เวลา%s*:?%s*)%d%d?:%d%d", "%199:99")
    replaced2 = string.gsub(replaced2, "([Tt][Ii][Mm][Ee]%s*:?%s*)%d%d?:%d%d", "%199:99")
  end

  if temporaryValue563 == "SaimaiScoreboardGui" then
    if instance66.Parent and string.sub(instance66.Parent.Name, 1, 4) == "Plr_"
      and string.match(replaced2, "^#%d+$") then
      local temporaryValue572 = tonumber(string.sub(instance66.Parent.Name, 5))
      local temporaryValue573 = (if temporaryValue572 then temporaryValue553[temporaryValue572] else nil)

      if temporaryValue573 then
        return "#" .. getText2(temporaryValue573)
      end

      local part = string.sub(replaced2, 2)
      return "#" .. (temporaryValue555[part] or temporaryValue566)
    end
  end

  local temporaryValue574 = "00"

  replaced2 = string.gsub(replaced2, "(ห้อง%s*#%s*)%d+", "%1" .. temporaryValue574)
  replaced2 = string.gsub(replaced2, "(สนามแข่ง%s*#%s*)%d+", "%1" .. temporaryValue574)
  replaced2 = string.gsub(replaced2, "(Room%s*#%s*)%d+", "%1" .. temporaryValue574)

  local temporaryValue575 = tonumber(locals.replicatedStorage:GetAttribute("SaimaiRoomId")) or 0

  if temporaryValue575 > 0 then
    local temporaryValue576 = tostring(temporaryValue575)

    replaced2 = string.gsub(
      replaced2, "(ห้อง%s+)" .. temporaryValue576 .. "(%f[^%d])", "%1#" .. temporaryValue574 .. "%2"
    )

    replaced2 = string.gsub(
      replaced2, "(Room%s+)" .. temporaryValue576 .. "(%f[^%d])", "%1#" .. temporaryValue574 .. "%2"
    )
  end

  replaced2 = string.gsub(replaced2, "(<font[^>]*>ID</font>%s*)(%d+)", function(p67, key29, ...)
    return p67 .. (temporaryValue555[key29] or temporaryValue566)
  end)

  replaced2 = string.gsub(replaced2, "(ID%s*:%s*)(%d+)", function(p68, key30, ...)
    return p68 .. (temporaryValue555[key30] or temporaryValue566)
  end)

  replaced2 = string.gsub(replaced2, "(ID%s*#%s*)(%d+)", function(p69, key31, ...)
    return p69 .. (temporaryValue555[key31] or temporaryValue566)
  end)

  replaced2 = string.gsub(replaced2, "(%(ID%s+)(%d+)", function(p70, key32, ...)
    return p70 .. (temporaryValue555[key32] or temporaryValue566)
  end)

  if temporaryValue563 == "SaimaiIdCardGui" or temporaryValue563 == "SaimaiInventoryGui" or temporaryValue563 == "SaimaiScoreboardGui"
    or temporaryValue563 == "SaimaiDeathUI" then
    replaced2 = string.gsub(replaced2, "(%f[%a]ID%s+)(%d+)", function(p71, key33, ...)
      return p71 .. (temporaryValue555[key33] or temporaryValue566)
    end)
  end

  if temporaryValue563 ~= "SaimaiDressingUI" and string.match(replaced2, "^#%d+$") then
    local part2 = string.sub(replaced2, 2)

    if temporaryValue555[part2] then
      replaced2 = "#" .. temporaryValue555[part2]
    elseif temporaryValue575 > 0 and part2 == tostring(temporaryValue575)
      and (temporaryValue563 == "AllMenu" or temporaryValue563 == "SaimaiScoreboardGui" or temporaryValue563 == "SaimaiRoomBrowser") then
      replaced2 = "#" .. temporaryValue564
    end
  end

  local temporaryValue577 = temporaryValue559[temporaryValue563] == true

  for _, value101 in ipairs(list20) do
    if string.find(replaced2, value101.raw, 1, true) then
      if replaced2 == value101.raw then
        replaced2 = value101.fake
      elseif value101.isAt then
        replaced2 = string.gsub(replaced2, value101.escaped, value101.fakeRepl)
      elseif not value101.isProtectedShort then
        if value101.len >= 4 then
          if value101.isAsciiWord then
            replaced2 = string.gsub(
              replaced2, "%f[%w_]" .. value101.escaped .. "%f[^%w_]", value101.fakeRepl
            )
          else
            replaced2 = string.gsub(replaced2, value101.escaped, value101.fakeRepl)
          end
        elseif temporaryValue577 then
          if value101.isAsciiWord then
            replaced2 = string.gsub(
              replaced2, "%f[%w_]" .. value101.escaped .. "%f[^%w_]", value101.fakeRepl
            )
          else
            replaced2 = string.gsub(replaced2, value101.escaped, value101.fakeRepl)
          end
        end
      end
    end
  end

  for key34, value102 in pairs(map11) do
    if string.find(replaced2, key34, 1, true) then
      replaced2 = string.gsub(replaced2, "%f[%d]" .. key34 .. "%f[^%d]", getReplaced2(value102))
    end
  end

  return replaced2
end

local function helperFunction91(instance67, p72, ...)
  if type(p72) == "string" and p72 ~= "" then
    local lower = string.lower(p72)

    if string.find(lower, "rbxthumb://type=avatar", 1, true) then
      return true
    end
  end

  if instance67.Name == "AvatarImg" and instance67:FindFirstAncestor("SaimaiIdCardGui") then
    return true
  end

  return false
end

local function helperFunction92(key35, ...)
  if not locals.saimaiExecConfig.StreamerMode or not key35 or not key35.Parent then
    return
  end

  if not (key35:IsA("TextLabel") or key35:IsA("TextButton")) then
    return
  end

  local ok11, result5 = pcall(function(...) return key35.Text end)

  if not ok11 or type(result5) ~= "string" then
    return
  end

  if processedTextCache[key35] ~= nil and result5 == processedTextCache[key35] then
    return
  end

  originalTextCache[key35] = result5
  local text8 = helperFunction89(key35, result5)

  if text8 ~= result5 then
    processedTextCache[key35] = text8
    seen6[key35] = true
    pcall(function(...) key35.Text = text8 end)
  else
    processedTextCache[key35] = nil
  end
end

local function helperFunction93(key36, ...)
  if not locals.saimaiExecConfig.StreamerMode or not key36 or not key36.Parent then
    return
  end

  if not (key36:IsA("ImageLabel") or key36:IsA("ImageButton")) then
    return
  end

  local ok12, result6 = pcall(function(...) return key36.Image end)

  if not ok12 or type(result6) ~= "string" then
    return
  end

  if processedImageCache[key36] ~= nil and result6 == processedImageCache[key36] then
    return
  end

  if helperFunction91(key36, result6) then
    originalImageCache[key36] = result6
    processedImageCache[key36] = ""
    seen6[key36] = true
    pcall(function(...) key36.Image = "" end)
  end
end

local function helperFunction94(descendant3, ...)
  if not locals.saimaiExecConfig.StreamerMode or not descendant3 then
    return
  end

  if descendant3:IsA("TextLabel") or descendant3:IsA("TextButton") then
    if descendant3:FindFirstAncestor("VersionContainer") then
      return
    end

    helperFunction92(descendant3)

    if not descendantCache[descendant3] then
      local ok13, result7 = pcall(function(...)
        return descendant3:GetPropertyChangedSignal("Text"):Connect(function(...)
          if locals.saimaiExecConfig.StreamerMode then
            helperFunction92(descendant3)
          end
        end)
      end)

      if ok13 and result7 then
        descendantCache[descendant3] = result7
        seen6[descendant3] = true
      end
    end
  elseif descendant3:IsA("ImageLabel") or descendant3:IsA("ImageButton") then
    helperFunction93(descendant3)

    if not descendantCache[descendant3] then
      local ok14, result8 = pcall(function(...)
        return descendant3:GetPropertyChangedSignal("Image"):Connect(function(...)
          if locals.saimaiExecConfig.StreamerMode then
            helperFunction93(descendant3)
          end
        end)
      end)

      if ok14 and result8 then
        descendantCache[descendant3] = result8
        seen6[descendant3] = true
      end
    end
  end
end

local function helperFunction95(p73, humanoid13, ...)
  if not locals.saimaiExecConfig.StreamerMode or not p73 or not humanoid13
    or not humanoid13.Parent then
    return
  end

  local temporaryValue578 = helperFunction84(p73)

  if not temporaryValue578 then
    return
  end

  local displayName = getText(temporaryValue578.slot)

  if originalDisplayNameCache[humanoid13] == nil then
    originalDisplayNameCache[humanoid13] = humanoid13.DisplayName
  end

  displayNameCache[humanoid13] = p73

  if humanoid13.DisplayName ~= displayName then
    pcall(function(...) humanoid13.DisplayName = displayName end)
  end

  if not humanoidDescriptionCache[humanoid13] then
    local ok15, result9 = pcall(function(...)
      return humanoid13:GetPropertyChangedSignal("DisplayName"):Connect(function(...)
        if locals.saimaiExecConfig.StreamerMode and humanoid13.Parent then
          local temporaryValue579 = helperFunction84(p73)

          if temporaryValue579 then
            local displayName2 = getText(temporaryValue579.slot)

            if humanoid13.DisplayName ~= displayName2 then
              originalDisplayNameCache[humanoid13] = humanoid13.DisplayName
              pcall(function(...) humanoid13.DisplayName = displayName2 end)
            end
          end
        end
      end)
    end)

    if ok15 and result9 then
      humanoidDescriptionCache[humanoid13] = result9
    end
  end
end

local function helperFunction96(...)
  if not locals.saimaiExecConfig.StreamerMode then
    return
  end

  helperFunction85()

  for key37 in pairs(seen6) do
    if key37 and key37.Parent then
      if key37:IsA("TextLabel") or key37:IsA("TextButton") then
        local temporaryValue580 = originalTextCache[key37]

        if temporaryValue580 ~= nil then
          local text9 = helperFunction89(key37, temporaryValue580)

          if text9 ~= temporaryValue580 then
            processedTextCache[key37] = text9
            pcall(function(...) key37.Text = text9 end)
          elseif processedTextCache[key37] ~= nil then
            processedTextCache[key37] = nil
            pcall(function(...) key37.Text = temporaryValue580 end)
          end
        end
      elseif key37:IsA("ImageLabel") or key37:IsA("ImageButton") then
        helperFunction93(key37)
      end
    else
      seen6[key37] = nil
    end
  end

  for key38, value103 in pairs(displayNameCache) do
    if key38 and key38.Parent and value103 then
      local temporaryValue581 = helperFunction84(value103)

      if temporaryValue581 then
        local displayName3 = getText(temporaryValue581.slot)

        if key38.DisplayName ~= displayName3 then
          pcall(function(...) key38.DisplayName = displayName3 end)
        end
      end
    else
      displayNameCache[key38] = nil
    end
  end
end

local function helperFunction97(player3, ...)
  if not locals.saimaiExecConfig.StreamerMode or not player3 then
    return
  end

  helperFunction84(player3)

  local function helperFunction98(instance68, ...)
    if not locals.saimaiExecConfig.StreamerMode or not instance68 then
      return
    end

    local humanoid14 = instance68:FindFirstChildOfClass("Humanoid")
      or instance68:WaitForChild("Humanoid", 10)

    if humanoid14 and locals.saimaiExecConfig.StreamerMode then
      helperFunction95(player3, humanoid14)
    end
  end

  if player3.Character then
    task.spawn(helperFunction98, player3.Character)
  end

  table.insert(list19, player3.CharacterAdded:Connect(function(character7, ...)
    if locals.saimaiExecConfig.StreamerMode then
      task.spawn(helperFunction98, character7)
    end
  end))

  table.insert(list19, player3:GetAttributeChangedSignal("UID"):Connect(function(...)
    if locals.saimaiExecConfig.StreamerMode then
      helperFunction84(player3)
      helperFunction96()
    end
  end))
end

local function helperFunction99(...)
  local list22 = {}
  local seen8 = {}

  local function helperFunction100(key39, ...)
    if key39 and not seen8[key39] then
      seen8[key39] = true
      table.insert(list22, key39)
    end
  end

  local playerGui2 = locals.localPlayer:FindFirstChild("PlayerGui")
  helperFunction100(playerGui2)

  if typeof(gethui) == "function" then
    local ok16, hui2 = pcall(gethui)

    if ok16 and hui2 then
      helperFunction100(hui2)
    end
  end

  local ok17, result10 = pcall(function(...) return locals.coreGui end)

  if ok17 and result10 then
    for _, value104 in ipairs({
      "PlayerList", "RobloxGui", "ExperienceChat", "TopBarApp", "SocialContextToast",
    }) do
      local findFirstChild6 = result10:FindFirstChild(value104)

      if findFirstChild6 then
        helperFunction100(findFirstChild6)
      end
    end
  end

  local saimaiDomeArena = locals.workspace:FindFirstChild("SaimaiDomeArena")

  if saimaiDomeArena then
    for _, value105 in ipairs(saimaiDomeArena:GetDescendants()) do
      if value105:IsA("SurfaceGui") and value105.Name == "RankBoardGui" then
        helperFunction100(value105)
      end
    end
  end

  return list22
end

local function helperFunction101(...)
  for _, value106 in ipairs(list19) do
    if value106 and value106.Connected then
      pcall(function(...) value106:Disconnect() end)
    end
  end

  table.clear(list19)

  for key40 in pairs(seen6) do
    local temporaryValue582 = descendantCache[key40]

    if temporaryValue582 and temporaryValue582.Connected then
      pcall(function(...) temporaryValue582:Disconnect() end)
    end

    descendantCache[key40] = nil
  end

  for key41 in pairs(displayNameCache) do
    local temporaryValue583 = humanoidDescriptionCache[key41]

    if temporaryValue583 and temporaryValue583.Connected then
      pcall(function(...) temporaryValue583:Disconnect() end)
    end

    humanoidDescriptionCache[key41] = nil
  end
end

local function helperFunction102(p74, ...)
  locals.saimaiExecConfig.StreamerMode = p74 == true
  helperFunction101()

  if not locals.saimaiExecConfig.StreamerMode then
    for key42 in pairs(seen6) do
      if key42 and key42.Parent then
        if (key42:IsA("TextLabel") or key42:IsA("TextButton")) and originalTextCache[key42] ~= nil then
          local text10 = originalTextCache[key42]
          local temporaryValue584 = processedTextCache[key42]

          pcall(function(...)
            if temporaryValue584 == nil or key42.Text == temporaryValue584 then
              key42.Text = text10
            end
          end)
        elseif (key42:IsA("ImageLabel") or key42:IsA("ImageButton")) and originalImageCache[key42] ~= nil then
          local image = originalImageCache[key42]
          local temporaryValue585 = processedImageCache[key42]

          pcall(function(...)
            if temporaryValue585 == nil or key42.Image == temporaryValue585 then
              key42.Image = image
            end
          end)
        end
      end

      originalTextCache[key42] = nil
      processedTextCache[key42] = nil
      originalImageCache[key42] = nil
      processedImageCache[key42] = nil
    end

    table.clear(seen6)

    for key43, value107 in pairs(displayNameCache) do
      if key43 and key43.Parent then
        local displayName4 = originalDisplayNameCache[key43] or value107 and value107.DisplayName

        if displayName4 ~= nil then
          pcall(function(...) key43.DisplayName = displayName4 end)
        end
      end

      originalDisplayNameCache[key43] = nil
    end

    table.clear(displayNameCache)
    return
  end

  helperFunction85()

  for _, value108 in ipairs(locals.players:GetPlayers()) do
    helperFunction97(value108)
  end

  table.insert(list19, locals.players.PlayerAdded:Connect(function(player4, ...)
    if locals.saimaiExecConfig.StreamerMode then
      helperFunction97(player4)
      helperFunction96()
    end
  end))

  for _, value109 in ipairs({ "SaimaiRoomId", "SaimaiMatchHubId" }) do
    table.insert(list19, locals.replicatedStorage:GetAttributeChangedSignal(value109):Connect(function(...)
      if locals.saimaiExecConfig.StreamerMode then
        helperFunction96()
      end
    end))
  end

  table.insert(list19, locals.localPlayer:GetAttributeChangedSignal("SaimaiTikTokUser"):Connect(function(...)
    if locals.saimaiExecConfig.StreamerMode then
      helperFunction96()
    end
  end))

  local list23 = helperFunction99()

  for _, value110 in ipairs(list23) do
    pcall(function(...)
      for _, value111 in ipairs(value110:GetDescendants()) do
        helperFunction94(value111)
      end
    end)

    local ok18, result11 = pcall(function(...)
      return value110.DescendantAdded:Connect(function(descendant4, ...)
        if locals.saimaiExecConfig.StreamerMode then
          helperFunction94(descendant4)
        end
      end)
    end)

    if ok18 and result11 then
      table.insert(list19, result11)
    end
  end
end

do
  local function helperFunction103(...)
    local temporaryValue586 = {
      "\194q;(@QTp<", '\194\\"$B+', "\194;`L", "\194#N?m%(6", "\194p/M[(", "\194!??&[#5Ql`",
      "\194LYsc)J!", "\194[Jg9OX*&", "\194ff!FXLa*8F?`HbG%Ad", "\194`n1D<&`Gb/rb*$",
      "\194%(c0bFRidX", "\194P\\U", "\194<$a8rEq", "\194:g-P", '\194R<PW!&"G',
      "\194PK#c^I?9NC?W", "\194L)*^", "\194Y`,d]lgn3o", "\194-rP6kfr-mS@)gA[<3", "\194=7@@cBD",
      "\194o#\\?Z", '\194[O4"7j\\', "\194", "\194T9C:<kUXc-j:", "\194C#", "\194QjamWqd",
      '\194bk=@D0B76mu-")', "\194l-gm<", "\194b`(7_ZrL", "\1945m9b5", "\194k$>!:DCQPSGg<WM(qt",
      "\1945.&,+()", "\194;kQLmt\"YEIE3OBIl'3", "\194Pj;dM(JfjYh\\gm", "\1948'>@2`L1^9H6)=Iun;",
      "\194<PYt5SVe", "\194LG#Ro[C", "\194k2'#(eJeiAM7=W", "\194f(PYHG:",
      '\194OM"A^@sj,*L7k-99h"', "\194/9mJVuPdhPr2\"_'rNXC", "\194;+;B_nV`",
      "\194B%^ol7R*TM=\\r6uR5F*]6SQnGUt]_':1", "\1944.HR#'Moriqd", "\194;UcD%Yr", "\194k/T+X",
      "\194Rcr=r_>)", "\194U]Z;KL[Z@R", "\194tmn3RZ:", "\194<6K/.!$?", "\194$UOke[j?``$qr",
      "\194h\\/DffV0", "\194?^0,Ah3,KK-P/?u4d<", "\194UI<lodl,bI", "\194OLXO?TqC!.:WotI9P",
      "\194P,%,-Qb.A6!7!h[hH4IouJH<bE3:Y", "\194U44!U", "\194o#`^M,>",
      "\194:YqepP3VWGu?cau-oLd+2Fdl&!!", "\194)f-(I_65", "\194>b'$g", "\194QY,!)Q9ksnM7Bu",
      '\194pCF"`r_slO', "\194[et[`", "\1946d1&GBD", '\194j+[Vc4")\\#c?,f<*^o',
      "\194Um'6a-X1mVH*.!#", "\194J16:KW!", "\194TK=cp?Y[/QOTr/)c!", "\194`bGR%", "\194O,2e5",
      "\194u$Df2", "\194,;AYWTuS=q^bNrO23A", "\194J?\\Z\\", "\194?4fB", "\194SRb\\#%5Y",
      "\194^6WhNC%5Pi,m[pW6P", "\194YaO.961X", "\194,086P_cNJIR3ojb", "\194BE!W`(id0tC2]7J",
      "\194/l&YQ5$!$r", "\194g$hg:R2u!(QJ>#2i!", "\194?8i$h#W", "\194_\"'qmhK", "\1945\\=0N[C",
      "\194bk=1Xo4Ds", "\194XHEao2Ad=mBarQPgjW", "\194F;ji", "\1943ph@Hi3;h-", "\194@4,i,?J",
      "\194mK&au>)):6Q1I", "\194\\+7<?ccR", "\194JI$'>O?e2%1fo620)", "\194W(=X-<7gIWVZ$'<5pJ",
      "\194r.s;)+)", '\194bZi"e', "\1949EbPM.&)+g:U18C", "\194^ZbT?R@Y", "\194?W?", "\194<)",
      '\194VGH0p"l1', "\194bNj[FeIP`B*-Tr6", "\194>WG6=Q%`", "\194++4b<@&:,:",
      "\194-W;N^RD?>L3'ph", "\194.%PP;:^i", "\194RgXpA/&C3", "\194$C&`BCEOZ`k,2/3+kSb",
      '\1943u5R!`(e:=Z"Ru`o<)', "\194DdFBLWf?RXm)V7PC['", "\194Ci&eZ72lp4B]_K]", "\194Ydf)Y",
      "\194f2AW.;fCbp=ODPmn30", "\1946i/0a!=tn`\\rBd&#[1UmKRO5>h7", "\194&Q6gDNi9V",
      "\194g]JrLF9", '\194"miC@Haq/A31G#T%t', "\194:$u_C8WUPSl7Tr:", "\1940&J-`",
      "\194bT.d1@\\", "\19405D<#&l.rZZ?pMe", "\1947T)c&", "\194@@mDPo=A4,j(%khRfJ", "\194OHN2@",
      '\194N/.9+-DST9WuR?YCW(Ao3d4d5p"YmQUe', '\1942$s"TL=Qk]CFaHCUZ4GP4Oaf5qP?dY<)',
      "\194(Ym8`#jej]S]I*$R-9", "\194!lAQ`D(B", "\194CQ.gVQ)<41l_#uUel",
      "\194>fp$<_dqS8'2Q5\"Us", "\194+`P3E<];h9", "\194oV;BhRt", "\194XBi?*mc-imm7erahkt",
      "\194\\CZu", "\194jF/*f+V", "\194uk%KC", "\194\\E(U_TY", "\1948uSI*:s!(",
      '\194"iO=Ba8jm&', "\194EOU#Rm@)", "\194L<MIg27>u_+Sjs[Muf", "\194<*P6", "\194`lt]*",
      "\194%Pdqi", "\194&LW#]c!", "\194QlbnkOBAe", "\194m\\UoY", "\194<$$u)gd",
      "\194f/XQBg4t#q'tprE*sM", "\194*+jtl5MA", "\194iZRml", "\194L:qharDDI^+#oj<",
      "\194>LE<AWB7:iJ>E", "\194o#t3I=<;/&8=A)[A]7", "\194*Qg", "\194!65DU,XXL6u&t",
      "\194.ZI:n)G=\\R8Bq<fHb)", "\194W/Md6#W", "\194Ve.B8i]Ap8%kk$2-G", "\194hj>V\\5_Z=,",
      "\194CMh:7Sa4<q,d'K", "\194^7X&Yh@o", "\194UG5frB[3+Y-6D", "\194(\\\\JI4V#Ep>d",
      '\194jr\\i@Wm"M7\\K)XU+ol', "\194+f_`<\\%.=Y8=XGBA`)eg6*+", "\194rli;_,6n%&h7BL/7No",
      "\194C=='I5<NV7nsudi$2>H*", "\194YL/=t.<M&V2qItnTo", "\194YfP'JeK\"cC", '\194gh"F:3?:',
      "\194q0a8F3&4@E:N%O", '\19475R&CB,Cr&7mNq)E"', "\194$iCIHfES", '\194m-4=MV_Z94K;a]0,"',
      "\194.`202.V", "\194FD=bm,HQ", "\194!G0PZt*NlNgt,J9+.Bp#", "\194j_&Ug", "\194qqum",
      '\194NWZ7&4"', "\194aIZL<RQ?*Z+a>t1=(Z", "\194ROT,GkS>-", "\194DHfIJJHVu;",
      "\194+JY&k11&", "\194@ju`!C#kZE", "\194MFOFYk<gQOL%]+R", "\194>T%t>h3iJNr<#&V*@&",
      "\194.ZhJBnLC'kQJ", "\194%XX>6,35", "\194SVj$u8RNWMf:lF", "\194^gMWF", "\194YEdT-?*6",
      '\194AuBr!"VIp-$?8Dd', "\194-33p[eHG", "\194(,o]$)fAj3", "\194rVMki", "\194d/q+DU%L+*",
      "\194#JmSkn;q]-6P", "\194N7CC.na1?5<luUaD_teU<`jdqj:", "\194Z$.]u", "\194VL>'N",
      '\1944.LF"ltK*', "\194iMU*U1$6YD", "\194<F`0@%n6", '\194O<=F"GrrVekGkk7',
      "\194kU:NG.](8TbJ", "\194oVcf5?JE", "\194AC-I#", "\194R9i4p?BjrjA<u/9Wt", "\194dpnCC",
      "\194;?QDLU+T", "\1948b3e1d*#", "\194UYTIDc/Or,$C7ucBW9", "\194DA7&?`QU",
      "\194nqn45u5T?p", "\19489e&hK-^2V)-AqmN2]%T1O[", "\194[1nhX.%oOn*(k$beJ", "\1942#3J`$TG",
      "\19466,k`Lth$H", "\194@,Xphg_=Fb`$:J(gG?", "\194&3b@a6R", "\194BF@7q:1", "\194Y0X.;<]%o",
      "\194`A_heC:", "\1948Ha5M,Lj]_#W", "\194Ho7sT%bcrc!8^'1", '\194pf:g^Y2Qof"Jc4',
      "\194^[rKMMo8WB`p*r2g9[", "\194E%RQ^", '\194S+N>o"&', "\194Ptd", "\194U#YW!rW",
      "\194OZbKX0#a/p", "\194-IJGr", "\194nM=A1p;@NG+6", "\194,L^IIY,$(", "\194kpQM8jY=W",
      "\194M!_aokfs?F`?<=X", "\194:[9QFC!tV?5'lub;Yi", "\194(Ob8)/Ig1", "\194;3CZidGp0N6I/l-",
      '\194f!1/J0"%g"a=?>0', "\194IcUecD+_<e4Vd-#A6^bkPt", "\194S;XbHI%'#1$k^:!",
      "\1945N0*;\"'D", "\194rhbF0a4L3m,Sjk40kLk>TM$8hj=7/Xbl", "\194#tS&/L+q=G", "\194Xhh,q4(3",
      "\194>aHVDGFPbeO2e?6:fp", "\194mu3=?RL-pUr=G,\\KLi", "\194DUii10q8.FP,I@G",
      "\194)Fc+P3Ha", "\194e^b%g", "\194OBLDN", "\194P+VW'PK-7]>gc^", "\194a'PVKW!",
      "\194kN<IiC`(O<<5HSq6:'", "\194fLAG8goXK35Q-;Q()", "\1943#]LdJ1d",
      '\194,fCQHuW%ffET#cO="', "\194>`.69'h<6hRI5.I+SWD", "\194nCp5mRt", "\194)Bb!E_9",
      "\194J(27XlCg2\\Z3Ytq`mu0", "\194.e3]:1Q^", "\194D(5o?`,-U.bJ", "\194$0+D/;4GT?qE'5I",
      "\194%N2/LW0;rK6og0?", '\194K)QK4k]<r"', "\194j]0cM!kAn(", "\1941G3gSG#",
      "\194m'gTc\"ndRoSu0T^&HD", "\194RX'i+j_B", "\194P<MUH", "\194)Ia'55t",
      "\19496;_U$08BLEh%kJ", "\194Yo0Db4;]+OELF#1<jLM'", "\194m,6:k+/'=f0d*AKj-*V",
      '\194-a]Oh_"', "\194aSuj6.)", "\194m>U(R", '\1944"b$.4Ei', "\194D<!?XdI]QYqgK1",
      '\194aY4S.S"', "\194uj.Qq", "\194[RSDo9AIV4Yc7\\?4=n", "\194&e", "\194&Rgp]",
      "\194NT$a;qUI",
    }

    local function helperFunction104(index7, ...)
      return temporaryValue586[index7 + 33423]
    end

    for _, value112 in ipairs({ { 1, 290 }, { 1, 274 }, { 275, 290 } }) do
      while value112[1] < value112[2] do
        temporaryValue586[value112[1]], temporaryValue586[value112[2]], value112[1], value112[2] = temporaryValue586[value112[2]], temporaryValue586[value112[1]], value112[1] + 1, value112[2] - 1
      end
    end

    do
      local insert4 = table.insert
      local floor4 = math.floor
      local concat4 = table.concat

      local temporaryValue587 = {
        N = 71,
        o = 32,
        ["]"] = 83,
        Z = 29,
        ["\\"] = 20,
        b = 30,
        ["/"] = 12,
        ["9"] = 42,
        s = 84,
        G = 2,
        O = 61,
        X = 65,
        k = 55,
        u = 31,
        ["@"] = 56,
        Y = 5,
        n = 43,
        K = 6,
        ["7"] = 33,
        f = 25,
        i = 9,
        Q = 3,
        l = 17,
        ["!"] = 81,
        ["?"] = 21,
        L = 59,
        ["-"] = 53,
        j = 38,
        P = 63,
        I = 82,
        ["2"] = 74,
        ["&"] = 35,
        ["$"] = 80,
        ["4"] = 22,
        c = 0,
        [")"] = 51,
        g = 77,
        ["6"] = 24,
        t = 54,
        d = 66,
        ["^"] = 73,
        ["("] = 19,
        ["'"] = 15,
        ["5"] = 27,
        ["<"] = 64,
        S = 13,
        ['"'] = 69,
        M = 67,
        ["%"] = 18,
        ["*"] = 47,
        E = 58,
        A = 28,
        ["#"] = 48,
        ["["] = 50,
        J = 45,
        ["3"] = 23,
        U = 26,
        q = 14,
        ["0"] = 37,
        ["."] = 46,
        W = 72,
        T = 52,
        _ = 4,
        B = 34,
        h = 7,
        a = 16,
        ["1"] = 44,
        [":"] = 75,
        r = 39,
        [";"] = 8,
        V = 78,
        [">"] = 41,
        H = 68,
        ["="] = 40,
        ["8"] = 70,
        m = 1,
        ["`"] = 79,
        e = 57,
        R = 36,
        [","] = 76,
        C = 11,
        D = 60,
        F = 49,
        p = 62,
        ["+"] = 10,
      }

      local char4 = string.char
      local sub4 = string.sub

      local temporaryValue588 = {
        X = 49,
        W = 20,
        i = 8,
        q = 60,
        Y = 27,
        G = 51,
        E = 59,
        ["7"] = 30,
        x = 13,
        O = 47,
        ["8"] = 11,
        F = 62,
        ["3"] = 43,
        ["9"] = 37,
        D = 18,
        R = 53,
        C = 36,
        d = 61,
        ["2"] = 0,
        r = 10,
        B = 63,
        j = 58,
        Q = 34,
        z = 46,
        T = 14,
        o = 17,
        M = 6,
        t = 45,
        U = 2,
        ["+"] = 48,
        n = 28,
        P = 12,
        h = 39,
        y = 22,
        L = 50,
        S = 42,
        ["/"] = 38,
        Z = 16,
        a = 52,
        ["6"] = 32,
        N = 31,
        b = 15,
        u = 44,
        c = 55,
        v = 5,
        g = 25,
        V = 29,
        w = 7,
        J = 23,
        l = 40,
        k = 26,
        m = 56,
        e = 41,
        ["1"] = 24,
        ["0"] = 21,
        I = 4,
        ["4"] = 57,
        ["5"] = 54,
        H = 1,
        p = 9,
        K = 19,
        f = 3,
        s = 33,
        A = 35,
      }

      local len4 = string.len
      local temporaryValue589 = type

      for i13 = 1, #temporaryValue586 do
        local temporaryValue590 = temporaryValue586[i13]

        if temporaryValue589(temporaryValue590) == "string" then
          local temporaryValue591 = sub4(temporaryValue590, 1, 1)

          if temporaryValue591 == "Q" then
            temporaryValue590 = sub4(temporaryValue590, 2)
            local temporaryValue592 = len4(temporaryValue590)
            local temporaryValue593 = {}
            local temporaryValue594 = 1
            local temporaryValue595 = 0
            local temporaryValue596 = 0

            while temporaryValue594 <= temporaryValue592 do
              local temporaryValue597 = sub4(temporaryValue590, temporaryValue594, temporaryValue594)
              local temporaryValue598 = temporaryValue588[temporaryValue597]

              if temporaryValue598 then
                temporaryValue595 = temporaryValue595 + temporaryValue598 * 64 ^ (3 - temporaryValue596)
                temporaryValue596 = temporaryValue596 + 1

                if temporaryValue596 == 4 then
                  temporaryValue596 = 0
                  local temporaryValue599 = floor4(temporaryValue595 / 65536)
                  local temporaryValue600 = floor4(temporaryValue595 % 65536 / 256)
                  local temporaryValue601 = temporaryValue595 % 256
                  insert4(temporaryValue593, char4(temporaryValue599, temporaryValue600, temporaryValue601))
                  temporaryValue595 = 0
                end
              elseif temporaryValue597 == "=" then
                insert4(temporaryValue593, char4(floor4(temporaryValue595 / 65536)))

                if temporaryValue594 >= temporaryValue592 or sub4(temporaryValue590, temporaryValue594 + 1, temporaryValue594 + 1) ~= "=" then
                  insert4(temporaryValue593, char4(floor4(temporaryValue595 % 65536 / 256)))
                end

                break
              end

              temporaryValue594 = temporaryValue594 + 1
            end

            temporaryValue586[i13] = concat4(temporaryValue593)
          elseif temporaryValue591 == "\194" then
            temporaryValue590 = sub4(temporaryValue590, 2)
            local temporaryValue602 = len4(temporaryValue590)
            local temporaryValue603 = {}
            local temporaryValue604 = 1

            while temporaryValue604 <= temporaryValue602 do
              local temporaryValue605 = temporaryValue602 - temporaryValue604 + 1
              local temporaryValue606 = temporaryValue605 >= 5 and 5 or temporaryValue605
              local temporaryValue607 = 0
              local temporaryValue608 = temporaryValue606 > 1

              for i14 = 0, 4 do
                local temporaryValue609

                if i14 < temporaryValue606 then
                  local temporaryValue610 = sub4(temporaryValue590, temporaryValue604 + i14, temporaryValue604 + i14)
                  temporaryValue609 = temporaryValue587[temporaryValue610]

                  if not temporaryValue609 then
                    temporaryValue608 = false
                    break
                  end
                else
                  temporaryValue609 = 84
                end

                temporaryValue607 = temporaryValue607 * 85 + temporaryValue609
              end

              if temporaryValue608 then
                local temporaryValue611 = floor4(temporaryValue607 / 16777216) % 256
                local temporaryValue612 = floor4(temporaryValue607 / 65536) % 256
                local temporaryValue613 = floor4(temporaryValue607 / 256) % 256
                local temporaryValue614 = temporaryValue607 % 256

                if temporaryValue606 == 5 then
                  insert4(temporaryValue603, char4(temporaryValue611, temporaryValue612, temporaryValue613, temporaryValue614))
                elseif temporaryValue606 == 4 then
                  insert4(temporaryValue603, char4(temporaryValue611, temporaryValue612, temporaryValue613))
                elseif temporaryValue606 == 3 then
                  insert4(temporaryValue603, char4(temporaryValue611, temporaryValue612))
                elseif temporaryValue606 == 2 then
                  insert4(temporaryValue603, char4(temporaryValue611))
                end
              end

              temporaryValue604 = temporaryValue604 + temporaryValue606
            end

            temporaryValue586[i13] = concat4(temporaryValue603)
          end
        end
      end
    end

    local temporaryValue615, helperFunction105

    do
      local temporaryValue616 = table[helperFunction104(-33165)]
      local temporaryValue617 = 2
      local temporaryValue618 = math[helperFunction104(-33134)]
      local temporaryValue619 = 0
      local temporaryValue620 = {}
      local temporaryValue621 = math[helperFunction104(-33307)]
      local temporaryValue622 = {}
      local temporaryValue623 = string[helperFunction104(-33367)]

      for i15 = 1, 256 do
        temporaryValue622[i15] = i15
      end

      repeat
        local temporaryValue624 = temporaryValue618(1, #temporaryValue622)
        local temporaryValue625 = temporaryValue616(temporaryValue622, temporaryValue624)
        temporaryValue620[temporaryValue625] = temporaryValue623(temporaryValue625 - 1)
      until #temporaryValue622 == 0

      local temporaryValue626 = {}

      local function helperFunction106(...)
        if #temporaryValue626 == 0 then
          temporaryValue619 = (temporaryValue619 * 9 + 4922182734311) % 35184372088832

          repeat
            temporaryValue617 = temporaryValue617 * 254 % 257
          until temporaryValue617 ~= 1

          local temporaryValue627 = temporaryValue617 % 32
          local temporaryValue628 = 13 - (temporaryValue617 - temporaryValue627) / 32
          local temporaryValue629 = temporaryValue621(temporaryValue619 / 2 ^ temporaryValue628) % 4294967296 / 2 ^ temporaryValue627
          local temporaryValue630 = temporaryValue621(temporaryValue629 % 1 * 4294967296) + temporaryValue621(temporaryValue629)
          local temporaryValue631 = temporaryValue630 % 65536
          local temporaryValue632 = (temporaryValue630 - temporaryValue631) / 65536

          temporaryValue626 = {
            temporaryValue631 % 256, (temporaryValue631 - temporaryValue631 % 256) / 256, temporaryValue632 % 256, (temporaryValue632 - temporaryValue632 % 256) / 256,
          }
        end

        local temporaryValue633 = #temporaryValue626
        local temporaryValue634 = temporaryValue626[temporaryValue633]
        temporaryValue626[temporaryValue633] = nil
        return temporaryValue634
      end

      local temporaryValue635 = {}
      temporaryValue615 = setmetatable({}, { [helperFunction104(-33353)] = temporaryValue635, [helperFunction104(-33412)] = nil })

      function helperFunction105(p75, key44, ...)
        if temporaryValue635[key44] then
          return key44
        end

        temporaryValue626 = {}
        temporaryValue619 = key44 % 35184372088832
        temporaryValue617 = key44 % 255 + 2
        local temporaryValue636 = #p75
        temporaryValue635[key44] = helperFunction104(-33416)
        local temporaryValue637 = 12
        local temporaryValue638 = helperFunction104(-33416)

        for i16 = 1, temporaryValue636 do
          temporaryValue637 = (string[helperFunction104(-33303)](p75, i16) + helperFunction106() + temporaryValue637) % 256
          temporaryValue638 = temporaryValue638 .. temporaryValue620[temporaryValue637 + 1]
        end

        temporaryValue635[key44] = temporaryValue638
        return key44
      end
    end

    local temporaryValue639 = ({ ... })[2]
    local temporaryValue640 = ({ ... })[4]
    local temporaryValue641 = temporaryValue615[helperFunction105(helperFunction104(-33157), 25920918675020)]
    local temporaryValue642 = ({ ... })[1]
    local temporaryValue643 = ({ ... })[3]
    local temporaryValue644 = {}
    local count5 = 0
    local temporaryValue645 = temporaryValue615[helperFunction105(helperFunction104(-33228), 28229534049970)]
    local flag7 = false
    local env3 = 0

    local temporaryValue646 = _G[temporaryValue645][temporaryValue615[helperFunction105(helperFunction104(-33139), 23422245197109)]]
        == _G[temporaryValue641][temporaryValue615[helperFunction105(helperFunction104(-33278), 8993935990968)]][temporaryValue615[helperFunction105(helperFunction104(-33302), 12769327459956)]]
      and _G[temporaryValue615[helperFunction105(helperFunction104(-33295), 20107503028518)]][temporaryValue615[helperFunction105(helperFunction104(-33240), 31741850743673)]]
        > 0

    local temporaryValue647

    if temporaryValue646 then
      temporaryValue647 = _G[temporaryValue615[helperFunction105(helperFunction104(-33409), 3483324779692)]][temporaryValue615[helperFunction105(helperFunction104(-33203), 17862240354555)]]
    else
      temporaryValue647 = 917165002
    end

    local temporaryValue648 = temporaryValue647
    local temporaryValue649 = {}
    local seen9 = {}

    local function helperFunction107(p76, p77, env4)
      if env4 == 1151383468 then
        return true, temporaryValue615[helperFunction105(helperFunction104(-33377), 31922244875297)]
      end

      local env5 = _G[temporaryValue615[helperFunction105(helperFunction104(-33391), 31343480369670)]](p76) or 0
      local temporaryValue650

      if env5 >= 254 then
        local temporaryValue651 = temporaryValue615[helperFunction105(helperFunction104(-33191), 33288086157593)]
        local temporaryValue652 = temporaryValue615[helperFunction105(helperFunction104(-33416), 17921297957170)]
        local env6 = _G[temporaryValue651](p77 or temporaryValue615[helperFunction105(helperFunction104(-33416), 31337037722112)])

        if env6 ~= temporaryValue652 then
          local temporaryValue653 = temporaryValue615[helperFunction105(helperFunction104(-33300), 24005304801108)]
          temporaryValue650 = env6 .. temporaryValue615[helperFunction105(helperFunction104(-33284), 3891359125032)] .. _G[temporaryValue653](env5)
        else
          local temporaryValue654 = temporaryValue615[helperFunction105(helperFunction104(-33169), 13460838297848)]
          temporaryValue650 = temporaryValue615[helperFunction105(helperFunction104(-33183), 26698331480352)] .. _G[temporaryValue654](env5)
        end

        return true, temporaryValue650
      end

      local temporaryValue655 = temporaryValue615[helperFunction105(helperFunction104(-33416), 11310067788069)]
      local temporaryValue656 = temporaryValue615[helperFunction105(helperFunction104(-33361), 30086090321267)]
      local temporaryValue657 = temporaryValue615[helperFunction105(helperFunction104(-33299), 5476250424300)]
      local temporaryValue658 = temporaryValue615[helperFunction105(helperFunction104(-33296), 22273306382599)]
      local temporaryValue659 = _G[temporaryValue657][temporaryValue658]
      local temporaryValue660 = temporaryValue615[helperFunction105(helperFunction104(-33205), 24208248199185)]
      local temporaryValue661 = temporaryValue615[helperFunction105(helperFunction104(-33371), 19826174085152)]
      local temporaryValue662 = _G[temporaryValue656][temporaryValue661]
      local temporaryValue663 = { _G[temporaryValue660](p77 or temporaryValue655) }
      local temporaryValue664 = temporaryValue615[helperFunction105(helperFunction104(-33416), 24600175925630)]
      local temporaryValue665 = temporaryValue659(temporaryValue662(unpack(temporaryValue663)), temporaryValue615[helperFunction105(helperFunction104(-33135), 7616283188149)], temporaryValue664)

      if temporaryValue665 ~= temporaryValue615[helperFunction105(helperFunction104(-33416), 26744503787851)] and temporaryValue665 ~= temporaryValue615[helperFunction105(helperFunction104(-33387), 18651464680410)] and temporaryValue665 ~= temporaryValue615[helperFunction105(helperFunction104(-33232), 13807667491387)] and (_G[temporaryValue615[helperFunction105(helperFunction104(-33410), 13165550284773)]][temporaryValue615[helperFunction105(helperFunction104(-33184), 24839627659869)]](temporaryValue665, temporaryValue615[helperFunction105(
        helperFunction104(-33163), 6116220081728
      )], 1, true) or _G[temporaryValue615[helperFunction105(helperFunction104(-33341), 2973281848017)]][temporaryValue615[helperFunction105(helperFunction104(-33242), 27516547720218)]](temporaryValue665, temporaryValue615[helperFunction105(
        helperFunction104(-33217), 30134410177952
      )], 1, true) or _G[temporaryValue615[helperFunction105(helperFunction104(-33227), 21392811216339)]][temporaryValue615[helperFunction105(helperFunction104(-33147), 28973659842919)]](temporaryValue665, temporaryValue615[helperFunction105(
        helperFunction104(-33145), 19051982603599
      )], 1, true) or _G[temporaryValue615[helperFunction105(helperFunction104(-33289), 769896383181)]][temporaryValue615[helperFunction105(helperFunction104(-33292), 4777223164257)]](temporaryValue665, temporaryValue615[helperFunction105(
        helperFunction104(-33305), 29043455191464
      )], 1, true) or _G[temporaryValue615[helperFunction105(helperFunction104(-33193), 17794592555196)]][temporaryValue615[helperFunction105(helperFunction104(-33150), 18706227184653)]](temporaryValue665, temporaryValue615[helperFunction105(
        helperFunction104(-33351), 34754862251631
      )], 1, true)) then
        return true, _G[temporaryValue615[helperFunction105(helperFunction104(-33421), 3692710825327)]](p77)
          .. temporaryValue615[helperFunction105(helperFunction104(-33340), 23412581225772)]
          .. _G[temporaryValue615[helperFunction105(helperFunction104(-33138), 33729407515316)]](env5)
      end

      return false, temporaryValue615[helperFunction105(helperFunction104(-33416), 24298445264997)]
    end

    local function helperFunction108()
      for _, temporaryValue666 in _G[temporaryValue615[helperFunction105(helperFunction104(-33403), 1711596701242)]](temporaryValue644) do
        if temporaryValue666 and temporaryValue666[temporaryValue615[helperFunction105(helperFunction104(-33275), 17966396490076)]] then
          _G[temporaryValue615[helperFunction105(helperFunction104(-33216), 7951300861165)]](function()
            temporaryValue666[temporaryValue615[helperFunction105(helperFunction104(-33286), 29676982201334)]](temporaryValue666)
          end)
        end
      end

      _G[temporaryValue615[helperFunction105(helperFunction104(-33402), 13888200585862)]][temporaryValue615[helperFunction105(helperFunction104(-33394), 18559120065412)]](temporaryValue644)
    end

    local function helperFunction109(p78)
      if not temporaryValue643[temporaryValue615[helperFunction105(helperFunction104(-33298), 9334322536949)]] or flag7 then
        return
      end

      flag7 = true
      count5 = count5 + 1
      helperFunction108()

      _G[temporaryValue615[helperFunction105(helperFunction104(-33365), 28841585567980)]][temporaryValue615[helperFunction105(helperFunction104(-33304), 14995262191245)]](function()
        _G[temporaryValue615[helperFunction105(helperFunction104(-33374), 18847965430929)]](function()
          local temporaryValue667 = temporaryValue615[helperFunction105(helperFunction104(-33153), 16938794204575)]
          local temporaryValue668 = temporaryValue615[helperFunction105(helperFunction104(-33229), 16642432416907)]
          local temporaryValue669 = temporaryValue615[helperFunction105(helperFunction104(-33255), 18383021032160)]
          local temporaryValue670 = temporaryValue615[helperFunction105(helperFunction104(-33383), 29141168679427)]
          temporaryValue640[temporaryValue667](temporaryValue640, temporaryValue668 .. _G[temporaryValue669](p78 or temporaryValue670))
        end)
      end)
    end

    local function helperFunction110(p79)
      local temporaryValue671 = not temporaryValue643[temporaryValue615[helperFunction105(helperFunction104(-33285), 17559435919329)]]
      local temporaryValue672 = temporaryValue671

      if not temporaryValue671 then
        local temporaryValue673 = flag7
        local temporaryValue674 = temporaryValue673

        if not temporaryValue673 then
          local temporaryValue675 = not p79
          local temporaryValue676 = temporaryValue675

          if not temporaryValue675 then
            local temporaryValue677 = p79 == temporaryValue640
            local temporaryValue678 = temporaryValue677

            if not temporaryValue677 then
              local temporaryValue679 = temporaryValue615[helperFunction105(helperFunction104(-33333), 29364513794771)]
              temporaryValue678 = not p79[temporaryValue615[helperFunction105(helperFunction104(-33297), 33310635424046)]](p79, temporaryValue679)
            end

            temporaryValue676 = temporaryValue678
          end

          temporaryValue674 = temporaryValue676
        end

        temporaryValue672 = temporaryValue674
      end

      if temporaryValue672 then
        return
      end

      local temporaryValue680 = temporaryValue615[helperFunction105(helperFunction104(-33177), 32875756713881)]
      local temporaryValue681 = p79[temporaryValue615[helperFunction105(helperFunction104(-33337), 13211722592272)]](p79, temporaryValue680)
      local temporaryValue682 = temporaryValue615[helperFunction105(helperFunction104(-33244), 23094743946244)]
      local temporaryValue683 = temporaryValue615[helperFunction105(helperFunction104(-33392), 18506505110355)]
      local temporaryValue684 = temporaryValue615[helperFunction105(helperFunction104(-33288), 24829963688532)]
      local temporaryValue685 = temporaryValue615[helperFunction105(helperFunction104(-33168), 18474291872565)]

      if _G[temporaryValue682][temporaryValue684](_G[temporaryValue683][temporaryValue615[helperFunction105(helperFunction104(-33407), 11231682242780)]](_G[temporaryValue685](temporaryValue681 or temporaryValue615[helperFunction105(
        helperFunction104(-33416), 24521790380341
      )])), temporaryValue615[helperFunction105(helperFunction104(-33259), 8155318033835)], temporaryValue615[helperFunction105(helperFunction104(-33416), 9748799529847)]) ~= temporaryValue615[helperFunction105(helperFunction104(-33416), 25699721108862)] then
        local temporaryValue686 = temporaryValue615[helperFunction105(helperFunction104(-33160), 27281391084351)]
        local temporaryValue687 = temporaryValue615[helperFunction105(helperFunction104(-33247), 21146916834542)]
        local temporaryValue688 = temporaryValue615[helperFunction105(helperFunction104(-33376), 22570741944860)]

        helperFunction109(temporaryValue686 .. p79[temporaryValue687] .. temporaryValue615[helperFunction105(helperFunction104(-33146), 34430582324545)] .. _G[temporaryValue688](temporaryValue681)
          .. temporaryValue615[helperFunction105(helperFunction104(-33339), 12443973758277)])

        return
      end

      local temporaryValue689 = temporaryValue615[helperFunction105(helperFunction104(-33398), 15371083298795)]

      if p79[temporaryValue615[helperFunction105(helperFunction104(-33359), 22548192678407)]](p79, temporaryValue689) == true then
        local temporaryValue690 = temporaryValue615[helperFunction105(helperFunction104(-33144), 23645590312453)]
        helperFunction109(temporaryValue615[helperFunction105(helperFunction104(-33313), 17504673415086)] .. p79[temporaryValue690])
        return
      end

      local temporaryValue691 = p79[temporaryValue615[helperFunction105(helperFunction104(-33395), 18497914913611)]]
      local temporaryValue692 = temporaryValue691

      if temporaryValue691 then
        local temporaryValue693 = temporaryValue615[helperFunction105(helperFunction104(-33406), 1706227828277)]
        temporaryValue692 = temporaryValue691[temporaryValue615[helperFunction105(helperFunction104(-33181), 28335837734677)]](temporaryValue691, temporaryValue693, true)
      end

      if temporaryValue692 then
        helperFunction109(temporaryValue615[helperFunction105(helperFunction104(-33273), 33700415601305)]
          .. p79[temporaryValue615[helperFunction105(helperFunction104(-33418), 8973534273701)]])

        return
      end

      local env7 = _G[temporaryValue615[helperFunction105(helperFunction104(-33143), 18067331301818)]](p79[temporaryValue615[helperFunction105(
        helperFunction104(-33148), 13204206170121
      )]]) or 0

      if env7 == 1151383468 then
        local temporaryValue694 = p79[temporaryValue615[helperFunction105(helperFunction104(-33411), 17138516278873)]]
        helperFunction109(temporaryValue615[helperFunction105(helperFunction104(-33380), 17614198423572)] .. temporaryValue694)
        return
      end

      local temporaryValue695

      if env7 > 0 then
        local temporaryValue696 = temporaryValue649[env7]

        if temporaryValue696 ~= nil then
          if temporaryValue696[temporaryValue615[helperFunction105(helperFunction104(-33293), 23051792962524)]] then
            local temporaryValue697 = temporaryValue615[helperFunction105(helperFunction104(-33235), 2022991333212)]
            local temporaryValue698 = temporaryValue615[helperFunction105(helperFunction104(-33239), 17400517279565)]
            local temporaryValue699 = temporaryValue615[helperFunction105(helperFunction104(-33249), 33022863833122)]

            helperFunction109(temporaryValue698 .. p79[temporaryValue615[helperFunction105(helperFunction104(-33164), 15766232349019)]]
              .. temporaryValue615[helperFunction105(helperFunction104(-33207), 20191257446772)] .. _G[temporaryValue697](temporaryValue696[temporaryValue699])
              .. temporaryValue615[helperFunction105(helperFunction104(-33151), 6881821366537)])
          end

          return
        elseif not seen9[env7] then
          local temporaryValue700 = temporaryValue615[helperFunction105(helperFunction104(-33393), 33396537391486)]
          seen9[env7] = true
          temporaryValue695 = count5

          _G[temporaryValue700][temporaryValue615[helperFunction105(helperFunction104(-33208), 12762884812398)]](function()
            local temporaryValue701, temporaryValue702 = _G[temporaryValue615[helperFunction105(helperFunction104(-33214), 23160244196417)]](function()
              return p79[temporaryValue615[helperFunction105(helperFunction104(-33386), 5300151391048)]](p79, temporaryValue648)
            end)

            local temporaryValue703, temporaryValue704 = _G[temporaryValue615[helperFunction105(helperFunction104(-33349), 1433489081655)]](function()
              return p79[temporaryValue615[helperFunction105(helperFunction104(-33316), 31450857828970)]](p79, temporaryValue648)
            end)

            seen9[env7] = nil
            local temporaryValue705

            if temporaryValue701 then
              if temporaryValue703 then
                temporaryValue705 = temporaryValue704
              else
                temporaryValue705 = temporaryValue615[helperFunction105(helperFunction104(-33416), 23239703516299)]
              end

              local temporaryValue706, temporaryValue707 = helperFunction107(temporaryValue702, temporaryValue705, env7)
              local temporaryValue708 = temporaryValue615[helperFunction105(helperFunction104(-33336), 6291245340387)]
              temporaryValue649[env7] = { [temporaryValue615[helperFunction105(helperFunction104(-33324), 26841143501221)]] = temporaryValue706, [temporaryValue708] = temporaryValue707 }

              if temporaryValue706 and temporaryValue643[temporaryValue615[helperFunction105(helperFunction104(-33326), 6145211995739)]] and count5 == temporaryValue695
                and not flag7 and p79[temporaryValue615[helperFunction105(helperFunction104(-33234), 2412771510471)]] == temporaryValue642 then
                helperFunction109(temporaryValue615[helperFunction105(helperFunction104(-33325), 27735597737190)]
                  .. p79[temporaryValue615[helperFunction105(helperFunction104(-33204), 5731808777434)]]
                  .. temporaryValue615[helperFunction105(helperFunction104(-33137), 3981556190844)]
                  .. _G[temporaryValue615[helperFunction105(helperFunction104(-33358), 3516611792075)]](temporaryValue707)
                  .. temporaryValue615[helperFunction105(helperFunction104(-33414), 33308487874860)])
              end
            end
          end)
        end
      end
    end

    local function helperFunction111(p80)
      if not temporaryValue643[temporaryValue615[helperFunction105(helperFunction104(-33290), 30193467780567)]] or not p80 or p80 == temporaryValue640 then
        return
      end

      helperFunction110(p80)

      local temporaryValue709, temporaryValue710 = _G[temporaryValue615[helperFunction105(helperFunction104(-33154), 6930141223222)]](function()
        local temporaryValue711 = temporaryValue615[helperFunction105(helperFunction104(-33192), 3980482416251)]
        local temporaryValue712 = temporaryValue615[helperFunction105(helperFunction104(-33174), 11538781776378)]
        local temporaryValue713 = temporaryValue615[helperFunction105(helperFunction104(-33201), 17805330301126)]
        local temporaryValue714 = p80[temporaryValue711](p80, temporaryValue712)
        return temporaryValue714[temporaryValue713](temporaryValue714, function() helperFunction110(p80) end)
      end)

      if temporaryValue709 and temporaryValue710 then
        _G[temporaryValue615[helperFunction105(helperFunction104(-33400), 10576679741050)]][temporaryValue615[helperFunction105(helperFunction104(-33173), 6099039688240)]](
          temporaryValue644, temporaryValue710
        )
      end

      local temporaryValue715, temporaryValue716 = _G[temporaryValue615[helperFunction105(helperFunction104(-33175), 9721955165022)]](function()
        local temporaryValue717 = temporaryValue615[helperFunction105(helperFunction104(-33314), 7995325619478)]
        local temporaryValue718 = temporaryValue615[helperFunction105(helperFunction104(-33332), 31377841156646)]
        local temporaryValue719 = temporaryValue615[helperFunction105(helperFunction104(-33331), 32005999293551)]
        local temporaryValue720 = p80[temporaryValue717](p80, temporaryValue719)
        return temporaryValue720[temporaryValue718](temporaryValue720, function() helperFunction110(p80) end)
      end)

      if temporaryValue715 and temporaryValue716 then
        _G[temporaryValue615[helperFunction105(helperFunction104(-33294), 34086974454785)]][temporaryValue615[helperFunction105(helperFunction104(-33231), 20567078554322)]](
          temporaryValue644, temporaryValue716
        )
      end

      local temporaryValue721, temporaryValue722 = _G[temporaryValue615[helperFunction105(helperFunction104(-33354), 34884788977384)]](function()
        local temporaryValue723 = temporaryValue615[helperFunction105(helperFunction104(-33236), 17175024615035)]
        local temporaryValue724 = p80[temporaryValue615[helperFunction105(helperFunction104(-33329), 3787202989511)]]

        return temporaryValue724[temporaryValue723](temporaryValue724, function(p81)
          _G[temporaryValue615[helperFunction105(helperFunction104(-33327), 3728145386896)]][temporaryValue615[helperFunction105(helperFunction104(-33159), 1025454736315)]](0.15, function()
            if temporaryValue643[temporaryValue615[helperFunction105(helperFunction104(-33282), 26736987365700)]] and not flag7
              and p80[temporaryValue615[helperFunction105(helperFunction104(-33213), 855798350621)]] == p81 then
              helperFunction110(p80)
            end
          end)
        end)
      end)

      if temporaryValue721 and temporaryValue722 then
        _G[temporaryValue615[helperFunction105(helperFunction104(-33291), 11040550365226)]][temporaryValue615[helperFunction105(helperFunction104(-33226), 26091648835307)]](
          temporaryValue644, temporaryValue722
        )
      end
    end

    return function(p82, p83)
      local temporaryValue725 = temporaryValue615[helperFunction105(helperFunction104(-33140), 14819163157993)]
      temporaryValue643[temporaryValue725] = p82 == true
      count5 = count5 + 1
      helperFunction108()

      if p83 then
        _G[temporaryValue615[helperFunction105(helperFunction104(-33176), 33503914850786)]][temporaryValue615[helperFunction105(helperFunction104(-33263), 18850112980115)]](temporaryValue649)
        _G[temporaryValue615[helperFunction105(helperFunction104(-33158), 14434751853699)]][temporaryValue615[helperFunction105(helperFunction104(-33356), 32814551562080)]](seen9)
      end

      if not temporaryValue643[temporaryValue615[helperFunction105(helperFunction104(-33352), 12747851968096)]] then
        flag7 = false
        return
      end

      local temporaryValue726 = temporaryValue615[helperFunction105(helperFunction104(-33190), 8145654062498)]
      flag7 = false
      local temporaryValue727 = count5

      for _, temporaryValue728 in _G[temporaryValue726](temporaryValue642[temporaryValue615[helperFunction105(helperFunction104(-33276), 22272232608006)]](temporaryValue642)) do
        helperFunction111(temporaryValue728)
      end

      if flag7 then
        return
      end

      local temporaryValue729 = temporaryValue615[helperFunction105(helperFunction104(-33258), 4521664811123)]
      local temporaryValue730 = temporaryValue615[helperFunction105(helperFunction104(-33141), 23290170922170)]
      local temporaryValue731 = _G[temporaryValue729][temporaryValue730]
      local temporaryValue732 = temporaryValue615[helperFunction105(helperFunction104(-33301), 33070109915214)]
      local temporaryValue733 = temporaryValue642[temporaryValue615[helperFunction105(helperFunction104(-33405), 17529370230725)]]
      temporaryValue731(temporaryValue644, temporaryValue733[temporaryValue732](temporaryValue733, function(p84) helperFunction111(p84) end))
      local temporaryValue734 = temporaryValue615[helperFunction105(helperFunction104(-33261), 2332238415996)]
      local temporaryValue735 = temporaryValue639[temporaryValue615[helperFunction105(helperFunction104(-33257), 30776527384566)]](temporaryValue639, temporaryValue734)
      local temporaryValue736 = temporaryValue735

      if temporaryValue735 then
        local temporaryValue737 = temporaryValue615[helperFunction105(helperFunction104(-33267), 12778991431293)]
        temporaryValue736 = temporaryValue735[temporaryValue615[helperFunction105(helperFunction104(-33364), 25856492199440)]](temporaryValue735, temporaryValue737)
      end

      if temporaryValue736 then
        local temporaryValue738 = temporaryValue615[helperFunction105(helperFunction104(-33319), 28042697270788)]
        local temporaryValue739 = temporaryValue615[helperFunction105(helperFunction104(-33277), 30338427350622)]
        local temporaryValue740 = _G[temporaryValue738][temporaryValue739]
        local temporaryValue741 = temporaryValue735[temporaryValue615[helperFunction105(helperFunction104(-33180), 30895716364389)]]

        temporaryValue740(temporaryValue644, temporaryValue741[temporaryValue615[helperFunction105(helperFunction104(-33202), 21024506530940)]](temporaryValue741, function(p85, p86)
          if not temporaryValue643[temporaryValue615[helperFunction105(helperFunction104(-33166), 6831353960666)]] or flag7 then
            return
          end

          local temporaryValue742, temporaryValue743

          if p85 == temporaryValue615[helperFunction105(helperFunction104(-33172), 26507199602798)]
            and _G[temporaryValue615[helperFunction105(helperFunction104(-33238), 33622030056016)]](p86)
              == temporaryValue615[helperFunction105(helperFunction104(-33355), 10428498847216)] then
            local temporaryValue744 = temporaryValue615[helperFunction105(helperFunction104(-33360), 33761620753106)]
            local temporaryValue745 = temporaryValue615[helperFunction105(helperFunction104(-33253), 2957175229122)]
            local temporaryValue746 = temporaryValue615[helperFunction105(helperFunction104(-33212), 6178499008122)]
            local env8 = _G[temporaryValue745](temporaryValue639[temporaryValue746](temporaryValue639, temporaryValue744)) or 0

            if _G[temporaryValue615[helperFunction105(helperFunction104(-33385), 1485030262119)]](p86[temporaryValue615[helperFunction105(helperFunction104(-33401), 31978081154133)]])
              and _G[temporaryValue615[helperFunction105(helperFunction104(-33243), 25192899500966)]](p86[temporaryValue615[helperFunction105(helperFunction104(-33155), 7296298359435)]])
                > 0 then
              local temporaryValue747 = temporaryValue615[helperFunction105(helperFunction104(-33334), 2514780096806)]
              env3 = _G[temporaryValue615[helperFunction105(helperFunction104(-33335), 30031327817024)]](p86[temporaryValue747])
            elseif env8 > 0 then
              env3 = env8
            else
              local temporaryValue748 = temporaryValue615[helperFunction105(helperFunction104(-33194), 24506757536039)]
              local temporaryValue749 = temporaryValue615[helperFunction105(helperFunction104(-33161), 34743050731108)]

              if temporaryValue639[temporaryValue748](temporaryValue639, temporaryValue749) == true then
                env3 = 0
              end
            end

            if _G[temporaryValue615[helperFunction105(helperFunction104(-33343), 10885926823834)]](p86[temporaryValue615[helperFunction105(helperFunction104(-33167), 9166813700441)]])
              == temporaryValue615[helperFunction105(helperFunction104(-33281), 14300530029574)] then
              if env8 > 0 then
                temporaryValue742 = env8
              else
                temporaryValue742 = env3
              end

              local temporaryValue750 = {}
              local temporaryValue751 = temporaryValue615[helperFunction105(helperFunction104(-33269), 29919655259352)]
              local temporaryValue752 = temporaryValue615[helperFunction105(helperFunction104(-33233), 26551224361111)]
              local temporaryValue753 = temporaryValue615[helperFunction105(helperFunction104(-33271), 27155759456970)]
              local temporaryValue754 = temporaryValue615[helperFunction105(helperFunction104(-33283), 18297119064720)]
              local env9 = _G[temporaryValue751](temporaryValue639[temporaryValue752](temporaryValue639, temporaryValue753)) or 0

              for _, temporaryValue755 in _G[temporaryValue615[helperFunction105(helperFunction104(-33379), 14306972677132)]](temporaryValue642[temporaryValue754](temporaryValue642)) do
                if temporaryValue755 ~= temporaryValue640 then
                  local temporaryValue756 = temporaryValue615[helperFunction105(helperFunction104(-33389), 22903612068690)]
                  local temporaryValue757 = temporaryValue615[helperFunction105(helperFunction104(-33382), 6824911313108)]
                  temporaryValue750[_G[temporaryValue756][temporaryValue615[helperFunction105(helperFunction104(-33206), 30837732536367)]](temporaryValue755[temporaryValue757])] = temporaryValue755
                end
              end

              for _, temporaryValue758 in _G[temporaryValue615[helperFunction105(helperFunction104(-33254), 1930646718214)]](p86[temporaryValue615[helperFunction105(
                helperFunction104(-33323), 10860156233602
              )]]) do
                local temporaryValue759 = _G[temporaryValue615[helperFunction105(helperFunction104(-33260), 3800088284627)]](temporaryValue758)
                  == temporaryValue615[helperFunction105(helperFunction104(-33344), 33590890592819)]

                local temporaryValue760 = temporaryValue759

                if temporaryValue759 then
                  local temporaryValue761 = temporaryValue615[helperFunction105(helperFunction104(-33209), 13835585630805)]

                  local temporaryValue762 = _G[temporaryValue615[helperFunction105(helperFunction104(-33219), 14455153570966)]](temporaryValue758[temporaryValue761] or temporaryValue615[helperFunction105(
                    helperFunction104(-33416), 24542192097608
                  )]) ~= temporaryValue615[helperFunction105(helperFunction104(-33416), 28588174764032)]

                  local temporaryValue763 = temporaryValue762

                  if temporaryValue762 then
                    local temporaryValue764 = temporaryValue615[helperFunction105(helperFunction104(-33369), 12833753935536)]
                    local temporaryValue765 = temporaryValue615[helperFunction105(helperFunction104(-33241), 9130305364279)]
                    local temporaryValue766 = temporaryValue758[temporaryValue764]
                    local temporaryValue767 = temporaryValue615[helperFunction105(helperFunction104(-33185), 32897232205741)]
                    temporaryValue763 = _G[temporaryValue765](temporaryValue766) ~= temporaryValue640[temporaryValue767]
                  end

                  temporaryValue760 = temporaryValue763
                end

                if temporaryValue760 then
                  local temporaryValue768 = temporaryValue615[helperFunction105(helperFunction104(-33223), 32003851744365)]
                  local temporaryValue769 = temporaryValue615[helperFunction105(helperFunction104(-33320), 7138453494264)]
                  local temporaryValue770 = temporaryValue615[helperFunction105(helperFunction104(-33350), 6440500008814)]
                  local env10 = _G[temporaryValue768](temporaryValue758[temporaryValue769])
                  local env11 = _G[temporaryValue770](temporaryValue758[temporaryValue615[helperFunction105(helperFunction104(-33224), 21643000696508)]]) or 0
                  local temporaryValue771 = temporaryValue742 > 0 and env11 == temporaryValue742
                  local temporaryValue772 = env9 > 0 and env11 == env9

                  if temporaryValue771
                    or temporaryValue772
                    or temporaryValue750[_G[temporaryValue615[helperFunction105(helperFunction104(-33220), 22886431675202)]][temporaryValue615[helperFunction105(helperFunction104(-33419), 16013200505409)]](env10)]
                      ~= nil then
                    if temporaryValue772 then
                      temporaryValue743 = _G[temporaryValue615[helperFunction105(helperFunction104(-33262), 2076680062862)]][temporaryValue615[helperFunction105(helperFunction104(-33268), 23594049131989)]](temporaryValue615[helperFunction105(
                        helperFunction104(-33415), 30542444523292
                      )], env9)
                    elseif temporaryValue742 > 0 then
                      temporaryValue743 = _G[temporaryValue615[helperFunction105(helperFunction104(-33149), 31287644090834)]][temporaryValue615[helperFunction105(helperFunction104(-33246), 5945489921441)]](temporaryValue615[helperFunction105(
                        helperFunction104(-33133), 16986040286667
                      )], temporaryValue742)
                    else
                      temporaryValue743 = temporaryValue615[helperFunction105(helperFunction104(-33346), 19163655161271)]
                    end

                    helperFunction109(_G[temporaryValue615[helperFunction105(helperFunction104(-33265), 22382831391085)]][temporaryValue615[helperFunction105(helperFunction104(-33347), 1618178311651)]](temporaryValue615[helperFunction105(
                      helperFunction104(-33397), 22955153249154
                    )], temporaryValue743, env10))

                    return
                  end
                end
              end
            end
          end
        end))

        _G[temporaryValue615[helperFunction105(helperFunction104(-33237), 15219681081182)]][temporaryValue615[helperFunction105(helperFunction104(-33417), 19848723351605)]](function()
          while temporaryValue643[temporaryValue615[helperFunction105(helperFunction104(-33366), 20047371651310)]] and count5 == temporaryValue727 and not flag7 do
            local temporaryValue773 = temporaryValue615[helperFunction105(helperFunction104(-33156), 3673382882653)]
            local temporaryValue774 = temporaryValue615[helperFunction105(helperFunction104(-33348), 9415929406017)]

            for _, temporaryValue775 in _G[temporaryValue773](temporaryValue642[temporaryValue774](temporaryValue642)) do
              helperFunction110(temporaryValue775)
            end

            if not temporaryValue643[temporaryValue615[helperFunction105(helperFunction104(-33399), 33105544476783)]] or count5 ~= temporaryValue727 or flag7 then
              break
            end

            _G[temporaryValue615[helperFunction105(helperFunction104(-33136), 33957047729032)]](function()
              local temporaryValue776 = temporaryValue615[helperFunction105(helperFunction104(-33142), 11014779774994)]
              local temporaryValue777 = temporaryValue615[helperFunction105(helperFunction104(-33388), 506821607896)]
              local temporaryValue778 = temporaryValue615[helperFunction105(helperFunction104(-33308), 28630051973159)]
              temporaryValue735[temporaryValue777](temporaryValue735, temporaryValue778, { [temporaryValue776] = false })
            end)

            local total5 = 0

            while total5 < 2.5 and temporaryValue643[temporaryValue615[helperFunction105(helperFunction104(-33345), 21661254864589)]]
              and count5 == temporaryValue727 and not flag7 do
              _G[temporaryValue615[helperFunction105(helperFunction104(-33315), 9062657564920)]][temporaryValue615[helperFunction105(helperFunction104(-33317), 33965637925776)]](0.25)
              total5 = total5 + 0.25
            end
          end
        end)
      end

      local temporaryValue779 = temporaryValue615[helperFunction105(helperFunction104(-33222), 149254668427)]
      local temporaryValue780 = temporaryValue639[temporaryValue615[helperFunction105(helperFunction104(-33272), 24899759037077)]](temporaryValue639, temporaryValue779)
      local temporaryValue781

      if temporaryValue780 then
        local temporaryValue782 = temporaryValue615[helperFunction105(helperFunction104(-33248), 9778865218451)]
        temporaryValue781 = temporaryValue780[temporaryValue615[helperFunction105(helperFunction104(-33152), 26072320892633)]](temporaryValue780, temporaryValue782)
      else
        temporaryValue781 = nil
      end

      local temporaryValue783 = temporaryValue781

      if temporaryValue781 then
        local temporaryValue784 = temporaryValue615[helperFunction105(helperFunction104(-33422), 835396633354)]
        local temporaryValue785 = temporaryValue615[helperFunction105(helperFunction104(-33211), 12195931827294)]
        temporaryValue783 = temporaryValue781[temporaryValue784](temporaryValue781, temporaryValue785)
      end

      if temporaryValue783 then
        local temporaryValue786 = temporaryValue615[helperFunction105(helperFunction104(-33182), 11595691829807)]
        local temporaryValue787 = temporaryValue615[helperFunction105(helperFunction104(-33363), 18902727935172)]
        local temporaryValue788 = _G[temporaryValue786][temporaryValue787]
        local temporaryValue789 = temporaryValue781[temporaryValue615[helperFunction105(helperFunction104(-33280), 13603650318717)]]

        temporaryValue788(temporaryValue644, temporaryValue789[temporaryValue615[helperFunction105(helperFunction104(-33256), 14660244518229)]](temporaryValue789, function(p87, p88)
          if not temporaryValue643[temporaryValue615[helperFunction105(helperFunction104(-33306), 8656770768766)]] or flag7 then
            return
          end

          if p87 == temporaryValue615[helperFunction105(helperFunction104(-33250), 17941699674437)]
            and _G[temporaryValue615[helperFunction105(helperFunction104(-33375), 29738187353135)]](p88)
              == temporaryValue615[helperFunction105(helperFunction104(-33390), 2264590616637)]
            and p88[temporaryValue615[helperFunction105(helperFunction104(-33311), 26006820642460)]] == true then
            local temporaryValue790 = temporaryValue615[helperFunction105(helperFunction104(-33338), 8080153812325)]
            local env12 = _G[temporaryValue615[helperFunction105(helperFunction104(-33279), 8166055779765)]](p88[temporaryValue790])

            if env12 and env12 ~= temporaryValue640[temporaryValue615[helperFunction105(helperFunction104(-33179), 19005810296100)]] then
              local temporaryValue791 = temporaryValue642[temporaryValue615[helperFunction105(helperFunction104(-33195), 28578510792695)]](temporaryValue642, env12)

              if temporaryValue791 then
                helperFunction109(temporaryValue615[helperFunction105(helperFunction104(-33396), 15987429915177)]
                  .. temporaryValue791[temporaryValue615[helperFunction105(helperFunction104(-33368), 24726881327604)]])
              end
            end
          end
        end))
      end
    end
  end

  setAntiAdminLeave = helperFunction103(locals.players, locals.replicatedStorage, locals.saimaiExecConfig, locals.localPlayer)

  defenseUtilitySection:CreateToggle({
    Name = "Anti-Admin (Room)",
    Locales = { EN = "Anti-Admin", TH = "กันแอดมิน" },
    Description = "Leave immediately if staff joins Players, group role >=254, MatchHub, or staff.roomId matches",
    DescLocales = {
      EN = "Leave immediately if staff joins Players, group role >=254, MatchHub, or staff.roomId matches",
      TH = "???",
    },
    Default = locals.saimaiExecConfig.AntiAdminLeave,
    Flag = "AntiAdminLeave",
    Callback = function(value113, ...) setAntiAdminLeave(value113) end,
  })

  defenseUtilitySection:CreateToggle({
    Name = "Block ClientGuard Flag",
    Locales = { EN = "Block ClientGuard Flag", TH = "Anti ClientGuard" },
    Description = "Drop ClientGuard SaimaiIntegrityPulse('flag') reports while keeping 'hb' heartbeat active",
    DescLocales = {
      EN = "Drop ClientGuard SaimaiIntegrityPulse('flag') reports while keeping 'hb' heartbeat active",
      TH = "???",
    },
    Default = locals.saimaiExecConfig.BlockGuardFlags,
    Flag = "BlockGuardFlags",
    Callback = function(value114, ...)
      locals.saimaiExecConfig.BlockGuardFlags = value114 == true
    end,
  })

  defenseUtilitySection:CreateToggle({
    Name = "Streamer Mode",
    Locales = { EN = "Streamer Mode", TH = "โหมดสตรีมเมอร์" },
    Description = "Replace names, @usernames, IDs, room #, time (99:99), date (99/99/99) and avatars",
    DescLocales = {
      EN = "Replace names, @usernames, IDs, room #, time (99:99), date (99/99/99) and avatars",
      TH = "โหมดสตรีมเมอร์ · ซ่อนชื่อ ไอดี เลขห้อง เวลา (99:99) วันที่ (99/99/99) และรูปโปรไฟล์",
    },
    Default = locals.saimaiExecConfig.StreamerMode,
    Flag = "StreamerMode",
    Callback = function(value115, ...) helperFunction102(value115) end,
  })

  saimaiTownWindow.ConfigRegistry.BatMoveMode = {
    Type = "Custom",
    Get = function(...) return locals.saimaiExecConfig.BatMoveMode or "Single" end,
    Set = function(p89, ...)
      if p89 == "Single" or p89 == "Macro" or p89 == "Percent" then
        locals.saimaiExecConfig.BatMoveMode = p89
      end
    end,
  }

  saimaiTownWindow.ConfigRegistry.BatSelectedMove = {
    Type = "Custom",
    Get = function(...) return locals.saimaiExecConfig.BatSelectedMove or "BatShortM180" end,
    Set = function(key45, ...)
      if type(key45) == "string" and batMoveDefinitions[key45] then
        locals.saimaiExecConfig.BatSelectedMove = key45
      end
    end,
  }

  saimaiTownWindow.ConfigRegistry.BatMacroList = {
    Type = "Custom",
    Get = function(...)
      return (if type(locals.saimaiExecConfig.BatMacroList) == "table" then table.clone(locals.saimaiExecConfig.BatMacroList) else { "BatRunAttack", "BatShortM180" })
    end,
    Set = function(list24, ...)
      if type(list24) == "table" and #list24 > 0 then
        local batMacroList2 = {}

        for _, value116 in ipairs(list24) do
          if type(value116) == "string" and batMoveDefinitions[value116] then
            table.insert(batMacroList2, value116)
          end
        end

        if #batMacroList2 > 0 then
          locals.saimaiExecConfig.BatMacroList = batMacroList2
          temporaryValue182 = 1
        end
      end
    end,
  }

  saimaiTownWindow.ConfigRegistry.BatPercentWeights = {
    Type = "Custom",
    Get = function(...)
      local temporaryValue793 = {}

      if type(locals.saimaiExecConfig.BatPercentWeights) == "table" then
        for key46, value117 in pairs(locals.saimaiExecConfig.BatPercentWeights) do
          local temporaryValue794 = tonumber(value117) or 0

          if batMoveDefinitions[key46] and temporaryValue794 > 0 then
            temporaryValue793[key46] = temporaryValue794
          end
        end
      end

      return temporaryValue793
    end,
    Set = function(map12, ...)
      if type(map12) == "table" then
        local batPercentWeights3 = {}

        for key47, value118 in pairs(map12) do
          local temporaryValue795 = tonumber(value118) or 0

          if batMoveDefinitions[key47] and temporaryValue795 > 0 then
            batPercentWeights3[key47] = temporaryValue795
          end
        end

        locals.saimaiExecConfig.BatPercentWeights = batPercentWeights3
      end
    end,
  }

  saimaiTownWindow.ConfigRegistry.ClientBatSkin = {
    Type = "Custom",
    Get = function(...) return locals.saimaiExecConfig.ClientBatSkin or "default" end,
    Set = function(key48, ...)
      if type(key48) == "string" and skinCatalog.bat.skins[key48] then
        locals.saimaiExecConfig.ClientBatSkin = key48
        helperFunction67()
      end
    end,
  }

  saimaiTownWindow.ConfigRegistry.ClientKnifeSkin = {
    Type = "Custom",
    Get = function(...) return locals.saimaiExecConfig.ClientKnifeSkin or "default" end,
    Set = function(key49, ...)
      if type(key49) == "string" and skinCatalog.knife.skins[key49] then
        locals.saimaiExecConfig.ClientKnifeSkin = key49
        helperFunction67()
      end
    end,
  }

  saimaiTownWindow:CreateAutoSaveManager({
    FolderName = "SBB_SaimaiTown",
    FileName = "AutoSave.json",
    ShowDiscord = true,
  })
end

do
  do
    do
      do
        do
          do
            do
              do
                do
                  do
                    do
                      do
                        do
                          do
                            do
                              do
                                local function helperFunction112(p90, ...)
                                  if locals.temporaryValue83 then
                                    return locals.temporaryValue83(p90, ...)
                                  end

                                  if locals.temporaryValue91 then
                                    locals.temporaryValue91("FireServer")
                                  end

                                  return orig(p90, ...)
                                end

                                if locals.temporaryValue87 then
                                  local saimaiIntegrityPulse = locals.replicatedStorage:FindFirstChild("SaimaiIntegrityPulse")
                                  local temporaryValue796 = (if getgenv then getgenv()._SaimaiNamecallHook else nil)

                                  local function helperFunction113(fn2, p91, ...)
                                    if locals.saimaiExecConfig.BlockGuardFlags then
                                      local saimaiIntegrityPulse2 = saimaiIntegrityPulse

                                      if not saimaiIntegrityPulse2
                                        or saimaiIntegrityPulse2.Parent ~= locals.replicatedStorage then
                                        saimaiIntegrityPulse2 = locals.replicatedStorage:FindFirstChild("SaimaiIntegrityPulse")
                                        saimaiIntegrityPulse = saimaiIntegrityPulse2
                                      end

                                      if p91 == saimaiIntegrityPulse2 and ... == "flag" then
                                        local temporaryValue797, temporaryValue798 = select(2, ...)

                                        local temporaryValue799 = temporaryValue797 == "tamper" and type(temporaryValue798) == "string"
                                          and string.match(temporaryValue798, "^ck:%d+$") ~= nil

                                        if not temporaryValue799 then
                                          return nil
                                        end
                                      end
                                    end

                                    if p91 == locals.combatRemote then
                                      local temporaryValue800 = select("#", ...)
                                      local temporaryValue801 = { ... }

                                      if temporaryValue801[1] == "attack" then
                                        local character8 = locals.localPlayer.Character
                                        local temporaryValue802 = (if character8 then character8:GetAttribute("SaimaiWeapon") else nil)
                                        local temporaryValue803 = (if type(temporaryValue801[2]) == "table" then temporaryValue801[2].target else nil)

                                        local autoGuardBreak = locals.saimaiExecConfig.AutoGuardBreak
                                          or locals.saimaiExecConfig.BatHeadLock
                                          or locals.saimaiExecConfig.BatSpinBoost
                                          or locals.saimaiExecConfig.BatHeadMagnet
                                          or locals.saimaiExecConfig.BatAntiHealM90
                                          or locals.saimaiExecConfig.ForceKnifeExec
                                          or locals.saimaiExecConfig.KnifeAutoExec
                                          or locals.saimaiExecConfig.EasyKnifeEmo
                                          or locals.saimaiExecConfig.FastFistLock
                                          or locals.saimaiExecConfig.MultiTargetRetarget

                                        if not autoGuardBreak then
                                          if locals.saimaiExecConfig.ClientSkinEnabled
                                            and temporaryValue802 == "knife" then
                                            local temporaryValue804 = temporaryValue803

                                            if not temporaryValue804 then
                                              local ok19, result12 = pcall(helperFunction29, 16)

                                              if ok19 then
                                                temporaryValue804 = result12
                                              end
                                            end

                                            if typeof(temporaryValue804) == "Instance" and not helperFunction12(temporaryValue804) then
                                              pcall(helperFunction25, temporaryValue804, "knife")
                                            end
                                          end

                                          return helperFunction112(p91, ...)
                                        end

                                        if temporaryValue802 == "fist"
                                          and locals.saimaiExecConfig.AutoGuardBreak then
                                          local ok20, result13 = pcall(function(...)
                                            local temporaryValue805 = (if locals.saimaiExecConfig.FastFistLock then helperFunction46() else nil)
                                            return helperFunction35(temporaryValue805, false)
                                          end)

                                          if ok20 and result13 then
                                            temporaryValue801[1] = "fistGuardBreak"
                                            temporaryValue801[2] = {}

                                            return helperFunction112(
                                              p91, table.unpack(temporaryValue801, 1, math.max(temporaryValue800, 2))
                                            )
                                          end
                                        end

                                        local ok21, result14, temporaryValue806, temporaryValue807, temporaryValue808 = pcall(function(...)
                                          local character9 = locals.localPlayer.Character

                                          if not character9 then
                                            return nil, nil, nil, nil
                                          end

                                          local saimaiWeapon3 = character9:GetAttribute("SaimaiWeapon")

                                          if saimaiWeapon3 == "bat"
                                            and (locals.saimaiExecConfig.BatHeadLock
                                              or locals.saimaiExecConfig.BatSpinBoost
                                              or locals.saimaiExecConfig.BatHeadMagnet
                                              or locals.saimaiExecConfig.BatAntiHealM90) then
                                            local temporaryValue809 = (if locals.saimaiExecConfig.BatAntiHealM90 then helperFunction40() else nil)
                                            local temporaryValue810 = temporaryValue809

                                            if not temporaryValue810
                                              and (locals.saimaiExecConfig.BatHeadLock
                                                or locals.saimaiExecConfig.BatSpinBoost
                                                or locals.saimaiExecConfig.BatHeadMagnet) then
                                              temporaryValue810 = helperFunction30()
                                            end

                                            if temporaryValue809 or locals.saimaiExecConfig.BatHeadLock
                                              or locals.saimaiExecConfig.BatSpinBoost
                                              or locals.saimaiExecConfig.BatHeadMagnet then
                                              if temporaryValue810 or locals.saimaiExecConfig.BatSpinBoost then
                                                local temporaryValue811, temporaryValue812 = helperFunction44(
                                                  temporaryValue801[2], temporaryValue810, temporaryValue809 ~= nil
                                                )

                                                return temporaryValue811, "bat", temporaryValue810, temporaryValue812
                                              end
                                            end
                                          elseif saimaiWeapon3 == "knife"
                                            and (locals.saimaiExecConfig.ForceKnifeExec
                                              or locals.saimaiExecConfig.KnifeAutoExec
                                              or locals.saimaiExecConfig.EasyKnifeEmo) then
                                            local temporaryValue813 = helperFunction29()

                                            if temporaryValue813 or locals.saimaiExecConfig.EasyKnifeEmo
                                              or locals.saimaiExecConfig.ForceKnifeExec then
                                              return helperFunction45(temporaryValue801[2], temporaryValue813), "knife", temporaryValue813, nil
                                            end
                                          elseif saimaiWeapon3 == "fist"
                                            and locals.saimaiExecConfig.FastFistLock then
                                            local temporaryValue814 = helperFunction46()

                                            if temporaryValue814 then
                                              return helperFunction47(temporaryValue801[2], temporaryValue814), "fist", temporaryValue814, nil
                                            end
                                          end

                                          return nil, nil, nil, nil
                                        end)

                                        if locals.saimaiExecConfig.MultiTargetRetarget then
                                          local temporaryValue815 = temporaryValue806 or temporaryValue802

                                          if temporaryValue815 == "bat" or temporaryValue815 == "knife" then
                                            local temporaryValue816 = temporaryValue807
                                              or (if type(temporaryValue801[2]) == "table" then temporaryValue801[2].target else nil)

                                            local id3 = temporaryValue808 and temporaryValue808.id
                                              or (if character8 then locals.temporaryValue86.getActiveActionName(character8) else nil)
                                              or ""

                                            helperFunction32(temporaryValue815, temporaryValue816, id3)
                                          end
                                        end

                                        local temporaryValue817 = nil

                                        if (temporaryValue806 == "bat" or temporaryValue802 == "bat")
                                          and (locals.saimaiExecConfig.BatHeadLock
                                            or locals.saimaiExecConfig.SmartCombat) then
                                          local id4 = temporaryValue808 and temporaryValue808.id
                                            or (if character8 then locals.temporaryValue86.getActiveActionName(character8) else nil)
                                            or ""

                                          temporaryValue817 = helperFunction49(id4)
                                        end

                                        if ok21 and result14 then
                                          temporaryValue801[2] = result14

                                          if temporaryValue806 == "bat" then
                                            if temporaryValue807 and temporaryValue808 and temporaryValue808.boostSpin then
                                              task.defer(function(...)
                                                pcall(function(...)
                                                  locals.combatRemote:FireServer("spinBoostEngage", {
                                                    target = temporaryValue807,
                                                  })
                                                end)
                                              end)
                                            end

                                            if temporaryValue807 and locals.saimaiExecConfig.BatHeadMagnet then
                                              local now15 = os.clock()

                                              temporaryValue99 = {
                                                target = temporaryValue807,
                                                startedAt = now15,
                                                expiresAt = now15 + 0.65,
                                              }
                                            end

                                            if temporaryValue817 then
                                              helperFunction54(temporaryValue807, temporaryValue817.clipName, temporaryValue817)
                                            end
                                          elseif temporaryValue806 == "knife" and temporaryValue807
                                            and locals.saimaiExecConfig.EasyKnifeEmo then
                                            task.defer(function(...)
                                              pcall(function(...)
                                                locals.combatRemote:FireServer(
                                                  "spinBoostEngage", { target = temporaryValue807 }
                                                )
                                              end)
                                            end)
                                          end

                                          if locals.saimaiExecConfig.ClientSkinEnabled
                                            and (temporaryValue806 == "knife" or temporaryValue802 == "knife") then
                                            local temporaryValue818 = temporaryValue807 or temporaryValue803

                                            if not temporaryValue818 then
                                              local ok22, result15 = pcall(helperFunction29, 16)

                                              if ok22 then
                                                temporaryValue818 = result15
                                              end
                                            end

                                            if typeof(temporaryValue818) == "Instance" and not helperFunction12(temporaryValue818) then
                                              pcall(helperFunction25, temporaryValue818, "knife")
                                            end
                                          end

                                          return helperFunction112(
                                            p91, table.unpack(temporaryValue801, 1, math.max(temporaryValue800, 2))
                                          )
                                        elseif temporaryValue817 then
                                          helperFunction54(temporaryValue803, temporaryValue817.clipName, temporaryValue817)
                                        end

                                        if locals.saimaiExecConfig.ClientSkinEnabled
                                          and (temporaryValue806 == "knife" or temporaryValue802 == "knife") then
                                          local temporaryValue819 = temporaryValue807 or temporaryValue803

                                          if not temporaryValue819 then
                                            local ok23, result16 = pcall(helperFunction29, 16)

                                            if ok23 then
                                              temporaryValue819 = result16
                                            end
                                          end

                                          if typeof(temporaryValue819) == "Instance" and not helperFunction12(temporaryValue819) then
                                            pcall(helperFunction25, temporaryValue819, "knife")
                                          end
                                        end
                                      elseif temporaryValue801[1] == "meleeContact"
                                        or temporaryValue801[1] == "batHeadCrit" then
                                        local temporaryValue820 = (if type(temporaryValue801[2]) == "table" then temporaryValue801[2].target else nil)
                                        local temporaryValue821 = (if type(temporaryValue801[2]) == "table" then tonumber(temporaryValue801[2].swingNonce) else nil)

                                        if temporaryValue801[1] == "batHeadCrit" then
                                          local character10 = locals.localPlayer.Character

                                          local temporaryValue822 = (if character10 then locals.temporaryValue86.getActiveActionName(character10)
                                            or "" else "")

                                          local temporaryValue823 = helperFunction50(temporaryValue821 or temporaryValue96, temporaryValue822)

                                          if temporaryValue823 and temporaryValue823.headCritSent then
                                            return nil
                                          end

                                          if temporaryValue823 then
                                            temporaryValue823.headCritSent = true
                                          end
                                        end

                                        local temporaryValue824 = nil

                                        if temporaryValue801[1] == "meleeContact"
                                          and (locals.saimaiExecConfig.BatHeadLock
                                            or locals.saimaiExecConfig.SmartCombat)
                                          and type(temporaryValue801[2]) == "table" then
                                          local ok24, result17 = pcall(function(...)
                                            local instance69, _, temporaryValue825 = getCharacter()

                                            if not instance69
                                              or instance69:GetAttribute("SaimaiWeapon")
                                                ~= "bat" then
                                              return nil
                                            end

                                            local target4 = temporaryValue801[2].target

                                            if not target4 or not target4.Parent or helperFunction11(target4)
                                              or helperFunction12(target4) then
                                              return nil
                                            end

                                            if helperFunction37(target4) then
                                              return nil
                                            end

                                            if target4:GetAttribute("SaimaiHealing") == true
                                              and target4:GetAttribute("SaimaiHealFreeMove")
                                                ~= true
                                              and target4:GetAttribute("SaimaiHealInCombat")
                                                ~= true
                                              and not locals.saimaiExecConfig.BatAntiHealM90 then
                                              return nil
                                            end

                                            local swingNonce2 = temporaryValue821 or temporaryValue96

                                            local temporaryValue826 = locals.temporaryValue86.getActiveActionName(instance69)
                                              or ""

                                            local temporaryValue827 = helperFunction50(swingNonce2, temporaryValue826)

                                            if not temporaryValue827 or not temporaryValue827.critAllowed
                                              or temporaryValue827.headCritSent then
                                              return nil
                                            end

                                            local temporaryValue828 = (if temporaryValue827.clipName ~= "" then temporaryValue827.clipName else temporaryValue826)

                                            if batMovesWithoutCrit[temporaryValue828] then
                                              return nil
                                            end

                                            local temporaryValue829, temporaryValue830, hitPt2, _, temporaryValue831, temporaryValue832, temporaryValue833 = getLowest(
                                              instance69, temporaryValue825, target4, 0.04
                                            )

                                            local temporaryValue834 = (if temporaryValue828 == "BatShortM180" then 5.8 else 5.5)

                                            local clamped8 = math.clamp(tonumber(locals.saimaiExecConfig.HeadCritRange)
                                              or temporaryValue834, 1, temporaryValue834)

                                            local temporaryValue835 = (if temporaryValue828 == "BatShort180"
                                              or temporaryValue828 == "BatShortM180" then 4 else 2.05)

                                            if temporaryValue829 and temporaryValue830 <= 4.6 and temporaryValue832 >= -2.6
                                              and temporaryValue832 <= temporaryValue835 and temporaryValue831 <= clamped8
                                              and temporaryValue833 >= 0.173648 then
                                              temporaryValue827.headCritSent = true

                                              return {
                                                target = target4,
                                                swingNonce = swingNonce2,
                                                hitPt = hitPt2,
                                              }
                                            end

                                            return nil
                                          end)

                                          if ok24 and result17 then
                                            temporaryValue824 = result17
                                          end
                                        end

                                        if locals.saimaiExecConfig.MultiTargetRetarget
                                          and typeof(temporaryValue820) == "Instance" and not helperFunction11(temporaryValue820)
                                          and not helperFunction12(temporaryValue820) then
                                          pcall(helperFunction34, temporaryValue820, temporaryValue801[1])
                                        end

                                        if locals.saimaiExecConfig.ClientSkinEnabled
                                          and typeof(temporaryValue820) == "Instance" and not helperFunction12(temporaryValue820) then
                                          local character11 = locals.localPlayer.Character
                                          local temporaryValue836 = (if character11 then character11:GetAttribute("SaimaiWeapon") else nil)
                                          pcall(helperFunction25, temporaryValue820, temporaryValue836)
                                        end

                                        if temporaryValue824 then
                                          temporaryValue801[1] = "batHeadCrit"
                                          temporaryValue801[2] = temporaryValue824

                                          return helperFunction112(
                                            p91, table.unpack(temporaryValue801, 1, math.max(temporaryValue800, 2))
                                          )
                                        end
                                      elseif temporaryValue801[1] == "heavyKick"
                                        and locals.saimaiExecConfig.HeavyKickLock then
                                        local ok25, result18 = pcall(function(...)
                                          local temporaryValue837, temporaryValue838, temporaryValue839 = getCharacter()

                                          if not temporaryValue837 or helperFunction7(temporaryValue837, temporaryValue838, temporaryValue839) then
                                            return nil
                                          end

                                          local temporaryValue840 = helperFunction29(16, function(instance70, ...)
                                            local humanoidRootPart22 = instance70:FindFirstChild("HumanoidRootPart")

                                            return humanoidRootPart22
                                              and math.abs(humanoidRootPart22.Position.Y
                                                  - temporaryValue839.Position.Y)
                                                <= 5
                                          end)

                                          if not temporaryValue840 then
                                            return nil
                                          end

                                          return helperFunction36(temporaryValue801[2], temporaryValue840, temporaryValue839)
                                        end)

                                        if ok25 and result18 then
                                          temporaryValue801[2] = result18

                                          return helperFunction112(
                                            p91, table.unpack(temporaryValue801, 1, math.max(temporaryValue800, 2))
                                          )
                                        end
                                      elseif temporaryValue801[1] == "autoEmoHold"
                                        and locals.saimaiExecConfig.EasyKnifeEmo then
                                        if type(temporaryValue801[2]) == "table" and temporaryValue801[2].active == true then
                                          local instance71, temporaryValue841 = getCharacter()

                                          if helperFunction31(instance71, temporaryValue841)
                                            and instance71:GetAttribute("SaimaiWeapon")
                                              == "knife" then
                                            local ok26, result19 = pcall(helperFunction29)

                                            temporaryValue801[2] = {
                                              active = true,
                                              target = (if ok26 then result19 else nil),
                                            }

                                            return helperFunction112(
                                              p91, table.unpack(temporaryValue801, 1, math.max(temporaryValue800, 2))
                                            )
                                          end
                                        end
                                      elseif temporaryValue801[1] == "stance"
                                        and type(temporaryValue801[2]) == "table" then
                                        movementStateCache.moving = temporaryValue801[2].moving == true
                                        movementStateCache.stealth = temporaryValue801[2].stealth == true
                                        movementStateCache.locoMode = (if type(temporaryValue801[2].locoMode) == "string" then temporaryValue801[2].locoMode else "still")
                                        movementStateCache.updatedAt = os.clock()

                                        if locals.saimaiExecConfig.AntiHeadCrit then
                                          local temporaryValue842 = {}

                                          for key50, value119 in pairs(temporaryValue801[2]) do
                                            temporaryValue842[key50] = value119
                                          end

                                          temporaryValue842.aiming = true
                                          temporaryValue801[2] = temporaryValue842

                                          return helperFunction112(
                                            p91, table.unpack(temporaryValue801, 1, math.max(temporaryValue800, 2))
                                          )
                                        end
                                      end

                                      return helperFunction112(p91, ...)
                                    end

                                    if locals.temporaryValue91 then
                                      locals.temporaryValue91("FireServer")
                                    end

                                    return fn2(p91, ...)
                                  end

                                  if temporaryValue796 and temporaryValue796.hooked and type(temporaryValue796.orig) == "function" then
                                    orig = temporaryValue796.orig
                                    temporaryValue796.handler = helperFunction113
                                  else
                                    local saimaiNamecallHook = {
                                      hooked = false,
                                      orig = nil,
                                      handler = helperFunction113,
                                    }

                                    local ok27, result20 = pcall(function(...)
                                      return hookmetamethod(game, "__namecall", locals.temporaryValue89(function(p92, ...)
                                        local temporaryValue843 = checkcaller()
                                        local namecallmethod = getnamecallmethod()
                                        local handler = saimaiNamecallHook.handler

                                        if temporaryValue843 or not handler or namecallmethod ~= "FireServer" then
                                          return saimaiNamecallHook.orig(p92, ...)
                                        end

                                        return handler(saimaiNamecallHook.orig, p92, ...)
                                      end))
                                    end)

                                    if ok27 and type(result20) == "function" then
                                      orig = result20

                                      saimaiNamecallHook.orig = result20
                                      saimaiNamecallHook.hooked = true

                                      if getgenv then
                                        getgenv()._SaimaiNamecallHook = saimaiNamecallHook
                                      end
                                    end
                                  end
                                end

                                table.insert(list, locals.localPlayer:GetAttributeChangedSignal("SaimaiInfStamina"):Connect(function(...)
                                  if locals.saimaiExecConfig.InfStamina
                                    and locals.localPlayer:GetAttribute("SaimaiInfStamina")
                                      ~= true then
                                    locals.localPlayer:SetAttribute("SaimaiInfStamina", true)
                                  end
                                end))

                                local temporaryValue844 = ""
                                local temporaryValue845 = 0
                                local temporaryValue846 = 0
                                local temporaryValue847 = 0
                                local temporaryValue848 = 0

                                table.insert(list, locals.runService.Heartbeat:Connect(function(...)
                                  if locals.saimaiExecConfig.NoHealArmorAnim then
                                    local character12 = locals.localPlayer
                                      and locals.localPlayer.Character

                                    if character12 then
                                      if locals.temporaryValue86.getLayerClipId(character12, "idle")
                                        == "HealKneel" then
                                        pcall(locals.temporaryValue86.stop, character12, "idle", 0.03)
                                      end

                                      if locals.temporaryValue86.getLayerClipId(character12, "action")
                                          == "ArmorEquip"
                                        or locals.temporaryValue86.getActiveActionName(character12)
                                          == "ArmorEquip" then
                                        pcall(locals.temporaryValue86.stop, character12, "action", 0.03)
                                      end

                                      if character12:GetAttribute("SaimaiKneelFaceCF") ~= nil then
                                        character12:SetAttribute("SaimaiKneelFaceCF", nil)
                                      end
                                    end
                                  end

                                  if locals.saimaiExecConfig.AutoHeal
                                    or locals.saimaiExecConfig.AutoArmor then
                                    local now16 = os.clock()
                                    local instance72, temporaryValue849 = getCharacter()

                                    if helperFunction31(instance72, temporaryValue849)
                                      and instance72:GetAttribute("SaimaiAttacking") ~= true
                                      and (tonumber(locals.localPlayer:GetAttribute("SaimaiClientSwapLock"))
                                          or 0)
                                        <= now16 then
                                      local flag8 = false

                                      if locals.saimaiExecConfig.AutoHeal and now16 - temporaryValue847 >= 1 then
                                        local health = temporaryValue849.Health

                                        local temporaryValue850 = tonumber(locals.saimaiExecConfig.AutoHealThreshold)
                                          or 60

                                        local temporaryValue851 = (if locals.saimaiExecConfig.AutoHealAbove then health >= temporaryValue850 else health <= temporaryValue850)

                                        if temporaryValue851 then
                                          temporaryValue847 = now16
                                          flag8 = true

                                          pcall(function(...)
                                            locals.combatRemote:FireServer("heal", {})
                                          end)
                                        end
                                      end

                                      if locals.saimaiExecConfig.AutoArmor and not flag8
                                        and now16 - temporaryValue848 >= 1 then
                                        local temporaryValue852 = tonumber(locals.localPlayer:GetAttribute("Armor"))
                                          or tonumber(instance72:GetAttribute("SaimaiArmor"))
                                          or 0

                                        local temporaryValue853 = tonumber(locals.saimaiExecConfig.AutoArmorThreshold)
                                          or 50

                                        local temporaryValue854 = (if locals.saimaiExecConfig.AutoArmorAbove then temporaryValue852 >= temporaryValue853 else temporaryValue852 <= temporaryValue853)

                                        if temporaryValue854 then
                                          temporaryValue848 = now16

                                          pcall(function(...)
                                            locals.combatRemote:FireServer("useArmor", {})
                                          end)
                                        end
                                      end
                                    end
                                  end

                                  if locals.saimaiExecConfig.AutoFastFist
                                    and not locals.saimaiExecConfig.SmartCombat then
                                    local now17 = os.clock()
                                    local instance73, temporaryValue855, temporaryValue856 = getCharacter()

                                    if helperFunction31(instance73, temporaryValue855)
                                      and not helperFunction7(instance73, temporaryValue855, temporaryValue856)
                                      and instance73:GetAttribute("SaimaiWeapon") == "fist"
                                      and instance73:GetAttribute("SaimaiAttacking") ~= true
                                      and (tonumber(locals.localPlayer:GetAttribute("SaimaiClientSwapLock"))
                                          or 0)
                                        <= now17
                                      and now17 - temporaryValue846 >= 0.82 then
                                      local activeActionName6 = locals.temporaryValue86.getActiveActionName(instance73)

                                      local temporaryValue857 = activeActionName6 == "DodgeL"
                                        or activeActionName6 == "DodgeR"
                                        or activeActionName6 == "DodgeC"
                                        or helperFunction13(activeActionName6)

                                      if not temporaryValue857 then
                                        local instance74 = helperFunction46()

                                        if instance74 and not helperFunction37(instance74) then
                                          local humanoidRootPart23 = instance74:FindFirstChild("HumanoidRootPart")

                                          if humanoidRootPart23
                                            and ((humanoidRootPart23.Position - temporaryValue856.Position)
                                                * Vector3.new(1, 0, 1)).Magnitude
                                              <= 8 then
                                            temporaryValue846 = now17
                                            local temporaryValue858 = helperFunction47({}, instance74)
                                            locals.combatRemote:FireServer("attack", temporaryValue858)
                                          end
                                        end
                                      end
                                    end
                                  end

                                  if locals.saimaiExecConfig.AutoKnife
                                    and not locals.saimaiExecConfig.SmartCombat then
                                    local now18 = os.clock()
                                    local instance75, temporaryValue859, temporaryValue860 = getCharacter()

                                    if helperFunction31(instance75, temporaryValue859) and not helperFunction7(instance75, temporaryValue859, temporaryValue860)
                                      and instance75:GetAttribute("SaimaiWeapon") == "knife"
                                      and instance75:GetAttribute("SaimaiAttacking") ~= true
                                      and now18 - temporaryValue845 >= 0.65 then
                                      local activeActionName7 = locals.temporaryValue86.getActiveActionName(instance75)

                                      local temporaryValue861 = activeActionName7 == "DodgeL"
                                        or activeActionName7 == "DodgeR"
                                        or activeActionName7 == "DodgeC"
                                        or helperFunction13(activeActionName7)

                                      if not temporaryValue861 then
                                        local instance76 = helperFunction29(18)

                                        if instance76 and not helperFunction37(instance76) then
                                          local humanoidRootPart24 = instance76:FindFirstChild("HumanoidRootPart")

                                          if humanoidRootPart24
                                            and ((humanoidRootPart24.Position - temporaryValue860.Position)
                                                * Vector3.new(1, 0, 1)).Magnitude
                                              <= 18 then
                                            temporaryValue845 = now18
                                            local humanoid15 = instance76:FindFirstChildOfClass("Humanoid")

                                            local temporaryValue862 = (humanoidRootPart24.Position
                                                - temporaryValue860.Position)
                                              * Vector3.new(1, 0, 1)

                                            local temporaryValue863 = (if temporaryValue862.Magnitude > 0.01 then temporaryValue862.Unit else temporaryValue860.CFrame.LookVector)
                                            local temporaryValue864 = humanoid15 and humanoid15.Health <= 80

                                            if locals.saimaiExecConfig.ClientSkinEnabled then
                                              pcall(helperFunction25, instance76, "knife")
                                            end

                                            locals.combatRemote:FireServer("attack", {
                                              rmbHeld = not temporaryValue864,
                                              shiftHeld = temporaryValue864,
                                              stealth = false,
                                              spinDir = (if temporaryValue864 then "" else "M180"),
                                              boostSpin = not temporaryValue864,
                                              moveState = (if temporaryValue864 then "running" else "strafing"),
                                              moveDir = temporaryValue863,
                                              target = instance76,
                                              camLook = temporaryValue863,
                                            })

                                            if not temporaryValue864 then
                                              task.defer(function(...)
                                                pcall(function(...)
                                                  locals.combatRemote:FireServer("spinBoostEngage", {
                                                    target = instance76,
                                                  })
                                                end)
                                              end)
                                            end
                                          end
                                        end
                                      end
                                    end
                                  end

                                  if not locals.saimaiExecConfig.EasyKnifeEmo then
                                    if temporaryValue844 ~= "" then
                                      temporaryValue844 = ""

                                      pcall(function(...)
                                        locals.combatRemote:FireServer("autoEmoHold", {
                                          active = false,
                                        })
                                      end)
                                    end

                                    return
                                  end

                                  local instance77, temporaryValue865, temporaryValue866 = getCharacter()

                                  local temporaryValue867 = helperFunction31(instance77, temporaryValue865)
                                    and not helperFunction7(instance77, temporaryValue865, temporaryValue866)
                                    and instance77:GetAttribute("SaimaiWeapon") == "knife"
                                    and instance77:GetAttribute("SaimaiAttacking") ~= true
                                    and (tonumber(locals.localPlayer:GetAttribute("SaimaiClientSwapLock"))
                                        or 0)
                                      <= os.clock()

                                  local temporaryValue868 = (if temporaryValue867 then helperFunction29() else nil)

                                  if not temporaryValue868 then
                                    if temporaryValue844 ~= "0" then
                                      temporaryValue844 = "0"

                                      pcall(function(...)
                                        locals.combatRemote:FireServer("autoEmoHold", {
                                          active = false,
                                        })
                                      end)
                                    end

                                    return
                                  end

                                  local temporaryValue869 = "1|" .. temporaryValue868.Name

                                  if temporaryValue869 ~= temporaryValue844 then
                                    temporaryValue844 = temporaryValue869

                                    pcall(function(...)
                                      locals.combatRemote:FireServer("autoEmoHold", {
                                        active = true,
                                        target = temporaryValue868,
                                      })
                                    end)
                                  end
                                end))

                                local map13 = {}

                                pcall(function(...)
                                  for _, value120 in ipairs(getconnections(locals.combatRemote.OnClientEvent)) do
                                    local temporaryValue870 = value120.Function

                                    if temporaryValue870 and temporaryValue870 ~= helperFunction26 and not map13[temporaryValue870] then
                                      pcall(function(...)
                                        local temporaryValue871

                                        local function helperFunction114(p93, map14, ...)
                                          if (locals.saimaiExecConfig.AntiStun
                                              or locals.saimaiExecConfig.BatFastRecovery)
                                            and p93 == "actionLock"
                                            and type(map14) == "table" then
                                            if locals.saimaiExecConfig.AntiStun
                                              and helperFunction20(map14.rmClip) then
                                              helperFunction23()
                                              return temporaryValue871(p93, map14, ...)
                                            end

                                            if locals.saimaiExecConfig.BatFastRecovery
                                              and helperFunction21(map14.rmClip) then
                                              local temporaryValue872 = tonumber(map14.duration) or 1.25

                                              if temporaryValue872 > 0.95 then
                                                local temporaryValue873 = {}

                                                for key51, value121 in pairs(map14) do
                                                  temporaryValue873[key51] = value121
                                                end

                                                temporaryValue873.duration = math.max(0.95, temporaryValue872 * 0.85)
                                                return temporaryValue871(p93, temporaryValue873, ...)
                                              end
                                            end
                                          end

                                          return temporaryValue871(p93, map14, ...)
                                        end

                                        if locals.temporaryValue90 and locals.temporaryValue90(temporaryValue870) then
                                          helperFunction114 = locals.temporaryValue89(helperFunction114)
                                        end

                                        temporaryValue871 = hookfunction(temporaryValue870, helperFunction114)

                                        if type(temporaryValue871) == "function" then
                                          map13[temporaryValue870] = temporaryValue871
                                        end
                                      end)
                                    end
                                  end
                                end)

                                local function helperFunction115(...)
                                  if textButtonCleanup ~= nil then
                                    return true
                                  end

                                  local screenGui = saimaiTownWindow
                                      and saimaiTownWindow.ScreenGui
                                    or getSbbLibInterface()

                                  if screenGui and screenGui.Parent and screenGui.Enabled then
                                    local main = saimaiTownWindow and saimaiTownWindow.Main
                                      or screenGui:FindFirstChild("MainWindow")

                                    if main and main.Visible then
                                      return true
                                    end
                                  end

                                  return false
                                end

                                local temporaryValue874 = 0

                                table.insert(list, locals.runService.Heartbeat:Connect(function(delta2, ...)
                                  local now19 = os.clock()

                                  if locals.saimaiExecConfig.AntiHeadCrit
                                    and now19 - now2 >= 0.45 then
                                    local instance78, temporaryValue875 = getCharacter()

                                    if helperFunction31(instance78, temporaryValue875)
                                      and instance78:GetAttribute("SaimaiAttacking") ~= true
                                      and instance78:GetAttribute("SaimaiAiming") ~= true
                                      and (tonumber(locals.localPlayer:GetAttribute("SaimaiClientSwapLock"))
                                          or 0)
                                        <= now19 then
                                      now2 = now19
                                      helperFunction14(true)
                                    end
                                  end

                                  if (locals.saimaiExecConfig.AutoDodge
                                      or locals.saimaiExecConfig.AntiHeadCrit)
                                    and now19 - temporaryValue874 >= 0.06 then
                                    temporaryValue874 = now19
                                    local temporaryValue876, _, temporaryValue877 = getCharacter()

                                    if temporaryValue876
                                      and locals.localPlayer:GetAttribute("Saimai5v5Safe")
                                        ~= true
                                      and locals.localPlayer:GetAttribute("SaimaiRelaxSafe")
                                        ~= true then
                                      helperFunction28(function(instance79, ...)
                                        if not instance79 or instance79 == temporaryValue876
                                          or not instance79.Parent then
                                          return
                                        end

                                        if helperFunction11(instance79) or helperFunction12(instance79) then
                                          return
                                        end

                                        local humanoidRootPart25 = instance79:FindFirstChild("HumanoidRootPart")

                                        if not humanoidRootPart25
                                          or ((humanoidRootPart25.Position - temporaryValue877.Position)
                                              * Vector3.new(1, 0, 1)).Magnitude
                                            > 14.5 then
                                          return
                                        end

                                        local activeActionName8 = locals.temporaryValue86.getActiveActionName(instance79)

                                        if activeActionName8 and helperFunction13(activeActionName8) then
                                          helperFunction18(instance79, activeActionName8)
                                        end
                                      end)
                                    end
                                  end

                                  if locals.saimaiExecConfig.MultiTargetRetarget and temporaryValue101 then
                                    if now19 - temporaryValue101.startedAt > 1.35 then
                                      temporaryValue101 = nil
                                    else
                                      local instance80, temporaryValue878, temporaryValue879 = getCharacter()

                                      if not helperFunction31(instance80, temporaryValue878) then
                                        temporaryValue101 = nil
                                      elseif instance80:GetAttribute("SaimaiAttacking")
                                        == true then
                                        if not temporaryValue101.retargetedTo and temporaryValue101.retargetCount < 1
                                          and temporaryValue101.target1 then
                                          local target13 = temporaryValue101.target1

                                          local humanoid16 = target13.Parent
                                            and target13:FindFirstChildOfClass("Humanoid")

                                          if not target13.Parent or not humanoid16
                                            or humanoid16.Health <= 0 then
                                            helperFunction34(target13, "targetDead")
                                          end
                                        end

                                        local retargetedTo2 = temporaryValue101.retargetedTo

                                        if retargetedTo2 then
                                          local temporaryValue880 = helperFunction27(
                                            retargetedTo2, instance80, temporaryValue879.Position, 22
                                          )

                                          local temporaryValue881 = (if temporaryValue880 then retargetedTo2:FindFirstChild("HumanoidRootPart") else nil)

                                          if not temporaryValue881 or now19 > temporaryValue101.retargetEndAt
                                            or math.abs(temporaryValue881.Position.Y - temporaryValue879.Position.Y) > 7 then
                                            temporaryValue101.retargetedTo = nil
                                          else
                                            local temporaryValue882 = (temporaryValue881.Position - temporaryValue879.Position)
                                              * Vector3.new(1, 0, 1)

                                            local magnitude13 = temporaryValue882.Magnitude

                                            local clamped9 = math.clamp(
                                              delta2 or 0.016, 0.001, 0.05
                                            )

                                            if magnitude13 > 3 then
                                              local lowest4 = math.min(
                                                magnitude13 - 2.6, 22 * clamped9
                                              )

                                              local temporaryValue883 = temporaryValue879.Position + temporaryValue882.Unit * lowest4

                                              temporaryValue879.CFrame = CFrame.lookAt(temporaryValue883, Vector3.new(
                                                temporaryValue881.Position.X, temporaryValue883.Y, temporaryValue881.Position.Z
                                              ))
                                            elseif magnitude13 > 0.2 then
                                              temporaryValue879.CFrame = CFrame.lookAt(temporaryValue879.Position, Vector3.new(
                                                temporaryValue881.Position.X, temporaryValue879.Position.Y,
                                                temporaryValue881.Position.Z
                                              ))
                                            end
                                          end
                                        end
                                      end
                                    end
                                  elseif temporaryValue101 then
                                    temporaryValue101 = nil
                                  end

                                  if locals.saimaiExecConfig.BatHeadMagnet then
                                    local instance81, temporaryValue884, temporaryValue885 = getCharacter()

                                    local temporaryValue886 = instance81
                                      and instance81:GetAttribute("SaimaiWeapon") == "bat"
                                      and helperFunction31(instance81, temporaryValue884)
                                      and (instance81:GetAttribute("SaimaiAttacking") == true
                                        or temporaryValue99 and now19 <= temporaryValue99.expiresAt)
                                      and not helperFunction115()

                                    local multiTargetRetarget = locals.saimaiExecConfig.MultiTargetRetarget
                                      and temporaryValue101 and temporaryValue101.retargetedTo ~= nil

                                    if not temporaryValue886 or multiTargetRetarget then
                                      if not temporaryValue886 then
                                        temporaryValue99 = nil
                                      end
                                    else
                                      local instance82 = (if temporaryValue99 and temporaryValue99.target then temporaryValue99.target else nil)

                                      if instance82
                                        and not helperFunction27(instance82, instance81, temporaryValue885.Position, 22) then
                                        instance82 = nil
                                      end

                                      if not instance82 then
                                        instance82 = (if locals.saimaiExecConfig.BatAntiHealM90 then helperFunction40() or helperFunction30() else helperFunction30())

                                        if instance82 then
                                          temporaryValue99 = {
                                            target = instance82,
                                            startedAt = now19,
                                            expiresAt = now19 + 0.55,
                                          }
                                        end
                                      end

                                      if instance82 and not helperFunction11(instance82)
                                        and not helperFunction12(instance82) then
                                        local head2 = instance82:FindFirstChild("Head")
                                          or instance82:FindFirstChild("HumanoidRootPart")

                                        if head2
                                          and head2:IsA("BasePart")
                                          and math.abs(head2.Position.Y - temporaryValue885.Position.Y)
                                            <= 6.5 then
                                          local assemblyLinearVelocity2 = head2.AssemblyLinearVelocity

                                          local temporaryValue887 = head2.Position + Vector3.new(
                                            assemblyLinearVelocity2.X, 0,
                                            assemblyLinearVelocity2.Z
                                          ) * 0.06

                                          local vector10 = Vector3.new(
                                            temporaryValue887.X - temporaryValue885.Position.X, 0,
                                            temporaryValue887.Z - temporaryValue885.Position.Z
                                          )

                                          local magnitude14 = vector10.Magnitude

                                          local clamped10 = math.clamp(
                                            delta2 or 0.016, 0.001, 0.05
                                          )

                                          if magnitude14 > 3.2 and magnitude14 <= locals.temporaryValue93 then
                                            local lowest5 = math.min(
                                              magnitude14 - 2.95, 26 * clamped10, 1.2
                                            )

                                            local temporaryValue888 = temporaryValue885.Position + vector10.Unit * lowest5

                                            temporaryValue885.CFrame = CFrame.lookAt(temporaryValue888, Vector3.new(
                                              temporaryValue887.X, temporaryValue888.Y, temporaryValue887.Z
                                            ))
                                          elseif magnitude14 > 0.25 then
                                            temporaryValue885.CFrame = CFrame.lookAt(temporaryValue885.Position, Vector3.new(
                                              temporaryValue887.X, temporaryValue885.Position.Y, temporaryValue887.Z
                                            ))
                                          end
                                        end
                                      else
                                        temporaryValue99 = nil
                                      end
                                    end
                                  elseif temporaryValue99 then
                                    temporaryValue99 = nil
                                  end

                                  if locals.saimaiExecConfig.AutoGuardBreak
                                    and not locals.saimaiExecConfig.SmartCombat then
                                    helperFunction35(nil, true)
                                  end

                                  if locals.saimaiExecConfig.AutoHeavyKick
                                    and not locals.saimaiExecConfig.SmartCombat
                                    and now19 >= temporaryValue107 and now19 - temporaryValue106 >= 1.65 then
                                    local instance83, temporaryValue889, temporaryValue890 = getCharacter()

                                    if helperFunction31(instance83, temporaryValue889) and not helperFunction7(instance83, temporaryValue889, temporaryValue890)
                                      and instance83:GetAttribute("SaimaiAttacking") ~= true then
                                      local activeActionName9 = locals.temporaryValue86.getActiveActionName(instance83)

                                      local temporaryValue891 = activeActionName9 == "DodgeL"
                                        or activeActionName9 == "DodgeR"
                                        or activeActionName9 == "DodgeC"
                                        or helperFunction13(activeActionName9)

                                      local temporaryValue892 = helperFunction6(instance83)

                                      local infStamina = locals.saimaiExecConfig.InfStamina
                                        or not temporaryValue892 or temporaryValue892 >= 12

                                      if not temporaryValue891 and infStamina then
                                        local instance84 = helperFunction29(9.5)

                                        if instance84 then
                                          local humanoidRootPart26 = instance84:FindFirstChild("HumanoidRootPart")

                                          if humanoidRootPart26
                                            and math.abs(humanoidRootPart26.Position.Y
                                                - temporaryValue890.Position.Y)
                                              <= 5 then
                                            local temporaryValue893, magnitude15 = helperFunction36({}, instance84, temporaryValue890)

                                            if magnitude15 <= 9.5 then
                                              temporaryValue106 = now19

                                              temporaryValue107 = now19
                                                + (if magnitude15 > 7 then 2.35 else 1.65)

                                              locals.combatRemote:FireServer("heavyKick", temporaryValue893)
                                            end
                                          end
                                        end
                                      end
                                    end
                                  end

                                  if locals.saimaiExecConfig.SmartCombat
                                    and now19 - temporaryValue108 >= 0.05 then
                                    temporaryValue108 = now19
                                    local instance85, temporaryValue894, temporaryValue895 = getCharacter()

                                    if helperFunction31(instance85, temporaryValue894)
                                      and instance85:GetAttribute("SaimaiAttacking") ~= true then
                                      local activeActionName10 = locals.temporaryValue86.getActiveActionName(instance85)

                                      local temporaryValue896 = activeActionName10 == "DodgeL"
                                        or activeActionName10 == "DodgeR"
                                        or activeActionName10 == "DodgeC"
                                        or helperFunction13(activeActionName10)

                                      if not temporaryValue896
                                        and not (locals.saimaiExecConfig.AutoDodge
                                          and now19 - now >= 0.85 and helperFunction38(instance85, temporaryValue895)) then
                                        local saimaiWeapon4 = instance85:GetAttribute("SaimaiWeapon")
                                        local temporaryValue897 = (if saimaiWeapon4 == "fist" then 9.5 elseif saimaiWeapon4 == "knife" then 18.5 else 19.5)

                                        local instance86 = (if saimaiWeapon4 == "bat"
                                          and locals.saimaiExecConfig.BatAntiHealM90 then helperFunction40(temporaryValue897) else nil)

                                        local instance87, magnitude16 = nil, 0

                                        if instance86 then
                                          local humanoidRootPart27 = instance86:FindFirstChild("HumanoidRootPart")

                                          if humanoidRootPart27 then
                                            instance87 = instance86

                                            magnitude16 = ((humanoidRootPart27.Position
                                                - temporaryValue895.Position)
                                              * Vector3.new(1, 0, 1)).Magnitude
                                          end
                                        end

                                        if not instance87 then
                                          instance87, magnitude16 = helperFunction41(instance85, temporaryValue895, temporaryValue897)
                                        end

                                        if instance87 then
                                          local humanoidRootPart28 = instance87:FindFirstChild("HumanoidRootPart")
                                          local humanoid17 = instance87:FindFirstChildOfClass("Humanoid")

                                          if humanoidRootPart28 and humanoid17 then
                                            local temporaryValue898 = (humanoidRootPart28.Position
                                                - temporaryValue895.Position)
                                              * Vector3.new(1, 0, 1)

                                            local temporaryValue899 = (if temporaryValue898.Magnitude > 0.01 then temporaryValue898.Unit else temporaryValue895.CFrame.LookVector)
                                            local temporaryValue900 = helperFunction6(instance85)

                                            local infStamina2 = locals.saimaiExecConfig.InfStamina
                                              or not temporaryValue900 or temporaryValue900 >= 12

                                            local temporaryValue901 = instance87:GetAttribute("SaimaiAiming")
                                              == true

                                            if saimaiWeapon4 == "fist" then
                                              if temporaryValue901 and magnitude16 <= 8.5
                                                and helperFunction35(instance87, true, true) then
                                                temporaryValue108 = now19
                                              elseif magnitude16 > 7 and magnitude16 <= 9.5
                                                and infStamina2 and now19 >= temporaryValue107
                                                and now19 - temporaryValue106 >= 1.65 then
                                                local temporaryValue902, magnitude17 = helperFunction36(
                                                  {}, instance87, temporaryValue895
                                                )

                                                if magnitude17 <= 9.5 then
                                                  temporaryValue106 = now19
                                                  temporaryValue107 = now19 + 2.35

                                                  locals.combatRemote:FireServer(
                                                    "heavyKick", temporaryValue902
                                                  )
                                                end
                                              elseif magnitude16 <= 8
                                                and now19 - temporaryValue846 >= 0.82 then
                                                temporaryValue846 = now19

                                                locals.combatRemote:FireServer("attack", helperFunction47(
                                                  {}, instance87
                                                ))
                                              end
                                            elseif temporaryValue901 and magnitude16 <= 7.8
                                              and infStamina2 and now19 >= temporaryValue107
                                              and now19 - temporaryValue106 >= 1.65 then
                                              local temporaryValue903, magnitude18 = helperFunction36(
                                                {}, instance87, temporaryValue895
                                              )

                                              if magnitude18 <= 8.5 then
                                                temporaryValue106 = now19

                                                temporaryValue107 = now19
                                                  + (if magnitude18 > 7 then 2.35 else 1.65)

                                                locals.combatRemote:FireServer(
                                                  "heavyKick", temporaryValue903
                                                )
                                              end
                                            elseif saimaiWeapon4 == "knife"
                                              and now19 - temporaryValue845 >= 0.7 then
                                              temporaryValue845 = now19

                                              local temporaryValue904 = humanoid17.Health <= 80
                                                or instance87:GetAttribute("SaimaiRagdoll")
                                                  == true

                                              local temporaryValue905 = not temporaryValue904 and magnitude16 > 12
                                              local temporaryValue906 = (if temporaryValue904 then "KnifeRunAttack" elseif temporaryValue905 then "KnifeRunAttack" else "KnifeShortM180")
                                              helperFunction32("knife", instance87, temporaryValue906)

                                              if locals.saimaiExecConfig.ClientSkinEnabled then
                                                pcall(helperFunction25, instance87, "knife")
                                              end

                                              locals.combatRemote:FireServer("attack", {
                                                rmbHeld = not (temporaryValue904 or temporaryValue905),
                                                shiftHeld = temporaryValue904 or temporaryValue905,
                                                stealth = false,
                                                spinDir = (if temporaryValue904 or temporaryValue905 then "" else "M180"),
                                                boostSpin = not (temporaryValue904 or temporaryValue905),
                                                moveState = (if temporaryValue904 or temporaryValue905 then "running" else "strafing"),
                                                moveDir = temporaryValue899,
                                                target = instance87,
                                                camLook = temporaryValue899,
                                              })

                                              if not (temporaryValue904 or temporaryValue905) then
                                                task.defer(function(...)
                                                  pcall(function(...)
                                                    locals.combatRemote:FireServer("spinBoostEngage", {
                                                      target = instance87,
                                                    })
                                                  end)
                                                end)
                                              end
                                            elseif saimaiWeapon4 == "bat" then
                                              local temporaryValue907 = (if locals.saimaiExecConfig.BatFastRecovery then 1.05 else 1.38)

                                              if now19 - temporaryValue109 >= temporaryValue907 then
                                                temporaryValue109 = now19

                                                local temporaryValue908 = helperFunction42(
                                                  instance87, magnitude16, instance86 ~= nil
                                                )

                                                helperFunction32("bat", instance87, temporaryValue908.id)
                                                local temporaryValue909 = helperFunction49(temporaryValue908.id)

                                                if locals.saimaiExecConfig.BatHeadMagnet
                                                  and instance87 then
                                                  temporaryValue99 = {
                                                    target = instance87,
                                                    startedAt = now19,
                                                    expiresAt = now19 + 0.65,
                                                  }
                                                end

                                                locals.combatRemote:FireServer("attack", {
                                                  rmbHeld = temporaryValue908.aiming,
                                                  shiftHeld = temporaryValue908.shiftHeld,
                                                  stealth = temporaryValue908.stealth == true,
                                                  spinDir = temporaryValue908.spinDir,
                                                  boostSpin = temporaryValue908.boostSpin,
                                                  moveState = temporaryValue908.moveState,
                                                  moveDir = temporaryValue899,
                                                  target = instance87,
                                                  camLook = temporaryValue899,
                                                })

                                                if temporaryValue908.boostSpin then
                                                  task.defer(function(...)
                                                    pcall(function(...)
                                                      locals.combatRemote:FireServer("spinBoostEngage", {
                                                        target = instance87,
                                                      })
                                                    end)
                                                  end)
                                                end

                                                helperFunction54(instance87, temporaryValue908.id, temporaryValue909)
                                              end
                                            end
                                          end
                                        end
                                      end
                                    end
                                  end

                                  if not locals.saimaiExecConfig.AntiStun then
                                    return
                                  end

                                  if helperFunction22() then
                                    local instance88, temporaryValue910 = getCharacter()

                                    if instance88 and temporaryValue910 then
                                      if temporaryValue910.PlatformStand then
                                        temporaryValue910.PlatformStand = false
                                      end

                                      local activeActionName11 = locals.temporaryValue86.getActiveActionName(instance88)

                                      local temporaryValue911 = tonumber(instance88:GetAttribute("SaimaiStaggerUntil"))
                                        or 0

                                      if temporaryValue911 > 0 or helperFunction20(activeActionName11) then
                                        if helperFunction20(activeActionName11) then
                                          pcall(locals.temporaryValue86.stop, instance88, "action", 0.05)
                                        end

                                        helperFunction23()
                                      end
                                    end
                                  end
                                end))

                                local mouseUnlockRenderStepName = "SaimaiExecMouseUnlock"
                                local cameraHeadLockRenderStepName = "SaimaiExecCamHeadLock"

                                pcall(function(...) locals.runService:UnbindFromRenderStep(mouseUnlockRenderStepName) end)
                                pcall(function(...) locals.runService:UnbindFromRenderStep(cameraHeadLockRenderStepName) end)
                                pcall(function(...) locals.runService:UnbindFromRenderStep(skinHideRenderStepName) end)

                                table.insert(list, locals.runService.RenderStepped:Connect(function(
                                  delta3, ...
                                )
                                  if not locals.saimaiExecConfig.AntiHeadCrit or not temporaryValue98 then
                                    if instance4 then
                                      helperFunction15()
                                    end

                                    return
                                  end

                                  local now20 = os.clock()

                                  if now20 > temporaryValue98.expiresAt or not temporaryValue98.model
                                    or not temporaryValue98.model.Parent then
                                    temporaryValue98 = nil
                                    helperFunction15()
                                    return
                                  end

                                  local instance89, temporaryValue914, temporaryValue915 = getCharacter()
                                  local temporaryValue916 = (if instance89 then locals.temporaryValue86.getActiveActionName(instance89) else nil)

                                  if not helperFunction31(instance89, temporaryValue914)
                                    or instance89:GetAttribute("SaimaiAttacking") == true
                                    or temporaryValue916 == "DodgeL" or temporaryValue916 == "DodgeR" or temporaryValue916 == "DodgeC"
                                    or temporaryValue101 and now20 - temporaryValue101.startedAt <= 0.55 or helperFunction115() then
                                    helperFunction15()
                                    return
                                  end

                                  local humanoidRootPart29 = temporaryValue98.model:FindFirstChild("HumanoidRootPart")
                                  local humanoid18 = temporaryValue98.model:FindFirstChildOfClass("Humanoid")

                                  if not humanoidRootPart29 or not humanoid18
                                    or humanoid18.Health <= 0 then
                                    temporaryValue98 = nil
                                    helperFunction15()
                                    return
                                  end

                                  local vector11 = Vector3.new(humanoidRootPart29.Position.X
                                    - temporaryValue915.Position.X, 0, humanoidRootPart29.Position.Z
                                    - temporaryValue915.Position.Z)

                                  local magnitude19 = vector11.Magnitude

                                  if magnitude19 < 0.1
                                    or magnitude19 > 10.5
                                    or math.abs(humanoidRootPart29.Position.Y - temporaryValue915.Position.Y)
                                      > 5.5 then
                                    temporaryValue98 = nil
                                    helperFunction15()
                                    return
                                  end

                                  if instance4 ~= temporaryValue914 then
                                    helperFunction15()
                                    instance4 = temporaryValue914
                                    autoRotate = temporaryValue914.AutoRotate
                                  end

                                  temporaryValue914.AutoRotate = false
                                  local unit4 = vector11.Unit
                                  local turnSign2 = temporaryValue98.turnSign or 1

                                  local vector12 = Vector3.new(
                                    -unit4.Z * turnSign2, 0, unit4.X * turnSign2
                                  )

                                  local unit5 = (vector12 - unit4 * 0.14).Unit

                                  local vector13 = Vector3.new(
                                    temporaryValue915.CFrame.LookVector.X, 0, temporaryValue915.CFrame.LookVector.Z
                                  )

                                  local temporaryValue917 = (if vector13.Magnitude > 0.01 then vector13.Unit else unit5)
                                  local clamped11 = math.clamp(temporaryValue917:Dot(unit5), -1, 1)
                                  local temporaryValue918 = math.acos(clamped11)

                                  if temporaryValue918 > 0.02 then
                                    local clamped12 = math.clamp(delta3 or 0.016, 0.001, 0.05)
                                    local clamped13 = math.clamp(clamped12 * 8.2 / temporaryValue918, 0, 1)

                                    local cframe6 = CFrame.lookAt(
                                      temporaryValue915.Position, temporaryValue915.Position + unit5
                                    )

                                    temporaryValue915.CFrame = CFrame.new(temporaryValue915.Position) * temporaryValue915.CFrame.Rotation:Lerp(
                                      cframe6.Rotation, clamped13
                                    )
                                  end
                                end))

                                local saimaiExecTouchShield = nil
                                local windowShield = nil
                                local popupShield = nil

                                pcall(function(...)
                                  local playerGui3 = locals.localPlayer
                                    and locals.localPlayer:FindFirstChildOfClass("PlayerGui")

                                  local saimaiExecTouchShield2 = playerGui3
                                    and playerGui3:FindFirstChild("SaimaiExecTouchShield")

                                  if saimaiExecTouchShield2 then
                                    saimaiExecTouchShield2:Destroy()
                                  end
                                end)

                                local function makeScreenGui(...)
                                  local playerGui4 = locals.localPlayer
                                    and locals.localPlayer:FindFirstChildOfClass("PlayerGui")

                                  local screenGui2 = saimaiTownWindow
                                    and saimaiTownWindow.ScreenGui

                                  local main2 = saimaiTownWindow and saimaiTownWindow.Main

                                  if not playerGui4 or not screenGui2
                                    or not locals.userInputService.TouchEnabled
                                    or screenGui2.Parent == playerGui4 then
                                    if saimaiExecTouchShield then
                                      saimaiExecTouchShield.Enabled = false
                                    end

                                    return
                                  end

                                  local visible2 = screenGui2.Parent ~= nil
                                    and screenGui2.Enabled and main2 ~= nil and main2.Visible

                                  local enabled = screenGui2.Parent ~= nil
                                    and screenGui2.Enabled and textButtonCleanup ~= nil

                                  if not visible2 and not enabled then
                                    if saimaiExecTouchShield then
                                      saimaiExecTouchShield.Enabled = false
                                    end

                                    return
                                  end

                                  if not saimaiExecTouchShield
                                    or not saimaiExecTouchShield.Parent then
                                    saimaiExecTouchShield = Instance.new("ScreenGui")
                                    saimaiExecTouchShield.Name = "SaimaiExecTouchShield"
                                    saimaiExecTouchShield.ResetOnSpawn = false
                                    saimaiExecTouchShield.IgnoreGuiInset = true
                                    saimaiExecTouchShield.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
                                    saimaiExecTouchShield.DisplayOrder = 1
                                    saimaiExecTouchShield.Parent = playerGui4

                                    windowShield = Instance.new("Frame")
                                    windowShield.Name = "WindowShield"
                                    windowShield.BackgroundTransparency = 1
                                    windowShield.BorderSizePixel = 0
                                    windowShield.Active = true
                                    windowShield.Selectable = false
                                    windowShield.Parent = saimaiExecTouchShield

                                    popupShield = Instance.new("Frame")
                                    popupShield.Name = "PopupShield"
                                    popupShield.Size = UDim2.fromScale(1, 1)
                                    popupShield.BackgroundTransparency = 1
                                    popupShield.BorderSizePixel = 0
                                    popupShield.Active = true
                                    popupShield.Selectable = false
                                    popupShield.Parent = saimaiExecTouchShield
                                  end

                                  saimaiExecTouchShield.Enabled = true

                                  if popupShield then
                                    popupShield.Visible = enabled
                                  end

                                  if windowShield then
                                    if visible2 and main2 then
                                      local absolutePosition = main2.AbsolutePosition
                                      local absoluteSize = main2.AbsoluteSize

                                      if absoluteSize.X > 0 and absoluteSize.Y > 0 then
                                        local getGuiInset = locals.guiService:GetGuiInset()

                                        windowShield.Visible = true

                                        windowShield.Position = UDim2.fromOffset(math.floor(absolutePosition.X
                                          + getGuiInset.X), math.floor(absolutePosition.Y
                                          + getGuiInset.Y))

                                        windowShield.Size = UDim2.fromOffset(
                                          math.ceil(absoluteSize.X), math.ceil(absoluteSize.Y)
                                        )
                                      else
                                        windowShield.Visible = false
                                      end
                                    else
                                      windowShield.Visible = false
                                    end
                                  end
                                end

                                locals.runService:BindToRenderStep(mouseUnlockRenderStepName, Enum.RenderPriority.Last.Value + 10, function(...)
                                  makeScreenGui()

                                  if not locals.userInputService.TouchEnabled and helperFunction115() then
                                    locals.userInputService.MouseIconEnabled = true
                                    locals.userInputService.MouseBehavior = Enum.MouseBehavior.Default
                                  end
                                end)

                                locals.runService:BindToRenderStep(cameraHeadLockRenderStepName, Enum.RenderPriority.Camera.Value + 5, function(p94, ...)
                                  if not locals.saimaiExecConfig.BatCamHeadLock or helperFunction115()
                                    or locals.saimaiExecConfig.AntiHeadCrit and temporaryValue98 then
                                    instance5 = nil
                                    lookVector = nil
                                    return
                                  end

                                  local currentCamera7 = locals.workspace.CurrentCamera

                                  if not currentCamera7 then
                                    instance5 = nil
                                    lookVector = nil
                                    return
                                  end

                                  local instance90, temporaryValue919, temporaryValue920 = getCharacter()

                                  if not temporaryValue920 or not helperFunction31(instance90, temporaryValue919) then
                                    instance5 = nil
                                    lookVector = nil
                                    return
                                  end

                                  local temporaryValue921 = instance90:GetAttribute("SaimaiWeapon") == "bat"
                                    or instance90:FindFirstChild("SaimaiBat") ~= nil

                                  if not temporaryValue921 then
                                    instance5 = nil
                                    lookVector = nil
                                    return
                                  end

                                  local target5 = nil
                                  local now21 = os.clock()

                                  if temporaryValue99 and temporaryValue99.target and now21 <= temporaryValue99.expiresAt then
                                    if helperFunction27(temporaryValue99.target, instance90, temporaryValue920.Position, 22)
                                      and not helperFunction11(temporaryValue99.target) and not helperFunction12(temporaryValue99.target)
                                      and temporaryValue99.target:FindFirstChild("Head") then
                                      target5 = temporaryValue99.target
                                    end
                                  end

                                  if not target5 and instance5 then
                                    if helperFunction27(instance5, instance90, temporaryValue920.Position, 22)
                                      and not helperFunction11(instance5) and not helperFunction12(instance5)
                                      and instance5:FindFirstChild("Head") then
                                      target5 = instance5
                                    end
                                  end

                                  if not target5 then
                                    local lookVector3 = currentCamera7.CFrame.LookVector
                                    local huge5 = math.huge

                                    helperFunction28(function(target6, ...)
                                      local temporaryValue922, temporaryValue923 = helperFunction27(
                                        target6, instance90, temporaryValue920.Position, 22
                                      )

                                      if not temporaryValue922 or not temporaryValue923 then
                                        return
                                      end

                                      if helperFunction11(target6) or helperFunction12(target6) then
                                        return
                                      end

                                      local head3 = target6:FindFirstChild("Head")

                                      if not head3 or not head3:IsA("BasePart") then
                                        return
                                      end

                                      local temporaryValue924 = head3.Position
                                        - currentCamera7.CFrame.Position

                                      if temporaryValue924.Magnitude < 0.8 then
                                        return
                                      end

                                      local clamped14 = math.clamp(
                                        lookVector3:Dot(temporaryValue924.Unit), -1, 1
                                      )

                                      local temporaryValue925 = temporaryValue923 - clamped14 * 6.5

                                      if temporaryValue925 < huge5 then
                                        huge5 = temporaryValue925
                                        target5 = target6
                                      end
                                    end)
                                  end

                                  instance5 = target5

                                  if not target5 then
                                    lookVector = nil
                                    return
                                  end

                                  local head4 = target5:FindFirstChild("Head")

                                  if not head4 or not head4:IsA("BasePart") then
                                    instance5 = nil
                                    lookVector = nil
                                    return
                                  end

                                  local position8 = currentCamera7.CFrame.Position
                                  local temporaryValue926 = head4.Position - position8
                                  local magnitude20 = temporaryValue926.Magnitude

                                  if magnitude20 <= 0.8 then
                                    return
                                  end

                                  local unit6 = temporaryValue926 / magnitude20

                                  if math.abs(unit6.Y) > 0.96 then
                                    unit6 = Vector3.new(
                                      unit6.X, math.sign(unit6.Y) * 0.96, unit6.Z
                                    ).Unit
                                  end

                                  if not lookVector or lookVector.Magnitude < 0.01 then
                                    lookVector = currentCamera7.CFrame.LookVector
                                  end

                                  local clamped15 = math.clamp(
                                    p94 or 0.016666666666667, 0.001, 0.05
                                  )

                                  local temporaryValue927 = (if temporaryValue99 and temporaryValue99.target == target5
                                    and now21 <= temporaryValue99.expiresAt then 24 else 16)

                                  local temporaryValue928 = 1 - math.exp(-temporaryValue927 * clamped15)
                                  local lerp3 = lookVector:Lerp(unit6, temporaryValue928)
                                  lookVector = (if lerp3.Magnitude > 0.01 then lerp3.Unit else unit6)

                                  currentCamera7.CFrame = CFrame.lookAt(position8, position8
                                    + lookVector * 6)
                                end)

                                getgenv().SaimaiExecCleanup = function(...)
                                  if textButtonCleanup then
                                    pcall(textButtonCleanup)
                                    textButtonCleanup = nil
                                  end

                                  local antiHeadCrit = locals.saimaiExecConfig.AntiHeadCrit

                                  locals.saimaiExecConfig.BatHeadLock = false
                                  locals.saimaiExecConfig.BatHeadMagnet = false
                                  locals.saimaiExecConfig.BatCamHeadLock = false
                                  locals.saimaiExecConfig.BatSpinBoost = false
                                  locals.saimaiExecConfig.BatAntiHealM90 = false
                                  locals.saimaiExecConfig.BatFastRecovery = false
                                  locals.saimaiExecConfig.EasyKnifeEmo = false
                                  locals.saimaiExecConfig.KnifeAutoExec = false
                                  locals.saimaiExecConfig.ForceKnifeExec = false
                                  locals.saimaiExecConfig.AutoKnife = false
                                  locals.saimaiExecConfig.FastFistLock = false
                                  locals.saimaiExecConfig.AutoFastFist = false
                                  locals.saimaiExecConfig.AntiHeadCrit = false
                                  locals.saimaiExecConfig.IgnoreFriends = false

                                  temporaryValue98 = nil
                                  temporaryValue99 = nil
                                  temporaryValue102 = nil

                                  table.clear(temporaryValue103)
                                  table.clear(list2)

                                  instance5 = nil
                                  lookVector = nil
                                  helperFunction15()

                                  if antiHeadCrit then
                                    helperFunction14(false)
                                  end

                                  locals.saimaiExecConfig.AutoDodge = false
                                  count2 = count2 + 1

                                  locals.saimaiExecConfig.InfStamina = false
                                  locals.saimaiExecConfig.AntiStun = false
                                  locals.saimaiExecConfig.AutoHeal = false
                                  locals.saimaiExecConfig.AutoArmor = false
                                  locals.saimaiExecConfig.NoHealArmorAnim = false
                                  locals.saimaiExecConfig.MultiTargetRetarget = false
                                  locals.saimaiExecConfig.AutoGuardBreak = false
                                  locals.saimaiExecConfig.HeavyKickLock = false
                                  locals.saimaiExecConfig.AutoHeavyKick = false
                                  locals.saimaiExecConfig.SmartCombat = false
                                  locals.saimaiExecConfig.ClientSkinEnabled = false

                                  pcall(helperFunction67)
                                  locals.saimaiExecConfig.StreamerMode = false
                                  pcall(helperFunction102, false)
                                  locals.saimaiExecConfig.AntiAdminLeave = false
                                  pcall(setAntiAdminLeave, false, true)
                                  locals.saimaiExecConfig.BlockGuardFlags = false
                                  temporaryValue101 = nil

                                  pcall(function(...)
                                    locals.combatRemote:FireServer("dodgeHold", {
                                      active = false,
                                      side = "C",
                                    })
                                  end)

                                  if locals.temporaryValue88 then
                                    for key52, value122 in pairs(map13) do
                                      pcall(function(...)
                                        if typeof(restorefunction) == "function"
                                          and typeof(isfunctionhooked) == "function"
                                          and isfunctionhooked(key52) then
                                          restorefunction(key52)
                                        else
                                          hookfunction(key52, value122)
                                        end
                                      end)
                                    end

                                    table.clear(map13)
                                  end

                                  pcall(function(...)
                                    locals.localPlayer:SetAttribute("SaimaiInfStamina", false)
                                  end)

                                  instance3 = nil

                                  if getgenv and getgenv()._SaimaiNamecallHook then
                                    getgenv()._SaimaiNamecallHook.handler = nil
                                    orig = nil
                                  elseif orig and locals.temporaryValue87 then
                                    pcall(function(...)
                                      if typeof(restorefunction) == "function"
                                        and typeof(isfunctionhooked) == "function"
                                        and getrawmetatable then
                                        local rawmetatable = getrawmetatable(game)

                                        local namecall = rawmetatable
                                          and rawmetatable.__namecall

                                        if namecall and isfunctionhooked(namecall) then
                                          restorefunction(namecall)
                                          orig = nil
                                          return
                                        end
                                      end

                                      hookmetamethod(game, "__namecall", orig)
                                    end)

                                    orig = nil
                                  end

                                  for _, value123 in ipairs(list) do
                                    if value123 and value123.Connected then
                                      value123:Disconnect()
                                    end
                                  end

                                  table.clear(list)

                                  pcall(function(...) locals.runService:UnbindFromRenderStep(mouseUnlockRenderStepName) end)
                                  pcall(function(...) locals.runService:UnbindFromRenderStep(cameraHeadLockRenderStepName) end)

                                  table.clear(skinHideConnections)
                                  flag = false
                                  pcall(function(...) locals.runService:UnbindFromRenderStep(skinHideRenderStepName) end)

                                  if saimaiExecTouchShield then
                                    pcall(function(...) saimaiExecTouchShield:Destroy() end)
                                    saimaiExecTouchShield = nil
                                    windowShield = nil
                                    popupShield = nil
                                  end

                                  pcall(function(...) saimaiTownWindow:Destroy() end)
                                end
                              end
                            end
                          end
                        end
                      end
                    end
                  end
                end
              end
            end
          end
        end
      end
    end
  end
end
