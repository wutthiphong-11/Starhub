-- This file was protected using Luraph Obfuscator v15.2 [https://lura.ph/]
-- KUY

getgenv().Mode = "OneClick"
getgenv().QuartyzScript = {
	["Team"] = "Pirates", -- Options "Pirates", "Marines"
	["FucusOnLevel"] = true,
	["Fruits"] = { -- setting for fruits u want
		["Primary"] = { -- if current fruit is not in this list, eat/buy
			"Dough-Dough",
			"Dragon-Dragon",
			"Buddha-Buddha",
			-- u can configs add mores/remove and must end with , (comma symbol)
		},
		["Normal"] = { -- it just a normal fruit list
			"Flame-Flame",
			"Light-Light",
			"Magma-Magma",
			-- u can configs add mores/remove and must end with , (comma symbol)
		},
		-- run this for get all fruit name `local t={};for _,v in pairs(game.ReplicatedStorage.Remotes.CommF_:InvokeServer("GetFruits"))do table.insert(t,v.Name)end;setclipboard(table.concat(t, "\n"))`
	},
	["Lock Fruits"] = { -- don't use or eat fruits in this list
		"Yeti-Yeti",
		"T-Rex-T-Rex",
	},
	["IdleCheck"] = 300, -- every (x) seconds if not moving rejoin
	["Swords"] = {
		["Shark Anchor"] = true,
	},
	["Fragments Cap"] = 50000,
}

local n = 90549044
local n2 = 2878008539
local n3 = 169022289

repeat
	task.wait()
until game:IsLoaded()

if game.GameId ~= 994732206 then
	return
end

local quartyzScript = getgenv().QuartyzScript
local tbl

if quartyzScript then
	tbl = quartyzScript
else
	local settings = getgenv().Settings

	if settings then
		tbl = settings
	else
		local setting = getgenv().Setting
		n = n * 25 - 2173177056
		tbl = setting or {}
	end
end

if not tbl.Swords then
	tbl.Swords = {}
end

local localPlayer = game.Players.LocalPlayer
local attribute = workspace:GetAttribute("LEVEL_CAP") or 2800
local placeId = game.PlaceId
local str

if table.find({ 2753915549, 76401440271920, 85211729168715, 117896981438898 }, placeId) then
	IsMain = true
	str = "Main"
elseif table.find({ 4442272183, 79091703265657, 92968389658553, 95165932064349 }, placeId) then
	IsDressrosa = true
	str = "Dressrosa"
else
	local v = nil

	if table.find({ 7449423635, 100117331123089, 101151419317285, 122478697296975 }, placeId) then
		IsZou = true
		str = "Zou"
	else
		str = v
	end
end

getgenv().printf = function(...)
	if getgenv().Debugger then
		print("DEBUG:", ...)
		return
	end
end

task.spawn(function()
	local n4 = 3691357574
	local n5 = 3747173549
	if tbl["Hide Logo"] then
		return
	end
	local screenGui = Instance.new("ScreenGui")
	local frame = Instance.new("Frame")
	local imageLabel = Instance.new("ImageLabel")
	local textLabel = Instance.new("TextLabel")
	screenGui.Name = "ScriptGUI"
	screenGui.Parent = game.Players.LocalPlayer:WaitForChild("PlayerGui")
	screenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
	screenGui.DisplayOrder = 9999999999
	frame.Parent = screenGui
	frame.BackgroundColor3 = Color3.new(1, 1, 1)
	local n6 = n4 // 2
	frame.BackgroundTransparency = 1
	frame.BorderColor3 = Color3.new(0, 0, 0)
	frame.BorderSizePixel = 0
	frame.AnchorPoint = Vector2.new(0.5, 0.5)
	frame.Position = UDim2.new(0.5, 0, 0.5, 0)
	frame.Size = UDim2.new(0, 200, 0, 200)
	imageLabel.Parent = frame
	imageLabel.AnchorPoint = Vector2.new(0.5, 0.5)
	imageLabel.BackgroundColor3 = Color3.new(1, 1, 1)
	imageLabel.BackgroundTransparency = 1
	imageLabel.BorderColor3 = Color3.new(0, 0, 0)
	imageLabel.BorderSizePixel = 0
	imageLabel.Position = UDim2.new(0.5, 0, 0.5, 0)
	local v = bit32.bxor(n5, n6)
	imageLabel.Size = UDim2.new(0, 100, 0, 100)
	imageLabel.Image = "rbxassetid://111350855348920"
	textLabel.Parent = frame
	textLabel.BackgroundColor3 = Color3.new(1, 1, 1)
	textLabel.BackgroundTransparency = 1
	textLabel.BorderColor3 = Color3.new(0, 0, 0)
	textLabel.BorderSizePixel = 0
	textLabel.Position = UDim2.new(0, 0, 0.75, 0)
	textLabel.Size = UDim2.new(0, 200, 0, 50)
	bit32.band(n6, v)
	textLabel.Font = Enum.Font.PermanentMarker
	textLabel.Text = "Quartyz Script"
	textLabel.TextColor3 = Color3.new(1, 1, 1)
	textLabel.TextSize = 32
end)

if getgenv().Connections then
	for _, connection in pairs(getgenv().Connections) do
		connection:Disconnect()
	end
end

local v = getgenv
local v2 = bit32.bxor(n3, n2)
v().Connections = {}

AddSignal = function(arg, arg2)
	local connection = arg:Connect(arg2)
	table.insert(Connections, connection)
	return connection
end

local tbl2 = {}
local v3 = bit32.bor(n2, n)
tbl2[1] = "LIGHTNINGABUSE"
tbl2[2] = "fudd10"
tbl2[3] = "fudd10_V2"
tbl2[4] = "Chandler"
tbl2[5] = "BIGNEWS"
tbl2[6] = "KITT_RESET"
tbl2[7] = "Sub2UncleKizaru"
tbl2[8] = "SUB2GAMERROBOT_RESET1"
tbl2[9] = "ADMINFIGHT"
tbl2[10] = "Sub2Fer999"
tbl2[11] = "Enyu_is_Pro"
tbl2[12] = "JCWK"
tbl2[13] = "StarcodeHEO"
tbl2[14] = "MagicBUS"
tbl2[15] = "KittGaming"
tbl2[16] = "Sub2CaptainMaui"
tbl2[17] = "Sub2OfficialNoobie"
tbl2[18] = "TheGreatAce"
tbl2[19] = "Sub2NoobMaster123"
tbl2[20] = "Sub2Daigrock"
tbl2[21] = "Axiore"
tbl2[22] = "StrawHatMaine"
tbl2[23] = "TantaiGaming"
tbl2[24] = "Bluxxy"
tbl2[25] = "SUB2GAMERROBOT_EXP1"
local Players = game:GetService("Players")
local VirtualInputManager = game:GetService("VirtualInputManager")
local CollectionService = game:GetService("CollectionService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local TweenService = game:GetService("TweenService")
local v4 = v3
local RunService = game:GetService("RunService")
local VirtualUser = game:GetService("VirtualUser")
local TeleportService = game:GetService("TeleportService")
game:GetService("HttpService")

local tbl3 = {
	Dressrosa = {
		Primary = { "GhostShipInterior", "GreenBit", "ForgottenIsland", "SnowMountain", "GraveIsland" },
		Secondary = { "GhostShipInterior", "GreenBit", "ForgottenIsland", "SnowMountain", "GraveIsland" },
	},
	Zou = {
		Primary = { "Submerged Island", "Haunted Castle", "CakeLoaf" },
		Secondary = { "CandyCane", "ChocolateIsland", "Peanut Island", "Port", "TikiOutpost" },
	},
}

local v5 = newcclosure

hookfunction(require(game.ReplicatedStorage:WaitForChild("Reparent")).Unparent, v5(function()
end))

for _, v6 in pairs(getconnections(ReplicatedStorage:WaitForChild("Modules"):WaitForChild("Net"):WaitForChild("RE/SpinGacha").OnClientEvent)) do
	v6:Disable()
end

local remotes = ReplicatedStorage:WaitForChild("Remotes")

Fire = function(arg, ...)
	if type(arg) ~= "string" then
		if type(arg) ~= "userdata" then
			return
		end
		return arg:FireServer(...)
	end

	return remotes[arg]:FireServer(...)
end

local function fn(arg, ...)
	if type(arg) ~= "string" then
		if type(arg) ~= "userdata" then
			return
		end
		return arg:InvokeServer(...)
	end

	return remotes[arg]:InvokeServer(...)
end

local v6 = bit32.bxor(v2, v4)
Invoke = fn

JoinTeam = function(arg)
	Invoke("CommF_", "SetTeam", arg)
end

local n4 = v3 - 67587778

Alive = function()
	local character = localPlayer.Character

	if not character then
		character = localPlayer.CharacterAdded:Wait()
		if not character then
			return
		end
	end

	if character:FindFirstChild("CharacterReady") then
		local humanoid = character:FindFirstChild("Humanoid")
		if humanoid then
			return humanoid.Health > 0
		end
		return humanoid
	end
end

while true do
	task.wait()
	if not localPlayer:FindFirstChild("DataLoaded") then
		continue
	end

	if localPlayer.PlayerGui:FindFirstChild("LoadingScreen") then
		continue
	end
	break
end

local flag = false

task.spawn(function()
	if localPlayer.Team == nil then
		localPlayer.PlayerGui:WaitForChild("Main (minimal)"):WaitForChild("ChooseTeam")

		while true do
			wait()
			JoinTeam(tbl.Team or "Pirates")
			if localPlayer.Team == nil then
				continue
			end
			break
		end
	end

	localPlayer:WaitForChild("Data")

	while true do
		task.wait()
		if not localPlayer.Character then
			continue
		end

		if not localPlayer.Character:IsDescendantOf(workspace.Characters) then
			continue
		end
		break
	end

	flag = true
end)

repeat
	task.wait()
until flag

repeat
	wait()
until localPlayer.Team ~= nil

local tbl4 = {}
local n5 = n4 // v6

local tbl5 = {
	Main = {
		["Angel Wings"] = {
			Monsters = { "God's Guard", "Shanda", "Wysper", "Royal Squad", "Royal Soldier", "Thunder God" },
		},
		Leather = { Monsters = { "Pirate", "Brute" } },
		["Magma Ore"] = { Monsters = { "Military Soldier", "Military Spy", "Magma Admiral" } },
		["Scrap Metal"] = { Monsters = { "Pirate", "Brute" } },
		["Yeti Fur"] = { Monsters = { "Yeti" } },
		["Fish Tail"] = { Monsters = { "Fishman Warrior", "Fishman Commando", "Fishman Lord" } },
	},
	Dressrosa = {
		Leather = { Monsters = { "Marine Captain", "Lab Subordinate" } },
		["Magma Ore"] = { Monsters = { "Magma Ninja", "Lava Pirate" } },
		["Scrap Metal"] = { Monsters = { "Marine Captain", "Lab Subordinate" } },
		["Scrap Metal"] = {
			Monsters = { "Ship Deckhand", "Ship Engineer", "Ship Steward", "Ship Officer", "Cursed Captain" },
		},
		["Mystic Droplet"] = { Monsters = { "Sea Soldier", "Water Fighter" } },
		["Radioactive Material"] = { Monsters = { "Factory Staff", "Core" } },
		["Vampire Fang"] = { Monsters = { "Vampire" } },
	},
}

local n6 = v4 + v6

local zou = {
	Leather = { Monsters = { "Pirate Millionaire", "Pistol Billionaire" } },
	["Scrap Metal"] = { Monsters = { "Pirate Millionaire", "Pistol Billionaire" } },
}

local bones = {}
local monsters = {}
local v7 = bit32.bxor(v6, 413375517)
monsters[1] = "Reborn Skeleton"
monsters[2] = "Living Zombie"
monsters[3] = "Demonic Soul"
monsters[4] = "Posessed Mummy"
bones.Monsters = monsters
zou.Bones = bones
zou["Fish Tail"] = { Monsters = { "Fishman Raider", "Fishman Captain" } }
zou.Gunpowder = { Monsters = { "Pistol Billionaire" } }
zou["Mini Tusk"] = { Monsters = { "Mythological Pirate" } }
local tbl6 = {}
local monsters2 = {}
local v8 = bit32.bxor(v7, 462260186)
monsters2[1] = "Cocoa Warrior"
monsters2[2] = "Chocolate Bar Battler"
tbl6.Monsters = monsters2
zou["Conjured Cocoa"] = tbl6
zou["Demonic Wisp"] = { Monsters = { "Demonic Soul" } }
zou["Dragon Scale"] = { Monsters = { "Dragon Crew Warrior", "Dragon Crew Archer" } }
zou["Cake Prince"] = { Monsters = { "Cookie Crafter", "Cake Guard", "Baking Staff", "Head Baker" }, NoShow = true }
tbl5.Zou = zou
local tbl7 = {}
local tbl8 = {}
local tbl9 = {}
local tbl10 = {}
local tbl11 = {}
local tbl12 = {}
local tbl13 = {}
local tbl14 = { Process = nil, Connection = nil }

local obj = setmetatable({}, { __index = function(arg, arg2)
	local v9 = workspace.Map:FindFirstChild(arg2)
	if v9 then
		return v9
	end
	return (workspace:FindFirstChild(arg2))
end })

local runAsync = require(game.ReplicatedStorage.Util.runAsync)
local Raids = require(ReplicatedStorage.Raids)
local Net = require(ReplicatedStorage.Modules.Net)
local Quests = require(ReplicatedStorage.Quests)
local GuideModule = require(ReplicatedStorage.GuideModule)
local RegisterAttack = Net:RemoteEvent("RegisterAttack")
local RegisterHit = Net:RemoteEvent("RegisterHit")
local ShootGunEvent = Net:RemoteEvent("ShootGunEvent")
local CombatUtil = require(ReplicatedStorage.Modules.CombatUtil)
require(ReplicatedStorage.Controllers.CombatController)
require(game:GetService("ReplicatedStorage").Controllers.UI.Inventory)
local ItemReplication = require(game.ReplicatedStorage.Util.ItemReplication)
local ItemReplicationService = require(ReplicatedStorage.ItemReplicationService)
local v9 = v8
local KEYS = require(ReplicatedStorage.ItemReplicationService.KEYS)
local RemoteUtil = require(ReplicatedStorage.Controllers.UI.Inventory.RemoteUtil)
local ItemConfig = require(ReplicatedStorage.ItemConfig)
local getUID = RemoteUtil.getUID
local getIdFromColorSetValues = require(ReplicatedStorage.Definitions.Skin).Definition.Appearance.getIdFromColorSetValues
local v10 = v9
require(ReplicatedStorage.BuildInfo).VERSION:split(".")
require(ReplicatedStorage.IdMap)
local localPlayer2 = game.Players.LocalPlayer
localPlayer2.PlayerGui:WaitForChild("HUDRoot")
local frame = localPlayer2.PlayerGui.HUDRoot:FindFirstChildOfClass("Frame")
local exp

if frame then
	frame = frame:FindFirstChild("ExpAndLevel", true)
	exp = frame and frame:FindFirstChild("Exp", true)
else
	exp = frame
end

local tbl15 = {}
local v11 = bit32.bxor(v8, v9)
local tbl16 = {}
local flag2 = false
local tbl17 = {}

task.spawn(function()
	local n7 = 2229040037

	while true do
		local v12, v13, v14 = pairs(ItemReplicationService:GetItems(KEYS.COMBAT_DATA))

		while true do
			local v15, v16 = v12(v13, v14)
			v14 = v15

			if v15 ~= nil then
				local v17 = v16
				local exitTo = nil

				while true do
					local v18 = ItemConfig.match(v17.ItemId):unwrap()

					if v18.Display.Category ~= "Blox Fruit" then
						break
					else
						if v18.Moveset then
							break
						end

						if v18.Quality.MoneyPrice then
							tbl17[v18.Index.StorageKey] = {
								Name = v18.Index.StorageKey,
								Price = v18.Quality.MoneyPrice,
								OnSale = ItemReplicationService:ReadItem(KEYS.IS_STOCKED, v17.ItemId, v17.NetworkedUID),
							}

							local v19, v20 = v12(v13, v14)
							v14 = v19
							if v19 ~= nil then
								v17 = v20
								continue
							end
							exitTo = 1
							break
						end

						break
					end
				end

				if exitTo == 1 then
					break
				end
			else
				break
			end
		end

		local v15 = RemoteUtil.getTiles():timeout(10)
		local inspect = v15.inspect
		local n8 = 444396027

		local function fn2(arg)
			local v16, v17, v18 = pairs(tbl15)
			local v19 = v16
			local v20 = v17
			local v21 = v18

			while true do
				local v22, v23 = v19(v20, v21)
				v21 = v22

				if v22 ~= nil then
					local v24 = v22
					local v25 = v23
					local exitTo = nil

					while true do
						if arg[v24] ~= nil then
							exitTo = 1
							break
						else
							tbl15[v24] = nil
							warn("Inventory Deleting " .. v25.Name .. " (not exist)")
							local v26, v27 = v19(v20, v21)
							v21 = v26

							if v26 ~= nil then
								v24 = v26
								v25 = v27
								continue
							end

							break
						end
					end

					if exitTo == 1 then
						continue
					end
					break
				else
					break
				end
			end

			local v22, v23, v24 = pairs(arg)

			while true do
				local v25, v26 = v22(v23, v24)
				v24 = v25

				if v25 ~= nil then
					local v27 = v26
					local exitTo2 = nil

					while true do
						local itemId = v27.ItemId
						local networkedUID = v27.NetworkedUID
						local v28 = getUID(itemId, networkedUID)
						local v29 = ItemConfig.match(v27.ItemId):unwrap()
						local name = v29.Display.Name or v29.Index.StorageKey

						if type(itemId) == "number" then
							p3 = networkedUID
						end

						local v30

						if type(itemId) ~= "number" then
							v30 = nil

							if type(itemId) == "string" then
								v30 = itemId:getId(networkedUID):asNullable()
							end
						else
							v30 = itemId
						end

						local v31 = ItemReplicationService:ReadItem(KEYS.IS_EQUIPPED, v30, p3)
						local v32 = ItemReplicationService:ReadItem(KEYS.QUANTITY, v30, p3)
						local v33 = ItemReplicationService:ReadItem(KEYS.MASTERY, v30, p3)

						if v29.Inventory.StackKey == "Aura" then
							tbl16[v29.Index.StorageKey] = {
								Type = v29.Display.Category,
								Count = v32 or nil,
								Equipped = ItemReplication.IsStackLeader.readClient(itemId, networkedUID),
								Name = name,
							}
						end

						local v34 = tbl15
						local tbl18 = { ItemId = itemId, Type = v29.Display.Category, Count = v32 or nil }
						local equipped, stackKey

						if v29.Inventory.StackKey then
							equipped = ItemReplication.IsStackLeader.readClient(itemId, networkedUID)

							if not equipped then
								stackKey = v29.Inventory.StackKey
								equipped = not stackKey

								if not stackKey then
									equipped = v31
								end
							end
						else
							stackKey = v29.Inventory.StackKey
							equipped = not stackKey

							if not stackKey then
								equipped = v31
							end
						end

						tbl18.Equipped = equipped
						tbl18.Mastery = v33 or nil
						tbl18.Name = name
						tbl18.Price = v29.Quality.MoneyPrice or nil
						tbl18.Rarity = v29.Quality.RarityValue or nil
						tbl18.StorageKey = v29.Index.StorageKey
						v34[v28] = tbl18

						if tbl15[v28].Type ~= "Blox Fruit" then
							exitTo2 = 1
							break
						elseif v29.Moveset then
							exitTo2 = 1
							break
						else
							tbl15[v28].Name = tbl15[v28].StorageKey
							local v35, v36 = v22(v23, v24)
							v24 = v35
							if v35 ~= nil then
								v27 = v36
								continue
							end
						end

						break
					end

					if exitTo2 == 1 then
						continue
					end
					break
				else
					break
				end
			end

			flag2 = true
		end

		local v16 = bit32.bxor(n7, 2440435412)
		n8 = bit32.bxor(n8, v16)
		inspect(v15, fn2)
		task.wait(1)
	end
end)

repeat
	task.wait()
until flag2

require(ReplicatedStorage.Controllers.UI.Spinner).Open = function()
end

for _, child in pairs(workspace.NPCs:GetChildren()) do
	table.insert(tbl7, child)
end

for _, child in pairs(ReplicatedStorage.NPCs:GetChildren()) do
	table.insert(tbl7, child)
end

local v12 = getupvalue(require(game:GetService("ReplicatedStorage").NPCManager).getNPCsByName, 1)

GetNPC = function(arg)
	for k in pairs(v12) do
		if k.Name ~= arg then
			continue
		end
		return k
	end
end

getMastery = function(arg)
	local tool

	if localPlayer2.Character then
		tool = localPlayer2.Character:FindFirstChildWhichIsA("Tool")

		if tool then
			if tool.Name ~= arg then
				tool = localPlayer2.Backpack:FindFirstChild(arg)

				if tool then
					if tool:FindFirstChild("Level") then
						return tool.Level.Value
					end
				end
			elseif tool:FindFirstChild("Level") then
				return tool.Level.Value
			end
		else
			tool = localPlayer2.Backpack:FindFirstChild(arg)

			if tool then
				if tool:FindFirstChild("Level") then
					return tool.Level.Value
				end
			end
		end
	else
		tool = localPlayer2.Backpack:FindFirstChild(arg)

		if tool then
			if tool:FindFirstChild("Level") then
				return tool.Level.Value
			end
		end
	end

	return 0
end

getWeapon = function(arg)
	if not Alive() then
		repeat
			task.wait(1)
		until Alive()
	end

	local character = localPlayer2.Character

	if character then
		local tool = character:FindFirstChildOfClass("Tool")

		if tool then
			if tool.ToolTip == arg then
				return tool
			end
		end
	end

	for _, child in ipairs(localPlayer2.Backpack:GetChildren()) do
		if child:IsA("Tool") then
			if child.ToolTip ~= arg then
				continue
			end
			return child
		end
	end

	return nil
end

ItemCheck = function(arg)
	if typeof(arg) == "Instance" then
		arg = arg.Name
	end

	if type(arg) ~= "string" then
		return nil
	end

	if not Alive() then
		repeat
			task.wait(1)
		until Alive()
	end

	local character = localPlayer2.Character

	if character then
		local tool = character:FindFirstChildOfClass("Tool")

		if tool then
			if tool.Name == arg then
				return tool
			end
		end
	end

	return localPlayer2.Backpack:FindFirstChild(arg)
end

Equip = function(arg)
	local kind = typeof(arg)
	local Melee

	if kind then
		if kind == "Instance" then
			arg = arg.Name
		end

		if type(arg) ~= "string" then
			Melee = getWeapon("Melee")
			if not Melee then
				return
			end
			arg = Melee.Name
		elseif arg == "" then
			Melee = getWeapon("Melee")
			if not Melee then
				return
			end
			arg = Melee.Name
		end
	else
		Melee = getWeapon("Melee")
		if not Melee then
			return
		end
		arg = Melee.Name
	end

	local Melee2 = ItemCheck(arg)

	if not Melee2 then
		Melee2 = getWeapon("Melee")
		if not Melee2 then
			return
		end
	end

	local character = localPlayer2.Character

	if character then
		local humanoid = character:FindFirstChildOfClass("Humanoid")

		if humanoid then
			if character:FindFirstChildOfClass("Tool") ~= Melee2 then
				if Melee2.Parent ~= localPlayer2.Backpack then
					Melee2.Parent = localPlayer2.Backpack
				end

				humanoid:EquipTool(Melee2)
				return
			end

			return
		end
	end
end

local tbl18 = {}
local v13 = bit32.bor(v9, v11)
tbl18[1] = "RightUpperArm"
tbl18[2] = "RightLowerArm"
tbl18[3] = "RightHand"
tbl18[4] = "RightUpperLeg"
tbl18[5] = "RightLowerLeg"
tbl18[6] = "RightFoot"
tbl18[7] = "LeftUpperArm"
tbl18[8] = "LeftLowerArm"
tbl18[9] = "LeftHand"
tbl18[10] = "LeftUpperLeg"
tbl18[11] = "LeftLowerLeg"
tbl18[12] = "LeftFoot"
tbl18[13] = "UpperTorso"
tbl18[14] = "LowerTorso"
tbl18[15] = "Head"
tbl18[16] = "ModelHitbox"
local now = tick()

local function fn2(arg)
	local n7 = 1759415754
	local n8 = 1915639926
	local v14 = arg
	local n9 = 410895321

	if now < tick() then
		local equippedWeaponTool = CombatUtil:GetEquippedWeaponTool(localPlayer2.Character)

		if equippedWeaponTool then
			local attribute2 = equippedWeaponTool:GetAttribute("WeaponType")

			if v14 then
				local v15 = nil
				local v16 = pcall
				local v17 = bit32.bxor(n9, 461203696)

				local function fn3()
					local movesetAnimCache = CombatUtil:GetMovesetAnimCache(localPlayer2.Character.Humanoid)

					if movesetAnimCache then
						local v18, v19, v20 = pairs(movesetAnimCache)

						while true do
							local v21, v22 = v18(v19, v20)
							v20 = v21

							if v21 ~= nil then
								local v23 = v21
								local v24 = v22
								local exitTo = nil

								while true do
									if string.find(v23, "basic") then
										v15 = v24
										local v25, v26 = v18(v19, v20)
										v20 = v25

										if v25 ~= nil then
											v23 = v25
											v24 = v26
											continue
										end

										break
									else
										exitTo = 1
										break
									end
								end

								if exitTo == 1 then
									continue
								end
								break
							else
								break
							end
						end

						RegisterAttack:FireServer(v15.Length / (v15:GetAttribute("SpeedMult") or 1))
						RegisterHit:FireServer(v14)
						now = tick() + 0.1
						return
					end
				end

				local v18 = bit32.bxor(n9, 13653746)
				v17 = bit32.bxor(v17, v18)

				if not v16(fn3) then
					RegisterAttack:FireServer(0.4)
					RegisterHit:FireServer(v14)
					now = tick() + 0.1
				end
			end

			local tbl19 = {}
			local tbl20 = {}
			local tbl21 = {}
			local v15, v16, v17 = pairs(workspace.Enemies:GetChildren())
			local v18 = nil
			local v19 = nil
			local v20 = v15
			local v21 = v16
			local v22 = v17

			while true do
				local v23, v24 = v20(v21, v22)
				v22 = v23

				if v23 ~= nil then
					local v25 = v24
					local exitTo = nil

					while true do
						local humanoid = v25:FindFirstChildWhichIsA("Humanoid")

						if v25:FindFirstChild("HumanoidRootPart") then
							if humanoid then
								if not (humanoid.Health > 0) then
									exitTo = 1
									break
								elseif not (localPlayer2:DistanceFromCharacter(v25.HumanoidRootPart.Position) <= 150) then
									exitTo = 1
									break
								else
									for _, child in pairs(v25:GetChildren()) do
										if table.find(tbl18, child.Name) then
											if child.Parent:IsA("Model") then
												local rigOfHitPart = CombatUtil:GetRigOfHitPart(child)

												if rigOfHitPart then
													if CombatUtil:IsVulnerable(rigOfHitPart) then
														if v18 then
															if child.Parent ~= v18 then
																if not table.find(tbl20, child.Parent) then
																	table.insert(tbl21, { rigOfHitPart, child })
																	table.insert(tbl20, rigOfHitPart)
																end
															end
														else
															table.insert(tbl20, rigOfHitPart)
															v18 = rigOfHitPart
															v19 = child
														end

														break
													end
												end
											end
										end
									end

									local v26, v27 = v20(v21, v22)
									v22 = v26
									if v26 ~= nil then
										v25 = v27
										continue
									end
								end
							else
								exitTo = 1
								break
							end

							break
						else
							exitTo = 1
							break
						end
					end

					if exitTo == 1 then
						continue
					end
					break
				else
					break
				end
			end

			local tbl22 = {}

			if v18 then
				if v19 then
					local humanoid = v18.Humanoid
					table.insert(tbl22, { v18, v19, humanoid.Health / humanoid.MaxHealth * 100 })
					n7 = n7 + 1438693476 - 1438693476
				end
			end

			for _, v23 in pairs(tbl21) do
				local humanoid = v23[1].Humanoid
				table.insert(tbl22, { v23[1], v23[2], humanoid.Health / humanoid.MaxHealth * 100 })
			end

			local sort = table.sort
			local n10 = 76532213

			local function fn3(arg2, arg3)
				local v23 = arg2[3]
				bit32.bxor(n10, 127387949)
				return v23 < arg3[3]
			end

			n10 = bit32.bxor(n10, n7 - 1564086344)
			sort(tbl22, fn3)

			for _, v23 in pairs(tbl22) do
				table.insert(tbl19, { v23[1], v23[2] })
			end

			if #tbl19 > 0 then
				local n11 = n9 + n7

				if table.find({ "Melee", "Sword", "Demon Fruit" }, attribute2) then
					local v23 = nil
					local v24 = pcall
					local n12 = 86557373

					local function fn4()
						local n13 = 1791242455
						local movesetAnimCache = CombatUtil:GetMovesetAnimCache(localPlayer2.Character.Humanoid)

						if movesetAnimCache then
							local v25, v26, v27 = pairs(movesetAnimCache)

							while true do
								local v28, v29 = v25(v26, v27)
								v27 = v28

								if v28 ~= nil then
									local v30 = v28
									local v31 = v29
									local exitTo = nil

									while true do
										if string.find(v30, "basic") then
											v23 = v31
											local v32, v33 = v25(v26, v27)
											v27 = v32

											if v32 ~= nil then
												v30 = v32
												v31 = v33
												continue
											end

											break
										else
											exitTo = 1
											break
										end
									end

									if exitTo == 1 then
										continue
									end
									break
								else
									break
								end
							end

							RegisterAttack:FireServer(v23.Length / (v23:GetAttribute("SpeedMult") or 1))
							RegisterHit:FireServer(table.remove(tbl19, 1)[2], tbl19, nil, tostring(localPlayer2.UserId):sub(2, 4) .. tostring(coroutine.running()):sub(11, 15))
							now = tick() + 0.1
							return
						end
					end

					n12 = bit32.bxor(n12, n8 - 1721247440)

					if not v24(fn4) then
						RegisterAttack:FireServer(0.4)
						RegisterHit:FireServer(table.remove(tbl19, 1)[2], tbl19, nil, tostring(localPlayer2.UserId):sub(2, 4) .. tostring(coroutine.running()):sub(11, 15))
						now = tick() + 0.1
					end
				elseif table.find({ "Gun" }, attribute2) then
					local tbl23 = {}

					for _, v23 in pairs(tbl19) do
						table.insert(tbl23, v23[2])
					end

					local v23 = debug.getupvalues(Attack)
					local v24 = v23[12]
					local v25 = v23[14]
					local v26 = bit32.bor(n8, n7)
					local v27 = v23[16]
					local v28 = v23[18]
					local n12 = ((v25 * 798405 + v24 * 727595) % v27 * v27 + v24 * 798405) % 1099511627776
					local v29 = bit32.bor(n7, v26)
					local n13 = math.floor(n12 / v27)
					local n14 = v28 + 1
					debug.setupvalue(Attack, 12, n12 - n13 * v27)
					debug.setupvalue(Attack, 14, n13)
					debug.setupvalue(Attack, 16, v27)
					debug.setupvalue(Attack, 18, n14)
					Fire("Validator2", math.floor(n12 / 1099511627776 * 16777215), n14)
					ShootGunEvent:FireServer(tbl23[1].Position, { tbl23[1] })
					now = tick() + 0.3
					n11 = n11 + v26 + 2231443970
				end
			end

			table.clear(tbl19)
			table.clear(tbl20)
			table.clear(tbl21)
			table.clear(tbl22)
			return
		end
	end
end

GetDistance = function(arg, arg2)
	if arg then
		if typeof(arg) ~= "Instance" then
			arg2 = arg2 or localPlayer2.Character.HumanoidRootPart.Position
		else
			arg = arg.Position
			arg2 = arg2 or localPlayer2.Character.HumanoidRootPart.Position
		end

		if typeof(arg2) == "Instance" then
			arg2 = arg2.Position
		end

		local n7 = arg2.X - arg.X
		local n8 = arg2.Z - arg.Z
		return math.sqrt(n7 * n7 + n8 * n8)
	end
end

local function fn3(arg, arg2)
	if arg then
		if typeof(arg) ~= "Instance" then
			if typeof(arg) ~= "CFrame" then
				arg2 = arg2 or localPlayer2.Character.HumanoidRootPart.Position
			else
				arg = arg.Position
				arg2 = arg2 or localPlayer2.Character.HumanoidRootPart.Position
			end
		else
			arg = arg.Position
			arg2 = arg2 or localPlayer2.Character.HumanoidRootPart.Position
		end

		if typeof(arg2) ~= "Instance" then
			if typeof(arg2) == "CFrame" then
				arg2 = arg2.Position
			end
		else
			arg2 = arg2.Position
		end

		return (arg - arg2).Magnitude
	end
end

local v14 = bit32.bxor(v11, v10)
GetMagnitude = fn3

GetCFrameWithoutY = function(arg, arg2)
	if arg then
		if arg.X then
			if arg.Z then
				return CFrame.new(arg.X, arg2 or 0, arg.Z)
			end
			return nil
		end

		return nil
	end

	return nil
end

local tbl19 = {}
local main = {}
local tbl20 = { Requirement = false, Endpoint = Vector3.new(-6023.5767, 5469.7197, 2203.3083) }
local v15 = bit32.bor(v10, v14)
tbl20.Portal = Vector3.new(-4208.1587, 1089.8868, -373.0525)

tbl20.Enter = function()
	while true do
	end
end

main[1] = {
	Requirement = false,
	Endpoint = Vector3.new(-4120.0864, 1087.4142, -349.25345),
	Portal = Vector3.new(-6023.5767, 5469.1562, 2203.3083),
	Enter = function()
		return Invoke("CommF_", "requestEntrance", Vector3.new(-4120.0864, 1087.4142, -349.25345))
	end,
}

main[2] = {
	Requirement = false,
	Endpoint = Vector3.new(61199.758, 3.6212478, 1758.4167),
	Portal = Vector3.new(3928.4268, 2.3004003, -1835.7766),
	Enter = function()
		return Invoke("CommF_", "requestEntrance", Vector3.new(61199.758, 3.6212478, 1758.4167))
	end,
}

main[3] = tbl20

main[4] = {
	Requirement = false,
	Endpoint = Vector3.new(3864.688, 8.18258, -1926.2137),
	Portal = Vector3.new(61181.69, 3.167015, 1948.638),
	Enter = function()
		return Invoke("CommF_", "requestEntrance", Vector3.new(3864.688, 8.18258, -1926.2137))
	end,
}

tbl19.Main = main
local n7 = v15 - v13

tbl19.Dressrosa = {
	{
		Requirement = function()
			return localPlayer2.Data.Level.Value >= 1000
		end,
		Endpoint = Vector3.new(923.2125, 126.976006, 32852.832),
		Portal = Vector3.new(-6508.5444, 89.03435, -132.82329),
		Enter = function()
			return Invoke("CommF_", "requestEntrance", Vector3.new(923.2125, 126.976006, 32852.832))
		end,
	},
	{
		Requirement = function()
			return localPlayer2.Data.Level.Value >= 1000
		end,
		Endpoint = Vector3.new(-6508.558, 89.034996, -132.83954),
		Portal = Vector3.new(923.213, 126.976, 32852.832),
		Enter = function()
			return Invoke("CommF_", "requestEntrance", Vector3.new(-6508.558, 89.034996, -132.83954))
		end,
	},
	{
		Requirement = "FlamingoAccess",
		Endpoint = Vector3.new(2284.9092, 15.537796, 904.4813),
		Portal = Vector3.new(-286.98596, 306.16043, 598.88196),
		Enter = function()
			return Invoke("CommF_", "requestEntrance", Vector3.new(2284.9092, 15.537796, 904.4813))
		end,
	},
	{
		Requirement = "FlamingoAccess",
		Endpoint = Vector3.new(-286.98596, 306.1374, 598.88196),
		Portal = Vector3.new(2284.9092, 15.537796, 904.4813),
		Enter = function()
			return Invoke("CommF_", "requestEntrance", Vector3.new(-286.98596, 306.1374, 598.88196))
		end,
	},
}

local zou2 = {}
local tbl21 = { Requirement = "DefeatedIndraTrueForm", Endpoint = Vector3.new(5650.9478, 1017.2748, -350.37918) }
local v16 = bit32.bxor(v14, 495540132)
tbl21.Portal = Vector3.new(-5027.0303, 318.502, -3206.7036)

tbl21.Enter = function()
	return Invoke("CommF_", "requestEntrance", Vector3.new(5650.9478, 1017.2748, -350.37918))
end

local n8 = v13 - n7
zou2[1] = tbl21

zou2[2] = {
	Requirement = "DefeatedIndraTrueForm",
	Endpoint = Vector3.new(-5027.0303, 318.502, -3206.7036),
	Portal = Vector3.new(5650.9478, 1017.2748, -350.37918),
	Enter = function()
		return Invoke("CommF_", "requestEntrance", Vector3.new(-5027.0303, 318.502, -3206.7036))
	end,
}

zou2[3] = {
	Requirement = "DefeatedIndraTrueForm",
	Endpoint = Vector3.new(-12550.792, 337.29367, -7525.0107),
	Portal = Vector3.new(-5059.2085, 316.51096, -3190.853),
	Enter = function()
		return Invoke("CommF_", "requestEntrance", Vector3.new(-12550.792, 337.29367, -7525.0107))
	end,
}

zou2[4] = {
	Requirement = "DefeatedIndraTrueForm",
	Endpoint = Vector3.new(-5060.4116, 316.51096, -3193.2249),
	Portal = Vector3.new(-12463.603, 378.32706, -7566.083),
	Enter = function()
		return Invoke("CommF_", "requestEntrance", Vector3.new(-5060.4116, 316.51096, -3193.2249))
	end,
}

zou2[5] = {
	Requirement = function()
		return localPlayer2.Data.Level.Value >= 1950
	end,
	Entrance = "WaterfallBossHitbox",
	Endpoint = Vector3.new(5369.016, 25.22013, -497.11),
	Portal = Vector3.new(-11993.58, 334.78128, -8829.183),
	Enter = function()
		return Invoke("CommF_", "requestEntrance", "WaterfallBossHitbox")
	end,
}

zou2[6] = {
	Requirement = function()
		return localPlayer2.Data.Level.Value >= 1950
	end,
	Entrance = "TurtleEntranceBoss",
	Endpoint = Vector3.new(-11993.58, 331.84195, -8979.183),
	Portal = Vector3.new(5369.016, 25.22013, -497.11),
	Enter = function()
		return Invoke("CommF_", "requestEntrance", "TurtleEntranceBoss")
	end,
}

zou2[7] = {
	Requirement = function()
		return true
	end,
	Endpoint = Vector3.new(11520.801, -2154.991, 9829.514),
	Portal = Vector3.new(-16269.408, 23.979996, 1371.6624),
	Enter = function()
		local SubmarineWorkerSpeak = Net:RemoteFunction("SubmarineWorkerSpeak")

		runAsync(function()
			require(game:GetService("ReplicatedStorage").Controllers.MapServices.SubmergedIslandController):LoadMap()
		end):awaitResult()

		return SubmarineWorkerSpeak:InvokeServer("TravelToSubmergedIsland")
	end,
}

tbl19.Zou = zou2

if str == "Zou" then
	task.spawn(function()
		local SubmarineTransportation = Net:RemoteFunction("SubmarineTransportation")
		local response = SubmarineTransportation:InvokeServer("GetAvailableLocations")
		local v17 = ipairs
		response = response or {}

		for _, v18 in v17(response) do
			if v18.EndLocation then
				table.insert(tbl19.Zou, {
					Requirement = function()
						local flag3 = (v18.TransportationPrice or 0) <= localPlayer2.Data.Beli.Value

						if flag3 then
							local submarineTeleportCD = tbl4.SubmarineTeleportCD
							flag3 = not submarineTeleportCD

							if submarineTeleportCD then
								local v19 = workspace
								local submarineTeleportCD2 = tbl4.SubmarineTeleportCD
								return v19:GetServerTimeNow() - submarineTeleportCD2 > 180
							end
						end

						return flag3
					end,
					Endpoint = v18.EndLocation,
					Portal = Vector3.new(11427.919, -2156.364, 9726.24),
					Enter = function()
						if not (GetMagnitude(Vector3.new(11427.919, -2156.364, 9726.24)) < 5) then
							return
						end
						task.wait(0.3)
						if not (GetMagnitude(Vector3.new(11427.919, -2156.364, 9726.24)) < 5) then
							return false
						end
						local v19 = runAsync(SubmarineTransportation.InvokeServer, SubmarineTransportation, "InitiateTeleport", v18.Name):awaitResult()
						if typeof(v19) ~= "table" then
							tbl4.SubmarineTeleportCD = workspace:GetServerTimeNow()
							return false
						end
						return true
					end,
				})
			end
		end
	end)
end

local flag3 = true

TweenValid = function()
	return flag3
end

local exclude = Enum.RaycastFilterType.Exclude
RaycastParams.new().FilterType = exclude
local v17 = nil
local n9 = 175

RunService.Heartbeat:Connect(function(deltaTime)
	local n10 = 3007326488
	local v18 = deltaTime

	if v17 then
		local character = localPlayer2.Character
		local humanoidRootPart, position, position2, n11, magnitude, n12, rotation, v19, v20, v21, v22, v23, v24, v25, v26, v27, exitTo, v28, v29

		if character then
			humanoidRootPart = character:FindFirstChild("HumanoidRootPart")

			if humanoidRootPart then
				position = humanoidRootPart.Position
				position2 = v17.Position
				n11 = position2 - position
				magnitude = n11.Magnitude

				if not (magnitude <= 0.1) then
					local n13 = math.min(magnitude, n9 * v18)
					n12 = position + n11.Unit * n13

					if position ~= position2 then
						rotation = CFrame.lookAt(position, position2).Rotation

						if rotation then
							v19, v20, v21 = ipairs(character:GetDescendants())
							v22 = v19
							v23 = v20
							v24 = v21

							while true do
								v25, v26 = v22(v23, v24)
								v24 = v25

								if v25 ~= nil then
									v27 = v26
									exitTo = nil

									while true do
										if v27:IsA("BasePart") then
											v27.AssemblyLinearVelocity = Vector3.zero
											v27.AssemblyAngularVelocity = Vector3.zero
											v28, v29 = v22(v23, v24)
											v24 = v28
											if v28 ~= nil then
												v27 = v29
												continue
											end
											break
										else
											exitTo = 1
											break
										end
									end

									if exitTo == 1 then
										continue
									end
									break
								else
									break
								end
							end

							if localPlayer2.Character.Humanoid.Sit then
								localPlayer2.Character.Humanoid:ChangeState(3)
							end

							character:PivotTo(rotation + n12)
							return
						end

						rotation = humanoidRootPart.CFrame.Rotation
						v19, v20, v21 = ipairs(character:GetDescendants())
						v22 = v19
						v23 = v20
						v24 = v21

						while true do
							v25, v26 = v22(v23, v24)
							v24 = v25

							if v25 ~= nil then
								v27 = v26
								exitTo = nil

								while true do
									if v27:IsA("BasePart") then
										v27.AssemblyLinearVelocity = Vector3.zero
										v27.AssemblyAngularVelocity = Vector3.zero
										v28, v29 = v22(v23, v24)
										v24 = v28
										if v28 ~= nil then
											v27 = v29
											continue
										end
										break
									else
										exitTo = 1
										break
									end
								end

								if exitTo == 1 then
									continue
								end
								break
							else
								break
							end
						end

						if localPlayer2.Character.Humanoid.Sit then
							localPlayer2.Character.Humanoid:ChangeState(3)
						end

						character:PivotTo(rotation + n12)
						return
					end

					rotation = humanoidRootPart.CFrame.Rotation
					v19, v20, v21 = ipairs(character:GetDescendants())
					v22 = v19
					v23 = v20
					v24 = v21

					while true do
						v25, v26 = v22(v23, v24)
						v24 = v25

						if v25 ~= nil then
							v27 = v26
							exitTo = nil

							while true do
								if v27:IsA("BasePart") then
									v27.AssemblyLinearVelocity = Vector3.zero
									v27.AssemblyAngularVelocity = Vector3.zero
									v28, v29 = v22(v23, v24)
									v24 = v28
									if v28 ~= nil then
										v27 = v29
										continue
									end
									break
								else
									exitTo = 1
									break
								end
							end

							if exitTo == 1 then
								continue
							end
							break
						else
							break
						end
					end

					if localPlayer2.Character.Humanoid.Sit then
						localPlayer2.Character.Humanoid:ChangeState(3)
					end

					character:PivotTo(rotation + n12)
					return
				end

				character:PivotTo(v17)
				v17 = nil
				return
			end
		else
			character = localPlayer2.CharacterAdded:Wait()

			if character then
				humanoidRootPart = character:FindFirstChild("HumanoidRootPart")

				if humanoidRootPart then
					position = humanoidRootPart.Position
					position2 = v17.Position
					n11 = position2 - position
					magnitude = n11.Magnitude

					if not (magnitude <= 0.1) then
						n12 = position + n11.Unit * math.min(magnitude, n9 * v18)

						if position ~= position2 then
							rotation = CFrame.lookAt(position, position2).Rotation

							if not rotation then
								rotation = humanoidRootPart.CFrame.Rotation
								v19, v20, v21 = ipairs(character:GetDescendants())
								v22 = v19
								v23 = v20
								v24 = v21

								while true do
									v25, v26 = v22(v23, v24)
									v24 = v25

									if v25 ~= nil then
										v27 = v26
										exitTo = nil

										while true do
											if v27:IsA("BasePart") then
												v27.AssemblyLinearVelocity = Vector3.zero
												v27.AssemblyAngularVelocity = Vector3.zero
												v28, v29 = v22(v23, v24)
												v24 = v28
												if v28 ~= nil then
													v27 = v29
													continue
												end
												break
											else
												exitTo = 1
												break
											end
										end

										if exitTo == 1 then
											continue
										end
										break
									else
										break
									end
								end

								if localPlayer2.Character.Humanoid.Sit then
									localPlayer2.Character.Humanoid:ChangeState(3)
								end

								character:PivotTo(rotation + n12)
								return
							end
						else
							rotation = humanoidRootPart.CFrame.Rotation
						end

						v19, v20, v21 = ipairs(character:GetDescendants())
						v22 = v19
						v23 = v20
						v24 = v21

						while true do
							v25, v26 = v22(v23, v24)
							v24 = v25

							if v25 ~= nil then
								v27 = v26
								exitTo = nil

								while true do
									if v27:IsA("BasePart") then
										v27.AssemblyLinearVelocity = Vector3.zero
										v27.AssemblyAngularVelocity = Vector3.zero
										v28, v29 = v22(v23, v24)
										v24 = v28
										if v28 ~= nil then
											v27 = v29
											continue
										end
										break
									else
										exitTo = 1
										break
									end
								end

								if exitTo == 1 then
									continue
								end
								break
							else
								break
							end
						end

						if localPlayer2.Character.Humanoid.Sit then
							localPlayer2.Character.Humanoid:ChangeState(3)
						end

						character:PivotTo(rotation + n12)
						return
					end

					character:PivotTo(v17)
					v17 = nil
					return
				end
			end
		end

		return
	end
end)

local n10 = n8 - 35285273

local function fn4(arg, arg2)
	v17 = arg
	n9 = arg2
end

n10 = bit32.bxor(n10, n8 - 210926032)
LerpTo = fn4

CancelLerpTo = function()
	v17 = nil
	LerpToPerStuds = 175
end

tbl14.To = function(arg, arg2, arg3)
	local state = 1
	local n11, n12, cFrame, v18, n13, tbl22, v19, humanoidRootPart, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29, v30, v31, portal, v32, v33

	while true do
		if state == 1 then
			n11 = 3920874259
			n12 = 3481888839
			cFrame = arg2
			v18 = arg3
			n13 = 166555279

			if Alive() then
				state = 3
			else
				state = 2
			end
		elseif state == 2 then
			return
		elseif state == 3 then
			if TweenValid() then
				state = 5
			else
				state = 4
			end
		elseif state == 4 then
			return
		elseif state == 5 then
			if typeof(cFrame) ~= "Instance" then
				state = 7
			else
				state = 6
			end
		elseif state == 6 then
			cFrame = cFrame.CFrame
			state = 7
		elseif state == 7 then
			if typeof(cFrame) ~= "Vector3" then
				state = 9
			else
				state = 8
			end
		elseif state == 8 then
			cFrame = CFrame.new(cFrame)
			state = 9
		elseif state == 9 then
			if localPlayer2.Character.Humanoid.Sit then
				state = 10
			else
				state = 11
			end
		elseif state == 10 then
			localPlayer2.Character.Humanoid:ChangeState(3)
			state = 11
		elseif state == 11 then
			tbl22 = {}
			local n14 = n11 + 379320097

			local function cancel()
				local v34 = tbl22
				n14 = bit32.bxor(n14, 3206081847)

				if v34.Info then
					if tbl14.Connection then
						tbl14.Connection:Disconnect()
					end

					tbl14.Process = nil
					tbl22.Info:Cancel()
					return
				end
			end

			local v34 = bit32.bxor(n13, 171429273)
			n14 = bit32.bxor(n14, v34)
			tbl22.Cancel = cancel
			v19 = n13
			humanoidRootPart = localPlayer2.Character.HumanoidRootPart
			CollectionService:AddTag(localPlayer2, "Teleporting")
			v20 = GetDistance(cFrame)
			v21 = GetMagnitude(cFrame)
			local v35, v36, v37 = pairs(tbl19[str])
			v22 = nil
			v23 = nil
			v24 = v35
			v25 = v36
			v26 = v37
			state = 12
		elseif state == 12 then
			local v34
			v34, v27 = v24(v25, v26)
			v26 = v34

			if v34 ~= nil then
				state = 13
			else
				state = 24
			end
		elseif state == 13 then
			v28 = v27
			state = 14
		elseif state == 14 then
			if v28.Requirement then
				state = 15
			else
				state = 19
			end
		elseif state == 15 then
			if typeof(v28.Requirement) == "function" then
				state = 16
			else
				state = 17
			end
		elseif state == 16 then
			if not v28.Requirement() then
				state = 12
			else
				state = 17
			end
		elseif state == 17 then
			if typeof(v28.Requirement) ~= "string" then
				state = 19
			else
				state = 18
			end
		elseif state == 18 then
			if tbl9.Unlockables[v28.Requirement] then
				state = 19
			else
				state = 12
			end
		elseif state == 19 then
			v29 = GetMagnitude(v28.Endpoint, cFrame)

			if v22 then
				state = 22
			else
				state = 20
			end
		elseif state == 20 then
			v22 = v29
			v23 = v28
			local v34
			v34, v30 = v24(v25, v26)
			v26 = v34

			if v34 ~= nil then
				state = 21
			else
				state = 24
			end
		elseif state == 21 then
			v28 = v30
			state = 14
		elseif state == 22 then
			if not (v29 < v22) then
				state = 12
			else
				state = 23
			end
		elseif state == 23 then
			v22 = v29
			v23 = v28
			local v34
			v34, v31 = v24(v25, v26)
			v26 = v34

			if v34 ~= nil then
				state = 60
			else
				state = 24
			end
		elseif state == 24 then
			if v23 then
				state = 25
			else
				state = 37
			end
		elseif state == 25 then
			if not (v22 < v21) then
				state = 37
			else
				state = 26
			end
		elseif state == 26 then
			if not (v22 / 175 < v21 / 175) then
				state = 37
			else
				state = 27
			end
		elseif state == 27 then
			if v23.Function then
				state = 36
			else
				state = 28
			end
		elseif state == 28 then
			if v23.Endpoint then
				state = 29
			else
				state = 37
			end
		elseif state == 29 then
			portal = v23.Portal

			if portal then
				state = 30
			else
				state = 37
			end
		elseif state == 30 then
			local flag4 = (humanoidRootPart.Position - portal).magnitude < humanoidRootPart.Size.Y * 2 + 15
			n12 = bit32.bxor(n12 - v19, 168989183)

			if flag4 then
				state = 33
			else
				state = 31
			end
		elseif state == 31 then
			local v34 = GetMagnitude(portal)
			GetDistance(portal)

			if not (v34 / 175 + v22 / 175 < v21 / 175) then
				state = 37
			else
				state = 32
			end
		elseif state == 32 then
			cFrame = CFrame.new(portal)
			GetMagnitude(cFrame)
			local v34 = GetDistance
			local v35 = bit32.bxor(n13, 344975543)
			v20 = v34(cFrame)
			n13 = bit32.bxor(v35, 344975543)
			state = 37
		elseif state == 33 then
			if v23.Enter() then
				state = 35
			else
				state = 34
			end
		elseif state == 34 then
			return
		elseif state == 35 then
			v20 = GetDistance(cFrame, v23.Endpoint)
			state = 37
		elseif state == 36 then
			pcall(v23.Function)
			state = 37
		elseif state == 37 then
			if not (cFrame.Y < 0) then
				state = 40
			else
				state = 38
			end
		elseif state == 38 then
			if not (cFrame.Y > -200) then
				state = 40
			else
				state = 39
			end
		elseif state == 39 then
			local z = cFrame.Position.Z
			cFrame = CFrame.new(cFrame.Position.X, math.abs(cFrame.Y), z)
			state = 40
		elseif state == 40 then
			GetCFrameWithoutY(humanoidRootPart.CFrame)
			v32 = GetCFrameWithoutY(cFrame, math.max(cFrame.Y, 4))

			if not (cFrame.Y < -200) then
				state = 45
			else
				state = 41
			end
		elseif state == 41 then
			if not (v20 <= 1000) then
				state = 45
			else
				state = 42
			end
		elseif state == 42 then
			if not (humanoidRootPart.Position.Y >= -100) then
				state = 45
			else
				state = 43
			end
		elseif state == 43 then
			if not (humanoidRootPart.Position.Y < 50) then
				state = 45
			else
				state = 44
			end
		elseif state == 44 then
			CancelLerpTo()
			humanoidRootPart.CFrame = humanoidRootPart.CFrame * CFrame.new(0, -100, 0)
			task.wait(0.75)
			bit32.bxor(n12 // n13, 3481888851)
			state = 45
		elseif state == 45 then
			if v18 then
				state = 51
			else
				state = 46
			end
		elseif state == 46 then
			if v17 then
				state = 48
			else
				state = 47
			end
		elseif state == 47 then
			if not (v20 < 150) then
				state = 48
			else
				state = 49
			end
		elseif state == 48 then
			if not (v20 < 50) then
				state = 51
			else
				state = 49
			end
		elseif state == 49 then
			if not (math.abs(cFrame.Y - humanoidRootPart.Position.Y) < 100) then
				state = 51
			else
				state = 50
			end
		elseif state == 50 then
			CancelLerpTo()
			humanoidRootPart.CFrame = cFrame
			state = 59
		elseif state == 51 then
			v33 = bit32.bxor(n13, v19)

			if not (v20 > 1000) then
				state = 58
			else
				state = 52
			end
		elseif state == 52 then
			if not (humanoidRootPart.Position.Y < 0) then
				state = 57
			else
				state = 53
			end
		elseif state == 53 then
			if not (cFrame.Y > 4) then
				state = 56
			else
				state = 54
			end
		elseif state == 54 then
			if not (math.abs(cFrame.Y - humanoidRootPart.Position.Y) > 0) then
				state = 58
			else
				state = 55
			end
		elseif state == 55 then
			local vector = Vector3.new(humanoidRootPart.Position.X, cFrame.Y, humanoidRootPart.Position.Z)
			local v34 = LerpTo
			local cframe = CFrame.new
			bit32.bxor(v19, 380948703)
			v34(cframe(vector), 165)
			return
		elseif state == 56 then
			LerpTo(v32, 175)
			return
		elseif state == 57 then
			LerpTo(v32, 175)
			return
		elseif state == 58 then
			bit32.bxor(v33, 166555279)
			state = 59
		elseif state == 59 then
			LerpTo(cFrame, 175)
			return tbl22
		elseif state == 60 then
			v28 = v31
			state = 14
		end
	end
end

local v18 = bit32.bxor(v16, 134281373)

local function stop()
	bit32.bxor(v18, 467004814)
	if tbl14.Process then
		tbl14.Process:Cancel()
		return
	end
end

local v19 = bit32.bxor(v16, 98183372)
v18 = bit32.bxor(v18, v19)
tbl14.Stop = stop
local tbl22 = {}

local function fn5(arg)
	local n11 = 463291358
	local n12 = 786082187
	local v20 = arg
	local tbl23

	if type(v20) ~= "table" then
		tbl23 = { v20 }
	else
		tbl23 = v20 or { v20 }
	end

	local v21, v22, v23 = pairs(CollectionService:GetTagged("BasicMob"))
	local v24 = nil
	local v25 = nil
	local v26 = v21
	local v27 = v22
	local v28 = v23

	while true do
		local v29, v30 = v26(v27, v28)
		v28 = v29

		if v29 ~= nil then
			local v31 = v30
			local exitTo = nil

			while true do
				if v31:GetAttribute("LocalEnemy") ~= nil then
					exitTo = 1
					break
				else
					if table.find(tbl23, v31.Name) then
						if table.find(tbl22, v31) then
							exitTo = 1
							break
						else
							local humanoidRootPart = v31:FindFirstChild("HumanoidRootPart")
							local humanoid = v31:FindFirstChildWhichIsA("Humanoid")

							if humanoidRootPart then
								if humanoid then
									if not (humanoid.Health > 0) then
										exitTo = 1
										break
									else
										local v32 = GetDistance(humanoidRootPart)

										if v24 then
											if not (v32 < v25) then
												exitTo = 1
												break
											else
												v24 = v31
												v25 = v32
												local v33, v34 = v26(v27, v28)
												v28 = v33
												if v33 ~= nil then
													v31 = v34
													continue
												end
											end
										else
											v24 = v31
											v25 = v32
											local v33, v34 = v26(v27, v28)
											v28 = v33
											if v33 ~= nil then
												v31 = v34
												continue
											end
										end
									end
								else
									exitTo = 1
									break
								end
							else
								exitTo = 1
								break
							end
						end
					else
						exitTo = 1
						break
					end

					break
				end
			end

			if exitTo == 1 then
				continue
			end
			break
		else
			break
		end
	end

	if v24 then
		return v24
	end
	local v29, v30, v31 = pairs(workspace.Enemies:GetChildren())
	local v32 = nil
	local v33 = nil
	local v34 = v29
	local v35 = v30
	local v36 = v31

	while true do
		local v37, v38 = v34(v35, v36)
		v36 = v37

		if v37 ~= nil then
			local v39 = v38
			local exitTo2 = nil

			while true do
				if v39:GetAttribute("LocalEnemy") ~= nil then
					exitTo2 = 1
					break
				else
					if table.find(tbl23, v39.Name) then
						if table.find(tbl22, v39) then
							exitTo2 = 1
							break
						else
							local humanoidRootPart = v39:FindFirstChild("HumanoidRootPart")
							local humanoid = v39:FindFirstChildWhichIsA("Humanoid")

							if humanoidRootPart then
								if humanoid then
									if not (humanoid.Health > 0) then
										exitTo2 = 1
										break
									else
										local v40 = GetDistance(humanoidRootPart)

										if v32 then
											if not (v40 < v33) then
												exitTo2 = 1
												break
											else
												v32 = v39
												v33 = v40
												local v41, v42 = v34(v35, v36)
												v36 = v41
												if v41 ~= nil then
													v39 = v42
													continue
												end
											end
										else
											v32 = v39
											v33 = v40
											local v41, v42 = v34(v35, v36)
											v36 = v41
											if v41 ~= nil then
												v39 = v42
												continue
											end
										end
									end
								else
									exitTo2 = 1
									break
								end
							else
								exitTo2 = 1
								break
							end
						end
					else
						exitTo2 = 1
						break
					end

					break
				end
			end

			if exitTo2 == 1 then
				continue
			end
			break
		else
			break
		end
	end

	if v32 then
		return v32
	end

	for _, child in pairs(workspace._WorldOrigin.EnemySpawns:GetChildren()) do
		if table.find(tbl23, child.Name:split(" [")[1]) then
			return child
		end
	end
end

local path = nil
local n11 = 100

EnemySpawns = function(arg)
	local state = 1
	local v20, tbl23, __fit277, __fis277, __fic277, v21, tbl24, v22, v23, v24, v25, v26, magnitude, flag4, v27, tbl25, v28, v29, v30, v31, v32, v33, v34, n12

	while true do
		if state == 1 then
			local n13 = 2857888999
			v20 = arg
			tbl23 = {}
			local n14 = 552174560 - n13

			if type(v20) ~= "table" then
				state = 7
			else
				state = 2
			end
		elseif state == 2 then
			state = 3
		elseif state == 3 then
			__fit277, __fis277, __fic277 = pairs(v20)
			state = 4
		elseif state == 4 then
			s1_2, v21 = (__fit277(__fis277, __fic277))
			__fic277 = s1_2

			if s1_2 == nil then
				state = 6
			else
				state = 5
			end
		elseif state == 5 then
			table.insert(tbl23, v21)
			table.insert(tbl23, v21:split(" [")[1])
			state = 4
		elseif state == 6 then
			state = 7
		elseif state == 7 then
			tbl24 = {}
			v22, v23, v24 = pairs(game:GetService("Workspace")._WorldOrigin.EnemySpawns:GetChildren())
			state = 8
		elseif state == 8 then
			local v35
			v35, v25 = v22(v23, v24)
			v24 = v35

			if v35 ~= nil then
				state = 9
			else
				state = 20
			end
		elseif state == 9 then
			v26 = v25
			state = 10
		elseif state == 10 then
			magnitude = (localPlayer2.Character.HumanoidRootPart.Position - v26.Position).Magnitude
			flag4 = type(v20) == "string"

			if flag4 then
				state = 11
			else
				state = 14
			end
		elseif state == 11 then
			local name = v26.Name
			flag4 = v20:split(" [")[1] == name

			if flag4 then
				state = 14
			else
				state = 12
			end
		elseif state == 12 then
			flag4 = v20 == v26.Name:split(" [")[1]

			if flag4 then
				state = 14
			else
				state = 13
			end
		elseif state == 13 then
			flag4 = v20 == v26.Name

			if flag4 then
				state = 18
			else
				state = 15
			end
		elseif state == 14 then
			if flag4 then
				state = 18
			else
				state = 15
			end
		elseif state == 15 then
			flag4 = type(v20) == "table"

			if flag4 then
				state = 16
			else
				state = 18
			end
		elseif state == 16 then
			flag4 = table.find(tbl23, v26.Name)

			if flag4 then
				state = 18
			else
				state = 17
			end
		elseif state == 17 then
			if table.find(tbl23, v26.Name:split(" [")[1]) then
				state = 19
			else
				state = 8
			end
		elseif state == 18 then
			if flag4 then
				state = 19
			else
				state = 8
			end
		elseif state == 19 then
			table.insert(tbl24, { Path = v26, Distance = magnitude })
			local v35
			v35, v27 = v22(v23, v24)
			v24 = v35

			if v35 ~= nil then
				state = 36
			else
				state = 20
			end
		elseif state == 20 then
			if not (#tbl24 < 1) then
				state = 22
			else
				state = 21
			end
		elseif state == 21 then
			return
		elseif state == 22 then
			if path then
				state = 23
			else
				state = 26
			end
		elseif state == 23 then
			if path.Parent then
				state = 24
			else
				state = 26
			end
		elseif state == 24 then
			if not (n11 < (localPlayer2.Character.HumanoidRootPart.Position - path.Position).Magnitude) then
				state = 26
			else
				state = 25
			end
		elseif state == 25 then
			return path
		elseif state == 26 then
			tbl25 = {}
			local v35, v36, v37 = ipairs(tbl24)
			v28 = v35
			v29 = v36
			local v38
			v38, v30 = v28(v29, v37)
			v31 = v38

			if v38 ~= nil then
				state = 27
			else
				state = 32
			end
		elseif state == 27 then
			v32 = v30
			state = 28
		elseif state == 28 then
			if v32.Path ~= path then
				state = 31
			else
				state = 29
			end
		elseif state == 29 then
			local v35
			v35, v33 = v28(v29, v31)
			v31 = v35

			if v35 ~= nil then
				state = 30
			else
				state = 32
			end
		elseif state == 30 then
			v32 = v33
			state = 28
		elseif state == 31 then
			table.insert(tbl25, v32)
			local v35
			v35, v34 = v28(v29, v31)
			v31 = v35

			if v35 ~= nil then
				state = 35
			else
				state = 32
			end
		elseif state == 32 then
			n12 = #tbl25

			if n12 ~= 0 then
				state = 34
			else
				state = 33
			end
		elseif state == 33 then
			local path2 = tbl24[1].Path
			local n13 = (214 + bit32.band(n12 // 1, 16383)) % 281
			path = path2
			return path
		elseif state == 34 then
			path = tbl25[math.random(1, #tbl25)].Path
			return path
		elseif state == 35 then
			v32 = v34
			state = 28
		elseif state == 36 then
			v26 = v27
			state = 10
		end
	end
end

GetQuests = function()
	local state = 1
	local tbl23, value, n12, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29, v30, v31, v32, huge, v33, v34, v35, v36, v37, v38, n13, v39, v40, v41, v42, v43, v44, v45, v46, v47, n14, v48, __fit248, __fis248, __fic248, v49, v50, v51, v52, v53, v54, v55, v56, v57, v58, v59, magnitude, v60

	while true do
		if state == 1 then
			tbl23 = {}
			value = localPlayer2.Data.Level.Value
			local v61, v62, v63 = pairs(GuideModule.Data.NPCList)
			n12 = -1
			v20 = v61
			v21 = v62
			local v64
			v64, v22 = v20(v21, v63)
			v23 = v64

			if v64 ~= nil then
				state = 2
			else
				state = 13
			end
		elseif state == 2 then
			v24 = v22
			state = 3
		elseif state == 3 then
			if v24.InternalQuestName ~= "ImpelQuest" then
				state = 6
			else
				state = 4
			end
		elseif state == 4 then
			local v61
			v61, v25 = v20(v21, v23)
			v23 = v61

			if v61 ~= nil then
				state = 5
			else
				state = 13
			end
		elseif state == 5 then
			v24 = v25
			state = 3
		elseif state == 6 then
			v26, v27, v28 = pairs(v24.Levels)
			state = 7
		elseif state == 7 then
			local v61
			v61, v29 = v26(v27, v28)
			v28 = v61

			if v61 ~= nil then
				state = 8
			else
				state = 12
			end
		elseif state == 8 then
			v30 = v29
			state = 9
		elseif state == 9 then
			if not (v30 <= value) then
				state = 7
			else
				state = 10
			end
		elseif state == 10 then
			if not (n12 < v30) then
				state = 7
			else
				state = 11
			end
		elseif state == 11 then
			n12 = v30
			local v61
			v61, v31 = v26(v27, v28)
			v28 = v61

			if v61 ~= nil then
				state = 45
			else
				state = 12
			end
		elseif state == 12 then
			local v61
			v61, v32 = v20(v21, v23)
			v23 = v61

			if v61 ~= nil then
				state = 44
			else
				state = 13
			end
		elseif state == 13 then
			local v61, v62, v63 = pairs(GuideModule.Data.NPCList)
			huge = math.huge
			v33 = v61
			v34 = v62
			v35 = v63
			state = 14
		elseif state == 14 then
			v36, v37 = v33(v34, v35)
			v35 = v36

			if v36 ~= nil then
				state = 36
			else
				state = 15
			end
		elseif state == 15 then
			v38 = Quests[tbl23.QuestId]

			if v38 then
				state = 17
			else
				state = 16
			end
		elseif state == 16 then
			return tbl23
		elseif state == 17 then
			local v61, v62, v63 = pairs(v38)
			n13 = -1
			v39 = v61
			v40 = v62
			v41 = v63
			state = 18
		elseif state == 18 then
			v42, v43 = v39(v40, v41)
			v41 = v42

			if v42 ~= nil then
				state = 19
			else
				state = 34
			end
		elseif state == 19 then
			v44 = v42
			v45 = v43
			state = 20
		elseif state == 20 then
			if not (v45.LevelReq <= value) then
				state = 18
			else
				state = 21
			end
		elseif state == 21 then
			if not (n13 < v45.LevelReq) then
				state = 18
			else
				state = 22
			end
		elseif state == 22 then
			n13 = v45.LevelReq

			if table.find({ "DeepForestIsland2", "Area1Quest", "Area2Quest", "MarineQuest3" }, tbl23.QuestId) then
				state = 23
			else
				state = 26
			end
		elseif state == 23 then
			if v44 ~= 3 then
				state = 26
			else
				state = 24
			end
		elseif state == 24 then
			v46, v47 = v39(v40, v41)
			v41 = v46

			if v46 ~= nil then
				state = 25
			else
				state = 34
			end
		elseif state == 25 then
			v44 = v46
			v45 = v47
			state = 20
		elseif state == 26 then
			if v44 ~= #v38 then
				state = 33
			else
				state = 27
			end
		elseif state == 27 then
			n14 = 0
			v48 = nil
			state = 28
		elseif state == 28 then
			__fit248, __fis248, __fic248 = pairs(v45.Task)
			state = 29
		elseif state == 29 then
			v50, v49 = (__fit248(__fis248, __fic248))
			__fic248 = v50

			if v50 == nil then
				state = 31
			else
				state = 30
			end
		elseif state == 30 then
			n14 += v49
			v48 = fn5(v50)
			state = 29
		elseif state == 31 then
			if n14 ~= 1 then
				state = 33
			else
				state = 32
			end
		elseif state == 32 then
			if v48 then
				state = 33
			else
				state = 18
			end
		elseif state == 33 then
			tbl23.QuestIdx = v44
			tbl23.Task = v45.Task
			tbl23.QuestData = v45
			v51, v52 = v39(v40, v41)
			v41 = v51

			if v51 ~= nil then
				state = 35
			else
				state = 34
			end
		elseif state == 34 then
			return tbl23
		elseif state == 35 then
			v44 = v51
			v45 = v52
			state = 20
		elseif state == 36 then
			v53 = v36
			v54 = v37
			v55, v56, v57 = pairs(v54.Levels)
			state = 37
		elseif state == 37 then
			local v61
			v61, v58 = v55(v56, v57)
			v57 = v61

			if v61 ~= nil then
				state = 38
			else
				state = 42
			end
		elseif state == 38 then
			v59 = v58
			state = 39
		elseif state == 39 then
			magnitude = (localPlayer2.Character.HumanoidRootPart.Position - v54.Position).Magnitude

			if n12 ~= v59 then
				state = 37
			else
				state = 40
			end
		elseif state == 40 then
			if not (magnitude < huge) then
				state = 37
			else
				state = 41
			end
		elseif state == 41 then
			v54.Position = v54.Position
			v54.Root = v53
			tbl23.QuestId = v54.InternalQuestName
			tbl23.NPC = v54
			huge = magnitude
			local v61
			v61, v60 = v55(v56, v57)
			v57 = v61

			if v61 ~= nil then
				state = 43
			else
				state = 42
			end
		elseif state == 42 then
			state = 14
		elseif state == 43 then
			v59 = v60
			state = 39
		elseif state == 44 then
			v24 = v32
			state = 3
		elseif state == 45 then
			v30 = v31
			state = 9
		end
	end
end

local n12 = n8 - n7
local tbl23 = { Connection = nil, Target = nil }
local tbl24 = { "SharkSwim" }
local tbl25 = {}
local v20, v21, v22 = pairs(ReplicatedStorage.Storage.Anims:GetDescendants())

while true do
	local v23, v24 = v20(v21, v22)
	v22 = v23

	if v23 ~= nil then
		local v25 = v24
		local exitTo = nil

		while true do
			if v25:IsA("Animation") then
				if table.find(tbl24, v25.Name) then
					exitTo = 1
					break
				else
					table.insert(tbl25, v25.AnimationId)
					local v26, v27 = v20(v21, v22)
					v22 = v26
					if v26 ~= nil then
						v25 = v27
						continue
					end
				end

				break
			else
				exitTo = 1
				break
			end
		end

		if exitTo == 1 then
			continue
		end
		break
	else
		break
	end
end

SetDodge = function(target)
	local humanoid = target:FindFirstChildWhichIsA("Humanoid")

	if humanoid then
		if tbl23.Target ~= target then
			if humanoid:FindFirstChild("Animator") then
				local function fn6(arg)
					if table.find(tbl25, arg.Animation.AnimationId) then
						target:SetAttribute("UsingSkill", true)

						task.delay(5, function()
							target:SetAttribute("UsingSkill", false)
						end)

						arg.Stopped:Connect(function()
							wait(1)
							target:SetAttribute("UsingSkill", false)
						end)

						return
					end
				end

				tbl23.Connection = AddSignal(humanoid.Animator.AnimationPlayed, fn6)
				tbl23.Target = target

				target:GetPropertyChangedSignal("Parent"):Connect(function()
					tbl23.Target = nil

					if tbl23.Connection then
						tbl23.Connection:Disconnect()
						tbl23.Connection = nil
						return
					end
				end)

				return
			end

			return
		end

		return
	end
end

local cFrame = nil
local v23 = nil

local v24 = newcclosure(function(arg)
	if arg.Parent ~= v23 then
		local humanoid = arg.Parent:FindFirstChild("Humanoid")

		if humanoid then
			humanoid:FindFirstChild("Animator")
		end

		local v24, v25, v26 = pairs(game:GetService("Players"):GetPlayers())

		while true do
			local v27, v28 = v24(v25, v26)
			v26 = v27

			if v27 ~= nil then
				local v29 = v28
				local exitTo = nil

				while true do
					if v29 ~= localPlayer2 then
						exitTo = 1
						break
					else
						local v30, v31 = v24(v25, v26)
						v26 = v30
						if v30 ~= nil then
							v29 = v31
							continue
						end
						break
					end
				end

				if exitTo == 1 then
					if v29.Character then
						if not (v29:DistanceFromCharacter(arg.Position) < 100) then
							continue
						end
						return false
					end

					continue
				end

				break
			else
				break
			end
		end

		return true
	end

	return true
end)

local tbl26 = { BloxFruit = {}, Gun = {}, Sword = {}, Melee = {} }

local function fn6(arg)
	local movesetModules = localPlayer2.PlayerGui:WaitForChild("MovesetModules", 5)

	if movesetModules then
		local v25 = movesetModules:WaitForChild(arg.Name, 5)

		if v25 then
			local legacyDataAggregate = v25:WaitForChild("LegacyDataAggregate", 5)

			if legacyDataAggregate then
				if legacyDataAggregate:IsA("ModuleScript") then
					return require(legacyDataAggregate)
				end
			end
		end
	end

	return nil
end

IsFruitMasteryCap = function()
	local value = localPlayer2.Data.DevilFruit.Value
	local v25 = localPlayer2.Character:FindFirstChild(value)
	local n13 = 1292227289
	v25 = v25 or localPlayer2.Backpack:FindFirstChild(value)

	if localPlayer2.PlayerGui:FindFirstChild("MovesetModules") then
		if v25 then
			if not tbl26.BloxFruit[v25.Name] then
				if not localPlayer2.PlayerGui.MovesetModules:FindFirstChild(v25.Name) then
					return true
				end
			end

			if not tbl26.BloxFruit[v25.Name] then
				tbl26.BloxFruit[v25.Name] = fn6(v25)
			end

			local v26, v27, v28 = pairs(tbl26.BloxFruit[v25.Name].Lvl)
			local n14 = 0
			local v29 = v26
			local v30 = v27
			local v31 = v28

			while true do
				local v32, v33 = v29(v30, v31)
				v31 = v32

				if v32 ~= nil then
					local v34 = v33
					local exitTo = nil

					while true do
						if not (n14 < v34) then
							exitTo = 1
							break
						else
							n14 = v34
							local v35, v36 = v29(v30, v31)
							v31 = v35
							if v35 ~= nil then
								v34 = v36
								continue
							end
							break
						end
					end

					if exitTo == 1 then
						continue
					end
					break
				else
					break
				end
			end

			return n14 <= v25:GetAttribute("Level")
		end

		return true
	end

	return true
end

IsAllSwordCap = function()
	local v25, v26, v27 = pairs(tbl11)

	while true do
		local v28, v29 = v25(v26, v27)
		v27 = v28

		if v28 ~= nil then
			local v30 = v29
			local exitTo = nil

			while true do
				if not (v30.Rarity < 3) then
					exitTo = 1
					break
				else
					local v31, v32 = v25(v26, v27)
					v27 = v31
					if v31 ~= nil then
						v30 = v32
						continue
					end
					break
				end
			end

			if exitTo == 1 then
				if table.find({ "Yama", "Tushita" }, v30.Name) then
					if v30.Mastery < 350 then
						return false
					end
				end

				local v31 = ItemReplicationService:ReadItem(KEYS.COMBAT_DATA, v30.ItemId)
				local cap = v31.Cap or 0

				if v31.Lvl then
					local v32, v33, v34 = pairs(v31.Lvl)

					while true do
						local v35, v36 = v32(v33, v34)
						v34 = v35

						if v35 ~= nil then
							local v37 = v36
							local exitTo2 = nil

							while true do
								if not (cap < v37) then
									exitTo2 = 1
									break
								else
									cap = v37
									local v38, v39 = v32(v33, v34)
									v34 = v38
									if v38 ~= nil then
										v37 = v39
										continue
									end
									break
								end
							end

							if exitTo2 == 1 then
								continue
							end
							break
						else
							break
						end
					end
				end

				if not (v30.Mastery < cap) then
					continue
				end
				return false
			end

			break
		else
			break
		end
	end

	return true
end

local mouse = ReplicatedStorage.Mouse
local v25 = nil
local v26 = newcclosure

v25 = hookfunction(getrenv().Ray.new, v26(function(arg, arg2)
	if getfenv(2).script == mouse then
		if tbl8["Mastery Fruit"] then
			local v27 = HitPart
			if v27:IsDescendantOf(workspace) then
				return v25(arg, (HitPart.Position - arg).Unit * arg2.Magnitude)
			end
			HitPart = nil
		elseif tbl8["Shark Anchor"] then
			if HitPart:IsDescendantOf(workspace) then
				return v25(arg, (HitPart.Position - arg).Unit * arg2.Magnitude)
			end
			HitPart = nil
		else
			HitPart = nil
		end
	end

	return v25(arg, arg2)
end))

local v27 = require
local modules = ReplicatedStorage.Modules
local v28 = bit32.bxor(n7, 4026144614)
local v29 = v27(modules.FruitSkillUtil)
local beastCooldownScaler = ReplicatedStorage:WaitForChild("BeastCooldownScaler")
local tbl27 = {}

local function fn7(arg)
	if arg then
		return arg
	end
	return game:GetService("Players").LocalPlayer
end

local tbl28

tbl28 = {
	GetSkillData = function(arg)
		if arg then
			if tbl27[arg] then
				return tbl27[arg]
			end

			if arg:FindFirstChild("Data") then
				tbl27[arg] = require(arg.Data)
			else
				local v30 = v29.getFruitDataAsync(arg)
				tbl27[arg] = v30 and v30[arg.Name]
			end

			return tbl27[arg]
		end

		return nil
	end,
	GetCategory = function(arg)
		return (arg.ToolTip or ""):gsub(" ", "")
	end,
	GetCooldownAttributeName = function(arg, arg2)
		return arg2 .. tbl28.GetCategory(arg) .. "CooldownClient"
	end,
	GetSkillCooldown = function(arg, arg2, arg3)
		if not arg3 then
			arg3 = tbl28.GetSkillData(arg)
			if not arg3 then
				return nil
			end
		end

		if arg3.Cooldown then
			local v30

			if arg:FindFirstChild("AwakenedMoves") then
				if arg.AwakenedMoves:FindFirstChild(arg2) then
					if arg3.Awakening then
						if arg3.Awakening.Cooldown then
							if arg3.Awakening.Cooldown[arg2] then
								v30 = arg3.Awakening.Cooldown[arg2]

								if not v30 then
									v30 = arg3.Cooldown[arg2]
									if not v30 then
										return nil
									end
								end
							else
								v30 = arg3.Cooldown[arg2]
								if not v30 then
									return nil
								end
							end
						else
							v30 = arg3.Cooldown[arg2]
							if not v30 then
								return nil
							end
						end
					else
						v30 = arg3.Cooldown[arg2]
						if not v30 then
							return nil
						end
					end
				else
					v30 = arg3.Cooldown[arg2]
					if not v30 then
						return nil
					end
				end
			else
				v30 = arg3.Cooldown[arg2]
				if not v30 then
					return nil
				end
			end

			local attribute2

			if arg:FindFirstChild("Data") then
				attribute2 = arg.Data:GetAttribute("Cooldown" .. arg2) or 1
			else
				attribute2 = arg:GetAttribute("Cooldown" .. arg2) or 1
			end

			return v30 * attribute2 * beastCooldownScaler.Value
		end

		return nil
	end,
	GetLastUse = function(arg, arg2, arg3)
		if arg then
			return arg:GetAttribute(tbl28.GetCooldownAttributeName(arg2, arg3))
		end
		return nil
	end,
	GetRemaining = function(arg, arg2, arg3, arg4)
		local v30 = tbl28.GetSkillCooldown(arg2, arg3, arg4)

		if v30 then
			local v31 = tbl28.GetLastUse(arg, arg2, arg3)
			if v31 then
				return math.max(0, v30 - tick() - v31)
			end
			return 0
		end

		return nil
	end,
	IsSkillReady = function(arg, arg2, arg3, arg4, arg5)
		local v30 = tbl28.GetSkillCooldown(arg2, arg3, arg4)

		if v30 then
			local v31 = tbl28.GetLastUse(arg, arg2, arg3)
			if v31 then
				return tick() - v31 >= v30 * (arg5 or 1)
			end
			return true
		end

		return false
	end,
}

local v30 = bit32.bxor(v16, 428397416)

local function shouldSkipSkill(arg, arg2, arg3)
	bit32.bxor(v30, 101777063)
	if arg == "F" then
		return true
	end

	if arg == "Z" then
		if arg3 then
			local humanoidRootPart = arg3:FindFirstChild("HumanoidRootPart")

			if humanoidRootPart then
				if humanoidRootPart:FindFirstChild("Buddha") then
					return true
				end

				if humanoidRootPart:FindFirstChild("Buddha2") then
					return true
				end
			end
		end
	end

	if arg == "V" then
		if arg2:FindFirstChild("IsTransformed") then
			return true
		end
	end

	return false
end

local v31 = bit32.bxor(v16, 448050726)
v30 = bit32.bxor(v30, v31)
tbl28.ShouldSkipSkill = shouldSkipSkill

tbl28.FireSkill = function(arg, arg2, arg3)
	if arg3 then
		if arg2 ~= "TAP" then
			VirtualInputManager:SendKeyEvent(true, arg2, false, game)
			task.wait(arg3)
			VirtualInputManager:SendKeyEvent(false, arg2, false, game)
			return
		end
	else
		arg3 = 0.1

		if arg2 ~= "TAP" then
			VirtualInputManager:SendKeyEvent(true, arg2, false, game)
			task.wait(arg3)
			VirtualInputManager:SendKeyEvent(false, arg2, false, game)
			return
		end
	end

	arg:Activate()
	arg:Deactivate()
end

tbl28.GetWeapon = function(arg, arg2)
	local v32 = fn7(arg)
	local character = v32.Character

	if character then
		local tool = character:FindFirstChildOfClass("Tool")

		if tool then
			if tool.ToolTip == arg2 then
				return tool
			end
		end

		for _, child in ipairs(v32.Backpack:GetChildren()) do
			if child:IsA("Tool") then
				if child.ToolTip ~= arg2 then
					continue
				end
				return child
			end
		end

		return nil
	end

	return nil
end

tbl28.UseToolSkills = function(arg, arg2, arg3)
	local n13 = 2256991800
	local n14 = 2670435937
	local v32 = arg
	local character = arg2
	local tbl29 = arg3
	local humanoid

	if tbl29 then
		if character then
			humanoid = character:FindFirstChildOfClass("Humanoid")
		else
			character = fn7(tbl29.Player).Character
			n14 = bit32.bxor(n13, 430794841)
			humanoid = character and character:FindFirstChildOfClass("Humanoid")
		end
	else
		tbl29 = {}

		if character then
			humanoid = character:FindFirstChildOfClass("Humanoid")
		else
			character = fn7(tbl29.Player).Character
			n14 = bit32.bxor(n13, 430794841)
			humanoid = character and character:FindFirstChildOfClass("Humanoid")
		end
	end

	local targetModel = tbl29.TargetModel
	local v33, v34, v35, v36, v37, v38, exitTo, attribute2, v39

	if targetModel then
		targetModel = tbl29.TargetModel:FindFirstChildOfClass("Humanoid")

		if v32 then
			if humanoid then
				if not (humanoid.Health <= 0) then
					if targetModel then
						if targetModel.Health <= 0 then
							return false
						end
					end

					v33 = tbl28.GetSkillData(v32)

					if v33 then
						if v33.Cooldown then
							local v40, v41, v42 = pairs(v33.Cooldown)
							v34 = v40
							v35 = v41
							v36 = v42

							while true do
								v37 = v34(v35, v36)
								v36 = v37

								if v37 ~= nil then
									v38 = v37
									exitTo = nil

									while not tbl28.ShouldSkipSkill(v38, v32, character) do
										if v33.Lvl then
											attribute2 = v32:GetAttribute("Level") or 0

											if not (attribute2 < v33.Lvl[v38]) then
												exitTo = 1
												break
											else
												v39 = v34(v35, v36)
												v36 = v39

												if v39 ~= nil then
													v38 = v39
												else
													exitTo = 2
													break
												end
											end
										else
											exitTo = 1
											break
										end
									end

									if exitTo == 1 then
										if tbl28.IsSkillReady(character, v32, v38, v33, tbl29.CooldownBuffer) then
											if tbl29.OnBeforeFire then
												tbl29.OnBeforeFire(v32, v38)
											end

											tbl28.FireSkill(v32, v38, tbl29.KeyDelay)
											return true
										end

										continue
									end

									if exitTo == 2 then
										break
									end
								else
									break
								end
							end

							return false
						end

						return false
					end

					return false
				end

				return false
			end

			return false
		end
	elseif v32 then
		if humanoid then
			if not (humanoid.Health <= 0) then
				if targetModel then
					if targetModel.Health <= 0 then
						return false
					end
				end

				v33 = tbl28.GetSkillData(v32)

				if v33 then
					if v33.Cooldown then
						v34, v35, v36 = pairs(v33.Cooldown)

						while true do
							v37 = v34(v35, v36)
							v36 = v37

							if v37 ~= nil then
								v38 = v37
								exitTo = nil

								while not tbl28.ShouldSkipSkill(v38, v32, character) do
									if v33.Lvl then
										attribute2 = v32:GetAttribute("Level") or 0

										if not (attribute2 < v33.Lvl[v38]) then
											exitTo = 1
											break
										else
											v39 = v34(v35, v36)
											v36 = v39

											if v39 ~= nil then
												v38 = v39
											else
												exitTo = 2
												break
											end
										end
									else
										exitTo = 1
										break
									end
								end

								if exitTo == 1 then
									if tbl28.IsSkillReady(character, v32, v38, v33, tbl29.CooldownBuffer) then
										if tbl29.OnBeforeFire then
											tbl29.OnBeforeFire(v32, v38)
										end

										tbl28.FireSkill(v32, v38, tbl29.KeyDelay)
										return true
									end

									continue
								end

								if exitTo == 2 then
									break
								end
							else
								break
							end
						end

						return false
					end

					return false
				end

				return false
			end

			return false
		end

		return false
	end

	return false
end

tbl28.UseSkills = function(arg, arg2)
	local tbl29 = arg2 or {}
	local v32 = fn7(arg)
	local character = v32.Character

	if character then
		local toolTypes = tbl29.ToolTypes or { "Melee", "Blox Fruit", "Sword" }

		for _, toolType in ipairs(toolTypes) do
			local v33 = tbl28.GetWeapon(v32, toolType)

			if v33 then
				if tbl28.UseToolSkills(v33, character, tbl29) then
					return true
				end
			end
		end

		return false
	end

	return false
end

AttackTarget = function(arg, arg2)
	local state = 1
	local n13, n14, v32, v33, n15, cframe, n16, flag4, n17, character, v34, v35, v36, v37, v38, v39, v40, v41, v42, v43, v44, n18, v45, v46, v47, attribute2, flag5, n19, v48, to, cframe2, position, vector, y, v49, to2, cframe3, position2, vector2, y2, v50, v51, v52, to3, cframe4, position3, vector3, y3, flag6, v53, v54, to4, cframe5, position4, vector4, y4, v55, to5, cframe6, position5, vector5, y5

	while true do
		if state <= 60 then
			if state == 1 then
				n13 = 3366323274
				n14 = 3452244246
				v32 = arg
				v33 = arg2
				n15 = 270829287

				if v32:IsA("Part") then
					state = 107
				else
					state = 2
				end
			elseif state == 2 then
				if v32.PrimaryPart then
					state = 4
				else
					state = 3
				end
			elseif state == 3 then
				return
			elseif state == 4 then
				if Alive() then
					state = 6
				else
					state = 5
				end
			elseif state == 5 then
				return
			elseif state == 6 then
				cframe = CFrame.new(0, 0, 0)

				if localPlayer2.Data.DevilFruit.Value ~= "Buddha-Buddha" then
					state = 12
				else
					state = 7
				end
			elseif state == 7 then
				n16 = n15 + n14

				if localPlayer2.Character.HumanoidRootPart:FindFirstChild("Buddha") then
					state = 11
				else
					state = 8
				end
			elseif state == 8 then
				local v56 = localPlayer2
				n14 = bit32.band(n14, n13) + 88150292

				if v56.Character.HumanoidRootPart:FindFirstChild("Buddha2") then
					state = 11
				else
					state = 9
				end
			elseif state == 9 then
				wait()
				Equip(localPlayer2.Data.DevilFruit.Value)
				VirtualInputManager:SendKeyEvent(true, "Z", false, game)
				wait(0.1)
				VirtualInputManager:SendKeyEvent(false, "Z", false, game)

				if localPlayer2.Character.HumanoidRootPart:FindFirstChild("Buddha") then
					state = 11
				else
					state = 10
				end
			elseif state == 10 then
				if localPlayer2.Character.HumanoidRootPart:FindFirstChild("Buddha2") then
					state = 11
				else
					state = 9
				end
			elseif state == 11 then
				cframe = CFrame.new(0, 20, 0)
				n15 = n16 + 842723050
				state = 12
			elseif state == 12 then
				local attribute3 = localPlayer2:GetAttribute("IslandRaiding")
				flag4 = not attribute3
				n17 = n13 // 239

				if attribute3 then
					state = 14
				else
					state = 13
				end
			elseif state == 13 then
				n15 = n15 + n17 - 14085034

				if not v33 then
					state = 15
				else
					state = 73
				end
			elseif state == 14 then
				if flag4 then
					state = 15
				else
					state = 73
				end
			elseif state == 15 then
				if tbl8["Mastery Fruit"] then
					state = 16
				else
					state = 73
				end
			elseif state == 16 then
				if v32:GetAttribute("IsBoss") then
					state = 73
				else
					state = 17
				end
			elseif state == 17 then
				if v32:GetAttribute("RaidBoss") then
					state = 73
				else
					state = 18
				end
			elseif state == 18 then
				local find = table.find
				local tbl29 = {}
				tbl29[1] = "Ice-Ice"
				tbl29[2] = "Light-Light"

				if find(tbl29, localPlayer2.Data.DevilFruit.Value) then
					state = 73
				else
					state = 19
				end
			elseif state == 19 then
				character = localPlayer2.Character

				if character then
					state = 21
				else
					state = 20
				end
			elseif state == 20 then
				character = localPlayer2.CharacterAdded:Wait()
				state = 21
			elseif state == 21 then
				if not (v32.Humanoid.Health <= v32.Humanoid.MaxHealth * 0.2) then
					state = 61
				else
					state = 22
				end
			elseif state == 22 then
				HitPart = v32.PrimaryPart
				local v56 = tbl8
				local v57 = table.pack(bit32.band(n14, 4294967295))
				local v58 = table.pack(bit32.band(n17, 4294967295))
				local v59 = table.pack(bit32.band(v57[1], 65535))
				local v60 = table.pack(bit32.rshift(v57[1], 16))
				local v61 = table.pack(bit32.band(v58[1], 65535))
				v34 = bit32.band(v59[1] * v61[1] + bit32.lshift(bit32.band(v59[1] * bit32.rshift(v58[1], 16) + v60[1] * v61[1], 65535), 16), 4294967295)

				if v56["Mastery Fruit"] then
					state = 23
				else
					state = 59
				end
			elseif state == 23 then
				if tbl26.BloxFruit[BloxFruitWeapon.Name] then
					state = 25
				else
					state = 24
				end
			elseif state == 24 then
				tbl26.BloxFruit[BloxFruitWeapon.Name] = fn6(BloxFruitWeapon)
				n17 = bit32.bxor(n17 + n15, 271423803)
				state = 25
			elseif state == 25 then
				Equip(BloxFruitWeapon)
				v35 = tbl26.BloxFruit[BloxFruitWeapon.Name]
				v36, v37, v38 = pairs(v35.Cooldown)
				state = 26
			elseif state == 26 then
				v39, v40 = v36(v37, v38)
				v38 = v39

				if v39 ~= nil then
					state = 27
				else
					state = 58
				end
			elseif state == 27 then
				v41 = v39
				v42 = v40
				state = 28
			elseif state == 28 then
				if v41 ~= "F" then
					state = 31
				else
					state = 29
				end
			elseif state == 29 then
				v43, v44 = v36(v37, v38)
				v38 = v43

				if v43 ~= nil then
					state = 30
				else
					state = 58
				end
			elseif state == 30 then
				v41 = v43
				v42 = v44
				state = 28
			elseif state == 31 then
				if v41 ~= "Z" then
					state = 34
				else
					state = 32
				end
			elseif state == 32 then
				if localPlayer2.Character.HumanoidRootPart:FindFirstChild("Buddha") then
					state = 26
				else
					state = 33
				end
			elseif state == 33 then
				if localPlayer2.Character.HumanoidRootPart:FindFirstChild("Buddha2") then
					state = 26
				else
					state = 34
				end
			elseif state == 34 then
				if v41 ~= "V" then
					state = 36
				else
					state = 35
				end
			elseif state == 35 then
				if BloxFruitWeapon:FindFirstChild("IsTransformed") then
					state = 26
				else
					state = 36
				end
			elseif state == 36 then
				n18 = n15 + n17

				if not (BloxFruitWeapon:GetAttribute("Level") < v35.Lvl[v41]) then
					state = 39
				else
					state = 37
				end
			elseif state == 37 then
				n15 = n18 - 14085034
				v45, v46 = v36(v37, v38)
				v38 = v45

				if v45 ~= nil then
					state = 38
				else
					state = 58
				end
			elseif state == 38 then
				v41 = v45
				v42 = v46
				state = 28
			elseif state == 39 then
				if BloxFruitWeapon:FindFirstChild("AwakenedMoves") then
					state = 40
				else
					state = 42
				end
			elseif state == 40 then
				if BloxFruitWeapon.AwakenedMoves:FindFirstChild(v41) then
					state = 41
				else
					state = 42
				end
			elseif state == 41 then
				v47 = v35.Awakening.Cooldown[v41]

				if v47 then
					state = 43
				else
					state = 42
				end
			elseif state == 42 then
				v47 = v42
				state = 43
			elseif state == 43 then
				if typeof(v47) ~= "function" then
					state = 45
				else
					state = 44
				end
			elseif state == 44 then
				v47 = v47()
				state = 45
			elseif state == 45 then
				attribute2 = character:GetAttribute(v41 .. "BloxFruitCooldownClient")
				flag5 = not attribute2

				if attribute2 then
					state = 47
				else
					state = 46
				end
			elseif state == 46 then
				if flag5 then
					state = 48
				else
					state = 57
				end
			elseif state == 47 then
				if tick() - attribute2 > v47 * 1.5 then
					state = 48
				else
					state = 57
				end
			elseif state == 48 then
				n19 = n18 + 237616470

				if not (v32.Humanoid.Health > 0) then
					state = 56
				else
					state = 49
				end
			elseif state == 49 then
				v48 = tbl14
				to = tbl14.To
				cframe2 = CFrame.new
				position = v32.PrimaryPart.Position
				vector = Vector3.new

				if v32.PrimaryPart.Anchored then
					state = 51
				else
					state = 50
				end
			elseif state == 50 then
				y = v32.PrimaryPart.Size.Y
				state = 52
			elseif state == 51 then
				y = 0
				state = 52
			elseif state == 52 then
				to(v48, cframe2(position + vector(0, 20 + y, 0)) * cframe)
				wait(0.1)
				VirtualInputManager:SendKeyEvent(true, v41, false, game)
				wait(0.1)
				VirtualInputManager:SendKeyEvent(false, v41, false, game)
				v49 = tbl14
				to2 = tbl14.To
				cframe3 = CFrame.new
				position2 = v32.PrimaryPart.Position
				vector2 = Vector3.new

				if v32.PrimaryPart.Anchored then
					state = 54
				else
					state = 53
				end
			elseif state == 53 then
				y2 = v32.PrimaryPart.Size.Y
				state = 55
			elseif state == 54 then
				y2 = 0
				state = 55
			elseif state == 55 then
				to2(v49, cframe3(position2 + vector2(0, 20 + y2, 0)) * cframe)
				state = 56
			elseif state == 56 then
				n18 = n19 - 237616470
				state = 57
			elseif state == 57 then
				n15 = n18 - 14085034
				v50, v51 = v36(v37, v38)
				v38 = v50

				if v50 ~= nil then
					state = 60
				else
					state = 58
				end
			elseif state == 58 then
				tbl14:To(v32.HumanoidRootPart.CFrame * CFrame.new(0, 80, 20))
				state = 59
			elseif state == 59 then
				bit32.bxor(v34, 506829706)
				return true
			elseif state == 60 then
				v41 = v50
				v42 = v51
				state = 28
			end
		else
			if state == 61 then
				v23 = v32

				if cFrame ~= nil then
					state = 63
				else
					state = 62
				end
			elseif state == 62 then
				cFrame = v32.PrimaryPart.CFrame
				state = 65
			elseif state == 63 then
				if not ((cFrame.p - v32.PrimaryPart.Position).Magnitude > 25) then
					state = 65
				else
					state = 64
				end
			elseif state == 64 then
				cFrame = v32.PrimaryPart.CFrame
				state = 65
			elseif state == 65 then
				Equip(PrimaryWeapon)

				if v32:GetAttribute("IsBoss") then
					state = 66
				else
					state = 67
				end
			elseif state == 66 then
				SetDodge(v32)
				state = 67
			elseif state == 67 then
				if v32:GetAttribute("UsingSkill") then
					state = 72
				else
					state = 68
				end
			elseif state == 68 then
				v52 = tbl14
				to3 = tbl14.To
				cframe4 = CFrame.new
				position3 = v32.PrimaryPart.Position
				vector3 = Vector3.new

				if v32.PrimaryPart.Anchored then
					state = 70
				else
					state = 69
				end
			elseif state == 69 then
				y3 = v32.PrimaryPart.Size.Y
				n17 = bit32.band(n17, n15) - 4281177848
				state = 71
			elseif state == 70 then
				y3 = 0
				state = 71
			elseif state == 71 then
				to3(v52, cframe4(position3 + vector3(0, 20 + y3, 0)) * cframe)
				fn2()
				return true
			elseif state == 72 then
				tbl14:To(v32.PrimaryPart.CFrame * CFrame.new(0, 80, 20))
				return true
			elseif state == 73 then
				flag6 = not v33

				if v33 then
					state = 76
				else
					state = 74
				end
			elseif state == 74 then
				flag6 = tbl8["Mastery Sword"]

				if flag6 then
					state = 75
				else
					state = 76
				end
			elseif state == 75 then
				local sword = localPlayer2.Data.Stats.Sword
				local v56 = table.pack(bit32.band(n14, 4294967295))
				local v57 = table.pack(bit32.band(n17, 4294967295))
				local v58 = table.pack(bit32.band(v56[1], 65535))
				local v59 = table.pack(bit32.rshift(v56[1], 16))
				local v60 = table.pack(bit32.band(v57[1], 65535))
				flag6 = sword.Level.Value >= attribute
				n14 = bit32.band(v58[1] * v60[1] + bit32.lshift(bit32.band(v58[1] * bit32.rshift(v57[1], 16) + v59[1] * v60[1], 65535), 16), 4294967295) - 103512454

				if flag6 then
					state = 94
				else
					state = 77
				end
			elseif state == 76 then
				if flag6 then
					state = 94
				else
					state = 77
				end
			elseif state == 77 then
				if tbl8["Mastery Fruit"] then
					state = 78
				else
					state = 79
				end
			elseif state == 78 then
				n15 = n15 + 211821333 - 211821333

				if table.find({ "Ice-Ice", "Light-Light" }, localPlayer2.Data.DevilFruit.Value) then
					state = 80
				else
					state = 79
				end
			elseif state == 79 then
				Equip(Weapon)
				state = 81
			elseif state == 80 then
				Equip(BloxFruitWeapon)
				state = 81
			elseif state == 81 then
				if v32:GetAttribute("IsBoss") then
					state = 82
				else
					state = 83
				end
			elseif state == 82 then
				SetDodge(v32)
				state = 83
			elseif state == 83 then
				if v32:GetAttribute("UsingSkill") then
					state = 93
				else
					state = 84
				end
			elseif state == 84 then
				v23 = v32
				v53 = bit32.rshift(n14, 19)

				if cFrame ~= nil then
					state = 86
				else
					state = 85
				end
			elseif state == 85 then
				cFrame = v32.PrimaryPart.CFrame
				state = 89
			elseif state == 86 then
				local n20 = n15 + 169412962

				if not ((cFrame.p - v32.PrimaryPart.Position).Magnitude > 25) then
					state = 88
				else
					state = 87
				end
			elseif state == 87 then
				local primaryPart = v32.PrimaryPart
				local v56 = bit32.bor(n17, v53)
				cFrame = primaryPart.CFrame
				state = 88
			elseif state == 88 then
				state = 89
			elseif state == 89 then
				v54 = tbl14
				to4 = tbl14.To
				cframe5 = CFrame.new
				position4 = v32.PrimaryPart.Position
				vector4 = Vector3.new

				if v32.PrimaryPart.Anchored then
					state = 91
				else
					state = 90
				end
			elseif state == 90 then
				y4 = v32.PrimaryPart.Size.Y
				state = 92
			elseif state == 91 then
				y4 = 0
				state = 92
			elseif state == 92 then
				to4(v54, cframe5(position4 + vector4(0, 20 + y4, 0)) * cframe)
				fn2()
				return true
			elseif state == 93 then
				tbl14:To(v32.PrimaryPart.CFrame * CFrame.new(0, 80, 20))
				return true
			elseif state == 94 then
				Equip(Weapon)

				if v32:GetAttribute("IsBoss") then
					state = 95
				else
					state = 96
				end
			elseif state == 95 then
				SetDodge(v32)
				state = 96
			elseif state == 96 then
				if v32:GetAttribute("UsingSkill") then
					state = 106
				else
					state = 97
				end
			elseif state == 97 then
				v23 = v32

				if cFrame ~= nil then
					state = 99
				else
					state = 98
				end
			elseif state == 98 then
				cFrame = v32.PrimaryPart.CFrame
				state = 102
			elseif state == 99 then
				local p = cFrame.p
				local v56 = bit32.band(n17, n14)

				if not ((p - v32.PrimaryPart.Position).Magnitude > 25) then
					state = 101
				else
					state = 100
				end
			elseif state == 100 then
				cFrame = v32.PrimaryPart.CFrame
				state = 101
			elseif state == 101 then
				state = 102
			elseif state == 102 then
				v55 = tbl14
				to5 = tbl14.To
				cframe6 = CFrame.new
				position5 = v32.PrimaryPart.Position
				vector5 = Vector3.new

				if v32.PrimaryPart.Anchored then
					state = 104
				else
					state = 103
				end
			elseif state == 103 then
				y5 = v32.PrimaryPart.Size.Y
				state = 105
			elseif state == 104 then
				y5 = 0
				state = 105
			elseif state == 105 then
				to5(v55, cframe6(position5 + vector5(0, 20 + y5, 0)) * cframe)
				fn2()
				return true
			elseif state == 106 then
				tbl14:To(v32.PrimaryPart.CFrame * CFrame.new(0, 80, 20))
				return true
			elseif state == 107 then
				tbl14:To(CFrame.new(v32.Position + Vector3.new(0, 30, 0)))
				return
			end
		end
	end
end

DataFruitValue = function(arg)
	local str2 = arg:gsub(" Fruit", "")
	return str2 .. "-" .. str2
end

ReturnToNameFruit = function(arg)
	local n13 = math.floor(#arg:split("-") / 2) + 1
	return table.concat(arg:split("-"), "-", n13) .. " Fruit"
end

parseFightingStyles = function(arg)
	local tbl29 = {}
	local v32, v33, v34 = pairs(arg)

	while true do
		local v35, v36 = v32(v33, v34)
		v34 = v35

		if v35 ~= nil then
			local v37 = v36
			local exitTo = nil

			while true do
				if v37.Type ~= "Fighting Style" then
					exitTo = 1
					break
				else
					tbl29[v37.StorageKey] = v37
					local v38, v39 = v32(v33, v34)
					v34 = v38
					if v38 ~= nil then
						v37 = v39
						continue
					end
					break
				end
			end

			if exitTo == 1 then
				continue
			end
			break
		else
			break
		end
	end

	return tbl29
end

local v32 = bit32.bxor(n12, 225194810)

local function fn8(arg)
	local tbl29 = {}
	bit32.bxor(v32, 247891385)
	v32 = bit32.bxor(v32, 1452479149)
	local v33, v34, v35 = pairs(arg)

	while true do
		local v36, v37 = v33(v34, v35)
		v35 = v36

		if v36 ~= nil then
			local v38 = v37
			local exitTo = nil

			while true do
				if v38.Type ~= "Blox Fruit" then
					exitTo = 1
					break
				else
					if v38.Price then
						if tbl29[v38.Name] then
							exitTo = 1
							break
						else
							tbl29[v38.Name] = v38
							local v39, v40 = v33(v34, v35)
							v35 = v39
							if v39 ~= nil then
								v38 = v40
								continue
							end
						end
					else
						exitTo = 1
						break
					end

					break
				end
			end

			if exitTo == 1 then
				continue
			end
			break
		else
			break
		end
	end

	return tbl29
end

v32 = bit32.bxor(v32, n12 + 4199219912)
parseFruits = fn8
local v33 = bit32.lshift(n12, 7)

parseSwords = function(arg)
	local tbl29 = {}
	local v34, v35, v36 = pairs(arg)

	while true do
		local v37, v38 = v34(v35, v36)
		v36 = v37

		if v37 ~= nil then
			local v39 = v38
			local exitTo = nil

			while true do
				if v39.Type ~= "Sword" then
					exitTo = 1
					break
				else
					if tbl29[v39.Name] then
						exitTo = 1
						break
					else
						tbl29[v39.Name] = v39
						local v40, v41 = v34(v35, v36)
						v36 = v40
						if v40 ~= nil then
							v39 = v41
							continue
						end
					end

					break
				end
			end

			if exitTo == 1 then
				continue
			end
			break
		else
			break
		end
	end

	return tbl29
end

parseMaterials = function(arg)
	local tbl29 = {}
	local v34, v35, v36 = pairs(arg)

	while true do
		local v37, v38 = v34(v35, v36)
		v36 = v37

		if v37 ~= nil then
			local v39 = v38
			local exitTo = nil

			while true do
				if v39.Type ~= "Material" then
					exitTo = 1
					break
				else
					if tbl29[v39.Name] then
						exitTo = 1
						break
					else
						tbl29[v39.Name] = v39
						local v40, v41 = v34(v35, v36)
						v36 = v40
						if v40 ~= nil then
							v39 = v41
							continue
						end
					end

					break
				end
			end

			if exitTo == 1 then
				continue
			end
			break
		else
			break
		end
	end

	return tbl29
end

parseAccessories = function(arg)
	local tbl29 = {}
	local v34, v35, v36 = pairs(arg)

	while true do
		local v37, v38 = v34(v35, v36)
		v36 = v37

		if v37 ~= nil then
			local v39 = v38
			local exitTo = nil

			while true do
				if v39.Type ~= "Wear" then
					exitTo = 1
					break
				else
					if tbl29[v39.Name] then
						exitTo = 1
						break
					else
						tbl29[v39.Name] = v39
						local v40, v41 = v34(v35, v36)
						v36 = v40
						if v40 ~= nil then
							v39 = v41
							continue
						end
					end

					break
				end
			end

			if exitTo == 1 then
				continue
			end
			break
		else
			break
		end
	end

	return tbl29
end

local v34 = bit32.bxor(v28, 4209591732)

local function fn9(arg)
	local v35 = pairs
	local v36 = AuraSkins
	bit32.bxor(v34, 118759960)

	for _, v37 in v35(v36) do
		if v37.Color ~= arg then
			continue
		end
		return v37
	end
end

local v35 = bit32.bxor(v28, 4277174286)
v34 = bit32.bxor(v34, v35)
GetAuraSkinByColor = fn9

EquipAuraSkins = function(arg)
	if SkinController:GetEquippedSkin("AuraSkin").StorageName ~= arg then
		return Invoke(Net:RemoteFunction("FruitCustomizerRF"), { StorageName = arg, Type = "AuraSkin", Context = "Equip" })
	end
	return true
end

IsAnyFruitInInv = function()
	local tool = localPlayer2.Character:FindFirstChildOfClass("Tool")

	if tool then
		if tool.Name:find("Fruit") then
			return true
		end
	end

	for _, child in pairs(localPlayer2.Backpack:GetChildren()) do
		if string.find(child.Name, "Fruit") then
			return true
		end
	end

	return false
end

local tbl29 = {}

StoreAllFruit = function(arg)
	local state = 1
	local n13, n14, v36, tool, tbl30, v37, flag4, flag5, v38, v39, v40, v41, v42, v43, flag6, flag7, v44, v45, v46, v47, v48, v49, v50, v51, flag8, flag9, v52, value, v53

	while true do
		if state == 1 then
			n13 = 2742582459
			n14 = 347418154
			v36 = arg
			tool = localPlayer2.Character:FindFirstChildOfClass("Tool")
			tbl30 = {}

			if tool then
				state = 2
			else
				state = 9
			end
		elseif state == 2 then
			if tool.Name:find("Fruit") then
				state = 3
			else
				state = 9
			end
		elseif state == 3 then
			v37 = DataFruitValue(tool.Name)
			local v54 = tbl10[v37]
			flag4 = not v54

			if v54 then
				state = 4
			else
				state = 5
			end
		elseif state == 4 then
			flag4 = tbl10[v37].Count < localPlayer2.Data.FruitCap.Value
			n13 = bit32.bor(n13, n14) - 344261120
			state = 5
		elseif state == 5 then
			flag5 = not flag4

			if table.find(tbl29, v37) then
				state = 9
			else
				state = 6
			end
		elseif state == 6 then
			if flag5 then
				state = 8
			else
				state = 7
			end
		elseif state == 7 then
			Invoke("CommF_", "StoreFruit", v37, tool)
			printf("Store Fruit", v37)
			state = 9
		elseif state == 8 then
			table.insert(tbl30, tool)
			state = 9
		elseif state == 9 then
			v38, v39, v40 = pairs(localPlayer2.Backpack:GetChildren())
			state = 10
		elseif state == 10 then
			local v54
			v54, v41 = v38(v39, v40)
			v40 = v54

			if v54 ~= nil then
				state = 11
			else
				state = 20
			end
		elseif state == 11 then
			v42 = v41
			state = 12
		elseif state == 12 then
			if string.find(v42.Name, "Fruit") then
				state = 13
			else
				state = 10
			end
		elseif state == 13 then
			v43 = DataFruitValue(v42.Name)
			local v54 = tbl10[v43]
			flag6 = not v54

			if v54 then
				state = 14
			else
				state = 15
			end
		elseif state == 14 then
			flag6 = tbl10[v43].Count < localPlayer2.Data.FruitCap.Value
			state = 15
		elseif state == 15 then
			flag7 = not flag6

			if table.find(tbl29, v43) then
				state = 10
			else
				state = 16
			end
		elseif state == 16 then
			if flag7 then
				state = 19
			else
				state = 17
			end
		elseif state == 17 then
			Invoke("CommF_", "StoreFruit", v43, v42)
			printf("Store Fruit", v43)
			local v54
			v54, v44 = v38(v39, v40)
			v40 = v54

			if v54 ~= nil then
				state = 18
			else
				state = 20
			end
		elseif state == 18 then
			v42 = v44
			state = 12
		elseif state == 19 then
			table.insert(tbl30, v42)
			local v54
			v54, v45 = v38(v39, v40)
			v40 = v54

			if v54 ~= nil then
				state = 50
			else
				state = 20
			end
		elseif state == 20 then
			v46, v47, v48 = pairs(tbl30)
			state = 21
		elseif state == 21 then
			local v54
			v54, v49 = v46(v47, v48)
			v48 = v54

			if v54 ~= nil then
				state = 22
			else
				state = 49
			end
		elseif state == 22 then
			v50 = v49
			state = 23
		elseif state == 23 then
			v51 = DataFruitValue(v50.Name)

			if table.find(tbl29, v51) then
				state = 49
			else
				state = 24
			end
		elseif state == 24 then
			flag8 = not v36

			if v36 then
				state = 26
			else
				state = 25
			end
		elseif state == 25 then
			flag8 = not ItemCheck("Special Microchip", true)

			if flag8 then
				state = 27
			else
				state = 29
			end
		elseif state == 26 then
			if flag8 then
				state = 27
			else
				state = 29
			end
		elseif state == 27 then
			flag8 = localPlayer2.Data.Level.Value >= 1100

			if flag8 then
				state = 28
			else
				state = 29
			end
		elseif state == 28 then
			flag8 = not exp

			if exp then
				state = 30
			else
				state = 29
			end
		elseif state == 29 then
			if flag8 then
				state = 40
			else
				state = 31
			end
		elseif state == 30 then
			if not exp.Text:find("2x ends in") then
				state = 40
			else
				state = 31
			end
		elseif state == 31 then
			if v36 then
				state = 32
			else
				state = 21
			end
		elseif state == 32 then
			printf("Drop Fruit", v51)
			state = 33
		elseif state == 33 then
			task.wait()
			ForceWeapon = v50.Name
			Equip(v50.Name)

			if v50 then
				state = 34
			else
				state = 35
			end
		elseif state == 34 then
			if v50.EatRemote:InvokeServer("Drop") then
				state = 38
			else
				state = 35
			end
		elseif state == 35 then
			local parent = v50.Parent
			flag9 = not parent

			if parent then
				state = 37
			else
				state = 36
			end
		elseif state == 36 then
			if flag9 then
				state = 38
			else
				state = 33
			end
		elseif state == 37 then
			if v50.Parent == workspace then
				state = 38
			else
				state = 33
			end
		elseif state == 38 then
			ForceWeapon = nil
			printf("Dropped Fruit", v51)
			local v54
			v54, v52 = v46(v47, v48)
			v48 = v54

			if v54 ~= nil then
				state = 39
			else
				state = 49
			end
		elseif state == 39 then
			v50 = v52
			state = 23
		elseif state == 40 then
			value = localPlayer2.Data.DevilFruit.Value

			if value:find(":") then
				state = 43
			else
				state = 41
			end
		elseif state == 41 then
			if value:find("-") then
				state = 42
			else
				state = 44
			end
		elseif state == 42 then
			value = value:split("-")[1]
			state = 44
		elseif state == 43 then
			value = value:split(": ")[2]
			state = 44
		elseif state == 44 then
			if table.find(Raids.raids, value) then
				state = 46
			else
				state = 45
			end
		elseif state == 45 then
			value = "Ice"
			state = 46
		elseif state == 46 then
			if ItemCheck("Special Microchip", true) then
				state = 21
			else
				state = 47
			end
		elseif state == 47 then
			Invoke("CommF_", "RaidsNpc", "Select", value)
			local v54
			v54, v53 = v46(v47, v48)
			v48 = v54

			if v54 ~= nil then
				state = 48
			else
				state = 49
			end
		elseif state == 48 then
			v50 = v53
			state = 23
		elseif state == 49 then
			return
		elseif state == 50 then
			v42 = v45
			state = 12
		end
	end
end

UnStoreFruit = function(arg)
	if tbl10[arg] then
		local CommF_ = Invoke("CommF_", "LoadFruit", arg)

		if CommF_ then
			table.insert(tbl29, arg)

			task.delay(10, function()
				table.remove(tbl29, table.find(tbl29, arg))
			end)

			return CommF_
		end
	end
end

HighValueFruitInBackpack = function()
	for _, v36 in pairs(tbl17) do
		if not (v36.Price >= 1000000) then
			continue
		end

		if ItemCheck(ReturnToNameFruit(v36.Name), true) then
			return true
		end
	end

	return false
end

GetHighValueFruit = function()
	local v36, v37, v38 = pairs(tbl10)
	local v39 = nil
	local v40 = v36
	local v41 = v37
	local v42 = v38

	while true do
		local v43, v44 = v40(v41, v42)
		v42 = v43

		if v43 ~= nil then
			local v45 = v44
			local exitTo = nil

			while true do
				if not (v45.Price < 1000000) then
					local v46, v47

					if type(tbl["Lock Fruits"]) ~= "table" then
						v39 = v39 or v45

						if not (v45.Price < v39.Price) then
							exitTo = 1
							break
						else
							v39 = v45
							v46, v47 = v40(v41, v42)
							v42 = v46
							if v46 ~= nil then
								v45 = v47
								continue
							end
						end
					elseif table.find(tbl["Lock Fruits"], v45.Name) then
						exitTo = 1
						break
					else
						v39 = v39 or v45

						if not (v45.Price < v39.Price) then
							exitTo = 1
							break
						else
							v39 = v45
							v46, v47 = v40(v41, v42)
							v42 = v46
							if v46 ~= nil then
								v45 = v47
								continue
							end
						end
					end

					break
				else
					local v46, v47 = v40(v41, v42)
					v42 = v46
					if v46 ~= nil then
						v45 = v47
						continue
					end
					break
				end
			end

			if exitTo == 1 then
				continue
			end
			break
		else
			break
		end
	end

	return v39
end

GetLowValueFruit = function()
	local v36, v37, v38 = pairs(tbl10)
	local v39 = nil
	local v40 = v36
	local v41 = v37
	local v42 = v38

	while true do
		local v43, v44 = v40(v41, v42)
		v42 = v43

		if v43 ~= nil then
			local v45 = v44
			local exitTo = nil

			while true do
				if not (v45.Price >= 1000000) then
					v39 = v39 or v45

					if not (v45.Price < v39.Price) then
						exitTo = 1
						break
					else
						v39 = v45
						local v46, v47 = v40(v41, v42)
						v42 = v46
						if v46 ~= nil then
							v45 = v47
							continue
						end
					end

					break
				else
					local v46, v47 = v40(v41, v42)
					v42 = v46
					if v46 ~= nil then
						v45 = v47
						continue
					end
					break
				end
			end

			if exitTo == 1 then
				continue
			end
			break
		else
			break
		end
	end

	return v39
end

RaidIsland = function()
	local n13 = 3342758981
	local tbl30 = {}
	local v36, v37, v38 = pairs(workspace._WorldOrigin.Locations:GetChildren())

	while true do
		local v39, v40 = v36(v37, v38)
		v38 = v39

		if v39 ~= nil then
			local v41 = v40
			local exitTo = nil

			while true do
				if not ((v41.Position - localPlayer2.Character.HumanoidRootPart.Position).Magnitude <= 5000) then
					exitTo = 1
					break
				else
					if v41.Name ~= "Island 1" then
						if v41.Name ~= "Island 2" then
							if v41.Name ~= "Island 3" then
								if v41.Name ~= "Island 4" then
									if v41.Name ~= "Island 5" then
										exitTo = 1
										break
									else
										table.insert(tbl30, v41)
										local v42, v43 = v36(v37, v38)
										v38 = v42
										if v42 ~= nil then
											v41 = v43
											continue
										end
									end
								else
									table.insert(tbl30, v41)
									local v42, v43 = v36(v37, v38)
									v38 = v42
									if v42 ~= nil then
										v41 = v43
										continue
									end
								end
							else
								table.insert(tbl30, v41)
								local v42, v43 = v36(v37, v38)
								v38 = v42
								if v42 ~= nil then
									v41 = v43
									continue
								end
							end
						else
							table.insert(tbl30, v41)
							local v42, v43 = v36(v37, v38)
							v38 = v42
							if v42 ~= nil then
								v41 = v43
								continue
							end
						end
					else
						table.insert(tbl30, v41)
						local v42, v43 = v36(v37, v38)
						v38 = v42
						if v42 ~= nil then
							v41 = v43
							continue
						end
					end

					break
				end
			end

			if exitTo == 1 then
				continue
			end
			break
		else
			break
		end
	end

	if not (#tbl30 > 0) then
		return
	end
	local sort = table.sort
	local n14 = 246394619

	local function fn10(arg, arg2)
		return arg.Name > arg2.Name
	end

	local v39 = bit32.bxor(n13, 3288166491)
	n14 = bit32.bxor(n14, v39)
	sort(tbl30, fn10)
	return tbl30[1]
end

IsPirateRaid = function()
	local boatCastle = obj["Boat Castle"]
	if not boatCastle then
		return false
	end

	for _, v36 in pairs(CollectionService:GetTagged("BasicMob")) do
		if table.find({ "Jack o' Lantern", "rip_indra True Form" }, v36.Name) then
			continue
		end

		if v36:FindFirstChild("HumanoidRootPart") then
			if not (GetDistance(boatCastle.WorldPivot.Position, v36.HumanoidRootPart.Position) < 1000) then
				continue
			end
			return v36
		end
	end

	return false
end

HeavenlyDimension = function()
	for _, child in pairs(workspace.Map:GetChildren()) do
		if child.Name ~= "HeavenlyDimension" then
			continue
		end

		if child:FindFirstChild("ActivePlayers") then
			local value = child.ActivePlayers:FindFirstChild("Value")

			if value then
				if value.Value ~= localPlayer2 then
					continue
				end
				return child
			end
		end
	end

	return false
end

HellDimension = function()
	for _, child in pairs(workspace.Map:GetChildren()) do
		if child.Name ~= "HellDimension" then
			continue
		end

		if child:FindFirstChild("ActivePlayers") then
			local value = child.ActivePlayers:FindFirstChild("Value")

			if value then
				if value.Value ~= localPlayer2 then
					continue
				end
				return child
			end
		end
	end

	return false
end

getGear = function()
	if workspace.Map:FindFirstChild("MysticIsland") then
		for _, child in pairs(workspace.Map.MysticIsland:GetChildren()) do
			if child.Name ~= "Part" then
				continue
			end

			if child:IsA("MeshPart") then
				if child:GetAttribute("Direction") then
					return child
				end
			end
		end

		return false
	end

	return false
end

CheckFightingStyle = function(...)
	local v36 = table.pack(...)
	local CommF_

	if not (#{ ... } > 1) then
		CommF_ = Invoke("CommF_", v36[1], true)
		if CommF_ == 1 then
			return true
		end
	else
		CommF_ = Invoke("CommF_", table.unpack(v36, 1, v36.n))
		if CommF_ == 1 then
			return true
		end
	end

	if CommF_ ~= 2 then
		return false
	end
	return true
end

IsNight = function()
	local flag4 = game.Lighting.ClockTime >= 17.8
	if flag4 then
		return flag4
	end
	return game.Lighting.ClockTime <= 5
end

local function fn10(arg)
	local tbl30 = {}
	local extentsSize = arg:GetExtentsSize()
	local position = arg:GetPivot().Position
	local n13 = position - extentsSize / 2
	local n14 = position + extentsSize / 2
	local v36, v37, v38 = ipairs(Players:GetPlayers())

	while true do
		local v39, v40 = v36(v37, v38)
		v38 = v39

		if v39 ~= nil then
			local v41 = v40
			local exitTo = nil

			while true do
				local character = v41.Character

				if character then
					if character:FindFirstChild("HumanoidRootPart") then
						local position2 = character.HumanoidRootPart.Position

						if not (n13.X <= position2.X) then
							exitTo = 1
							break
						elseif not (position2.X <= n14.X) then
							exitTo = 1
							break
						elseif not (n13.Y <= position2.Y) then
							exitTo = 1
							break
						elseif not (position2.Y <= n14.Y) then
							exitTo = 1
							break
						elseif not (n13.Z <= position2.Z) then
							exitTo = 1
							break
						elseif not (position2.Z <= n14.Z) then
							exitTo = 1
							break
						else
							table.insert(tbl30, v41)
							local v42, v43 = v36(v37, v38)
							v38 = v42
							if v42 ~= nil then
								v41 = v43
								continue
							end
						end
					else
						exitTo = 1
						break
					end

					break
				else
					exitTo = 1
					break
				end
			end

			if exitTo == 1 then
				continue
			end
			break
		else
			break
		end
	end

	return tbl30
end

local v36 = v16
getInIsland = fn10

IsTravelBlocked = function()
	local godhuman = tbl8.Godhuman

	if not godhuman then
		godhuman = tbl8.PickUpFightingStyle
		if not godhuman then
			return tbl8.GobackEvoRace
		end
	end

	return godhuman
end

local function fn11()
	if localPlayer2.Data.DevilFruit.Value ~= "" then
		local CommF_ = Invoke("CommF_", "getAwakenedAbilities")

		if CommF_ then
			local v37, v38, v39 = pairs(CommF_)
			local cost = nil
			local v40 = v37
			local v41 = v38
			local v42 = v39

			while true do
				local v43, v44 = v40(v41, v42)
				v42 = v43

				if v43 ~= nil then
					local v45 = v44
					local exitTo = nil

					while true do
						if v45.Awakened then
							exitTo = 1
							break
						else
							if cost then
								if not (v45.Cost < cost) then
									exitTo = 1
									break
								else
									cost = v45.Cost
									local v46, v47 = v40(v41, v42)
									v42 = v46
									if v46 ~= nil then
										v45 = v47
										continue
									end
								end
							else
								cost = v45.Cost
								local v46, v47 = v40(v41, v42)
								v42 = v46
								if v46 ~= nil then
									v45 = v47
									continue
								end
							end

							break
						end
					end

					if exitTo == 1 then
						continue
					end
					break
				else
					break
				end
			end

			if tonumber(cost) then
				return cost
			end
		end

		return 0
	end

	return 0
end

local v37 = bit32.bxor(v16, 440020510)
NextAwakeningCost = fn11

getChest = function()
	local v38, v39, v40 = pairs(CollectionService:GetTagged("_ChestTagged"))
	local v41 = nil
	local v42 = v38
	local v43 = v39
	local v44 = v40

	while true do
		local v45, v46 = v42(v43, v44)
		v44 = v45

		if v45 ~= nil then
			local v47 = v46
			local exitTo = nil

			while true do
				if v47:GetAttribute("IsDisabled") then
					exitTo = 1
					break
				else
					if v41 then
						local v48 = GetDistance(v41)

						if not (GetDistance(v47) < v48) then
							exitTo = 1
							break
						else
							v41 = v47
							local v49, v50 = v42(v43, v44)
							v44 = v49
							if v49 ~= nil then
								v47 = v50
								continue
							end
						end
					else
						v41 = v47
						local v48, v49 = v42(v43, v44)
						v44 = v48
						if v48 ~= nil then
							v47 = v49
							continue
						end
					end

					break
				end
			end

			if exitTo == 1 then
				continue
			end
			break
		else
			break
		end
	end

	return v41
end

local SeaExploration = require(localPlayer2.PlayerGui.Main.UIController.SeaExploration)

GetBoat = function()
	for _, child in pairs(workspace.Boats:GetChildren()) do
		if child:FindFirstChild("Owner") then
			if child.Owner.Value ~= localPlayer2 then
				continue
			end

			if child:WaitForChild("VehicleSeat", 5) then
				return child
			end
		end
	end
end

local Craft = Net:RemoteFunction("Craft")

CraftItem = function(arg)
	local response = Craft:InvokeServer("Check", arg)
	local tbl30 = {}
	local v38, v39, v40 = pairs(response.Required)
	local v41 = v38
	local v42 = v39
	local v43, v44 = v41(v42, v40)
	local v45 = v43

	if v43 ~= nil then
		local v46 = v44

		while not (v46.Count < v46.Required) do
			tbl30[v46.Name] = math.min(v46.Required, v46.Count)
			local v47, v48 = v41(v42, v45)
			v45 = v47
			if v47 ~= nil then
				v46 = v48
				continue
			end
			return Craft:InvokeServer("Craft", response.Result.Recipe, tbl30)
		end

		return false
	end

	return Craft:InvokeServer("Craft", response.Result.Recipe, tbl30)
end

Invoke("CommF_", "AbandonQuest")
local v38 = nil

AddSignal(ReplicatedStorage.Remotes.QuestUpdate.OnClientEvent, function(arg)
	v38 = arg
end)

localPlayer2.PlayerGui:WaitForChild("Notifications").Enabled = getgenv().Debugger or false
local Notification = require(game:GetService("ReplicatedStorage"):WaitForChild("Notification"))

if getgenv().NewNotification then
	Notification.new = getgenv().NewNotification
end

local new = Notification.new
getgenv().NewNotification = new

Notification.new = function(...)
	local v39 = table.pack(...)
	local v40 = NewNotification(table.unpack(v39, 1, v39.n))
	if getgenv().Debugger then
		return v40
	end
	v40.Duration = 0
	v40.Displayed = true
	return v40
end

local BannerClient = require(game.ReplicatedStorage.Controllers.BannerClient)
local GachaClient = require(game.ReplicatedStorage.Controllers.GachaClient)
local flag4 = false

task.spawn(function()
	while true do
		wait(1)

		local ok, result = pcall(function()
			local state = 1
			local n13, n14, n15, n16, n17, hallowScythe, v39, response, v40, flag5, v41, n18, flag6, n19, huge, v42, v43, v44, v45, v46, v47, v48, v49, v50, v51, v52, v53, flag7, v54, v55, v56, v57, v58, v59, v60, v61, v62, now2, n20, v63, n21, flag8, huge2, v64, v65, v66, v67, v68, v69, v70, v71, v72, v73, v74, v75, flag9, v76, v77, v78, v79, v80, v81, v82, n22, n23, v83, v84, v85, now3, n24, v86

			while true do
				if state <= 60 then
					if state == 1 then
						n13 = 454432081
						n14 = 330089214
						n15 = 160548278

						if localPlayer2.Character and localPlayer2.Character:GetAttribute("BusoEnabled") then
							state = 3
						else
							state = 2
						end
					elseif state == 2 then
						Invoke("CommF_", "Buso")
						state = 3
					elseif state == 3 then
						n16 = bit32.bxor(n14, n13)

						if type(tbl15) ~= "table" then
							state = 138
						else
							state = 4
						end
					elseif state == 4 then
						n17 = n15 + n16
						FightingStyles = parseFightingStyles(tbl15)
						tbl10 = parseFruits(tbl15)
						tbl11 = parseSwords(tbl15)
						tbl12 = parseMaterials(tbl15)
						tbl13 = parseAccessories(tbl15)

						if tbl12.Bones then
							state = 5
						else
							state = 6
						end
					elseif state == 5 then
						local v87 = tbl9
						local bones2 = {}
						local v88 = Invoke
						local v89 = bit32.bor(n13, n16)

						do
							local values = table.pack(v88("CommF_", "Bones", "Check"))
							table.move(values, 1, values.n, 1, bones2)
						end

						v87.Bones = bones2
						n13 = v89 + 4283907410
						state = 6
					elseif state == 6 then
						if localPlayer2.Data.Level.Value >= 50 then
							state = 7
						else
							state = 14
						end
					elseif state == 7 then
						if tbl9.BlackLeg then
							state = 8
						else
							state = 14
						end
					elseif state == 8 then
						if tbl9.BlackLeg.Bought then
							state = 9
						else
							state = 14
						end
					elseif state == 9 then
						if tbl9.RandomFruitCD then
							state = 10
						else
							state = 11
						end
					elseif state == 10 then
						local randomFruitCD = tbl9.RandomFruitCD
						n13 = n13 - n17 + 307010917

						if workspace:GetServerTimeNow() - randomFruitCD > 30 then
							state = 11
						else
							state = 14
						end
					elseif state == 11 then
						if BannerClient.TryGetBannerItemIfActiveAsync() then
							state = 12
						else
							state = 13
						end
					elseif state == 12 then
						state = 13
					elseif state == 13 then
						GachaClient.PurchaseGachaAsync("ZiolesGacha")
						tbl9.RandomFruitCD = workspace:GetServerTimeNow()
						state = 14
					elseif state == 14 then
						StoreAllFruit()
						hallowScythe = tbl11["Hallow Scythe"]

						if hallowScythe then
							state = 20
						else
							state = 15
						end
					elseif state == 15 then
						if tbl9.DragonTalon then
							state = 16
						else
							state = 17
						end
					elseif state == 16 then
						hallowScythe = typeof(tbl9.DragonTalon.Progress) == "string"

						if hallowScythe then
							state = 20
						else
							state = 17
						end
					elseif state == 17 then
						hallowScythe = tbl9.CDKQuest

						if hallowScythe then
							state = 18
						else
							state = 20
						end
					elseif state == 18 then
						hallowScythe = tbl9.CDKQuest.Evil == 2
						n17 = n17 + 226196139 - 226196139
						n16 = bit32.bxor(n13, 330089214)

						if hallowScythe then
							state = 19
						else
							state = 20
						end
					elseif state == 19 then
						if not tbl8["Hallow Scythe"] then
							state = 21
						else
							state = 26
						end
					elseif state == 20 then
						if hallowScythe then
							state = 21
						else
							state = 26
						end
					elseif state == 21 then
						if tbl9.Bones then
							state = 22
						else
							state = 26
						end
					elseif state == 22 then
						local v87 = tonumber
						local v88 = tbl9.Bones[3]
						local v89 = table.pack(bit32.band(n16, 4294967295))
						local v90 = table.pack(bit32.band(n17, 4294967295))
						local v91 = table.pack(bit32.band(v89[1], 65535))
						local v92 = table.pack(bit32.rshift(v89[1], 16))
						local v93 = table.pack(bit32.band(v90[1], 65535))
						v39 = bit32.band(v91[1] * v93[1] + bit32.lshift(bit32.band(v91[1] * bit32.rshift(v90[1], 16) + v92[1] * v93[1], 65535), 16), 4294967295)

						if v87(v88) then
							state = 23
						else
							state = 25
						end
					elseif state == 23 then
						if tbl9.Bones[3] > 0 then
							state = 24
						else
							state = 25
						end
					elseif state == 24 then
						Invoke("CommF_", "Bones", "Buy", 1, 1)
						n17 = n17 + n13 - 454432081
						state = 25
					elseif state == 25 then
						n16 = v39 + 2865327268
						state = 26
					elseif state == 26 then
						response, v40 = game.ReplicatedStorage.Remotes.CommF_:InvokeServer("Candies", "Check")

						if tonumber(response) then
							state = 27
						else
							state = 33
						end
					elseif state == 27 then
						if v40 then
							state = 28
						else
							state = 33
						end
					elseif state == 28 then
						if not (tonumber(response) >= 50) then
							state = 33
						else
							state = 29
						end
					elseif state == 29 then
						flag5 = not exp
						v41 = bit32.bor(n13, n16)

						if exp then
							state = 30
						else
							state = 31
						end
					elseif state == 30 then
						flag5 = not exp.Text:find("2x ends in")
						state = 31
					elseif state == 31 then
						n13 = v41 - 11059886

						if flag5 then
							state = 32
						else
							state = 33
						end
					elseif state == 32 then
						game.ReplicatedStorage.Remotes.CommF_:InvokeServer("Candies", "Buy", 1, 1)
						state = 33
					elseif state == 33 then
						tbl9.AwakeningCost = NextAwakeningCost()

						if localPlayer2:GetAttribute("IslandRaiding") then
							state = 34
						else
							state = 42
						end
					elseif state == 34 then
						if localPlayer2.PlayerGui.Main.Timer.Visible then
							state = 42
						else
							state = 35
						end
					elseif state == 35 then
						tbl9.AwakenerCheck = Invoke("CommF_", "Awakener", "Check")

						if tbl9.AwakenerCheck ~= 0 then
							state = 36
						else
							state = 42
						end
					elseif state == 36 then
						if not (localPlayer2.Data.Level.Value >= 2200) then
							state = 40
						else
							state = 37
						end
					elseif state == 37 then
						local v87 = type
						n16 = bit32.bor(n16, n17) - 306448448

						if v87(tbl9.AwakenerCheck) == "table" then
							state = 38
						else
							state = 40
						end
					elseif state == 38 then
						if not (tbl9.AwakenerCheck.Cost <= localPlayer2.Data.Fragments.Value) then
							state = 40
						else
							state = 39
						end
					elseif state == 39 then
						wait(1)
						Invoke("CommF_", "Awakener", "Awaken")
						n17 = n17 + n16 - 146462639
						state = 41
					elseif state == 40 then
						wait(1)
						Invoke("CommF_", "Awakener", "Teleport")
						n13 = bit32.bxor(n13 // 240, 453701898)
						state = 41
					elseif state == 41 then
						flag3 = true
						n17 = n17 + n13 - 454432081
						state = 42
					elseif state == 42 then
						if type(tbl.Fruits) ~= "table" then
							state = 137
						else
							state = 43
						end
					elseif state == 43 then
						local data = localPlayer2.Data
						n18 = bit32.bor(n13, n16)

						if data.DevilFruit.Value ~= "" then
							state = 44
						else
							state = 47
						end
					elseif state == 44 then
						if localPlayer2.Data.DevilFruit.Value ~= nil then
							state = 45
						else
							state = 47
						end
					elseif state == 45 then
						flag6 = nil

						if type(tbl.Fruits.Primary) == "table" then
							state = 46
						else
							state = 88
						end
					elseif state == 46 then
						local find = table.find
						local primary = tbl.Fruits.Primary
						local devilFruit = localPlayer2.Data.DevilFruit
						local v87 = table.pack(bit32.band(n16, 4294967295))
						local v88 = table.pack(bit32.band(n17, 4294967295))
						local v89 = table.pack(bit32.band(v87[1], 65535))
						local v90 = table.pack(bit32.rshift(v87[1], 16))
						local v91 = table.pack(bit32.band(v88[1], 65535))
						n16 = bit32.band(v89[1] * v91[1] + bit32.lshift(bit32.band(v89[1] * bit32.rshift(v88[1], 16) + v90[1] * v91[1], 65535), 16), 4294967295) + 2865327268
						flag6 = nil

						if find(primary, devilFruit.Value) then
							state = 88
						else
							state = 47
						end
					elseif state == 47 then
						n19 = n17 + 341377019
						local v87, v88, v89 = pairs(tbl.Fruits.Primary)
						huge = math.huge
						v42 = v87
						v43 = v88
						v44 = v89
						state = 48
					elseif state == 48 then
						v45, v46 = v42(v43, v44)
						v44 = v45

						if v45 ~= nil then
							state = 49
						else
							state = 59
						end
					elseif state == 49 then
						v47 = v45
						v48 = v46
						state = 50
					elseif state == 50 then
						v49 = ReturnToNameFruit(v48)

						if tbl10[v48] then
							state = 52
						else
							state = 51
						end
					elseif state == 51 then
						if ItemCheck(v49, true) then
							state = 52
						else
							state = 48
						end
					elseif state == 52 then
						if type(tbl["Lock Fruits"]) ~= "table" then
							state = 57
						else
							state = 53
						end
					elseif state == 53 then
						if table.find(tbl["Lock Fruits"], v48) then
							state = 48
						else
							state = 54
						end
					elseif state == 54 then
						if not (v47 < huge) then
							state = 48
						else
							state = 55
						end
					elseif state == 55 then
						huge = v47
						v50, v51 = v42(v43, v44)
						v44 = v50

						if v50 ~= nil then
							state = 56
						else
							state = 59
						end
					elseif state == 56 then
						v47 = v50
						v48 = v51
						state = 50
					elseif state == 57 then
						if not (v47 < huge) then
							state = 48
						else
							state = 58
						end
					elseif state == 58 then
						huge = v47
						v52, v53 = v42(v43, v44)
						v44 = v52

						if v52 ~= nil then
							state = 87
						else
							state = 59
						end
					elseif state == 59 then
						local v87, v88, v89 = pairs(tbl17)
						flag7 = false
						v54 = v87
						v55 = v88
						v56 = v89
						state = 60
					elseif state == 60 then
						local v87
						v87, v57 = v54(v55, v56)
						v56 = v87

						if v87 ~= nil then
							state = 61
						else
							state = 67
						end
					end
				elseif state <= 120 then
					if state == 61 then
						v58 = v57
						state = 62
					elseif state == 62 then
						v59 = table.find(tbl.Fruits.Primary, v58.Name)

						if v58.OnSale then
							state = 63
						else
							state = 60
						end
					elseif state == 63 then
						if v59 then
							state = 64
						else
							state = 60
						end
					elseif state == 64 then
						if not (v59 < huge) then
							state = 60
						else
							state = 65
						end
					elseif state == 65 then
						if not (v58.Price <= localPlayer2.Data.Beli.Value) then
							state = 60
						else
							state = 66
						end
					elseif state == 66 then
						flag7 = true
						huge = v59
						local v87
						v87, v60 = v54(v55, v56)
						v56 = v87

						if v87 ~= nil then
							state = 86
						else
							state = 67
						end
					elseif state == 67 then
						v61 = tbl.Fruits.Primary[huge]
						flag6 = nil

						if v61 then
							state = 68
						else
							state = 85
						end
					elseif state == 68 then
						printf("Primary Fruit", v61)

						if flag7 then
							state = 82
						else
							state = 69
						end
					elseif state == 69 then
						v62 = ReturnToNameFruit(v61)

						if ItemCheck(v62, true) then
							state = 74
						else
							state = 70
						end
					elseif state == 70 then
						now2 = tick()

						if tbl10[v61] then
							state = 71
						else
							state = 74
						end
					elseif state == 71 then
						if UnStoreFruit(v61) then
							state = 72
						else
							state = 74
						end
					elseif state == 72 then
						task.wait()

						if ItemCheck(v62, true) then
							state = 74
						else
							state = 73
						end
					elseif state == 73 then
						if tick() - now2 > 10 then
							state = 74
						else
							state = 72
						end
					elseif state == 74 then
						if ItemCheck(v62, true) then
							state = 75
						else
							state = 83
						end
					elseif state == 75 then
						n20 = n18 // n16
						v63 = localPlayer2.Character:FindFirstChild(v62)
						n21 = n19 - 210791814

						if v63 then
							state = 77
						else
							state = 76
						end
					elseif state == 76 then
						v63 = localPlayer2.Backpack:FindFirstChild(v62)
						state = 77
					elseif state == 77 then
						ForceWeapon = v62
						Equip(v62)

						if v63.EatRemote:InvokeServer("Eat") then
							state = 78
						else
							state = 81
						end
					elseif state == 78 then
						task.wait()

						if localPlayer2.Data.DevilFruit.Value == v61 then
							state = 80
						else
							state = 79
						end
					elseif state == 79 then
						if not v63.Parent then
							state = 80
						else
							state = 78
						end
					elseif state == 80 then
						wait(1)
						state = 81
					elseif state == 81 then
						ForceWeapon = nil
						n19 = n21 + 210791814
						n18 = n20 + 465491964
						state = 83
					elseif state == 82 then
						Invoke("CommF_", "PurchaseRawFruit", v61)
						state = 83
					elseif state == 83 then
						flag6 = nil

						if huge ~= math.huge then
							state = 84
						else
							state = 85
						end
					elseif state == 84 then
						flag6 = true
						state = 85
					elseif state == 85 then
						n17 = n19 - 341377019
						state = 88
					elseif state == 86 then
						v58 = v60
						state = 62
					elseif state == 87 then
						v47 = v52
						v48 = v53
						state = 50
					elseif state == 88 then
						flag8 = localPlayer2.Data.DevilFruit.Value == ""

						if flag8 then
							state = 95
						else
							state = 89
						end
					elseif state == 89 then
						flag8 = localPlayer2.Data.DevilFruit.Value == nil
						n18 = bit32.band(n18, n17) - 4132289894

						if flag8 then
							state = 95
						else
							state = 90
						end
					elseif state == 90 then
						flag8 = not flag6

						if flag6 then
							state = 93
						else
							state = 91
						end
					elseif state == 91 then
						flag8 = type(tbl.Fruits.Normal) == "table"

						if flag8 then
							state = 92
						else
							state = 93
						end
					elseif state == 92 then
						flag8 = not table.find(tbl.Fruits.Primary, localPlayer2.Data.DevilFruit.Value)
						n17 = n17 + n18 - 465491967

						if flag8 then
							state = 94
						else
							state = 95
						end
					elseif state == 93 then
						if flag8 then
							state = 94
						else
							state = 95
						end
					elseif state == 94 then
						n16 = n16 + n17 - 307010917

						if not table.find(tbl.Fruits.Normal, localPlayer2.Data.DevilFruit.Value) then
							state = 96
						else
							state = 134
						end
					elseif state == 95 then
						if flag8 then
							state = 96
						else
							state = 134
						end
					elseif state == 96 then
						local v87, v88, v89 = pairs(tbl.Fruits.Normal)
						huge2 = math.huge
						v64 = v87
						v65 = v88
						v66 = v89
						state = 97
					elseif state == 97 then
						v67, v68 = v64(v65, v66)
						v66 = v67

						if v67 ~= nil then
							state = 98
						else
							state = 108
						end
					elseif state == 98 then
						v69 = v67
						v70 = v68
						state = 99
					elseif state == 99 then
						v71 = ReturnToNameFruit(v70)

						if tbl10[v70] then
							state = 101
						else
							state = 100
						end
					elseif state == 100 then
						if ItemCheck(v71, true) then
							state = 101
						else
							state = 97
						end
					elseif state == 101 then
						if type(tbl["Lock Fruits"]) ~= "table" then
							state = 106
						else
							state = 102
						end
					elseif state == 102 then
						if table.find(tbl["Lock Fruits"], v70) then
							state = 97
						else
							state = 103
						end
					elseif state == 103 then
						if not (v69 < huge2) then
							state = 97
						else
							state = 104
						end
					elseif state == 104 then
						huge2 = v69
						v72, v73 = v64(v65, v66)
						v66 = v72

						if v72 ~= nil then
							state = 105
						else
							state = 108
						end
					elseif state == 105 then
						v69 = v72
						v70 = v73
						state = 99
					elseif state == 106 then
						if not (v69 < huge2) then
							state = 97
						else
							state = 107
						end
					elseif state == 107 then
						huge2 = v69
						v74, v75 = v64(v65, v66)
						v66 = v74

						if v74 ~= nil then
							state = 136
						else
							state = 108
						end
					elseif state == 108 then
						local v87, v88, v89 = pairs(tbl17)
						flag9 = false
						v76 = v87
						v77 = v88
						v78 = v89
						state = 109
					elseif state == 109 then
						local v87
						v87, v79 = v76(v77, v78)
						v78 = v87

						if v87 ~= nil then
							state = 110
						else
							state = 116
						end
					elseif state == 110 then
						v80 = v79
						state = 111
					elseif state == 111 then
						v81 = table.find(tbl.Fruits.Normal, v80.Name)

						if v80.OnSale then
							state = 112
						else
							state = 109
						end
					elseif state == 112 then
						if v81 then
							state = 113
						else
							state = 109
						end
					elseif state == 113 then
						if not (v81 < huge2) then
							state = 109
						else
							state = 114
						end
					elseif state == 114 then
						if not (v80.Price <= localPlayer2.Data.Beli.Value) then
							state = 109
						else
							state = 115
						end
					elseif state == 115 then
						flag9 = true
						huge2 = v81
						local v87
						v87, v82 = v76(v77, v78)
						v78 = v87

						if v87 ~= nil then
							state = 135
						else
							state = 116
						end
					elseif state == 116 then
						n22 = n17 - 14467561
						n23 = n16 // n18
						v83 = tbl.Fruits.Normal[huge2]

						if v83 then
							state = 117
						else
							state = 133
						end
					elseif state == 117 then
						printf("Normal Fruit", v83)
						v84 = ReturnToNameFruit(v83)
						local v87 = ItemCheck(v84, true)
						v85 = bit32.band(n18, n22)

						if v87 then
							state = 122
						else
							state = 118
						end
					elseif state == 118 then
						now3 = tick()

						if tbl10[v83] then
							state = 119
						else
							state = 122
						end
					elseif state == 119 then
						if UnStoreFruit(v83) then
							state = 120
						else
							state = 122
						end
					elseif state == 120 then
						task.wait()

						if ItemCheck(v84, true) then
							state = 122
						else
							state = 121
						end
					end
				else
					if state == 121 then
						if tick() - now3 > 10 then
							state = 122
						else
							state = 120
						end
					elseif state == 122 then
						n24 = n22 + v85

						if ItemCheck(v84, true) then
							state = 125
						else
							state = 123
						end
					elseif state == 123 then
						if flag9 then
							state = 124
						else
							state = 132
						end
					elseif state == 124 then
						Invoke("CommF_", "PurchaseRawFruit", v83)
						state = 132
					elseif state == 125 then
						v86 = localPlayer2.Character:FindFirstChild(v84)

						if v86 then
							state = 127
						else
							state = 126
						end
					elseif state == 126 then
						v86 = localPlayer2.Backpack:FindFirstChild(v84)
						state = 127
					elseif state == 127 then
						ForceWeapon = v84
						Equip(v84)

						if v86.EatRemote:InvokeServer("Eat") then
							state = 128
						else
							state = 131
						end
					elseif state == 128 then
						task.wait()

						if localPlayer2.Data.DevilFruit.Value == v83 then
							state = 130
						else
							state = 129
						end
					elseif state == 129 then
						if not v86.Parent then
							state = 130
						else
							state = 128
						end
					elseif state == 130 then
						wait(1)
						state = 131
					elseif state == 131 then
						n23 *= n24
						ForceWeapon = nil
						state = 132
					elseif state == 132 then
						n22 = n24 - 288281468
						n18 = bit32.bxor(v85, 177210499)
						state = 133
					elseif state == 133 then
						n17 = n22 + 14467561
						n16 = n23 + 146462639
						state = 134
					elseif state == 134 then
						state = 137
					elseif state == 135 then
						v80 = v82
						state = 111
					elseif state == 136 then
						v69 = v74
						v70 = v75
						state = 99
					elseif state == 137 then
						state = 138
					elseif state == 138 then
						if localPlayer2.Character:FindFirstChild("Black Leg") then
							state = 139
						else
							state = 141
						end
					elseif state == 139 then
						if not (localPlayer2.Character["Black Leg"].Level.Value >= 150) then
							state = 141
						else
							state = 140
						end
					elseif state == 140 then
						VirtualInputManager:SendKeyEvent(true, "V", false, game)
						wait(0.1)
						VirtualInputManager:SendKeyEvent(false, "V", false, game)
						return
					elseif state == 141 then
						return
					end
				end
			end
		end)

		flag4 = true

		if not ok then
			printf("Variables 1", result)
		end
	end
end)

repeat
	task.wait()
until flag4

local v39 = print
local v40 = bit32.bxor(v37, 173265315)
v39("Init 1 passed")
local n13 = 0
local flag5 = false

local function fn12()
	while true do
		wait()

		local ok, result = pcall(function()
			local state = 1
			local _stateVars = {}

			while true do
				if state <= 60 then
					if state == 1 then
						_stateVars.n14 = 784962878
						_stateVars.n15 = 4024315252
						_stateVars.n16 = 116451956
						tbl9.Unlockables = Invoke("CommF_", "GetUnlockables")

						if tbl9.BlackLeg then
							state = 2
						else
							state = 3
						end
					elseif state == 2 then
						if tbl9.BlackLeg.Bought then
							state = 6
						else
							state = 3
						end
					elseif state == 3 then
						_stateVars.CommF_ = Invoke("CommF_", "BuyBlackLeg", true)
						_stateVars.v41 = _stateVars.n16
						_stateVars.v42 = tbl9
						_stateVars.blackLeg = { Progress = _stateVars.CommF_, Mastery = 0 }
						_stateVars.bought = _stateVars.CommF_ == 1

						if _stateVars.bought then
							state = 5
						else
							state = 4
						end
					elseif state == 4 then
						_stateVars.bought = _stateVars.CommF_ == 2
						state = 5
					elseif state == 5 then
						_stateVars.blackLeg.Bought = _stateVars.bought
						_stateVars.v42.BlackLeg = _stateVars.blackLeg
						_stateVars.n14 = bit32.bxor(_stateVars.v41, 674856778)
						state = 6
					elseif state == 6 then
						if tbl9.Electro then
							state = 7
						else
							state = 8
						end
					elseif state == 7 then
						if tbl9.Electro.Bought then
							state = 19
						else
							state = 8
						end
					elseif state == 8 then
						local v132 = Invoke
						_stateVars.v43 = bit32.bxor(_stateVars.n16, _stateVars.n14)
						_stateVars.CommF_2 = v132("CommF_", "BuyElectro", true)
						_stateVars.v44 = tbl9
						_stateVars.electro = { Progress = _stateVars.CommF_2 }
						local v133 = table.pack(bit32.band(_stateVars.n15, 4294967295))
						local v134 = table.pack(bit32.band(_stateVars.v43, 4294967295))
						local v135 = table.pack(bit32.band(v133[1], 65535))
						local v136 = table.pack(bit32.rshift(v133[1], 16))
						local v137 = table.pack(bit32.band(v134[1], 65535))
						_stateVars.v45 = bit32.band(v135[1] * v137[1] + bit32.lshift(bit32.band(v135[1] * bit32.rshift(v134[1], 16) + v136[1] * v137[1], 65535), 16), 4294967295)
						_stateVars.electro.Mastery = 0
						_stateVars.bought2 = _stateVars.CommF_2 == 1

						if _stateVars.bought2 then
							state = 10
						else
							state = 9
						end
					elseif state == 9 then
						_stateVars.bought2 = _stateVars.CommF_2 == 2
						state = 10
					elseif state == 10 then
						_stateVars.electro.Bought = _stateVars.bought2
						_stateVars.v44.Electro = _stateVars.electro
						_stateVars.v46 = tbl8
						_stateVars.collectLightningBolt = _stateVars.CommF_2 == 0

						if _stateVars.collectLightningBolt then
							state = 11
						else
							state = 12
						end
					elseif state == 11 then
						local lightningBolt = tbl12["Lightning Bolt"]
						local n27 = (155 + bit32.band(_stateVars.CommF_2 // 1, 16383)) % 2871
						_stateVars.collectLightningBolt = not lightningBolt
						state = 12
					elseif state == 12 then
						_stateVars.v46.CollectLightningBolt = _stateVars.collectLightningBolt
						local v132 = ElectroQuestState
						_stateVars.v47 = bit32.lshift(_stateVars.v45, 27)
						_stateVars.flag6 = v132 == 2

						if _stateVars.flag6 then
							state = 14
						else
							state = 13
						end
					elseif state == 13 then
						_stateVars.flag6 = Invoke("CommF_", "ElectroQuestState")
						state = 14
					elseif state == 14 then
						ElectroQuestState = _stateVars.flag6

						if ElectroQuestState ~= 0 then
							state = 16
						else
							state = 15
						end
					elseif state == 15 then
						Invoke("CommF_", "AcceptElectroQuest")
						state = 18
					elseif state == 16 then
						if ElectroQuestState ~= 3 then
							state = 18
						else
							state = 17
						end
					elseif state == 17 then
						local v132 = Invoke
						local v133 = bit32.bxor(_stateVars.v43, _stateVars.n14)
						v132("CommF_", "DeliverLightningBolt")
						_stateVars.v43 = bit32.bxor(v133, 784962878)
						state = 18
					elseif state == 18 then
						_stateVars.n16 = bit32.bxor(_stateVars.v43, 784962878)
						_stateVars.n15 = _stateVars.v47 + 2950573428
						state = 19
					elseif state == 19 then
						if tbl9.FishmanKarate then
							state = 20
						else
							state = 21
						end
					elseif state == 20 then
						if tbl9.FishmanKarate.Bought then
							state = 24
						else
							state = 21
						end
					elseif state == 21 then
						_stateVars.CommF_3 = Invoke("CommF_", "BuyFishmanKarate", true)
						_stateVars.v48 = tbl9
						_stateVars.v49 = bit32.band(_stateVars.n14, _stateVars.n15)
						_stateVars.fishmanKarate = { Progress = _stateVars.CommF_3, Mastery = 0 }
						_stateVars.n17 = _stateVars.n15 // _stateVars.n16
						_stateVars.bought3 = _stateVars.CommF_3 == 1

						if _stateVars.bought3 then
							state = 23
						else
							state = 22
						end
					elseif state == 22 then
						_stateVars.bought3 = _stateVars.CommF_3 == 2
						state = 23
					elseif state == 23 then
						_stateVars.fishmanKarate.Bought = _stateVars.bought3
						_stateVars.v48.FishmanKarate = _stateVars.fishmanKarate
						_stateVars.n14 = bit32.bxor(_stateVars.v49, 102410)
						_stateVars.n15 = bit32.bxor(_stateVars.n17, 4024315222)
						state = 24
					elseif state == 24 then
						if tbl9.DragonClaw then
							state = 25
						else
							state = 26
						end
					elseif state == 25 then
						if tbl9.DragonClaw.Bought then
							state = 29
						else
							state = 26
						end
					elseif state == 26 then
						_stateVars.CommF_4 = Invoke("CommF_", "BlackbeardReward", "DragonClaw", "1")
						_stateVars.v50 = tbl9
						_stateVars.dragonClaw = { Progress = _stateVars.CommF_4, Mastery = 0 }
						_stateVars.bought4 = _stateVars.CommF_4 == 1

						if _stateVars.bought4 then
							state = 28
						else
							state = 27
						end
					elseif state == 27 then
						_stateVars.bought4 = _stateVars.CommF_4 == 2
						state = 28
					elseif state == 28 then
						_stateVars.dragonClaw.Bought = _stateVars.bought4
						_stateVars.v50.DragonClaw = _stateVars.dragonClaw
						state = 29
					elseif state == 29 then
						local superhuman2 = tbl9.Superhuman
						_stateVars.flag7 = not superhuman2

						if superhuman2 then
							state = 31
						else
							state = 30
						end
					elseif state == 30 then
						if _stateVars.flag7 then
							state = 32
						else
							state = 35
						end
					elseif state == 31 then
						local flag19 = not tbl9.Superhuman.Bought
						_stateVars.n16 = bit32.bxor(bit32.bxor(_stateVars.n16, 265102478), 265102478)

						if flag19 then
							state = 32
						else
							state = 35
						end
					elseif state == 32 then
						local v132 = Invoke
						_stateVars.v51 = bit32.bor(_stateVars.n14, _stateVars.n16)
						_stateVars.CommF_5 = v132("CommF_", "BuySuperhuman", true)
						_stateVars.v52 = tbl9
						_stateVars.superhuman = { Progress = _stateVars.CommF_5, Mastery = 0 }
						_stateVars.bought5 = _stateVars.CommF_5 == 1

						if _stateVars.bought5 then
							state = 34
						else
							state = 33
						end
					elseif state == 33 then
						_stateVars.bought5 = _stateVars.CommF_5 == 2
						state = 34
					elseif state == 34 then
						_stateVars.superhuman.Bought = _stateVars.bought5
						_stateVars.v52.Superhuman = _stateVars.superhuman
						_stateVars.n14 = _stateVars.v51 - 3172928
						state = 35
					elseif state == 35 then
						if tbl9.DeathStep then
							state = 36
						else
							state = 37
						end
					elseif state == 36 then
						if tbl9.DeathStep.Bought then
							state = 40
						else
							state = 37
						end
					elseif state == 37 then
						_stateVars.CommF_6 = Invoke("CommF_", "BuyDeathStep", true)
						_stateVars.v53 = bit32.bor(_stateVars.n15, _stateVars.n16)
						_stateVars.v54 = tbl9
						_stateVars.deathStep = { Progress = _stateVars.CommF_6, Mastery = 0 }
						_stateVars.bought6 = _stateVars.CommF_6 == 1

						if _stateVars.bought6 then
							state = 39
						else
							state = 38
						end
					elseif state == 38 then
						_stateVars.bought6 = _stateVars.CommF_6 == 2
						state = 39
					elseif state == 39 then
						_stateVars.deathStep.Bought = _stateVars.bought6
						_stateVars.v54.DeathStep = _stateVars.deathStep
						_stateVars.n15 = bit32.bxor(_stateVars.v53, 2146816)
						state = 40
					elseif state == 40 then
						if tbl9.SharkmanKarate then
							state = 41
						else
							state = 42
						end
					elseif state == 41 then
						if tbl9.SharkmanKarate.Bought then
							state = 45
						else
							state = 42
						end
					elseif state == 42 then
						local v132 = Invoke
						_stateVars.v55 = bit32.band(_stateVars.n14, 3683420846)
						_stateVars.CommF_7 = v132("CommF_", "BuySharkmanKarate", true)
						_stateVars.v56 = tbl9
						_stateVars.sharkmanKarate = { Progress = _stateVars.CommF_7, Mastery = 0 }
						_stateVars.v57 = bit32.bxor(_stateVars.n16, _stateVars.v55)
						_stateVars.bought7 = _stateVars.CommF_7 == 1

						if _stateVars.bought7 then
							state = 44
						else
							state = 43
						end
					elseif state == 43 then
						_stateVars.bought7 = _stateVars.CommF_7 == 2
						state = 44
					elseif state == 44 then
						_stateVars.sharkmanKarate.Bought = _stateVars.bought7
						_stateVars.v56.SharkmanKarate = _stateVars.sharkmanKarate
						_stateVars.n16 = bit32.bxor(_stateVars.v57, 176717870)
						_stateVars.n14 = _stateVars.v55 - 3686722288
						state = 45
					elseif state == 45 then
						if tbl9.ElectricClaw then
							state = 46
						else
							state = 47
						end
					elseif state == 46 then
						if tbl9.ElectricClaw.Bought then
							state = 50
						else
							state = 47
						end
					elseif state == 47 then
						local v132 = Invoke
						_stateVars.v58 = bit32.bxor(_stateVars.n16, _stateVars.n14)
						_stateVars.CommF_8 = v132("CommF_", "BuyElectricClaw", true)
						_stateVars.v59 = tbl9
						_stateVars.electricClaw = {}
						_stateVars.v60 = bit32.rshift(_stateVars.n15, 16)
						_stateVars.electricClaw.Progress = _stateVars.CommF_8
						_stateVars.electricClaw.Mastery = 0
						_stateVars.bought8 = _stateVars.CommF_8 == 1

						if _stateVars.bought8 then
							state = 49
						else
							state = 48
						end
					elseif state == 48 then
						_stateVars.bought8 = _stateVars.CommF_8 == 2
						state = 49
					elseif state == 49 then
						_stateVars.electricClaw.Bought = _stateVars.bought8
						_stateVars.v59.ElectricClaw = _stateVars.electricClaw
						_stateVars.n16 = bit32.bxor(_stateVars.v58, 784962878)
						_stateVars.n15 = bit32.bxor(_stateVars.v60, 4024353450)
						state = 50
					elseif state == 50 then
						if tbl9.DragonTalon then
							state = 51
						else
							state = 52
						end
					elseif state == 51 then
						if tbl9.DragonTalon.Bought then
							state = 55
						else
							state = 52
						end
					elseif state == 52 then
						_stateVars.CommF_9 = Invoke("CommF_", "BuyDragonTalon", true)
						_stateVars.n18 = _stateVars.n14 * 4
						_stateVars.v61 = tbl9
						_stateVars.dragonTalon = { Progress = _stateVars.CommF_9, Mastery = 0 }
						_stateVars.bought9 = _stateVars.CommF_9 == 1

						if _stateVars.bought9 then
							state = 54
						else
							state = 53
						end
					elseif state == 53 then
						_stateVars.bought9 = _stateVars.CommF_9 == 2
						state = 54
					elseif state == 54 then
						_stateVars.dragonTalon.Bought = _stateVars.bought9
						_stateVars.v61.DragonTalon = _stateVars.dragonTalon
						_stateVars.n14 = bit32.bxor(_stateVars.n18, 2515517894)
						state = 55
					elseif state == 55 then
						if tbl9.Godhuman then
							state = 56
						else
							state = 57
						end
					elseif state == 56 then
						_stateVars.n15 = _stateVars.n15 - 1197446382 + 1197446382

						if tbl9.Godhuman.Bought then
							state = 60
						else
							state = 57
						end
					elseif state == 57 then
						_stateVars.CommF_10 = Invoke("CommF_", "BuyGodhuman", true)
						_stateVars.v62 = tbl9
						_stateVars.godhuman = { Progress = _stateVars.CommF_10, Mastery = 0 }
						_stateVars.bought10 = _stateVars.CommF_10 == 1

						if _stateVars.bought10 then
							state = 59
						else
							state = 58
						end
					elseif state == 58 then
						_stateVars.bought10 = _stateVars.CommF_10 == 2
						state = 59
					elseif state == 59 then
						_stateVars.godhuman.Bought = _stateVars.bought10
						_stateVars.v62.Godhuman = _stateVars.godhuman
						state = 60
					elseif state == 60 then
						_stateVars.flag8 = localPlayer2.Data.Level.Value < attribute

						if _stateVars.flag8 then
							state = 61
						else
							state = 63
						end
					end
				elseif state <= 120 then
					if state == 61 then
						_stateVars.flag8 = not exp

						if exp then
							state = 62
						else
							state = 63
						end
					elseif state == 62 then
						_stateVars.flag8 = not exp.Text:find("2x ends in")
						state = 63
					elseif state == 63 then
						local v132, v133, v134 = pairs(workspace:GetChildren())
						_stateVars.v63 = nil
						_stateVars.v64 = v132
						_stateVars.v65 = v133
						_stateVars.v66 = v134
						state = 64
					elseif state == 64 then
						local v132
						v132, _stateVars.v67 = _stateVars.v64(_stateVars.v65, _stateVars.v66)
						_stateVars.v66 = v132

						if v132 ~= nil then
							state = 65
						else
							state = 75
						end
					elseif state == 65 then
						_stateVars.v68 = _stateVars.v67
						state = 66
					elseif state == 66 then
						if _stateVars.v68:IsA("Tool") then
							state = 74
						else
							state = 67
						end
					elseif state == 67 then
						if _stateVars.v68.Name ~= "Fruit " then
							state = 64
						else
							state = 68
						end
					elseif state == 68 then
						if _stateVars.v68:GetAttribute("AttempAt") then
							state = 71
						else
							state = 69
						end
					elseif state == 69 then
						_stateVars.v63 = _stateVars.v68
						local v132
						v132, _stateVars.v69 = _stateVars.v64(_stateVars.v65, _stateVars.v66)
						_stateVars.v66 = v132

						if v132 ~= nil then
							state = 70
						else
							state = 75
						end
					elseif state == 70 then
						_stateVars.v68 = _stateVars.v69
						state = 66
					elseif state == 71 then
						if not (workspace:GetServerTimeNow() - _stateVars.v68:GetAttribute("AttempAt") < 10) then
							state = 64
						else
							state = 72
						end
					elseif state == 72 then
						_stateVars.v63 = _stateVars.v68
						local v132
						v132, _stateVars.v70 = _stateVars.v64(_stateVars.v65, _stateVars.v66)
						_stateVars.v66 = v132

						if v132 ~= nil then
							state = 73
						else
							state = 75
						end
					elseif state == 73 then
						_stateVars.v68 = _stateVars.v70
						state = 66
					elseif state == 74 then
						_stateVars.v63 = _stateVars.v68
						local v132
						v132, _stateVars.v71 = _stateVars.v64(_stateVars.v65, _stateVars.v66)
						_stateVars.v66 = v132

						if v132 ~= nil then
							state = 328
						else
							state = 75
						end
					elseif state == 75 then
						_stateVars.v72 = tbl8

						if _stateVars.v63 then
							state = 76
						else
							state = 78
						end
					elseif state == 76 then
						_stateVars.handle = _stateVars.v63:FindFirstChild("Handle")

						if _stateVars.handle then
							state = 78
						else
							state = 77
						end
					elseif state == 77 then
						_stateVars.v63 = _stateVars.handle
						state = 78
					elseif state == 78 then
						_stateVars.v72.CollectFruit = _stateVars.v63

						if tbl11.Saber then
							state = 97
						else
							state = 79
						end
					elseif state == 79 then
						if not (localPlayer2.Data.Level.Value >= 200) then
							state = 97
						else
							state = 80
						end
					elseif state == 80 then
						tbl9.ProQuestProgress = Invoke("CommF_", "ProQuestProgress")
						local v132 = tbl9
						_stateVars.v73 = bit32.bxor(_stateVars.n16, 258898704)
						_stateVars.v74 = bit32.bor(_stateVars.n15, _stateVars.n14)
						_stateVars.proQuestProgress = v132.ProQuestProgress
						_stateVars.v75 = tbl8

						if type(_stateVars.proQuestProgress) == "table" and _stateVars.proQuestProgress.Plates then
							state = 81
						else
							state = 96
						end
					elseif state == 81 then
						_stateVars.v76 = table.find(_stateVars.proQuestProgress.Plates, false)

						if _stateVars.v76 then
							state = 95
						else
							state = 82
						end
					elseif state == 82 then
						local usedTorch = _stateVars.proQuestProgress.UsedTorch
						_stateVars.flag9 = not usedTorch

						if usedTorch then
							state = 84
						else
							state = 83
						end
					elseif state == 83 then
						_stateVars.proQuestProgress = _stateVars.flag9
						state = 96
					elseif state == 84 then
						local usedCup = _stateVars.proQuestProgress.UsedCup
						_stateVars.flag10 = not usedCup

						if usedCup then
							state = 86
						else
							state = 85
						end
					elseif state == 85 then
						_stateVars.proQuestProgress = _stateVars.flag10
						state = 96
					elseif state == 86 then
						local talkedSon = _stateVars.proQuestProgress.TalkedSon
						_stateVars.flag11 = not talkedSon

						if talkedSon then
							state = 88
						else
							state = 87
						end
					elseif state == 87 then
						_stateVars.proQuestProgress = _stateVars.flag11
						state = 96
					elseif state == 88 then
						if _stateVars.proQuestProgress.KilledMob then
							state = 91
						else
							state = 89
						end
					elseif state == 89 then
						_stateVars.mobLeader = fn5("Mob Leader")

						if _stateVars.mobLeader then
							state = 90
						else
							state = 91
						end
					elseif state == 90 then
						_stateVars.proQuestProgress = _stateVars.mobLeader
						state = 96
					elseif state == 91 then
						local usedRelic = _stateVars.proQuestProgress.UsedRelic
						_stateVars.flag12 = not usedRelic

						if usedRelic then
							state = 93
						else
							state = 92
						end
					elseif state == 92 then
						_stateVars.proQuestProgress = _stateVars.flag12
						state = 96
					elseif state == 93 then
						local killedShanks = _stateVars.proQuestProgress.KilledShanks
						_stateVars.proQuestProgress = not killedShanks

						if killedShanks then
							state = 96
						else
							state = 94
						end
					elseif state == 94 then
						local v132 = bit32.band(_stateVars.n14, _stateVars.v73)
						_stateVars.proQuestProgress = fn5("Saber Expert")
						_stateVars.n14 = v132 + 641795098
						state = 96
					elseif state == 95 then
						_stateVars.proQuestProgress = _stateVars.v76
						state = 96
					elseif state == 96 then
						_stateVars.v75.Saber = _stateVars.proQuestProgress
						_stateVars.n16 = bit32.bxor(_stateVars.v73, 258898704)
						_stateVars.n15 = _stateVars.v74 + 4294864886
						state = 97
					elseif state == 97 then
						if tbl11["Pole (1st Form)"] then
							state = 100
						else
							state = 98
						end
					elseif state == 98 then
						if not (localPlayer2.Data.Level.Value >= 200) then
							state = 100
						else
							state = 99
						end
					elseif state == 99 then
						tbl8["Pole (1st Form)"] = fn5("Thunder God")
						state = 100
					elseif state == 100 then
						_stateVars.v77 = bit32.band(_stateVars.n15, _stateVars.n16)

						if tbl9.OpenLibrary then
							state = 102
						else
							state = 101
						end
					elseif state == 101 then
						tbl9.OpenLibrary = Invoke("CommF_", "OpenLibrary")
						state = 102
					elseif state == 102 then
						local v132 = tbl9
						_stateVars.v78 = bit32.bxor(_stateVars.n16, _stateVars.v77)
						v132.BartiloQuestProgress = Invoke("CommF_", "BartiloQuestProgress", "Bartilo")
						_stateVars.v79 = tbl8
						_stateVars.bartiloQuestProgress = tbl9.BartiloQuestProgress

						if _stateVars.bartiloQuestProgress then
							state = 103
						else
							state = 109
						end
					elseif state == 103 then
						if tbl9.BartiloQuestProgress ~= 0 then
							state = 106
						else
							state = 104
						end
					elseif state == 104 then
						_stateVars.bartiloQuestProgress = not v38

						if v38 then
							state = 105
						else
							state = 109
						end
					elseif state == 105 then
						_stateVars.bartiloQuestProgress = v38.InternalQuestName == "BartiloQuest"
						_stateVars.n14 = _stateVars.n14 // _stateVars.v77 + 784962872

						if _stateVars.bartiloQuestProgress then
							state = 109
						else
							state = 106
						end
					elseif state == 106 then
						if tbl9.BartiloQuestProgress ~= 1 then
							state = 108
						else
							state = 107
						end
					elseif state == 107 then
						_stateVars.bartiloQuestProgress = fn5("Jeremy")

						if _stateVars.bartiloQuestProgress then
							state = 109
						else
							state = 108
						end
					elseif state == 108 then
						_stateVars.bartiloQuestProgress = tbl9.BartiloQuestProgress == 2
						state = 109
					elseif state == 109 then
						_stateVars.v79.Bartilo = _stateVars.bartiloQuestProgress
						tbl8.Factory = fn5("Core")
						_stateVars.v80 = tbl8
						local v132 = table.pack(bit32.band(_stateVars.v77, 4294967295))
						local v133 = table.pack(bit32.band(_stateVars.v78, 4294967295))
						local v134 = table.pack(bit32.band(v132[1], 65535))
						local v135 = table.pack(bit32.rshift(v132[1], 16))
						local v136 = table.pack(bit32.band(v133[1], 65535))
						_stateVars.v81 = bit32.band(v134[1] * v136[1] + bit32.lshift(bit32.band(v134[1] * bit32.rshift(v133[1], 16) + v135[1] * v136[1], 65535), 16), 4294967295)
						local openLibrary = tbl9.OpenLibrary
						_stateVars.flag13 = not openLibrary

						if openLibrary then
							state = 111
						else
							state = 110
						end
					elseif state == 110 then
						_stateVars.flag13 = fn5("Awakened Ice Admiral")
						state = 111
					elseif state == 111 then
						_stateVars.v80["Awakened Ice Admiral"] = _stateVars.flag13
						_stateVars.v82 = tbl8
						_stateVars.sharkmanKarate2 = tbl9.SharkmanKarate

						if _stateVars.sharkmanKarate2 then
							state = 112
						else
							state = 114
						end
					elseif state == 112 then
						_stateVars.sharkmanKarate2 = type(tbl9.SharkmanKarate.Progress) == "string"
						_stateVars.n14 = bit32.bxor(_stateVars.n14 + _stateVars.v78, 2343424)

						if _stateVars.sharkmanKarate2 then
							state = 113
						else
							state = 114
						end
					elseif state == 113 then
						_stateVars.sharkmanKarate2 = fn5("Tide Keeper")
						state = 114
					elseif state == 114 then
						_stateVars.v82["Tide Keeper"] = _stateVars.sharkmanKarate2
						tbl9.Alchemist = Invoke("CommF_", "Alchemist", "1")
						_stateVars.v83 = tbl8
						_stateVars.alchemist = tbl9.Alchemist
						_stateVars.v84 = bit32.bxor(_stateVars.v78, _stateVars.v81)

						if _stateVars.alchemist then
							state = 115
						else
							state = 120
						end
					elseif state == 115 then
						_stateVars.alchemist = tbl9.Alchemist == 0

						if _stateVars.alchemist then
							state = 120
						else
							state = 116
						end
					elseif state == 116 then
						_stateVars.alchemist = tbl9.Alchemist == 1

						if _stateVars.alchemist then
							state = 117
						else
							state = 120
						end
					elseif state == 117 then
						if ItemCheck("Flower 1", true) then
							state = 119
						else
							state = 118
						end
					elseif state == 118 then
						_stateVars.alchemist = IsNight()

						if _stateVars.alchemist then
							state = 120
						else
							state = 119
						end
					elseif state == 119 then
						_stateVars.alchemist = not ItemCheck("Flower 2", true)
						state = 120
					elseif state == 120 then
						_stateVars.v83.EvoRaceV2 = _stateVars.alchemist
						_stateVars.n19 = _stateVars.v81 // _stateVars.v84

						if tbl9.Alchemist == 2 then
							state = 121
						else
							state = 123
						end
					end
				elseif state <= 180 then
					if state == 121 then
						if not (localPlayer2.Data.Beli.Value >= 500000) then
							state = 123
						else
							state = 122
						end
					elseif state == 122 then
						Invoke("CommF_", "Alchemist", "3")
						state = 123
					elseif state == 123 then
						_stateVars.v85 = tbl8
						_stateVars.flag14 = tbl9.TalkTrevor ~= 0

						if _stateVars.flag14 then
							state = 124
						else
							state = 125
						end
					elseif state == 124 then
						local v132 = GetHighValueFruit
						local v133 = bit32.bor(_stateVars.n19, 198433069)
						_stateVars.flag14 = v132()
						_stateVars.n19 = v133 + 4096534228
						state = 125
					elseif state == 125 then
						_stateVars.v85["Complete Trevor"] = _stateVars.flag14
						_stateVars.v86 = tbl8
						_stateVars.flag15 = tbl9.TalkTrevor == 0
						_stateVars.v87 = bit32.bxor(_stateVars.v84, 3514527983)

						if _stateVars.flag15 then
							state = 126
						else
							state = 127
						end
					elseif state == 126 then
						_stateVars.flag15 = fn5("Don Swan")
						state = 127
					elseif state == 127 then
						_stateVars.v86["Don Swan"] = _stateVars.flag15
						tbl9.ZQuestProgress = Invoke("CommF_", "ZQuestProgress", "Check")
						_stateVars.v88 = tbl8
						_stateVars.flag16 = localPlayer2.Data.Level.Value >= 1500

						if _stateVars.flag16 then
							state = 128
						else
							state = 131
						end
					elseif state == 128 then
						if tbl8["Don Swan"] then
							state = 129
						else
							state = 130
						end
					elseif state == 129 then
						local zQuestProgress = tbl9.ZQuestProgress
						_stateVars.flag16 = not zQuestProgress

						if zQuestProgress then
							state = 130
						else
							state = 131
						end
					elseif state == 130 then
						local v132 = type
						local zQuestProgress = tbl9.ZQuestProgress
						local v133 = bit32.bxor(_stateVars.v87, _stateVars.n14)
						_stateVars.flag16 = v132(zQuestProgress) == "number"
						_stateVars.v87 = bit32.bxor(v133, 784962878)
						_stateVars.n14 = _stateVars.n19 + 784962877
						state = 131
					elseif state == 131 then
						_stateVars.v88["Zou Quest"] = _stateVars.flag16
						_stateVars.v89 = bit32.bxor(_stateVars.v87, 445427867)
						_stateVars.v90 = tbl9
						_stateVars.n20 = _stateVars.n19 - 4180662157 - _stateVars.v89
						_stateVars.mirrorFractal = tbl12["Mirror Fractal"]

						if _stateVars.mirrorFractal then
							state = 132
						else
							state = 135
						end
					elseif state == 132 then
						_stateVars.mirrorFractal = tbl9.Wenlocktoad

						if _stateVars.mirrorFractal then
							state = 133
						else
							state = 135
						end
					elseif state == 133 then
						_stateVars.mirrorFractal = tbl9.Wenlocktoad == -2

						if _stateVars.mirrorFractal then
							state = 134
						else
							state = 135
						end
					elseif state == 134 then
						_stateVars.mirrorFractal = Invoke("CommF_", "RaceV4Progress", "Check")
						state = 135
					elseif state == 135 then
						_stateVars.v90.RaceV4Progress = _stateVars.mirrorFractal

						if tbl9.TempleLever then
							state = 137
						else
							state = 136
						end
					elseif state == 136 then
						local v132 = tbl9
						local CommF_12 = Invoke("CommF_", "CheckTempleDoor")
						local v133 = table.pack(bit32.band(_stateVars.n14, 4294967295))
						local v134 = table.pack(bit32.band(v133[1], 65535))
						local v135 = bit32.band(v134[1] * 54380 + bit32.lshift(bit32.band(v134[1] * 0 + bit32.rshift(v133[1], 16) * 54380, 65535), 16), 4294967295)
						v132.TempleLever = CommF_12
						_stateVars.n14 = v135 - 2111355114
						state = 137
					elseif state == 137 then
						tbl9["Pirate Raid"] = IsPirateRaid()

						if tbl9.Summoners then
							state = 139
						else
							state = 138
						end
					elseif state == 138 then
						tbl9.Summoners = {}
						state = 139
					elseif state == 139 then
						_stateVars.boatCastle = obj["Boat Castle"]

						if _stateVars.boatCastle then
							state = 140
						else
							state = 151
						end
					elseif state == 140 then
						if _stateVars.boatCastle:FindFirstChild("Summoner") then
							state = 142
						else
							state = 141
						end
					elseif state == 141 then
						state = 151
					elseif state == 142 then
						_stateVars.circle = _stateVars.boatCastle.Summoner:FindFirstChild("Circle")

						if _stateVars.circle then
							state = 143
						else
							state = 151
						end
					elseif state == 143 then
						if #_stateVars.circle:GetChildren() ~= 4 then
							state = 151
						else
							state = 144
						end
					elseif state == 144 then
						_stateVars.v91, _stateVars.v92, _stateVars.v93 = pairs(_stateVars.circle:GetChildren())
						state = 145
					elseif state == 145 then
						local v132
						v132, _stateVars.v94 = _stateVars.v91(_stateVars.v92, _stateVars.v93)
						_stateVars.v93 = v132

						if v132 ~= nil then
							state = 146
						else
							state = 149
						end
					elseif state == 146 then
						_stateVars.v95 = _stateVars.v94
						state = 147
					elseif state == 147 then
						if _stateVars.v95:IsA("Part") then
							state = 148
						else
							state = 145
						end
					elseif state == 148 then
						local v132 = tbl9
						local v133 = bit32.bxor(_stateVars.v89, _stateVars.n14)
						local skinInfo = getIdFromColorSetValues(_stateVars.v95.Color)
						if skinInfo and skinInfo.Index then
							v132.Summoners[skinInfo.Index.StorageKey] = _stateVars.v95
						end
						_stateVars.v89 = bit32.bxor(v133, 784962878)
						local v134
						v134, _stateVars.v96 = _stateVars.v91(_stateVars.v92, _stateVars.v93)
						_stateVars.v93 = v134

						if v134 ~= nil then
							state = 150
						else
							state = 149
						end
					elseif state == 149 then
						state = 151
					elseif state == 150 then
						_stateVars.v95 = _stateVars.v96
						state = 147
					elseif state == 151 then
						_stateVars.v97, _stateVars.v98, _stateVars.v99 = pairs(tbl9.Summoners)
						state = 152
					elseif state == 152 then
						_stateVars.v100, _stateVars.v101 = _stateVars.v97(_stateVars.v98, _stateVars.v99)
						_stateVars.v99 = _stateVars.v100

						if _stateVars.v100 ~= nil then
							state = 153
						else
							state = 162
						end
					elseif state == 153 then
						_stateVars.v102 = _stateVars.v100
						_stateVars.v103 = _stateVars.v101
						state = 154
					elseif state == 154 then
						if _stateVars.v103.Parent then
							state = 152
						else
							state = 155
						end
					elseif state == 155 then
						if _stateVars.v103:FindFirstChild("Part") then
							state = 158
						else
							state = 156
						end
					elseif state == 156 then
						tbl9.Summoners[_stateVars.v102] = nil
						_stateVars.v104, _stateVars.v105 = _stateVars.v97(_stateVars.v98, _stateVars.v99)
						_stateVars.v99 = _stateVars.v104

						if _stateVars.v104 ~= nil then
							state = 157
						else
							state = 162
						end
					elseif state == 157 then
						_stateVars.v102 = _stateVars.v104
						_stateVars.v103 = _stateVars.v105
						state = 154
					elseif state == 158 then
						if _stateVars.v103.Part.Color ~= Color3.new(0, 1, 0) then
							state = 161
						else
							state = 159
						end
					elseif state == 159 then
						_stateVars.v106, _stateVars.v107 = _stateVars.v97(_stateVars.v98, _stateVars.v99)
						_stateVars.v99 = _stateVars.v106

						if _stateVars.v106 ~= nil then
							state = 160
						else
							state = 162
						end
					elseif state == 160 then
						_stateVars.v102 = _stateVars.v106
						_stateVars.v103 = _stateVars.v107
						state = 154
					elseif state == 161 then
						tbl9.Summoners[_stateVars.v102] = nil
						_stateVars.v108, _stateVars.v109 = _stateVars.v97(_stateVars.v98, _stateVars.v99)
						_stateVars.v99 = _stateVars.v108

						if _stateVars.v108 ~= nil then
							state = 327
						else
							state = 162
						end
					elseif state == 162 then
						_stateVars.v110 = tbl8
						local v132 = fn5
						_stateVars.indra = fn5("rip_indra True Form")

						if _stateVars.indra then
							state = 180
						else
							state = 163
						end
					elseif state == 163 then
						_stateVars.indra = ItemCheck("God's Chalice", true)

						if _stateVars.indra then
							state = 164
						else
							state = 169
						end
					elseif state == 164 then
						if tbl9.Summoners["Winter Sky"] then
							state = 165
						else
							state = 167
						end
					elseif state == 165 then
						local summoners = tbl9.Summoners
						local v132 = bit32.bxor(_stateVars.v89, _stateVars.n14)
						local winterSky = summoners["Winter Sky"]
						local v133 = table.pack(bit32.band(_stateVars.n20, 4294967295))
						local v134 = table.pack(bit32.band(v132, 4294967295))
						local v135 = table.pack(bit32.band(v133[1], 65535))
						local v136 = table.pack(bit32.rshift(v133[1], 16))
						local v137 = table.pack(bit32.band(v134[1], 65535))
						local v138 = bit32.band(v135[1] * v137[1] + bit32.lshift(bit32.band(v135[1] * bit32.rshift(v134[1], 16) + v136[1] * v137[1], 65535), 16), 4294967295)
						local part = winterSky:FindFirstChild("Part")
						_stateVars.v89 = bit32.bxor(v132, 784962878)
						_stateVars.n20 = v138 - 2221583872

						if part then
							state = 166
						else
							state = 167
						end
					elseif state == 166 then
						_stateVars.indra = tbl9.Summoners["Winter Sky"].Part.Color == Color3.new(0, 1, 0)

						if _stateVars.indra then
							state = 169
						else
							state = 167
						end
					elseif state == 167 then
						_stateVars.indra = type(tbl16) == "table"

						if _stateVars.indra then
							state = 168
						else
							state = 169
						end
					elseif state == 168 then
						_stateVars.indra = tbl16["Winter Sky"]

						if _stateVars.indra then
							state = 170
						else
							state = 180
						end
					elseif state == 169 then
						if _stateVars.indra then
							state = 170
						else
							state = 180
						end
					elseif state == 170 then
						if tbl9.Summoners["Pure Red"] then
							state = 171
						else
							state = 173
						end
					elseif state == 171 then
						if tbl9.Summoners["Pure Red"]:FindFirstChild("Part") then
							state = 172
						else
							state = 173
						end
					elseif state == 172 then
						local part = tbl9.Summoners["Pure Red"].Part
						local v132 = table.pack(bit32.band(_stateVars.n14, 4294967295))
						local v133 = table.pack(bit32.band(v132[1], 65535))
						local flag19 = part.Color == Color3.new(0, 1, 0)
						_stateVars.n14 = bit32.band(v133[1] * 64207 + bit32.lshift(bit32.band(v133[1] * 0 + bit32.rshift(v132[1], 16) * 64207, 65535), 16), 4294967295) + 2114673692

						if flag19 then
							state = 175
						else
							state = 173
						end
					elseif state == 173 then
						_stateVars.indra = type(tbl16) == "table"

						if _stateVars.indra then
							state = 174
						else
							state = 180
						end
					elseif state == 174 then
						_stateVars.indra = tbl16["Pure Red"]
						_stateVars.n20 = bit32.rshift(_stateVars.n20, 21) + 4292818434

						if _stateVars.indra then
							state = 175
						else
							state = 180
						end
					elseif state == 175 then
						if tbl9.Summoners["Snow White"] then
							state = 176
						else
							state = 178
						end
					elseif state == 176 then
						if tbl9.Summoners["Snow White"]:FindFirstChild("Part") then
							state = 177
						else
							state = 178
						end
					elseif state == 177 then
						_stateVars.indra = tbl9.Summoners["Snow White"].Part.Color == Color3.new(0, 1, 0)

						if _stateVars.indra then
							state = 180
						else
							state = 178
						end
					elseif state == 178 then
						_stateVars.indra = type(tbl16) == "table"

						if _stateVars.indra then
							state = 179
						else
							state = 180
						end
					elseif state == 179 then
						_stateVars.indra = tbl16["Snow White"]
						state = 180
					elseif state == 180 then
						_stateVars.v110.Indra = _stateVars.indra
						tbl9.EliteHunter = Invoke("CommF_", "EliteHunter", "Progress")
						_stateVars.v111 = tbl9
						_stateVars.Deandre = fn5("Deandre")

						if _stateVars.Deandre then
							state = 183
						else
							state = 181
						end
					end
				elseif state <= 240 then
					if state == 181 then
						local v132 = bit32.band(_stateVars.n14, 427190189)
						_stateVars.Deandre = fn5("Urban")
						_stateVars.n14 = v132 - 3648417774

						if _stateVars.Deandre then
							state = 183
						else
							state = 182
						end
					elseif state == 182 then
						_stateVars.Deandre = fn5("Diablo")
						state = 183
					elseif state == 183 then
						_stateVars.v111["Elite Boss"] = _stateVars.Deandre
						_stateVars.v112 = tbl8
						_stateVars.eliteBoss = tbl9["Elite Boss"]

						if _stateVars.eliteBoss then
							state = 184
						else
							state = 192
						end
					elseif state == 184 then
						_stateVars.eliteBoss = tbl9.EliteHunter < 30
						_stateVars.v113 = _stateVars.n20

						if _stateVars.eliteBoss then
							state = 187
						else
							state = 185
						end
					elseif state == 185 then
						local yama = tbl11.Yama
						_stateVars.eliteBoss = not yama

						if yama then
							state = 186
						else
							state = 187
						end
					elseif state == 186 then
						_stateVars.eliteBoss = not tbl11.Tushita
						_stateVars.v89 = bit32.bxor(bit32.bxor(_stateVars.v89, _stateVars.v113), 4292820480)

						if _stateVars.eliteBoss then
							state = 189
						else
							state = 188
						end
					elseif state == 187 then
						if _stateVars.eliteBoss then
							state = 189
						else
							state = 188
						end
					elseif state == 188 then
						_stateVars.eliteBoss = not tbl12["Mirror Fractal"]
						state = 189
					elseif state == 189 then
						_stateVars.n14 = _stateVars.v113 + 787109694

						if _stateVars.eliteBoss then
							state = 190
						else
							state = 192
						end
					elseif state == 190 then
						_stateVars.eliteBoss = GetDistance(tbl9["Elite Boss"].HumanoidRootPart) < 5000

						if _stateVars.eliteBoss then
							state = 192
						else
							state = 191
						end
					elseif state == 191 then
						_stateVars.eliteBoss = localPlayer2.Data.Level.Value >= attribute
						_stateVars.n20 = bit32.bxor(_stateVars.n20 + _stateVars.v89, 4178515572)
						state = 192
					elseif state == 192 then
						_stateVars.v112.EliteHunter = _stateVars.eliteBoss
						tbl8["Cake Queen"] = fn5("Cake Queen")
						_stateVars.v114 = tbl8
						_stateVars.soulReaper = fn5("Soul Reaper")

						if _stateVars.soulReaper then
							state = 194
						else
							state = 193
						end
					elseif state == 193 then
						_stateVars.soulReaper = ItemCheck("Hallow Essence", true)
						_stateVars.v89 = bit32.bxor(bit32.bxor(_stateVars.v89, _stateVars.n20), 4292820480)
						state = 194
					elseif state == 194 then
						_stateVars.v114["Hallow Scythe"] = _stateVars.soulReaper

						if type(tbl9.TushitaProgress) == "table" then
							state = 195
						else
							state = 196
						end
					elseif state == 195 then
						if tbl9.TushitaProgress.KilledLongma then
							state = 197
						else
							state = 196
						end
					elseif state == 196 then
						tbl9.TushitaProgress = Invoke("CommF_", "TushitaProgress")
						state = 197
					elseif state == 197 then
						_stateVars.v115 = tbl8
						local tushita2 = tbl11.Tushita
						_stateVars.tushita = not tushita2

						if tushita2 then
							state = 203
						else
							state = 198
						end
					elseif state == 198 then
						_stateVars.tushita = tbl9.TushitaProgress
						_stateVars.n20 = _stateVars.n20 // 21 + 4088400458

						if type(_stateVars.tushita) == "table" then
							state = 199
						else
							state = 203
						end
					elseif state == 199 then
						local killedLongma = tbl9.TushitaProgress.KilledLongma
						_stateVars.tushita = not killedLongma

						if killedLongma then
							state = 203
						else
							state = 200
						end
					elseif state == 200 then
						if tbl9.TushitaProgress.OpenedDoor then
							state = 201
						else
							state = 202
						end
					elseif state == 201 then
						_stateVars.tushita = fn5("Longma")
						_stateVars.n14 = bit32.bxor(_stateVars.n14, _stateVars.n20) + 1572006400

						if _stateVars.tushita then
							state = 203
						else
							state = 202
						end
					elseif state == 202 then
						_stateVars.tushita = tbl8.Indra
						state = 203
					elseif state == 203 then
						_stateVars.v115.Tushita = _stateVars.tushita

						if tbl11["Cursed Dual Katana"] then
							state = 204
						else
							state = 206
						end
					elseif state == 204 then
						if type(tbl9.CDKQuest) == "table" then
							state = 205
						else
							state = 206
						end
					elseif state == 205 then
						if tbl9.CDKQuest.Finished then
							state = 242
						else
							state = 206
						end
					elseif state == 206 then
						if tbl11.Tushita then
							state = 207
						else
							state = 242
						end
					elseif state == 207 then
						if tbl11.Yama then
							state = 208
						else
							state = 242
						end
					elseif state == 208 then
						local mastery = tbl11.Tushita.Mastery
						_stateVars.v116 = bit32.bxor(_stateVars.v89, _stateVars.n14)
						_stateVars.n21 = bit32.band(_stateVars.n20, _stateVars.n14)

						if not (mastery >= 350) then
							state = 241
						else
							state = 209
						end
					elseif state == 209 then
						if not (tbl11.Yama.Mastery >= 350) then
							state = 241
						else
							state = 210
						end
					elseif state == 210 then
						tbl9.CDKQuest = Invoke("CommF_", "CDKQuest", "Progress")
						_stateVars.v117 = tbl8
						_stateVars.cdkQuest = tbl9.CDKQuest

						if type(_stateVars.cdkQuest) == "table" then
							state = 211
						else
							state = 240
						end
					elseif state == 211 then
						local finished = tbl9.CDKQuest.Finished
						_stateVars.cdkQuest = not finished

						if finished then
							state = 240
						else
							state = 212
						end
					elseif state == 212 then
						_stateVars.cdkQuest = workspace.DistributedGameTime >= 10
						_stateVars.n14 = bit32.bxor(_stateVars.n21, 33086)

						if _stateVars.cdkQuest then
							state = 213
						else
							state = 240
						end
					elseif state == 213 then
						_stateVars.cdkQuest = tbl9.CDKQuest.Evil == 0

						if _stateVars.cdkQuest then
							state = 240
						else
							state = 214
						end
					elseif state == 214 then
						_stateVars.cdkQuest = tbl9.CDKQuest.Evil == 1

						if _stateVars.cdkQuest then
							state = 240
						else
							state = 215
						end
					elseif state == 215 then
						local cdkQuest2 = tbl9.CDKQuest
						_stateVars.v118 = bit32.bxor(_stateVars.v116, _stateVars.n21)
						_stateVars.cdkQuest = cdkQuest2.Evil == 2

						if _stateVars.cdkQuest then
							state = 216
						else
							state = 217
						end
					elseif state == 216 then
						_stateVars.cdkQuest = tbl8["Hallow Scythe"]
						state = 217
					elseif state == 217 then
						_stateVars.v116 = bit32.bxor(_stateVars.v118, 784929792)

						if _stateVars.cdkQuest then
							state = 240
						else
							state = 218
						end
					elseif state == 218 then
						local evil = tbl9.CDKQuest.Evil
						local v132 = table.pack(bit32.band(_stateVars.n21, 4294967295))
						local v133 = table.pack(bit32.band(_stateVars.n14, 4294967295))
						local v134 = table.pack(bit32.band(v132[1], 65535))
						local v135 = table.pack(bit32.rshift(v132[1], 16))
						local v136 = table.pack(bit32.band(v133[1], 65535))
						_stateVars.cdkQuest = evil == 3
						_stateVars.n21 = bit32.bxor(bit32.band(v134[1] * v136[1] + bit32.lshift(bit32.band(v134[1] * bit32.rshift(v133[1], 16) + v135[1] * v136[1], 65535), 16), 4294967295), 1067437056)

						if _stateVars.cdkQuest then
							state = 240
						else
							state = 219
						end
					elseif state == 219 then
						_stateVars.cdkQuest = tbl9.CDKQuest.Evil == -3

						if _stateVars.cdkQuest then
							state = 240
						else
							state = 220
						end
					elseif state == 220 then
						_stateVars.cdkQuest = tbl9.CDKQuest.Evil == -4

						if _stateVars.cdkQuest then
							state = 240
						else
							state = 221
						end
					elseif state == 221 then
						if tbl9.CDKQuest.Evil ~= -5 then
							state = 224
						else
							state = 222
						end
					elseif state == 222 then
						_stateVars.cdkQuest = tbl8["Hallow Scythe"]

						if _stateVars.cdkQuest then
							state = 240
						else
							state = 223
						end
					elseif state == 223 then
						_stateVars.cdkQuest = HellDimension()

						if _stateVars.cdkQuest then
							state = 240
						else
							state = 224
						end
					elseif state == 224 then
						_stateVars.cdkQuest = tbl9.CDKQuest.Good == 0

						if _stateVars.cdkQuest then
							state = 240
						else
							state = 225
						end
					elseif state == 225 then
						local cdkQuest2 = tbl9.CDKQuest
						_stateVars.v119 = bit32.lshift(_stateVars.n14, 1)
						_stateVars.cdkQuest = cdkQuest2.Good == 1

						if _stateVars.cdkQuest then
							state = 226
						else
							state = 227
						end
					elseif state == 226 then
						_stateVars.cdkQuest = tbl9["Pirate Raid"]
						state = 227
					elseif state == 227 then
						_stateVars.n14 = _stateVars.v119 + 3510004418

						if _stateVars.cdkQuest then
							state = 240
						else
							state = 228
						end
					elseif state == 228 then
						if tbl9.CDKQuest.Good ~= 2 then
							state = 230
						else
							state = 229
						end
					elseif state == 229 then
						_stateVars.cdkQuest = tbl8["Cake Queen"]

						if _stateVars.cdkQuest then
							state = 240
						else
							state = 230
						end
					elseif state == 230 then
						_stateVars.cdkQuest = tbl9.CDKQuest.Good == 3
						_stateVars.v116 = bit32.bxor(bit32.bxor(_stateVars.v116, 972348082), 972348082)
						_stateVars.n14 = bit32.bxor(_stateVars.n14 // 132, 781396094)

						if _stateVars.cdkQuest then
							state = 240
						else
							state = 231
						end
					elseif state == 231 then
						_stateVars.cdkQuest = tbl9.CDKQuest.Good == -3

						if _stateVars.cdkQuest then
							state = 240
						else
							state = 232
						end
					elseif state == 232 then
						if tbl9.CDKQuest.Good ~= -4 then
							state = 234
						else
							state = 233
						end
					elseif state == 233 then
						_stateVars.cdkQuest = tbl9["Pirate Raid"]

						if _stateVars.cdkQuest then
							state = 240
						else
							state = 234
						end
					elseif state == 234 then
						if tbl9.CDKQuest.Good ~= -5 then
							state = 237
						else
							state = 235
						end
					elseif state == 235 then
						_stateVars.cdkQuest = tbl8["Cake Queen"]

						if _stateVars.cdkQuest then
							state = 240
						else
							state = 236
						end
					elseif state == 236 then
						_stateVars.cdkQuest = HeavenlyDimension()

						if _stateVars.cdkQuest then
							state = 240
						else
							state = 237
						end
					elseif state == 237 then
						local evil = tbl9.CDKQuest.Evil
						_stateVars.v120 = bit32.rshift(_stateVars.n21, 21)
						_stateVars.cdkQuest = evil == 4

						if _stateVars.cdkQuest then
							state = 238
						else
							state = 239
						end
					elseif state == 238 then
						_stateVars.cdkQuest = tbl9.CDKQuest.Good == 4
						state = 239
					elseif state == 239 then
						_stateVars.n21 = _stateVars.v120 - 3510037878
						state = 240
					elseif state == 240 then
						_stateVars.v117["Cursed Dual Katana"] = _stateVars.cdkQuest
						state = 241
					end
				elseif state <= 300 then
					if state == 241 then
						_stateVars.v89 = bit32.bxor(_stateVars.v116, 784962878)
						_stateVars.n20 = _stateVars.n21 - 787076608
						state = 242
					elseif state == 242 then
						_stateVars.CommF_11 = Invoke("CommF_", "CakePrinceSpawner", true)
						tbl9["Cake Prince"] = _stateVars.CommF_11
						_stateVars.v121 = bit32.bxor(_stateVars.v89, _stateVars.n20)
						_stateVars.v122 = tbl9

						if _stateVars.CommF_11 then
							state = 243
						else
							state = 244
						end
					elseif state == 243 then
						_stateVars.CommF_11 = _stateVars.CommF_11:match("%d+")
						state = 244
					elseif state == 244 then
						_stateVars.v122["Cake Prince Amount"] = _stateVars.CommF_11
						_stateVars.n22 = _stateVars.n20 + _stateVars.n14

						if tonumber(tbl9["Cake Prince Amount"]) ~= nil then
							state = 263
						else
							state = 245
						end
					elseif state == 245 then
						_stateVars.v123 = fn5({ "Cake Prince", "Dough King" })
						_stateVars.v124 = tbl8

						if tbl13["Pale Scarf"] then
							state = 246
						else
							state = 247
						end
					elseif state == 246 then
						if tbl11["Spikey Trident"] then
							state = 250
						else
							state = 247
						end
					elseif state == 247 then
						if _stateVars.v123 then
							state = 248
						else
							state = 250
						end
					elseif state == 248 then
						_stateVars.n14 = _stateVars.n14 * 4 + 1940078662

						if _stateVars.v123.Humanoid.Health <= _stateVars.v123.Humanoid.MaxHealth * 0.4 then
							state = 249
						else
							state = 250
						end
					elseif state == 249 then
						_stateVars.flag17 = _stateVars.v123
						state = 258
					elseif state == 250 then
						local mirrorFractal2 = tbl12["Mirror Fractal"]
						_stateVars.flag17 = not mirrorFractal2

						if mirrorFractal2 then
							state = 258
						else
							state = 251
						end
					elseif state == 251 then
						if _stateVars.v123 then
							state = 252
						else
							state = 254
						end
					elseif state == 252 then
						if _stateVars.v123.Name ~= "Dough King" then
							state = 254
						else
							state = 253
						end
					elseif state == 253 then
						_stateVars.flag17 = _stateVars.v123
						state = 258
					elseif state == 254 then
						if ItemCheck("God's Chalice", true) then
							state = 257
						else
							state = 255
						end
					elseif state == 255 then
						_stateVars.flag17 = ItemCheck("Sweet Chalice", true)

						if _stateVars.flag17 then
							state = 256
						else
							state = 258
						end
					elseif state == 256 then
						_stateVars.flag17 = _stateVars.v123
						state = 258
					elseif state == 257 then
						_stateVars.flag17 = _stateVars.v123
						state = 258
					elseif state == 258 then
						_stateVars.v124["Cake Raid Boss"] = _stateVars.flag17
						_stateVars.v125 = tbl8
						local mirrorFractal2 = tbl12["Mirror Fractal"]
						_stateVars.flag18 = not mirrorFractal2

						if mirrorFractal2 then
							state = 262
						else
							state = 259
						end
					elseif state == 259 then
						_stateVars.flag18 = tbl12["Conjured Cocoa"]

						if _stateVars.flag18 then
							state = 260
						else
							state = 262
						end
					elseif state == 260 then
						_stateVars.flag18 = tbl12["Conjured Cocoa"].Count >= 10

						if _stateVars.flag18 then
							state = 261
						else
							state = 262
						end
					elseif state == 261 then
						local v132 = ItemCheck
						local v133 = table.pack(bit32.band(_stateVars.n22, 4294967295))
						local v134 = table.pack(bit32.band(v133[1], 65535))
						local v135 = bit32.band(v134[1] * 33312 + bit32.lshift(bit32.band(v134[1] * 0 + bit32.rshift(v133[1], 16) * 33312, 65535), 16), 4294967295)
						_stateVars.flag18 = v132("God's Chalice")
						_stateVars.n22 = bit32.bxor(v135, 3203870974)
						state = 262
					elseif state == 262 then
						_stateVars.v125["Spawn Dough King"] = _stateVars.flag18
						state = 264
					elseif state == 263 then
						tbl8["Cake Raid Boss"] = false
						tbl8["Spawn Dough King"] = false
						state = 264
					elseif state == 264 then
						_stateVars.v126 = bit32.bxor(_stateVars.v121, 4292820480)
						_stateVars.n23 = bit32.bxor(_stateVars.n22, 679017290)

						if not (attribute <= localPlayer2.Data.Level.Value) then
							state = 271
						else
							state = 265
						end
					elseif state == 265 then
						local v132 = type
						_stateVars.v127 = bit32.bxor(_stateVars.v126, _stateVars.n14)

						if v132(tbl9.SharkmanKarate.Progress) ~= "number" then
							state = 269
						else
							state = 266
						end
					elseif state == 266 then
						if tbl9.OpenLibrary then
							state = 268
						else
							state = 267
						end
					elseif state == 267 then
						tbl8.PickUpFightingStyle = true
						state = 270
					elseif state == 268 then
						local v132 = tbl8
						local v133 = bit32.band(_stateVars.n14, _stateVars.n23)
						v132.PickUpFightingStyle = false
						_stateVars.n14 = v133 + 671716618
						state = 270
					elseif state == 269 then
						tbl8.PickUpFightingStyle = true
						state = 270
					elseif state == 270 then
						_stateVars.v126 = bit32.bxor(_stateVars.v127, 784962878)
						state = 272
					elseif state == 271 then
						tbl8.PickUpFightingStyle = false
						state = 272
					elseif state == 272 then
						if localPlayer2.Data.Level.Value >= attribute then
							state = 273
						else
							state = 279
						end
					elseif state == 273 then
						if localPlayer2.Data.Race.Value == "Human" then
							state = 274
						else
							state = 279
						end
					elseif state == 274 then
						_stateVars.n14 = _stateVars.n14 + _stateVars.n23 - 114305140

						if localPlayer2.Data.Race:FindFirstChild("Evolved") then
							state = 275
						else
							state = 279
						end
					elseif state == 275 then
						if tbl9.TalkTrevor then
							state = 276
						else
							state = 279
						end
					elseif state == 276 then
						local talkTrevor = tbl9.TalkTrevor
						_stateVars.v126 = bit32.bxor(bit32.bxor(_stateVars.v126, _stateVars.n23), 114305140)

						if talkTrevor == 0 then
							state = 277
						else
							state = 279
						end
					elseif state == 277 then
						if tbl9.Wenlocktoad then
							state = 278
						else
							state = 279
						end
					elseif state == 278 then
						if tbl9.Wenlocktoad ~= -2 then
							state = 285
						else
							state = 279
						end
					elseif state == 279 then
						local data = localPlayer2.Data
						_stateVars.v128 = bit32.bxor(_stateVars.n23, _stateVars.v126)

						if not (attribute <= data.Level.Value) then
							state = 283
						else
							state = 280
						end
					elseif state == 280 then
						if localPlayer2.Data.Race:FindFirstChild("Evolved") then
							state = 282
						else
							state = 281
						end
					elseif state == 281 then
						tbl8.GobackEvoRace = true
						state = 284
					elseif state == 282 then
						tbl8.GobackEvoRace = false
						state = 284
					elseif state == 283 then
						local v132 = tbl8
						local v133 = bit32.bor(_stateVars.n14, _stateVars.v128)
						v132.GobackEvoRace = false
						_stateVars.n14 = v133 + 4292853248
						state = 284
					elseif state == 284 then
						_stateVars.n23 = _stateVars.v128 + 112158324
						state = 286
					elseif state == 285 then
						tbl8.GobackEvoRace = true
						state = 286
					elseif state == 286 then
						if type(tbl9.Godhuman.Progress) ~= "string" then
							state = 288
						else
							state = 287
						end
					elseif state == 287 then
						tbl8.Godhuman = true
						state = 288
					elseif state == 288 then
						if CollectionService:HasTag(localPlayer2.Character, "Buso") then
							state = 289
						else
							state = 292
						end
					elseif state == 289 then
						if CollectionService:HasTag(localPlayer2.Character, "Geppo") then
							state = 290
						else
							state = 292
						end
					elseif state == 290 then
						if CollectionService:HasTag(localPlayer2.Character, "Soru") then
							state = 291
						else
							state = 292
						end
					elseif state == 291 then
						local v132 = CollectionService:HasTag(localPlayer2.Character, "Ken")
						_stateVars.n23 = bit32.bxor(_stateVars.n23, 1665861916) - 1590360308

						if v132 then
							state = 302
						else
							state = 292
						end
					elseif state == 292 then
						if tbl9.Superhuman.Bought then
							state = 293
						else
							state = 302
						end
					elseif state == 293 then
						if localPlayer2.Data.Beli.Value >= 750000 then
							state = 294
						else
							state = 295
						end
					elseif state == 294 then
						local flag19 = not CollectionService:HasTag(localPlayer2.Character, "Ken")
						_stateVars.v126 = bit32.bxor(bit32.bxor(_stateVars.v126, 136044645), 136044645)

						if flag19 then
							state = 301
						else
							state = 295
						end
					elseif state == 295 then
						if CollectionService:HasTag(localPlayer2.Character, "Buso") then
							state = 297
						else
							state = 296
						end
					elseif state == 296 then
						Invoke("CommF_", "BuyHaki", "Buso")

						if _stateVars.flag8 then
							state = 326
						else
							state = 303
						end
					elseif state == 297 then
						if CollectionService:HasTag(localPlayer2.Character, "Geppo") then
							state = 299
						else
							state = 298
						end
					elseif state == 298 then
						Invoke("CommF_", "BuyHaki", "Geppo")

						if _stateVars.flag8 then
							state = 326
						else
							state = 303
						end
					elseif state == 299 then
						if CollectionService:HasTag(localPlayer2.Character, "Soru") then
							state = 302
						else
							state = 300
						end
					elseif state == 300 then
						Invoke("CommF_", "BuyHaki", "Soru")

						if _stateVars.flag8 then
							state = 326
						else
							state = 303
						end
					end
				else
					if state == 301 then
						Invoke("CommF_", "KenTalk", "Buy")

						if _stateVars.flag8 then
							state = 326
						else
							state = 303
						end
					elseif state == 302 then
						if _stateVars.flag8 then
							state = 326
						else
							state = 303
						end
					elseif state == 303 then
						local flag19 = localPlayer2.Data.DevilFruit.Value ~= ""
						local v132 = table.pack(bit32.band(_stateVars.n23, 4294967295))
						local v133 = table.pack(bit32.band(_stateVars.v126, 4294967295))
						local v134 = table.pack(bit32.band(v132[1], 65535))
						local v135 = table.pack(bit32.rshift(v132[1], 16))
						local v136 = table.pack(bit32.band(v133[1], 65535))
						_stateVars.n24 = bit32.band(v134[1] * v136[1] + bit32.lshift(bit32.band(v134[1] * bit32.rshift(v133[1], 16) + v135[1] * v136[1], 65535), 16), 4294967295)

						if flag19 then
							state = 304
						else
							state = 325
						end
					elseif state == 304 then
						local data = localPlayer2.Data
						_stateVars.v129 = bit32.bxor(_stateVars.v126, 459603618)

						if not (data.Level.Value >= 2200) then
							state = 324
						else
							state = 305
						end
					elseif state == 305 then
						if not (tick() - n13 > 3600) then
							state = 324
						else
							state = 306
						end
					elseif state == 306 then
						if HighValueFruitInBackpack() then
							state = 324
						else
							state = 307
						end
					elseif state == 307 then
						local v132 = tick
						_stateVars.n25 = bit32.band(_stateVars.n14, _stateVars.n24)
						n13 = v132()
						_stateVars.value = localPlayer2.Data.DevilFruit.Value

						if _stateVars.value:find(":") then
							state = 310
						else
							state = 308
						end
					elseif state == 308 then
						if _stateVars.value:find("-") then
							state = 309
						else
							state = 311
						end
					elseif state == 309 then
						_stateVars.value = _stateVars.value:split("-")[1]
						state = 311
					elseif state == 310 then
						_stateVars.value = _stateVars.value:split(": ")[2]
						state = 311
					elseif state == 311 then
						local find = table.find
						_stateVars.v130 = bit32.bxor(_stateVars.v129, _stateVars.n24)

						if find(Raids.advancedRaids, _stateVars.value) then
							state = 312
						else
							state = 317
						end
					elseif state == 312 then
						if tbl9.RaidsNpc and tbl9.RaidsNpc[2] and tbl9.RaidsNpc[2][_stateVars.value] then
							state = 313
						else
							state = 320
						end
					elseif state == 313 then
						_stateVars.n26 = _stateVars.n25 // _stateVars.n24
						_stateVars.awakeningCost = tbl9.RaidsNpc and tbl9.RaidsNpc[2] and tbl9.RaidsNpc[2][_stateVars.value]

						if _stateVars.awakeningCost then
							state = 314
						else
							state = 316
						end
					elseif state == 314 then
						_stateVars.awakeningCost = tbl9.AwakeningCost

						if _stateVars.awakeningCost then
							state = 315
						else
							state = 316
						end
					elseif state == 315 then
						_stateVars.awakeningCost = localPlayer2.Data.Fragments.Value < tbl9.AwakeningCost - 1000
						state = 316
					elseif state == 316 then
						_stateVars.n25 = _stateVars.n26 + 529424

						if _stateVars.awakeningCost then
							state = 320
						else
							state = 317
						end
					elseif state == 317 then
						if table.find(Raids.advancedRaids, _stateVars.value) then
							state = 321
						else
							state = 318
						end
					elseif state == 318 then
						if table.find(Raids.raids, _stateVars.value) then
							state = 321
						else
							state = 319
						end
					elseif state == 319 then
						_stateVars.value = "Ice"
						state = 321
					elseif state == 320 then
						_stateVars.value = "Ice"
						state = 321
					elseif state == 321 then
						local v132 = ItemCheck
						_stateVars.v131 = bit32.bxor(_stateVars.n24, _stateVars.v130)

						if v132("Special Microchip", true) then
							state = 323
						else
							state = 322
						end
					elseif state == 322 then
						Invoke("CommF_", "RaidsNpc", "Select", _stateVars.value)
						state = 323
					elseif state == 323 then
						_stateVars.v129 = bit32.bxor(_stateVars.v130, 810128)
						_stateVars.n24 = _stateVars.v131 + 3799533498
						state = 324
					elseif state == 324 then
						bit32.bxor(_stateVars.v129, 459603618)
						state = 325
					elseif state == 325 then
						bit32.bxor(_stateVars.n24, 115111140)
						state = 326
					elseif state == 326 then
						flag5 = true
						return
					elseif state == 327 then
						_stateVars.v102 = _stateVars.v108
						_stateVars.v103 = _stateVars.v109
						state = 154
					elseif state == 328 then
						_stateVars.v68 = _stateVars.v71
						state = 66
					end
				end
			end
		end)

		if not ok then
			printf("Variables 2", result)
		end
	end
end

task.spawn(fn12)

repeat
	task.wait()
until flag5

print("Init 2 passed")

task.spawn(function()
	while true do
		wait()

		pcall(function()
			local n14 = 1627352206
			local n15 = 1009355388
			PrimaryWeapon = getWeapon("Melee")
			BloxFruitWeapon = getWeapon("Blox Fruit")
			SwordWeapon = getWeapon("Sword")

			if tbl8["Mastery Sword"] then
				local v41, v42, cap, n16, v43, v44, v45, v46, v47, v48, v49, v50, v51, exitTo, v52, v53, flag6, v54, v55, v56, v57, v58, v59, v60, v61, v62, exitTo2, v63, v64, v65, cap2, v66, v67, v68, v69, v70, v71, v72, v73, v74, exitTo3, v75, v76

				if tbl11.Tushita then
					if not (tbl11.Tushita.Mastery < 350) then
						if tbl11.Yama then
							if not (tbl11.Yama.Mastery < 350) then
								v41 = tbl11[SwordWeapon.Name]

								if v41 then
									v42 = ItemReplicationService:ReadItem(KEYS.COMBAT_DATA, v41.ItemId)
									cap = v42.Cap or 0
									n16 = n14 + 1283162097

									if v42.Lvl then
										v43, v44, v45 = pairs(v42.Lvl)
										v46 = v43
										v47 = v44
										v48 = v45

										while true do
											v49, v50 = v46(v47, v48)
											v48 = v49

											if v49 ~= nil then
												v51 = v50
												exitTo = nil

												while true do
													if not (cap < v51) then
														exitTo = 1
														break
													else
														cap = v51
														v52, v53 = v46(v47, v48)
														v48 = v52
														if v52 ~= nil then
															v51 = v53
															continue
														end
														break
													end
												end

												if exitTo == 1 then
													continue
												end
												break
											else
												break
											end
										end
									end

									flag6 = false

									if cap <= v41.Mastery then
										flag6 = true
									end

									n14 = n16 + 3011805199

									if flag6 then
										v54, v55, v56 = pairs(tbl11)
										v57 = v54
										v58 = v55
										v59 = v56

										while true do
											v60, v61 = v57(v58, v59)
											v59 = v60

											if v60 ~= nil then
												v62 = v61
												exitTo2 = nil

												while true do
													if not (v62.Rarity < 3) then
														exitTo2 = 1
														break
													else
														v63, v64 = v57(v58, v59)
														v59 = v63
														if v63 ~= nil then
															v62 = v64
															continue
														end
														break
													end
												end

												if exitTo2 == 1 then
													if tbl8["Mastery Sword"] then
														if tbl8["Cursed Dual Katana"] then
															continue
														else
															v65 = ItemReplicationService:ReadItem(KEYS.COMBAT_DATA, v62.ItemId)
															cap2 = v65.Cap or 0

															if v65.Lvl then
																v66, v67, v68 = pairs(v65.Lvl)
																v69 = v66
																v70 = v67
																v71 = v68

																while true do
																	v72, v73 = v69(v70, v71)
																	v71 = v72

																	if v72 ~= nil then
																		v74 = v73
																		exitTo3 = nil

																		while true do
																			if not (cap2 < v74) then
																				exitTo3 = 1
																				break
																			else
																				cap2 = v74
																				v75, v76 = v69(v70, v71)
																				v71 = v75
																				if v75 ~= nil then
																					v74 = v76
																					continue
																				end
																				break
																			end
																		end

																		if exitTo3 == 1 then
																			continue
																		end
																		break
																	else
																		break
																	end
																end
															end

															if not (v62.Mastery < cap2) then
																continue
															else
																Invoke("CommF_", "LoadItem", v62.Name)
																break
															end
														end
													else
														continue
													end
												end

												break
											else
												break
											end
										end
									end
								else
									v54, v55, v56 = pairs(tbl11)
									v57 = v54
									v58 = v55
									v59 = v56

									while true do
										v60, v61 = v57(v58, v59)
										v59 = v60

										if v60 ~= nil then
											v62 = v61
											exitTo2 = nil

											while true do
												if not (v62.Rarity < 3) then
													exitTo2 = 1
													break
												else
													v63, v64 = v57(v58, v59)
													v59 = v63
													if v63 ~= nil then
														v62 = v64
														continue
													end
													break
												end
											end

											if exitTo2 == 1 then
												if tbl8["Mastery Sword"] then
													if tbl8["Cursed Dual Katana"] then
														continue
													else
														v65 = ItemReplicationService:ReadItem(KEYS.COMBAT_DATA, v62.ItemId)
														cap2 = v65.Cap or 0

														if v65.Lvl then
															v66, v67, v68 = pairs(v65.Lvl)
															v69 = v66
															v70 = v67
															v71 = v68

															while true do
																v72, v73 = v69(v70, v71)
																v71 = v72

																if v72 ~= nil then
																	v74 = v73
																	exitTo3 = nil

																	while true do
																		if not (cap2 < v74) then
																			exitTo3 = 1
																			break
																		else
																			cap2 = v74
																			v75, v76 = v69(v70, v71)
																			v71 = v75
																			if v75 ~= nil then
																				v74 = v76
																				continue
																			end
																			break
																		end
																	end

																	if exitTo3 == 1 then
																		continue
																	end
																	break
																else
																	break
																end
															end
														end

														if not (v62.Mastery < cap2) then
															continue
														else
															Invoke("CommF_", "LoadItem", v62.Name)
															break
														end
													end
												else
													continue
												end
											end

											break
										else
											break
										end
									end
								end
							elseif not ItemCheck("Yama", true) then
								Invoke("CommF_", "LoadItem", "Yama")
							end
						else
							v41 = tbl11[SwordWeapon.Name]

							if v41 then
								v42 = ItemReplicationService:ReadItem(KEYS.COMBAT_DATA, v41.ItemId)
								cap = v42.Cap or 0
								n16 = n14 + 1283162097

								if v42.Lvl then
									v43, v44, v45 = pairs(v42.Lvl)
									v46 = v43
									v47 = v44
									v48 = v45

									while true do
										v49, v50 = v46(v47, v48)
										v48 = v49

										if v49 ~= nil then
											v51 = v50
											exitTo = nil

											while true do
												if not (cap < v51) then
													exitTo = 1
													break
												else
													cap = v51
													v52, v53 = v46(v47, v48)
													v48 = v52
													if v52 ~= nil then
														v51 = v53
														continue
													end
													break
												end
											end

											if exitTo == 1 then
												continue
											end
											break
										else
											break
										end
									end
								end

								flag6 = false

								if cap <= v41.Mastery then
									flag6 = true
								end

								n14 = n16 + 3011805199

								if flag6 then
									v54, v55, v56 = pairs(tbl11)
									v57 = v54
									v58 = v55
									v59 = v56

									while true do
										v60, v61 = v57(v58, v59)
										v59 = v60

										if v60 ~= nil then
											v62 = v61
											exitTo2 = nil

											while true do
												if not (v62.Rarity < 3) then
													exitTo2 = 1
													break
												else
													v63, v64 = v57(v58, v59)
													v59 = v63
													if v63 ~= nil then
														v62 = v64
														continue
													end
													break
												end
											end

											if exitTo2 == 1 then
												if tbl8["Mastery Sword"] then
													if tbl8["Cursed Dual Katana"] then
														continue
													else
														v65 = ItemReplicationService:ReadItem(KEYS.COMBAT_DATA, v62.ItemId)
														cap2 = v65.Cap or 0

														if v65.Lvl then
															v66, v67, v68 = pairs(v65.Lvl)
															v69 = v66
															v70 = v67
															v71 = v68

															while true do
																v72, v73 = v69(v70, v71)
																v71 = v72

																if v72 ~= nil then
																	v74 = v73
																	exitTo3 = nil

																	while true do
																		if not (cap2 < v74) then
																			exitTo3 = 1
																			break
																		else
																			cap2 = v74
																			v75, v76 = v69(v70, v71)
																			v71 = v75
																			if v75 ~= nil then
																				v74 = v76
																				continue
																			end
																			break
																		end
																	end

																	if exitTo3 == 1 then
																		continue
																	end
																	break
																else
																	break
																end
															end
														end

														if not (v62.Mastery < cap2) then
															continue
														else
															Invoke("CommF_", "LoadItem", v62.Name)
															break
														end
													end
												else
													continue
												end
											end

											break
										else
											break
										end
									end
								end
							else
								v54, v55, v56 = pairs(tbl11)
								v57 = v54
								v58 = v55
								v59 = v56

								while true do
									v60, v61 = v57(v58, v59)
									v59 = v60

									if v60 ~= nil then
										v62 = v61
										exitTo2 = nil

										while true do
											if not (v62.Rarity < 3) then
												exitTo2 = 1
												break
											else
												v63, v64 = v57(v58, v59)
												v59 = v63
												if v63 ~= nil then
													v62 = v64
													continue
												end
												break
											end
										end

										if exitTo2 == 1 then
											if tbl8["Mastery Sword"] then
												if tbl8["Cursed Dual Katana"] then
													continue
												else
													v65 = ItemReplicationService:ReadItem(KEYS.COMBAT_DATA, v62.ItemId)
													cap2 = v65.Cap or 0

													if v65.Lvl then
														v66, v67, v68 = pairs(v65.Lvl)
														v69 = v66
														v70 = v67
														v71 = v68

														while true do
															v72, v73 = v69(v70, v71)
															v71 = v72

															if v72 ~= nil then
																v74 = v73
																exitTo3 = nil

																while true do
																	if not (cap2 < v74) then
																		exitTo3 = 1
																		break
																	else
																		cap2 = v74
																		v75, v76 = v69(v70, v71)
																		v71 = v75
																		if v75 ~= nil then
																			v74 = v76
																			continue
																		end
																		break
																	end
																end

																if exitTo3 == 1 then
																	continue
																end
																break
															else
																break
															end
														end
													end

													if not (v62.Mastery < cap2) then
														continue
													else
														Invoke("CommF_", "LoadItem", v62.Name)
														break
													end
												end
											else
												continue
											end
										end

										break
									else
										break
									end
								end
							end
						end
					elseif not ItemCheck("Tushita", true) then
						Invoke("CommF_", "LoadItem", "Tushita")
					end
				elseif tbl11.Yama then
					if not (tbl11.Yama.Mastery < 350) then
						v41 = tbl11[SwordWeapon.Name]

						if v41 then
							v42 = ItemReplicationService:ReadItem(KEYS.COMBAT_DATA, v41.ItemId)
							cap = v42.Cap or 0
							n16 = n14 + 1283162097

							if v42.Lvl then
								v43, v44, v45 = pairs(v42.Lvl)
								v46 = v43
								v47 = v44
								v48 = v45

								while true do
									v49, v50 = v46(v47, v48)
									v48 = v49

									if v49 ~= nil then
										v51 = v50
										exitTo = nil

										while true do
											if not (cap < v51) then
												exitTo = 1
												break
											else
												cap = v51
												v52, v53 = v46(v47, v48)
												v48 = v52
												if v52 ~= nil then
													v51 = v53
													continue
												end
												break
											end
										end

										if exitTo == 1 then
											continue
										end
										break
									else
										break
									end
								end
							end

							flag6 = false

							if cap <= v41.Mastery then
								flag6 = true
							end

							n14 = n16 + 3011805199

							if flag6 then
								v54, v55, v56 = pairs(tbl11)
								v57 = v54
								v58 = v55
								v59 = v56

								while true do
									v60, v61 = v57(v58, v59)
									v59 = v60

									if v60 ~= nil then
										v62 = v61
										exitTo2 = nil

										while true do
											if not (v62.Rarity < 3) then
												exitTo2 = 1
												break
											else
												v63, v64 = v57(v58, v59)
												v59 = v63
												if v63 ~= nil then
													v62 = v64
													continue
												end
												break
											end
										end

										if exitTo2 == 1 then
											if tbl8["Mastery Sword"] then
												if tbl8["Cursed Dual Katana"] then
													continue
												else
													v65 = ItemReplicationService:ReadItem(KEYS.COMBAT_DATA, v62.ItemId)
													cap2 = v65.Cap or 0

													if v65.Lvl then
														v66, v67, v68 = pairs(v65.Lvl)
														v69 = v66
														v70 = v67
														v71 = v68

														while true do
															v72, v73 = v69(v70, v71)
															v71 = v72

															if v72 ~= nil then
																v74 = v73
																exitTo3 = nil

																while true do
																	if not (cap2 < v74) then
																		exitTo3 = 1
																		break
																	else
																		cap2 = v74
																		v75, v76 = v69(v70, v71)
																		v71 = v75
																		if v75 ~= nil then
																			v74 = v76
																			continue
																		end
																		break
																	end
																end

																if exitTo3 == 1 then
																	continue
																end
																break
															else
																break
															end
														end
													end

													if not (v62.Mastery < cap2) then
														continue
													else
														Invoke("CommF_", "LoadItem", v62.Name)
														break
													end
												end
											else
												continue
											end
										end

										break
									else
										break
									end
								end
							end
						else
							v54, v55, v56 = pairs(tbl11)
							v57 = v54
							v58 = v55
							v59 = v56

							while true do
								v60, v61 = v57(v58, v59)
								v59 = v60

								if v60 ~= nil then
									v62 = v61
									exitTo2 = nil

									while true do
										if not (v62.Rarity < 3) then
											exitTo2 = 1
											break
										else
											v63, v64 = v57(v58, v59)
											v59 = v63
											if v63 ~= nil then
												v62 = v64
												continue
											end
											break
										end
									end

									if exitTo2 == 1 then
										if tbl8["Mastery Sword"] then
											if tbl8["Cursed Dual Katana"] then
												continue
											else
												v65 = ItemReplicationService:ReadItem(KEYS.COMBAT_DATA, v62.ItemId)
												cap2 = v65.Cap or 0

												if v65.Lvl then
													v66, v67, v68 = pairs(v65.Lvl)
													v69 = v66
													v70 = v67
													v71 = v68

													while true do
														v72, v73 = v69(v70, v71)
														v71 = v72

														if v72 ~= nil then
															v74 = v73
															exitTo3 = nil

															while true do
																if not (cap2 < v74) then
																	exitTo3 = 1
																	break
																else
																	cap2 = v74
																	v75, v76 = v69(v70, v71)
																	v71 = v75
																	if v75 ~= nil then
																		v74 = v76
																		continue
																	end
																	break
																end
															end

															if exitTo3 == 1 then
																continue
															end
															break
														else
															break
														end
													end
												end

												if not (v62.Mastery < cap2) then
													continue
												else
													Invoke("CommF_", "LoadItem", v62.Name)
													break
												end
											end
										else
											continue
										end
									end

									break
								else
									break
								end
							end
						end
					elseif not ItemCheck("Yama", true) then
						Invoke("CommF_", "LoadItem", "Yama")
					end
				else
					v41 = tbl11[SwordWeapon.Name]

					if v41 then
						v42 = ItemReplicationService:ReadItem(KEYS.COMBAT_DATA, v41.ItemId)
						cap = v42.Cap or 0
						n16 = n14 + 1283162097

						if v42.Lvl then
							v46, v47, v48 = pairs(v42.Lvl)

							while true do
								v49, v50 = v46(v47, v48)
								v48 = v49

								if v49 ~= nil then
									v51 = v50
									exitTo = nil

									while true do
										if not (cap < v51) then
											exitTo = 1
											break
										else
											cap = v51
											v52, v53 = v46(v47, v48)
											v48 = v52
											if v52 ~= nil then
												v51 = v53
												continue
											end
											break
										end
									end

									if exitTo == 1 then
										continue
									end
									break
								else
									break
								end
							end
						end

						flag6 = false

						if cap <= v41.Mastery then
							flag6 = true
						end

						n14 = n16 + 3011805199

						if flag6 then
							v54, v55, v56 = pairs(tbl11)
							v57 = v54
							v58 = v55
							v59 = v56

							while true do
								v60, v61 = v57(v58, v59)
								v59 = v60

								if v60 ~= nil then
									v62 = v61
									exitTo2 = nil

									while true do
										if not (v62.Rarity < 3) then
											exitTo2 = 1
											break
										else
											v63, v64 = v57(v58, v59)
											v59 = v63
											if v63 ~= nil then
												v62 = v64
												continue
											end
											break
										end
									end

									if exitTo2 == 1 then
										if tbl8["Mastery Sword"] then
											if tbl8["Cursed Dual Katana"] then
												continue
											else
												v65 = ItemReplicationService:ReadItem(KEYS.COMBAT_DATA, v62.ItemId)
												cap2 = v65.Cap or 0

												if v65.Lvl then
													v66, v67, v68 = pairs(v65.Lvl)
													v69 = v66
													v70 = v67
													v71 = v68

													while true do
														v72, v73 = v69(v70, v71)
														v71 = v72

														if v72 ~= nil then
															v74 = v73
															exitTo3 = nil

															while true do
																if not (cap2 < v74) then
																	exitTo3 = 1
																	break
																else
																	cap2 = v74
																	v75, v76 = v69(v70, v71)
																	v71 = v75
																	if v75 ~= nil then
																		v74 = v76
																		continue
																	end
																	break
																end
															end

															if exitTo3 == 1 then
																continue
															end
															break
														else
															break
														end
													end
												end

												if not (v62.Mastery < cap2) then
													continue
												else
													Invoke("CommF_", "LoadItem", v62.Name)
													break
												end
											end
										else
											continue
										end
									end

									break
								else
									break
								end
							end
						end
					else
						v57, v58, v59 = pairs(tbl11)

						while true do
							v60, v61 = v57(v58, v59)
							v59 = v60

							if v60 ~= nil then
								v62 = v61
								exitTo2 = nil

								while true do
									if not (v62.Rarity < 3) then
										exitTo2 = 1
										break
									else
										v63, v64 = v57(v58, v59)
										v59 = v63
										if v63 ~= nil then
											v62 = v64
											continue
										end
										break
									end
								end

								if exitTo2 == 1 then
									if tbl8["Mastery Sword"] then
										if tbl8["Cursed Dual Katana"] then
											continue
										else
											v65 = ItemReplicationService:ReadItem(KEYS.COMBAT_DATA, v62.ItemId)
											cap2 = v65.Cap or 0

											if v65.Lvl then
												v69, v70, v71 = pairs(v65.Lvl)

												while true do
													v72, v73 = v69(v70, v71)
													v71 = v72

													if v72 ~= nil then
														v74 = v73
														exitTo3 = nil

														while true do
															if not (cap2 < v74) then
																exitTo3 = 1
																break
															else
																cap2 = v74
																v75, v76 = v69(v70, v71)
																v71 = v75
																if v75 ~= nil then
																	v74 = v76
																	continue
																end
																break
															end
														end

														if exitTo3 == 1 then
															continue
														end
														break
													else
														break
													end
												end
											end

											if not (v62.Mastery < cap2) then
												continue
											else
												Invoke("CommF_", "LoadItem", v62.Name)
												break
											end
										end
									else
										continue
									end
								end

								break
							else
								break
							end
						end
					end
				end
			end

			if tbl8["Shark Anchor"] then
				if tbl11["Shark Anchor"] then
					tbl8["Shark Anchor"] = false
				else
					local v41 = bit32.bxor(n15, 4294967295)

					if tbl13["Shark Tooth Necklace"] then
						if not tbl13["Shark Tooth Necklace"].Equipped then
							Invoke("CommF_", "LoadItem", "Shark Tooth Necklace")
						end
					end

					n15 = v41 - 2276256519
				end
			elseif tbl13["Warrior Helmet"] then
				if not tbl13["Warrior Helmet"].Equipped then
					Invoke("CommF_", "LoadItem", "Warrior Helmet")
				end
			end

			if tbl9.TushitaProgress then
				if tbl9.TushitaProgress.OpenedDoor then
					local mirrorFractal = tbl12["Mirror Fractal"]
					local n16 = n14 // 251 - 2674098564

					if not mirrorFractal then
						if tonumber(tbl9["Cake Prince"]) == nil then
							if ItemCheck("God's Chalice", true) then
								if tbl12["Conjured Cocoa"] then
									if tbl12["Conjured Cocoa"].Count >= 10 then
										if not ItemCheck("Sweet Chalice", true) then
											if ItemCheck("God's Chalice", true) then
												while true do
													wait()
													Invoke("CommF_", "SweetChaliceNpc")
													wait(0.1)

													if ItemCheck("Sweet Chalice", true) then
														break
													elseif not ItemCheck("God's Chalice", true) then
														break
													end
												end
											end
										end
									end
								end

								if ItemCheck("Sweet Chalice", true) then
									Invoke("CommF_", "CakePrinceSpawner")
									return
								end
							else
								local v41 = ItemCheck
								local v42 = bit32.band(n16, 2046540257)
								local sweetChalice = v41("Sweet Chalice", true)
								bit32.bxor(v42, 279566)

								if sweetChalice then
									if tbl12["Conjured Cocoa"] then
										if tbl12["Conjured Cocoa"].Count >= 10 then
											if not ItemCheck("Sweet Chalice", true) then
												if ItemCheck("God's Chalice", true) then
													while true do
														wait()
														Invoke("CommF_", "SweetChaliceNpc")
														wait(0.1)

														if ItemCheck("Sweet Chalice", true) then
															break
														elseif not ItemCheck("God's Chalice", true) then
															break
														end
													end
												end
											end
										end
									end

									if ItemCheck("Sweet Chalice", true) then
										Invoke("CommF_", "CakePrinceSpawner")
										return
									end
								end
							end
						end
					end
				end
			end
		end)
	end
end)

local v41 = bit32.rshift(v33, 21)
local cakeLoaf = nil

task.spawn(function()
	local state = 1
	local n14, n15, v42, v43, v44, v45, v46, v47, v48, v49, v50, flag6, v51, v52, v53, v54, v55, v56, v57, v58, v59, tushitaProgress

	while true do
		if state == 1 then
			state = 2
		elseif state == 2 then
			wait()
			n14 = math.random(5, 10)

			if localPlayer2.Data.Level.Value >= attribute then
				state = 3
			else
				state = 35
			end
		elseif state == 3 then
			if tbl3[str] then
				state = 4
			else
				state = 35
			end
		elseif state == 4 then
			local v60, v61, v62 = pairs(tbl3[str].Primary)
			n15 = nil
			v42 = v60
			v43 = v61
			v44 = v62
			state = 5
		elseif state == 5 then
			local v60
			v60, v45 = v42(v43, v44)
			v44 = v60

			if v60 ~= nil then
				state = 6
			else
				state = 14
			end
		elseif state == 6 then
			v46 = v45
			state = 7
		elseif state == 7 then
			v47 = obj[v46]

			if v47 then
				state = 8
			else
				state = 5
			end
		elseif state == 8 then
			if v47:IsA("Model") then
				state = 9
			else
				state = 5
			end
		elseif state == 9 then
			v48 = getInIsland(v47)

			if n15 then
				state = 12
			else
				state = 10
			end
		elseif state == 10 then
			cakeLoaf = v47
			n15 = #v48
			local v60
			v60, v49 = v42(v43, v44)
			v44 = v60

			if v60 ~= nil then
				state = 11
			else
				state = 14
			end
		elseif state == 11 then
			v46 = v49
			state = 7
		elseif state == 12 then
			if not (#v48 < n15) then
				state = 5
			else
				state = 13
			end
		elseif state == 13 then
			cakeLoaf = v47
			n15 = #v48
			local v60
			v60, v50 = v42(v43, v44)
			v44 = v60

			if v60 ~= nil then
				state = 39
			else
				state = 14
			end
		elseif state == 14 then
			flag6 = not n15

			if n15 then
				state = 16
			else
				state = 15
			end
		elseif state == 15 then
			if flag6 then
				state = 17
			else
				state = 28
			end
		elseif state == 16 then
			if n15 > 2 then
				state = 17
			else
				state = 28
			end
		elseif state == 17 then
			v51, v52, v53 = pairs(tbl3[str].Secondary)
			state = 18
		elseif state == 18 then
			local v60
			v60, v54 = v51(v52, v53)
			v53 = v60

			if v60 ~= nil then
				state = 19
			else
				state = 27
			end
		elseif state == 19 then
			v55 = v54
			state = 20
		elseif state == 20 then
			v56 = obj[v55]

			if v56 then
				state = 21
			else
				state = 18
			end
		elseif state == 21 then
			if v56:IsA("Model") then
				state = 22
			else
				state = 18
			end
		elseif state == 22 then
			v57 = getInIsland(v56)

			if n15 then
				state = 25
			else
				state = 23
			end
		elseif state == 23 then
			cakeLoaf = v56
			n15 = #v57
			local v60
			v60, v58 = v51(v52, v53)
			v53 = v60

			if v60 ~= nil then
				state = 24
			else
				state = 27
			end
		elseif state == 24 then
			v55 = v58
			state = 20
		elseif state == 25 then
			if not (#v57 < n15) then
				state = 18
			else
				state = 26
			end
		elseif state == 26 then
			cakeLoaf = v56
			n15 = #v57
			local v60
			v60, v59 = v51(v52, v53)
			v53 = v60

			if v60 ~= nil then
				state = 38
			else
				state = 27
			end
		elseif state == 27 then
			state = 28
		elseif state == 28 then
			tushitaProgress = tbl9.TushitaProgress

			if tushitaProgress then
				state = 29
			else
				state = 32
			end
		elseif state == 29 then
			tushitaProgress = tbl9.TushitaProgress.OpenedDoor

			if tushitaProgress then
				state = 30
			else
				state = 32
			end
		elseif state == 30 then
			tushitaProgress = ItemCheck("God's Chalice", true)

			if tushitaProgress then
				state = 32
			else
				state = 31
			end
		elseif state == 31 then
			if ItemCheck("Sweet Chalice", true) then
				state = 33
			else
				state = 35
			end
		elseif state == 32 then
			if tushitaProgress then
				state = 33
			else
				state = 35
			end
		elseif state == 33 then
			if obj.CakeLoaf and not (#getInIsland(obj.CakeLoaf) < 2) then
				state = 35
			else
				state = 34
			end
		elseif state == 34 then
			cakeLoaf = obj.CakeLoaf
			state = 35
		elseif state == 35 then
			if cakeLoaf then
				state = 36
			else
				state = 37
			end
		elseif state == 36 then
			wait(600)
			state = 37
		elseif state == 37 then
			wait(n14)
			state = 2
		elseif state == 38 then
			v55 = v59
			state = 20
		elseif state == 39 then
			v46 = v50
			state = 7
		end
	end
end)

local now2 = tick()

AddSignal(localPlayer2:GetAttributeChangedSignal("IslandRaiding"), function()
	if not localPlayer2:GetAttribute("IslandRaiding") then
		flag3 = false
		tbl14:Stop()

		task.delay(3, function()
			flag3 = true
		end)
	end

	tbl9.AwakenerCheck = Invoke("CommF_", "Awakener", "Check")
	now2 = tick() + 5
end)

local v42 = nil
local v43 = AddSignal
local onClientEvent = ReplicatedStorage.Remotes.BonusMomentsRemoteEvent.OnClientEvent
local n14 = v36 + 135493188

local function fn13(arg, arg2, ...)
	local tbl30 = { ... }
	bit32.bxor(n14, 481563233)

	if arg == "Electric Fighting Teacher" then
		if tbl8.CollectLightningBolt then
			task.wait(0.2)
			local v44

			if arg2 ~= "Split" then
				v44 = tbl30[2]
			else
				v44 = tbl30[3]

				if not v44 then
					v44 = tbl30[2]
					v42 = v44
					RegisterAttack:FireServer(0.40000000596046, 1)
					RegisterHit:FireServer(v42)
					return
				end
			end

			v42 = v44
			RegisterAttack:FireServer(0.40000000596046, 1)
			RegisterHit:FireServer(v42)
			return
		end
	end
end

n14 = bit32.bxor(n14, v36 - 159367252)
v43(onClientEvent, fn13)
local v44 = AddSignal
local backpack = localPlayer2.Backpack
local v45 = bit32.band(v36, v41)

local function fn14(arg)
	if arg.Name ~= "God's Chalice" then
		if arg.Name ~= "Water Key" then
			if arg.Name ~= "Hidden Key" then
				if arg.Name ~= "Library Key" then
					if arg.Name ~= "Fire Essence" then
						return
					end
					Invoke("CommF_", "BuyDragonTalon", true)
					return
				end

				Invoke("CommF_", "OpenLibrary")
				return
			end

			Invoke("CommF_", "OpenRengoku")
			return
		end

		Invoke("CommF_", "BuySharkmanKarate", true)
		return
	end

	workspace:SetAttribute("LastTimeSummoner", 0)
end

v44(backpack.ChildAdded, fn14)
tbl9.RaidStarted = nil
tbl9.RaidStartedAt = nil

ReplicatedStorage:WaitForChild("Remotes"):WaitForChild("Raids").OnClientEvent:Connect(function(raidStarted)
	tbl9.RaidStarted = raidStarted
end)

local tbl30 = {
	BlackLeg = "Dark Step Teacher",
	Electro = "Mad Scientist",
	FishmanKarate = "Water Kung-fu Teacher",
	DragonClaw = not IsMain,
	Superhuman = not IsMain,
	DeathStep = not IsMain,
	SharkmanKarate = not IsMain,
	ElectricClaw = "Previous Hero",
	DragonTalon = "Uzoth",
	Godhuman = "Ancient Monk",
}

ReachFightingStyleNpc = function(arg)
	if tbl30[arg] then
		local v46 = GetNPC(tbl30[arg])

		if v46 then
			local n15 = v46.WorldPivot * CFrame.new(0, 0, -5)
			tbl14:To(n15)
			if not (GetDistance(n15) < 20) then
				return false
			end
			return true
		end

		return
	end
end

ImportantCondition = function()
	local flag6

	if tbl8["Cake Raid Boss"] then
		flag6 = tonumber(tbl9["Cake Prince"]) == nil

		if not flag6 then
			flag6 = tbl8.Indra
			if not flag6 then
				return tbl8.CollectFruit
			end
		end
	elseif tbl8["Spawn Dough King"] then
		flag6 = tonumber(tbl9["Cake Prince"]) == nil

		if not flag6 then
			flag6 = tbl8.Indra
			if not flag6 then
				return tbl8.CollectFruit
			end
		end
	else
		flag6 = tbl8.Indra
		if not flag6 then
			return tbl8.CollectFruit
		end
	end

	return flag6
end

task.spawn(function()
	while true do
		wait()

		local ok, result = pcall(function()
			local state
			state = 1
			local v46, v47, ripIndra, thunderGod, proQuestProgress, v48, v49, v50, v51, saberExpert
			local v52, v53, v54, eliteBoss, v55, v56, v57, v58, v59, v60
			local v61, v62, v63, v64, v65, v66, v67, v68, v69, v70
			local v71, v72, v73, v74, v75, v76, v77, v78, v79, v80
			local v81, v82, v83, v84, position, v85, v86, v87, v88, v89
			local position2, v90, v91, v92, v93, v94, v95, v96, v97, v98
			local v99, v100, v101, soulReaper, v102, v103, v104, v105, v106, v107
			local v108, v109, v110, v111, v112, v113, cakeQueen, v114, v115, v116
			local v117, v118, v119, v120, soulReaper2, v121, v122, v123, v124, v125
			local v126, Longma, v127, v128, v129, v130, v131, v132, v133, v134
			local v135, v136, v137, v138, v139, v140, v141, v142, v143, Jeremy
			local donSwan, awakenedIceAdmiral, tideKeeper, cursedCaptain, Core, v144, v145, v146, v147

			do
				local v148, v149, v150, v151, v152, v153, v154, v155, v156, v157
				local v158, v159, v160, v161, v162, v163, v164, v165, v166, v167
				local v168, v169, v170, v171, v172, v173, v174, v175, v176, v177
				local v178, v179, v180, v181, v182, v183, v184, v185, v186, v187
				local v188, v189
				local _stateVars2 = {}

				while true do
					if state <= 60 then
						if state == 1 then
							_stateVars2.n15 = 1063700808
							_stateVars2.n16 = 2568517278
							_stateVars2.n17 = 455632557

							if Alive() then
								state = 3
							else
								state = 2
							end
						elseif state == 2 then
							return
						elseif state == 3 then
							_stateVars2.n18 = _stateVars2.n15 - _stateVars2.n16

							if not (localPlayer2.Data.Level.Value >= 1100) then
								state = 9
							else
								state = 4
							end
						elseif state == 4 then
							if tbl8["Complete Trevor"] then
								state = 5
							else
								state = 9
							end
						elseif state == 5 then
							if IsAnyFruitInInv() then
								state = 6
							else
								state = 7
							end
						elseif state == 6 then
							StoreAllFruit(true)
							wait(1)
							state = 7
						elseif state == 7 then
							if UnStoreFruit(tbl8["Complete Trevor"].Name) then
								state = 8
							else
								state = 9
							end
						elseif state == 8 then
							Invoke("CommF_", "TalkTrevor", "2")
							Invoke("CommF_", "TalkTrevor", "3")
							state = 9
						elseif state == 9 then
							if tbl8.PickUpFightingStyle then
								state = 11
							else
								state = 10
							end
						elseif state == 10 then
							if tbl8.GobackEvoRace then
								state = 11
							else
								state = 12
							end
						elseif state == 11 then
							state = 12
						elseif state == 12 then
							if tbl8.CollectLightningBolt then
								state = 1058
							else
								state = 13
							end
						elseif state == 13 then
							if tbl12["Mirror Fractal"] then
								state = 14
							else
								state = 48
							end
						elseif state == 14 then
							if tbl9.Unlockables.DefeatedIndraTrueForm then
								state = 15
							else
								state = 48
							end
						elseif state == 15 then
							_stateVars2.n17 = _stateVars2.n17 + _stateVars2.n18 + 1504816470

							if tbl9.RaceV4Progress then
								state = 16
							else
								state = 48
							end
						elseif state == 16 then
							_stateVars2.raceV4Progress = tbl9.RaceV4Progress

							if _stateVars2.raceV4Progress ~= 4 then
								state = 19
							else
								state = 17
							end
						elseif state == 17 then
							_stateVars2.raceV4Progress2 = tbl9.RaceV4Progress
							local n56 = (466 + bit32.band(_stateVars2.raceV4Progress // 4, 16383)) % 10668

							if _stateVars2.raceV4Progress2 ~= 4 then
								state = 48
							else
								state = 18
							end
						elseif state == 18 then
							local n56 = (449 + bit32.band(_stateVars2.raceV4Progress2 // 4, 16383)) % 10668

							if workspace._WorldOrigin.Locations:FindFirstChild("Mirage Island") then
								state = 19
							else
								state = 48
							end
						elseif state == 19 then
							if tbl9.TempleLever then
								state = 48
							else
								state = 20
							end
						elseif state == 20 then
							if tbl9.Wenlocktoad then
								state = 21
							else
								state = 48
							end
						elseif state == 21 then
							if tbl9.Wenlocktoad ~= -2 then
								state = 48
							else
								state = 22
							end
						elseif state == 22 then
							printf("Pull Lever")

							if tbl9.RaceV4Progress ~= 1 then
								state = 24
							else
								state = 23
							end
						elseif state == 23 then
							Invoke("CommF_", "RaceV4Progress", "Begin")
							_stateVars2.n16 = bit32.bxor(_stateVars2.n16 + 2603116205, 2908269525)
							state = 1061
						elseif state == 24 then
							if tbl9.RaceV4Progress ~= 2 then
								state = 28
							else
								state = 25
							end
						elseif state == 25 then
							_stateVars2.v190 = GetNPC("Mysterious Force3")
							_stateVars2.v191 = GetNPC("Mysterious Force")
							state = 26
						elseif state == 26 then
							wait(0.5)
							tbl14:To(_stateVars2.v191.PrimaryPart.CFrame)

							if Invoke("CommF_", "RaceV4Progress", "Teleport") then
								state = 27
							else
								state = 26
							end
						elseif state == 27 then
							wait(0.5)
							tbl14:To(_stateVars2.v190.PrimaryPart.CFrame)

							if Invoke("CommF_", "RaceV4Progress", "TeleportBack") then
								state = 1061
							else
								state = 27
							end
						elseif state == 28 then
							if tbl9.RaceV4Progress ~= 3 then
								state = 30
							else
								state = 29
							end
						elseif state == 29 then
							Invoke("CommF_", "RaceV4Progress", "Continue")
							state = 1061
						elseif state == 30 then
							if tbl9.RaceV4Progress ~= 4 then
								state = 1061
							else
								state = 31
							end
						elseif state == 31 then
							if workspace._WorldOrigin.Locations:FindFirstChild("Mirage Island") then
								state = 32
							else
								state = 1061
							end
						elseif state == 32 then
							_stateVars2.v192 = getGear()
							localPlayer2.CameraMinZoomDistance = 10

							if _stateVars2.v192 then
								state = 34
							else
								state = 33
							end
						elseif state == 33 then
							tbl14:To(workspace._WorldOrigin.Locations["Mirage Island"].CFrame)
							state = 1061
						elseif state == 34 then
							if _stateVars2.v192.Transparency ~= 1 then
								state = 45
							else
								state = 35
							end
						elseif state == 35 then
							if not (game.Lighting.ClockTime >= 17.8) then
								state = 36
							else
								state = 37
							end
						elseif state == 36 then
							if not (game.Lighting.ClockTime <= 5) then
								state = 44
							else
								state = 37
							end
						elseif state == 37 then
							local flag26 = GetDistance(workspace._WorldOrigin.Locations["Mirage Island"].CFrame) < 100
							_stateVars2.n16 = bit32.bxor(_stateVars2.n16, 4294967295) + 842067261

							if flag26 then
								state = 38
							else
								state = 44
							end
						elseif state == 38 then
							task.wait()

							if workspace._WorldOrigin.Locations:FindFirstChild("Mirage Island") then
								state = 39
							else
								state = 40
							end
						elseif state == 39 then
							localPlayer2.Character.HumanoidRootPart.CFrame = workspace._WorldOrigin.Locations["Mirage Island"].CFrame * CFrame.new(0, 500, 0)
							localPlayer2.CameraMaxZoomDistance = 0.5
							game:GetService("VirtualInputManager"):SendKeyEvent(true, "T", false, game)
							wait()
							game:GetService("VirtualInputManager"):SendKeyEvent(false, "T", false, game)

							do
								local position10 = workspace.CurrentCamera.CFrame.Position
								workspace.CurrentCamera.CFrame = CFrame.new(workspace.CurrentCamera.CFrame.Position, game.Lighting:GetMoonDirection() + position10)
							end

							_stateVars2.n17 = _stateVars2.n17 + _stateVars2.n16 + 1726450018
							state = 40
						elseif state == 40 then
							if _stateVars2.v192.Transparency ~= 0 then
								state = 41
							else
								state = 43
							end
						elseif state == 41 then
							if tbl9.TempleLever then
								state = 43
							else
								state = 42
							end
						elseif state == 42 then
							if workspace._WorldOrigin.Locations:FindFirstChild("Mirage Island") then
								state = 38
							else
								state = 43
							end
						elseif state == 43 then
							localPlayer2.CameraMaxZoomDistance = 200
							localPlayer2.CameraMinZoomDistance = 10
							state = 1061
						elseif state == 44 then
							tbl14:To(workspace._WorldOrigin.Locations["Mirage Island"].CFrame)
							state = 1061
						elseif state == 45 then
							if _stateVars2.v192.Transparency ~= 0 then
								state = 47
							else
								state = 46
							end
						elseif state == 46 then
							localPlayer2.CameraMaxZoomDistance = 200
							localPlayer2.CameraMinZoomDistance = 10
							tbl14:To(_stateVars2.v192.CFrame)
							state = 1061
						elseif state == 47 then
							tbl14:To(workspace._WorldOrigin.Locations["Mirage Island"].CFrame * CFrame.new(0, 500, 0))
							state = 1061
						elseif state == 48 then
							_stateVars2.n19 = _stateVars2.n17 + 258068791

							if IsZou and tbl9.Summoners then
								state = 49
							else
								state = 74
							end
						elseif state == 49 then
							if tbl9.TushitaProgress then
								state = 50
							else
								state = 51
							end
						elseif state == 50 then
							local openedDoor = tbl9.TushitaProgress.OpenedDoor
							_stateVars2.n18 = bit32.bxor(_stateVars2.n19, 2361681230)

							if openedDoor then
								state = 51
							else
								state = 52
							end
						elseif state == 51 then
							if ItemCheck("God's Chalice", true) then
								state = 52
							else
								state = 74
							end
						elseif state == 52 then
							if workspace:GetAttribute("LastTimeSummoner") then
								state = 53
							else
								state = 54
							end
						elseif state == 53 then
							local v306 = workspace

							if not (tick() - v306:GetAttribute("LastTimeSummoner") > 1800) then
								state = 74
							else
								state = 54
							end
						elseif state == 54 then
							printf("Check Plates")
							_stateVars2.boatCastle = obj["Boat Castle"]

							if _stateVars2.boatCastle then
								state = 56
							else
								state = 55
							end
						elseif state == 55 then
							state = 58
						elseif state == 56 then
							if _stateVars2.boatCastle:FindFirstChild("Summoner") then
								state = 57
							else
								state = 58
							end
						elseif state == 57 then
							_stateVars2.boatCastle.Summoner:FindFirstChild("Circle")
							state = 58
						elseif state == 58 then
							task.wait()
							local targetCf = _stateVars2.boatCastle and _stateVars2.boatCastle.WorldPivot
							if not targetCf then
								local castleLoc = workspace._WorldOrigin.Locations:FindFirstChild("Castle on the Sea")
								if castleLoc then
									targetCf = castleLoc.CFrame
								end
							end
							if not IsZou or not targetCf then
								state = 74
							else
								tbl14:To(targetCf)
								_stateVars2.boatCastle = obj["Boat Castle"]

								if _stateVars2.boatCastle then
									state = 60
								else
									state = 59
								end
							end
						elseif state == 59 then
							state = 58
						elseif state == 60 then
							if _stateVars2.boatCastle:FindFirstChild("Summoner") then
								state = 61
							else
								state = 58
							end
						end
					elseif state <= 120 then
						if state == 61 then
							_stateVars2.circle = _stateVars2.boatCastle.Summoner:FindFirstChild("Circle")

							if _stateVars2.circle then
								state = 62
							else
								state = 58
							end
						elseif state == 62 then
							if #_stateVars2.circle:GetChildren() ~= 4 then
								state = 66
							else
								state = 63
							end
						elseif state == 63 then
							task.wait()
							local targetCf = _stateVars2.boatCastle and _stateVars2.boatCastle.WorldPivot
							if not targetCf then
								local castleLoc = workspace._WorldOrigin.Locations:FindFirstChild("Castle on the Sea")
								if castleLoc then
									targetCf = castleLoc.CFrame
								end
							end
							if not IsZou or not targetCf then
								state = 74
							else
								tbl14:To(targetCf)
								_stateVars2.boatCastle = obj["Boat Castle"]
								_stateVars2.circle = _stateVars2.boatCastle and _stateVars2.boatCastle:FindFirstChild("Summoner")

								if _stateVars2.circle then
									state = 64
								else
									state = 65
								end
							end
						elseif state == 64 then
							_stateVars2.circle = _stateVars2.boatCastle.Summoner:FindFirstChild("Circle")
							state = 65
						elseif state == 65 then
							if not _stateVars2.circle or #_stateVars2.circle:GetChildren() ~= 4 then
								state = 63
							else
								state = 66
							end
						elseif state == 66 then
							do
								local v306, v307, v308 = pairs(_stateVars2.circle:GetChildren())
								_stateVars2.n20 = 0
								_stateVars2.v193 = v306
								v148 = v307
								v149 = v308
							end

							state = 67
						elseif state == 67 then
							local v306
							v306, v46 = _stateVars2.v193(v148, v149)
							v149 = v306

							if v306 ~= nil then
								state = 68
							else
								state = 71
							end
						elseif state == 68 then
							_stateVars2.v194 = v46
							state = 69
						elseif state == 69 then
							if _stateVars2.v194:IsA("Part") then
								state = 70
							else
								state = 67
							end
						elseif state == 70 then
							local skinInfo = getIdFromColorSetValues(_stateVars2.v194.Color)
							if skinInfo and skinInfo.Index then
								tbl9.Summoners[skinInfo.Index.StorageKey] = _stateVars2.v194
							end
							_stateVars2.n20 += 1

							do
								local v306
								v306, v47 = _stateVars2.v193(v148, v149)
								v149 = v306

								if v306 ~= nil then
									state = 73
								else
									state = 71
								end
							end
						elseif state == 71 then
							if _stateVars2.n20 ~= 3 then
								state = 1057
							else
								state = 72
							end
						elseif state == 72 then
							workspace:SetAttribute("LastTimeSummoner", tick())
							state = 1057
						elseif state == 73 then
							_stateVars2.v194 = v47
							state = 69
						elseif state == 74 then
							if IsTravelBlocked() then
								state = 98
							else
								state = 75
							end
						elseif state == 75 then
							if tbl8["Zou Quest"] then
								state = 76
							else
								state = 98
							end
						elseif state == 76 then
							printf("Zou Quest")

							if tbl9.ZQuestProgress ~= 1 then
								state = 78
							else
								state = 77
							end
						elseif state == 77 then
							do
								local v306 = Invoke
								local v307 = bit32.band(_stateVars2.n18, _stateVars2.n16)
								v306("CommF_", "TravelZou")
								_stateVars2.n18 = v307 - 3652845536
							end

							state = 78
						elseif state == 78 then
							if tbl9.ZQuestProgress then
								state = 86
							else
								state = 79
							end
						elseif state == 79 then
							_stateVars2.donSwan2 = fn5("Don Swan")

							if _stateVars2.donSwan2 then
								state = 80
							else
								state = 86
							end
						elseif state == 80 then
							if _stateVars2.donSwan2:IsA("Part") then
								state = 85
							else
								state = 81
							end
						elseif state == 81 then
							if _stateVars2.donSwan2:IsA("Model") then
								state = 82
							else
								state = 86
							end
						elseif state == 82 then
							task.wait()
							AttackTarget(_stateVars2.donSwan2)

							if tbl8["Zou Quest"] then
								state = 86
							else
								state = 83
							end
						elseif state == 83 then
							if _stateVars2.donSwan2.Parent then
								state = 84
							else
								state = 86
							end
						elseif state == 84 then
							if not (_stateVars2.donSwan2.Humanoid.Health <= 0) then
								state = 82
							else
								state = 86
							end
						elseif state == 85 then
							tbl14:To(_stateVars2.donSwan2.CFrame * CFrame.new(0, 30, 0))
							state = 86
						elseif state == 86 then
							if tbl9.ZQuestProgress ~= 0 then
								state = 1057
							else
								state = 87
							end
						elseif state == 87 then
							ripIndra = fn5("rip_indra")
							_stateVars2.flag6 = false

							if ripIndra.Parent.Name ~= "Enemies" then
								state = 89
							else
								state = 88
							end
						elseif state == 88 then
							if ripIndra then
								state = 90
							else
								state = 97
							end
						elseif state == 89 then
							local v306, connect

							do
								Invoke("CommF_", "ZQuestProgress", "Begin")

								do
									local onClientEvent2 = remotes.RefreshZQuestPro.OnClientEvent
									v306 = onClientEvent2
									connect = onClientEvent2.Connect
								end
							end

							do
								local v307 = bit32.bxor(_stateVars2.n18, 2919901058)

								local function fn15(arg)
									local flag26 = arg == "cutscene"
									v307 = bit32.bxor(v307, 3161433053)

									if flag26 then
										_stateVars2.flag6 = true

										while wait() do
											Invoke("CommF_", "TravelZou")
										end
									end
								end

								v307 = bit32.bxor(v307, _stateVars2.n16 + 1959079033)
								connect(v306, fn15)
							end

							_stateVars2.n16 = bit32.bxor(_stateVars2.n16 - _stateVars2.n18, 1808946538)

							if ripIndra then
								state = 90
							else
								state = 97
							end
						elseif state == 90 then
							if ripIndra:IsA("Part") then
								state = 96
							else
								state = 91
							end
						elseif state == 91 then
							if ripIndra:IsA("Model") then
								state = 92
							else
								state = 97
							end
						elseif state == 92 then
							task.wait()
							AttackTarget(ripIndra)

							if _stateVars2.flag6 then
								state = 97
							else
								state = 93
							end
						elseif state == 93 then
							if tbl8["Zou Quest"] then
								state = 94
							else
								state = 97
							end
						elseif state == 94 then
							if ripIndra.Parent then
								state = 95
							else
								state = 97
							end
						elseif state == 95 then
							if not (ripIndra.Humanoid.Health <= 0) then
								state = 92
							else
								state = 97
							end
						elseif state == 96 then
							tbl14:To(ripIndra.CFrame * CFrame.new(0, 30, 0))
							state = 97
						elseif state == 97 then
							state = 1057
						elseif state == 98 then
							if IsTravelBlocked() then
								state = 116
							else
								state = 99
							end
						elseif state == 99 then
							if not (localPlayer2.Data.Level.Value >= 700) then
								state = 116
							else
								state = 100
							end
						elseif state == 100 then
							printf("Dressrosa Quest")
							_stateVars2.CommF_ = Invoke("CommF_", "DressrosaQuestProgress")

							if _stateVars2.CommF_.TalkedDetective then
								state = 102
							else
								state = 101
							end
						elseif state == 101 then
							Invoke("CommF_", "DressrosaQuestProgress", "Detective")
							state = 102
						elseif state == 102 then
							if _stateVars2.CommF_.UsedKey then
								state = 104
							else
								state = 103
							end
						elseif state == 103 then
							local n56, v306, v307, v308

							do
								n56 = _stateVars2.n19 + _stateVars2.n18
								Invoke("CommF_", "DressrosaQuestProgress", "UseKey")

								do
									local v309 = table.pack((bit32.band(_stateVars2.n16, 4294967295)))
									v306 = table.pack((bit32.band(n56, 4294967295)))
									v307 = table.pack((bit32.band(v309[1], 65535)))
									v308 = table.pack((bit32.rshift(v309[1], 16)))
								end
							end

							do
								local v309 = table.pack((bit32.band(v306[1], 65535)))
								_stateVars2.n19 = n56 + 1504816470
								_stateVars2.n16 = bit32.band(v307[1] * v309[1] + bit32.lshift(bit32.band(v307[1] * bit32.rshift(v306[1], 16) + v308[1] * v309[1], 65535), 16), 4294967295) - 4156195078
							end

							state = 104
						elseif state == 104 then
							if _stateVars2.CommF_.KilledIceBoss then
								state = 112
							else
								state = 105
							end
						elseif state == 105 then
							_stateVars2.iceAdmiral = fn5("Ice Admiral")

							if _stateVars2.iceAdmiral then
								state = 106
							else
								state = 112
							end
						elseif state == 106 then
							if _stateVars2.iceAdmiral:IsA("Part") then
								state = 111
							else
								state = 107
							end
						elseif state == 107 then
							if _stateVars2.iceAdmiral:IsA("Model") then
								state = 108
							else
								state = 112
							end
						elseif state == 108 then
							task.wait()
							AttackTarget(_stateVars2.iceAdmiral)

							do
								local parent = _stateVars2.iceAdmiral.Parent
								_stateVars2.flag7 = not parent

								if parent then
									state = 110
								else
									state = 109
								end
							end
						elseif state == 109 then
							if _stateVars2.flag7 then
								state = 112
							else
								state = 108
							end
						elseif state == 110 then
							if _stateVars2.iceAdmiral.Humanoid.Health <= 0 then
								state = 112
							else
								state = 108
							end
						elseif state == 111 then
							tbl14:To(_stateVars2.iceAdmiral.CFrame * CFrame.new(0, 30, 0))
							state = 112
						elseif state == 112 then
							if _stateVars2.CommF_.TalkedDetective then
								state = 113
							else
								state = 1057
							end
						elseif state == 113 then
							if _stateVars2.CommF_.UsedKey then
								state = 114
							else
								state = 1057
							end
						elseif state == 114 then
							if _stateVars2.CommF_.KilledIceBoss then
								state = 115
							else
								state = 1057
							end
						elseif state == 115 then
							Invoke("CommF_", "TravelDressrosa")
							state = 1057
						elseif state == 116 then
							if tbl11["Pole (1st Form)"] then
								state = 125
							else
								state = 117
							end
						elseif state == 117 then
							if tbl8["Pole (1st Form)"] then
								state = 118
							else
								state = 125
							end
						elseif state == 118 then
							printf("Defeat Thunder God")
							thunderGod = fn5("Thunder God")

							if thunderGod then
								state = 119
							else
								state = 1057
							end
						elseif state == 119 then
							if thunderGod:IsA("Part") then
								state = 124
							else
								state = 120
							end
						elseif state == 120 then
							if thunderGod:IsA("Model") then
								state = 121
							else
								state = 1057
							end
						end
					elseif state <= 180 then
						if state == 121 then
							task.wait()
							AttackTarget(thunderGod)

							if tbl8["Pole (1st Form)"] then
								state = 122
							else
								state = 1057
							end
						elseif state == 122 then
							if thunderGod.Parent then
								state = 123
							else
								state = 1057
							end
						elseif state == 123 then
							if not (thunderGod.Humanoid.Health <= 0) then
								state = 121
							else
								state = 1057
							end
						elseif state == 124 then
							tbl14:To(thunderGod.CFrame * CFrame.new(0, 30, 0))
							state = 1057
						elseif state == 125 then
							if tbl11.Saber then
								state = 162
							else
								state = 126
							end
						elseif state == 126 then
							if tbl8.Saber then
								state = 127
							else
								state = 162
							end
						elseif state == 127 then
							printf("Saber Quest")
							proQuestProgress = tbl9.ProQuestProgress

							if table.find(proQuestProgress.Plates, false) then
								state = 128
							else
								state = 134
							end
						elseif state == 128 then
							do
								local v306 = pairs
								local plates = proQuestProgress.Plates
								_stateVars2.v195 = bit32.bxor(_stateVars2.n18, 4294967295)
								_stateVars2.v196, _stateVars2.v197, v150 = v306(plates)
							end

							state = 129
						elseif state == 129 then
							v48, v49 = _stateVars2.v196(_stateVars2.v197, v150)
							v150 = v48

							if v48 ~= nil then
								state = 130
							else
								state = 133
							end
						elseif state == 130 then
							_stateVars2.v198 = v48
							_stateVars2.v199 = v49
							state = 131
						elseif state == 131 then
							if _stateVars2.v199 ~= false then
								state = 129
							else
								state = 132
							end
						elseif state == 132 then
							Invoke("CommF_", "ProQuestProgress", "Plate", _stateVars2.v198)
							v50, v51 = _stateVars2.v196(_stateVars2.v197, v150)
							v150 = v50

							if v50 ~= nil then
								state = 161
							else
								state = 133
							end
						elseif state == 133 then
							_stateVars2.n18 = _stateVars2.v195 + 1285334357
							state = 134
						elseif state == 134 then
							if proQuestProgress.UsedTorch then
								state = 136
							else
								state = 135
							end
						elseif state == 135 then
							Invoke("CommF_", "ProQuestProgress", "GetTorch")
							Invoke("CommF_", "ProQuestProgress", "DestroyTorch")
							state = 136
						elseif state == 136 then
							if proQuestProgress.UsedCup then
								state = 140
							else
								state = 137
							end
						elseif state == 137 then
							Invoke("CommF_", "ProQuestProgress", "GetCup")
							_stateVars2.v200 = Invoke
							_stateVars2.cup = localPlayer2.Backpack:FindFirstChild("Cup")

							if _stateVars2.cup then
								state = 139
							else
								state = 138
							end
						elseif state == 138 then
							_stateVars2.cup = localPlayer2.Character:FindFirstChild("Cup")
							state = 139
						elseif state == 139 then
							_stateVars2.v200("CommF_", "ProQuestProgress", "FillCup", _stateVars2.cup)
							Invoke("CommF_", "ProQuestProgress", "SickMan")
							state = 140
						elseif state == 140 then
							if proQuestProgress.TalkedSon then
								state = 142
							else
								state = 141
							end
						elseif state == 141 then
							Invoke("CommF_", "ProQuestProgress", "RichSon")
							Invoke("CommF_", "ProQuestProgress", "DestroyTorch")
							state = 142
						elseif state == 142 then
							if proQuestProgress.KilledMob then
								state = 150
							else
								state = 143
							end
						elseif state == 143 then
							_stateVars2.mobLeader = fn5("Mob Leader")

							if _stateVars2.mobLeader then
								state = 144
							else
								state = 150
							end
						elseif state == 144 then
							if _stateVars2.mobLeader:IsA("Part") then
								state = 149
							else
								state = 145
							end
						elseif state == 145 then
							if _stateVars2.mobLeader:IsA("Model") then
								state = 146
							else
								state = 150
							end
						elseif state == 146 then
							task.wait()
							AttackTarget(_stateVars2.mobLeader)

							if tbl8.Saber then
								state = 147
							else
								state = 150
							end
						elseif state == 147 then
							if _stateVars2.mobLeader.Parent then
								state = 148
							else
								state = 150
							end
						elseif state == 148 then
							if not (_stateVars2.mobLeader.Humanoid.Health <= 0) then
								state = 146
							else
								state = 150
							end
						elseif state == 149 then
							tbl14:To(_stateVars2.mobLeader.CFrame * CFrame.new(0, 30, 0))
							state = 150
						elseif state == 150 then
							if proQuestProgress.UsedRelic then
								state = 152
							else
								state = 151
							end
						elseif state == 151 then
							Invoke("CommF_", "ProQuestProgress", "RichSon")
							Invoke("CommF_", "ProQuestProgress", "PlaceRelic")
							state = 152
						elseif state == 152 then
							if proQuestProgress.KilledShanks then
								state = 160
							else
								state = 153
							end
						elseif state == 153 then
							saberExpert = fn5("Saber Expert")

							if saberExpert then
								state = 154
							else
								state = 160
							end
						elseif state == 154 then
							if saberExpert:IsA("Part") then
								state = 159
							else
								state = 155
							end
						elseif state == 155 then
							if saberExpert:IsA("Model") then
								state = 156
							else
								state = 160
							end
						elseif state == 156 then
							task.wait()
							AttackTarget(saberExpert)

							if tbl8.Saber then
								state = 157
							else
								state = 160
							end
						elseif state == 157 then
							if saberExpert.Parent then
								state = 158
							else
								state = 160
							end
						elseif state == 158 then
							if not (saberExpert.Humanoid.Health <= 0) then
								state = 156
							else
								state = 160
							end
						elseif state == 159 then
							tbl14:To(saberExpert.CFrame * CFrame.new(0, 30, 0))
							state = 160
						elseif state == 160 then
							getsenv(localPlayer2.PlayerScripts.QuestPro):refresh()
							state = 1057
						elseif state == 161 then
							_stateVars2.v198 = v50
							_stateVars2.v199 = v51
							state = 131
						elseif state == 162 then
							if tbl8.Factory then
								state = 1050
							else
								state = 163
							end
						elseif state == 163 then
							if tbl8["Cursed Captain"] then
								state = 1042
							else
								state = 164
							end
						elseif state == 164 then
							if tbl8["Tide Keeper"] then
								state = 1034
							else
								state = 165
							end
						elseif state == 165 then
							if tbl8["Awakened Ice Admiral"] then
								state = 1027
							else
								state = 166
							end
						elseif state == 166 then
							_stateVars2.n19 = _stateVars2.n19 + 203395211 - 203395211

							if tbl8["Don Swan"] then
								state = 1020
							else
								state = 167
							end
						elseif state == 167 then
							if tbl8.Bartilo then
								state = 976
							else
								state = 168
							end
						elseif state == 168 then
							if tbl8.EvoRaceV2 then
								state = 967
							else
								state = 169
							end
						elseif state == 169 then
							if not IsZou or tbl9.Unlockables.DefeatedIndraTrueForm then
								state = 184
							else
								state = 170
							end
						elseif state == 170 then
							if tbl9.TushitaProgress then
								state = 171
							else
								state = 184
							end
						elseif state == 171 then
							if tbl9.TushitaProgress.OpenedDoor then
								state = 184
							else
								state = 172
							end
						elseif state == 172 then
							if localPlayer2.Data.SpawnPoint.Value ~= "Hydra1" then
								state = 173
							else
								state = 184
							end
						elseif state == 173 then
							printf("Set Spawn Hydra 1")

							do
								local v306, v307, v308 = pairs(v12)
								_stateVars2.v201 = nil
								_stateVars2.v202 = v306
								v151 = v307
								v152 = v308
							end

							state = 174
						elseif state == 174 then
							do
								local v306
								v52, v306 = _stateVars2.v202(v151, v152)
							end

							v152 = v52

							if v52 ~= nil then
								state = 175
							else
								state = 182
							end
						elseif state == 175 then
							_stateVars2.v203 = v52
							state = 176
						elseif state == 176 then
							if _stateVars2.v203.Name ~= "Set Home Point" then
								state = 174
							else
								state = 177
							end
						elseif state == 177 then
							_stateVars2.magnitude = (workspace._WorldOrigin.PlayerSpawns.Pirates.Hydra1.WorldPivot.p - _stateVars2.v203:GetAttribute("FloorPos")).magnitude

							if _stateVars2.v201 then
								state = 180
							else
								state = 178
							end
						elseif state == 178 then
							_stateVars2.v201 = _stateVars2.v203

							do
								local v306
								v53, v306 = _stateVars2.v202(v151, v152)
							end

							v152 = v53

							if v53 ~= nil then
								state = 179
							else
								state = 182
							end
						elseif state == 179 then
							_stateVars2.v203 = v53
							state = 176
						elseif state == 180 then
							if not (_stateVars2.magnitude < (workspace._WorldOrigin.PlayerSpawns.Pirates.Hydra1.WorldPivot.p - _stateVars2.v201:GetAttribute("FloorPos")).magnitude) then
								state = 174
							else
								state = 181
							end
						end
					elseif state <= 240 then
						if state == 181 then
							_stateVars2.v201 = _stateVars2.v203

							do
								local v306
								v54, v306 = _stateVars2.v202(v151, v152)
							end

							v152 = v54

							if v54 ~= nil then
								state = 183
							else
								state = 182
							end
						elseif state == 182 then
							if _stateVars2.v201 then
								tbl14:To(CFrame.new(_stateVars2.v201:GetAttribute("FloorPos")))
								Invoke("CommF_", "SetSpawnPoint")
								state = 1057
							else
								state = 184
							end
						elseif state == 183 then
							_stateVars2.v203 = v54
							state = 176
						elseif state == 184 then
							if tbl8.Indra then
								state = 185
							else
								state = 187
							end
						elseif state == 185 then
							if tbl9.TushitaProgress then
								state = 186
							else
								state = 187
							end
						elseif state == 186 then
							if tbl9.TushitaProgress.OpenedDoor then
								state = 944
							else
								state = 187
							end
						elseif state == 187 then
							_stateVars2.n19 = _stateVars2.n19 + _stateVars2.n16 + 1726450018

							if tbl8.Tushita then
								state = 906
							else
								state = 188
							end
						elseif state == 188 then
							do
								local cursedDualKatana = tbl8["Cursed Dual Katana"]
								_stateVars2.n18 = bit32.bor(_stateVars2.n18, _stateVars2.n19) + 4152351420

								if cursedDualKatana then
									state = 690
								else
									state = 189
								end
							end
						elseif state == 189 then
							if tbl8["Hallow Scythe"] then
								state = 682
							else
								state = 190
							end
						elseif state == 190 then
							if tbl9["Pirate Raid"] then
								state = 665
							else
								state = 191
							end
						elseif state == 191 then
							if tbl8["Cake Raid Boss"] then
								state = 193
							else
								state = 192
							end
						elseif state == 192 then
							if tbl8["Spawn Dough King"] then
								state = 193
							else
								state = 194
							end
						elseif state == 193 then
							local flag26 = tonumber(tbl9["Cake Prince"]) == nil
							_stateVars2.n18 = bit32.bxor(bit32.bxor(_stateVars2.n18, _stateVars2.n19), 713701348)

							if flag26 then
								state = 642
							else
								state = 194
							end
						elseif state == 194 then
							if tbl8.EliteHunter then
								state = 195
							else
								state = 214
							end
						elseif state == 195 then
							if tbl9["Elite Boss"] then
								state = 196
							else
								state = 214
							end
						elseif state == 196 then
							if tbl8["Shark Anchor"] then
								state = 214
							else
								state = 197
							end
						elseif state == 197 then
							printf("Elite Hunter Quest")
							_stateVars2.n21 = _stateVars2.n19 - 54477012
							eliteBoss = tbl9["Elite Boss"]

							if eliteBoss then
								state = 198
							else
								state = 213
							end
						elseif state == 198 then
							local isPart = eliteBoss:IsA("Part")
							_stateVars2.v204 = bit32.band(_stateVars2.n18, 3545701407)

							if isPart then
								state = 211
							else
								state = 199
							end
						elseif state == 199 then
							if eliteBoss:IsA("Model") then
								state = 200
							else
								state = 212
							end
						elseif state == 200 then
							task.wait()
							_stateVars2.flag8 = not v38

							if v38 then
								state = 202
							else
								state = 201
							end
						elseif state == 201 then
							if _stateVars2.flag8 then
								state = 203
							else
								state = 205
							end
						elseif state == 202 then
							if v38.Info.Name:split(":")[1] ~= "Elite" then
								state = 203
							else
								state = 205
							end
						elseif state == 203 then
							if not (GetDistance(eliteBoss.HumanoidRootPart) < 50) then
								state = 205
							else
								state = 204
							end
						elseif state == 204 then
							Invoke("CommF_", "EliteHunter")
							state = 205
						elseif state == 205 then
							AttackTarget(eliteBoss, true)
							_stateVars2.eliteHunter = tbl8.EliteHunter

							if _stateVars2.eliteHunter then
								state = 206
							else
								state = 207
							end
						elseif state == 206 then
							_stateVars2.eliteHunter = tbl9["Elite Boss"]
							state = 207
						elseif state == 207 then
							if _stateVars2.eliteHunter then
								state = 208
							else
								state = 212
							end
						elseif state == 208 then
							if tbl9["Elite Boss"] then
								state = 209
							else
								state = 212
							end
						elseif state == 209 then
							if eliteBoss.Parent then
								state = 210
							else
								state = 212
							end
						elseif state == 210 then
							if not (eliteBoss.Humanoid.Health <= 0) then
								state = 200
							else
								state = 212
							end
						elseif state == 211 then
							tbl14:To(eliteBoss.CFrame * CFrame.new(0, 30, 0))
							state = 212
						elseif state == 212 then
							_stateVars2.n18 = _stateVars2.v204 - 3690446176
							state = 213
						elseif state == 213 then
							_stateVars2.n19 = _stateVars2.n21 + 54477012
							state = 1057
						elseif state == 214 then
							if tbl11.Yama then
								state = 219
							else
								state = 215
							end
						elseif state == 215 then
							if not IsZou or not (tbl9.EliteHunter >= 30) then
								state = 219
							else
								state = 216
							end
						elseif state == 216 then
							printf("Pickup Yama")
							local waterfall = obj.Waterfall
							_stateVars2.sealedKatana = waterfall and waterfall:FindFirstChild("SealedKatana")

							if _stateVars2.sealedKatana then
								state = 218
							else
								state = 217
							end
						elseif state == 217 then
							local targetCf = obj.Waterfall and obj.Waterfall.WorldPivot
							if not targetCf then
								local hydraLoc = workspace._WorldOrigin.Locations:FindFirstChild("Hydra Island")
								if hydraLoc then
									targetCf = hydraLoc.CFrame
								end
							end
							if targetCf then
								tbl14:To(targetCf)
							end
							state = 1057
						elseif state == 218 then
							fireclickdetector(_stateVars2.sealedKatana:FindFirstChildWhichIsA("ClickDetector", true))
							state = 1057
						elseif state == 219 then
							if tbl9.ElectricClaw then
								state = 220
							else
								state = 224
							end
						elseif state == 220 then
							if tbl9.ElectricClaw.Progress ~= 4 then
								state = 224
							else
								state = 221
							end
						elseif state == 221 then
							printf("Electric Claw Quest")
							_stateVars2.n22 = workspace._WorldOrigin.Locations.Mansion.CFrame * CFrame.new(0, 50, 0)

							if not (GetDistance(_stateVars2.n22) > 10) then
								state = 223
							else
								state = 222
							end
						elseif state == 222 then
							task.wait()
							tbl14:To(_stateVars2.n22)

							if not (GetDistance(_stateVars2.n22) <= 10) then
								state = 222
							else
								state = 223
							end
						elseif state == 223 then
							Invoke("CommF_", "BuyElectricClaw", "Start")
							state = 1057
						elseif state == 224 then
							if tbl8.Godhuman then
								state = 225
							else
								state = 261
							end
						elseif state == 225 then
							if tbl8.PickUpFightingStyle then
								state = 261
							else
								state = 226
							end
						elseif state == 226 then
							local gobackEvoRace, v306, v307, v308

							do
								gobackEvoRace = tbl8.GobackEvoRace

								do
									local v309 = table.pack((bit32.band(_stateVars2.n18, 4294967295)))
									v306 = table.pack((bit32.band(_stateVars2.n19, 4294967295)))
									v307 = table.pack((bit32.band(v309[1], 65535)))
									v308 = table.pack((bit32.rshift(v309[1], 16)))
								end
							end

							do
								local v309 = table.pack((bit32.band(v306[1], 65535)))
								_stateVars2.n18 = bit32.bxor(bit32.band(v307[1] * v309[1] + bit32.lshift(bit32.band(v307[1] * bit32.rshift(v306[1], 16) + v308[1] * v309[1], 65535), 16), 4294967295), 3278272450)
							end

							if gobackEvoRace then
								state = 261
							else
								state = 227
							end
						elseif state == 227 then
							printf("Godhuman Materials")

							if tbl12["Dragon Scale"] then
								state = 228
							else
								state = 229
							end
						elseif state == 228 then
							if not (tbl12["Dragon Scale"].Count < 20) then
								state = 230
							else
								state = 229
							end
						elseif state == 229 then
							_stateVars2.dragonScale = tbl5[str]["Dragon Scale"]

							if _stateVars2.dragonScale then
								state = 240
							else
								state = 1057
							end
						elseif state == 230 then
							if tbl12["Fish Tail"] then
								state = 231
							else
								state = 232
							end
						elseif state == 231 then
							if not (tbl12["Fish Tail"].Count < 20) then
								state = 233
							else
								state = 232
							end
						elseif state == 232 then
							_stateVars2.dragonScale = tbl5[str]["Fish Tail"]

							if _stateVars2.dragonScale then
								state = 240
							else
								state = 1057
							end
						elseif state == 233 then
							if tbl12["Magma Ore"] then
								state = 234
							else
								state = 235
							end
						elseif state == 234 then
							if not (tbl12["Magma Ore"].Count < 20) then
								state = 236
							else
								state = 235
							end
						elseif state == 235 then
							_stateVars2.dragonScale = tbl5[str]["Magma Ore"]

							if _stateVars2.dragonScale then
								state = 240
							else
								state = 1057
							end
						elseif state == 236 then
							if tbl12["Mystic Droplet"] then
								state = 237
							else
								state = 238
							end
						elseif state == 237 then
							_stateVars2.dragonScale = nil

							if not (tbl12["Mystic Droplet"].Count < 20) then
								state = 239
							else
								state = 238
							end
						elseif state == 238 then
							_stateVars2.dragonScale = tbl5[str]["Mystic Droplet"]
							_stateVars2.n19 = _stateVars2.n19 + _stateVars2.n18 + 1504816470

							if _stateVars2.dragonScale then
								state = 240
							else
								state = 1057
							end
						elseif state == 239 then
							if _stateVars2.dragonScale then
								state = 240
							else
								state = 1057
							end
						elseif state == 240 then
							local monsters3, v306, v307, v308

							do
								monsters3 = _stateVars2.dragonScale.Monsters

								do
									local v309 = table.pack((bit32.band(_stateVars2.n16, 4294967295)))
									v306 = table.pack((bit32.band(_stateVars2.n18, 4294967295)))
									v307 = table.pack((bit32.band(v309[1], 65535)))
									v308 = table.pack((bit32.rshift(v309[1], 16)))
								end
							end

							do
								local v309 = table.pack((bit32.band(v306[1], 65535)))
								_stateVars2.n16 = bit32.band(v307[1] * v309[1] + bit32.lshift(bit32.band(v307[1] * bit32.rshift(v306[1], 16) + v308[1] * v309[1], 65535), 16), 4294967295) + 2159482290
							end

							if monsters3 then
								state = 241
							else
								state = 1057
							end
						end
					elseif state <= 300 then
						if state == 241 then
							do
								local v306, v307, v308 = pairs(_stateVars2.dragonScale.Monsters)
								_stateVars2.huge = math.huge
								v55 = nil
								_stateVars2.v205 = v306
								_stateVars2.v206 = v307
								v153 = v308
							end

							state = 242
						elseif state == 242 then
							local v306
							v306, v56 = _stateVars2.v205(_stateVars2.v206, v153)
							v153 = v306

							if v306 ~= nil then
								state = 250
							else
								state = 243
							end
						elseif state == 243 then
							if v55 then
								state = 247
							else
								state = 244
							end
						elseif state == 244 then
							_stateVars2.v207 = EnemySpawns(_stateVars2.dragonScale.Monsters)

							if _stateVars2.v207 then
								state = 245
							else
								state = 1057
							end
						elseif state == 245 then
							tbl14:To(_stateVars2.v207.CFrame * CFrame.new(0, 50, 0))

							if not (GetMagnitude(_stateVars2.v207) < 500) then
								state = 1057
							else
								state = 246
							end
						elseif state == 246 then
							task.wait()
							tbl14:To(_stateVars2.v207.CFrame * CFrame.new(0, 50, 0))

							if not (GetMagnitude(_stateVars2.v207.CFrame * CFrame.new(0, 50, 0)) < 50) then
								state = 246
							else
								state = 1057
							end
						elseif state == 247 then
							task.wait()
							AttackTarget(v55)

							if tbl8.Godhuman then
								state = 248
							else
								state = 1057
							end
						elseif state == 248 then
							if v55.Parent then
								state = 249
							else
								state = 1057
							end
						elseif state == 249 then
							if not (v55.Humanoid.Health <= 0) then
								state = 247
							else
								state = 1057
							end
						elseif state == 250 then
							_stateVars2.v208 = v56
							v154, v155, v57 = pairs(workspace.Enemies:GetChildren())
							state = 251
						elseif state == 251 then
							local v306
							v306, v58 = v154(v155, v57)
							v57 = v306

							if v306 ~= nil then
								state = 252
							else
								state = 259
							end
						elseif state == 252 then
							_stateVars2.v209 = v58
							state = 253
						elseif state == 253 then
							if _stateVars2.v209.Name ~= _stateVars2.v208 then
								state = 251
							else
								state = 254
							end
						elseif state == 254 then
							_stateVars2.humanoid = _stateVars2.v209:FindFirstChildWhichIsA("Humanoid")

							if _stateVars2.v209:FindFirstChild("HumanoidRootPart") then
								state = 255
							else
								state = 251
							end
						elseif state == 255 then
							_stateVars2.v210 = GetDistance(_stateVars2.v209.HumanoidRootPart)

							if _stateVars2.humanoid then
								state = 256
							else
								state = 251
							end
						elseif state == 256 then
							if _stateVars2.humanoid.Health > 0 then
								state = 257
							else
								state = 251
							end
						elseif state == 257 then
							if not (_stateVars2.v210 < _stateVars2.huge) then
								state = 251
							else
								state = 258
							end
						elseif state == 258 then
							_stateVars2.huge = _stateVars2.v210
							v55 = _stateVars2.v209

							do
								local v306
								v306, v59 = v154(v155, v57)
								v57 = v306

								if v306 ~= nil then
									state = 260
								else
									state = 259
								end
							end
						elseif state == 259 then
							state = 242
						elseif state == 260 then
							_stateVars2.v209 = v59
							state = 253
						elseif state == 261 then
							if tbl8.CollectFruit then
								state = 262
							else
								state = 271
							end
						elseif state == 262 then
							if tbl8.CollectFruit.Parent ~= workspace then
								state = 271
							else
								state = 263
							end
						elseif state == 263 then
							_stateVars2.handle = tbl8.CollectFruit:FindFirstChild("Handle")
							printf("Get Fruit", _stateVars2.handle.Parent)
							state = 264
						elseif state == 264 then
							task.wait()

							if not (GetDistance(_stateVars2.handle) < 60) then
								state = 268
							else
								state = 265
							end
						elseif state == 265 then
							localPlayer2.Character.Humanoid:ChangeState(3)

							if _stateVars2.handle.Parent then
								state = 266
							else
								state = 268
							end
						elseif state == 266 then
							if _stateVars2.handle.Parent:GetAttribute("AttempAt") then
								state = 268
							else
								state = 267
							end
						elseif state == 267 then
							_stateVars2.handle.Parent:SetAttribute("AttempAt", workspace:GetServerTimeNow())
							state = 268
						elseif state == 268 then
							tbl14:To(_stateVars2.handle.CFrame)

							if ImportantCondition() then
								state = 269
							else
								state = 1057
							end
						elseif state == 269 then
							if tbl8.CollectFruit then
								state = 270
							else
								state = 1057
							end
						elseif state == 270 then
							if not tbl8.CollectFruit.Parent ~= workspace then
								state = 1057
							else
								state = 264
							end
						elseif state == 271 then
							if tbl8["Race V3"] then
								state = 627
							else
								state = 272
							end
						elseif state == 272 then
							_stateVars2.n23 = _stateVars2.n18 + 3837557405

							if not (attribute <= localPlayer2.Data.Level.Value) then
								state = 593
							else
								state = 273
							end
						elseif state == 273 then
							printf("Level Max")

							if ItemCheck("Sweet Chalice", true) then
								state = 545
							else
								state = 274
							end
						elseif state == 274 then
							_stateVars2.n19 = _stateVars2.n19 + 49013879 - 49013879

							if not tbl12["Mirror Fractal"] then
								state = 275
							else
								state = 287
							end
						elseif state == 275 then
							if tbl12["Conjured Cocoa"] then
								state = 276
							else
								state = 277
							end
						elseif state == 276 then
							if not (tbl12["Conjured Cocoa"].Count < 10) then
								state = 287
							else
								state = 277
							end
						elseif state == 277 then
							_stateVars2.conjuredCocoa = tbl5[str]["Conjured Cocoa"]
							_stateVars2.v211 = fn5(_stateVars2.conjuredCocoa.Monsters)

							if _stateVars2.v211 then
								state = 281
							else
								state = 278
							end
						elseif state == 278 then
							v60 = EnemySpawns(_stateVars2.conjuredCocoa.Monsters)

							if v60 then
								state = 279
							else
								state = 625
							end
						elseif state == 279 then
							tbl14:To(v60.CFrame * CFrame.new(0, 50, 0))

							if not (GetDistance(v60) < 500) then
								state = 625
							else
								state = 280
							end
						elseif state == 280 then
							task.wait()
							tbl14:To(v60.CFrame * CFrame.new(0, 50, 0))

							if not (GetDistance(v60) < 50) then
								state = 280
							else
								state = 625
							end
						elseif state == 281 then
							_stateVars2.now3 = tick()
							state = 282
						elseif state == 282 then
							task.wait()

							if AttackTarget(_stateVars2.v211) then
								state = 283
							else
								state = 625
							end
						elseif state == 283 then
							if not (tick() - _stateVars2.now3 > 30) then
								state = 285
							else
								state = 284
							end
						elseif state == 284 then
							if _stateVars2.v211.Humanoid.Health ~= _stateVars2.v211.Humanoid.MaxHealth then
								state = 285
							else
								state = 625
							end
						elseif state == 285 then
							if _stateVars2.v211.Parent then
								state = 286
							else
								state = 625
							end
						elseif state == 286 then
							if not (_stateVars2.v211.Humanoid.Health <= 0) then
								state = 282
							else
								state = 625
							end
						elseif state == 287 then
							if tbl12.Bones then
								state = 288
							else
								state = 534
							end
						elseif state == 288 then
							do
								local flag26 = tbl12.Bones.Count < 500
								_stateVars2.n16 = bit32.bxor(_stateVars2.n16 // 19, 2434184257)

								if flag26 then
									state = 534
								else
									state = 289
								end
							end
						elseif state == 289 then
							_stateVars2.sharkAnchor = tbl.Swords["Shark Anchor"]
							_stateVars2.n23 = _stateVars2.n23 // 136 - 1979378867

							if _stateVars2.sharkAnchor then
								state = 290
							else
								state = 295
							end
						elseif state == 290 then
							local masteryFruit = tbl8["Mastery Fruit"]
							_stateVars2.sharkAnchor = not masteryFruit

							if masteryFruit then
								state = 295
							else
								state = 291
							end
						elseif state == 291 then
							local masterySword = tbl8["Mastery Sword"]
							_stateVars2.sharkAnchor = not masterySword

							if masterySword then
								state = 295
							else
								state = 292
							end
						elseif state == 292 then
							_stateVars2.n24 = _stateVars2.n19 + _stateVars2.n23
							_stateVars2.value = localPlayer2.Data.Fragments.Value
							_stateVars2.fragmentsCap = tbl["Fragments Cap"]

							if _stateVars2.fragmentsCap then
								state = 294
							else
								state = 293
							end
						elseif state == 293 then
							_stateVars2.fragmentsCap = 50000
							state = 294
						elseif state == 294 then
							_stateVars2.n19 = _stateVars2.n24 + 1962226361

							if _stateVars2.value >= _stateVars2.fragmentsCap then
								state = 296
							else
								state = 480
							end
						elseif state == 295 then
							if _stateVars2.sharkAnchor then
								state = 296
							else
								state = 480
							end
						elseif state == 296 then
							if tbl11["Shark Anchor"] then
								state = 480
							else
								state = 297
							end
						elseif state == 297 then
							tbl8["Shark Anchor"] = true

							if tbl13["Shark Tooth Necklace"] then
								state = 302
							else
								state = 298
							end
						elseif state == 298 then
							if tbl12["Mutant Tooth"] then
								state = 299
							else
								state = 302
							end
						elseif state == 299 then
							if tbl12["Shark Tooth"] then
								state = 300
							else
								state = 302
							end
						elseif state == 300 then
							if not (tbl12["Shark Tooth"].Count >= 5) then
								state = 302
							else
								state = 301
							end
						end
					elseif state <= 360 then
						if state == 301 then
							CraftItem("ToothNecklace")
							state = 302
						elseif state == 302 then
							_stateVars2.n25 = _stateVars2.n16 - _stateVars2.n23

							if tbl13["Terror Jaw"] then
								state = 311
							else
								state = 303
							end
						elseif state == 303 then
							if tbl12["Terror Eyes"] then
								state = 304
							else
								state = 311
							end
						elseif state == 304 then
							if tbl12["Shark Tooth"] then
								state = 305
							else
								state = 311
							end
						elseif state == 305 then
							if tbl12["Shark Tooth"].Count >= 5 then
								state = 306
							else
								state = 311
							end
						elseif state == 306 then
							if tbl12["Mutant Tooth"] then
								state = 307
							else
								state = 311
							end
						elseif state == 307 then
							if not (tbl12["Mutant Tooth"].Count >= 2) then
								state = 311
							else
								state = 308
							end
						elseif state == 308 then
							if tbl12["Fool's Gold"] then
								state = 309
							else
								state = 311
							end
						elseif state == 309 then
							if not (tbl12["Fool's Gold"].Count > 10) then
								state = 311
							else
								state = 310
							end
						elseif state == 310 then
							CraftItem("TerrorJaw")
							state = 311
						elseif state == 311 then
							if tbl13["Terror Jaw"] then
								state = 312
							else
								state = 315
							end
						elseif state == 312 then
							if tbl13["Shark Tooth Necklace"] then
								state = 313
							else
								state = 315
							end
						elseif state == 313 then
							if tbl12["Monster Magnet"] then
								state = 315
							else
								state = 314
							end
						elseif state == 314 then
							CraftItem("SharkAnchor")
							state = 315
						elseif state == 315 then
							do
								local v306, v307, v308 = pairs(workspace.Enemies:GetChildren())
								v61 = nil
								_stateVars2.v212 = v306
								_stateVars2.v213 = v307
								v156 = v308
							end

							state = 316
						elseif state == 316 then
							local v306
							v306, v62 = _stateVars2.v212(_stateVars2.v213, v156)
							v156 = v306

							if v306 ~= nil then
								state = 317
							else
								state = 330
							end
						elseif state == 317 then
							_stateVars2.v214 = v62
							state = 318
						elseif state == 318 then
							_stateVars2.humanoidRootPart = _stateVars2.v214:FindFirstChild("HumanoidRootPart")

							if _stateVars2.humanoidRootPart then
								state = 320
							else
								state = 319
							end
						elseif state == 319 then
							_stateVars2.humanoidRootPart = _stateVars2.v214:FindFirstChild("RootPart")
							state = 320
						elseif state == 320 then
							_stateVars2.humanoid2 = _stateVars2.v214:FindFirstChildWhichIsA("Humanoid")

							if table.find({ "Shark", "SeaBeast", "Terrorshark", "Piranha" }, _stateVars2.v214.Name) then
								state = 321
							else
								state = 316
							end
						elseif state == 321 then
							if _stateVars2.humanoid2 then
								state = 322
							else
								state = 316
							end
						elseif state == 322 then
							if _stateVars2.humanoid2.Health > 0 then
								state = 323
							else
								state = 316
							end
						elseif state == 323 then
							if _stateVars2.humanoidRootPart then
								state = 324
							else
								state = 316
							end
						elseif state == 324 then
							if not (GetDistance(_stateVars2.humanoidRootPart) < 1000) then
								state = 316
							else
								state = 325
							end
						elseif state == 325 then
							if v61 then
								state = 328
							else
								state = 326
							end
						elseif state == 326 then
							v61 = _stateVars2.v214

							do
								local v306
								v306, v63 = _stateVars2.v212(_stateVars2.v213, v156)
								v156 = v306

								if v306 ~= nil then
									state = 327
								else
									state = 330
								end
							end
						elseif state == 327 then
							_stateVars2.v214 = v63
							state = 318
						elseif state == 328 then
							if not (v61.Humanoid.MaxHealth < _stateVars2.humanoid2.MaxHealth) then
								state = 316
							else
								state = 329
							end
						elseif state == 329 then
							v61 = _stateVars2.v214

							do
								local v306
								v306, v64 = _stateVars2.v212(_stateVars2.v213, v156)
								v156 = v306

								if v306 ~= nil then
									state = 479
								else
									state = 330
								end
							end
						elseif state == 330 then
							if v61 then
								state = 355
							else
								state = 331
							end
						elseif state == 331 then
							_stateVars2.v215, _stateVars2.v216, v157 = pairs(workspace.SeaBeasts:GetChildren())
							state = 332
						elseif state == 332 then
							local v306
							v306, v65 = _stateVars2.v215(_stateVars2.v216, v157)
							v157 = v306

							if v306 ~= nil then
								state = 333
							else
								state = 339
							end
						elseif state == 333 then
							_stateVars2.v217 = v65
							state = 334
						elseif state == 334 then
							if _stateVars2.v217.PrimaryPart then
								state = 335
							else
								state = 332
							end
						elseif state == 335 then
							if _stateVars2.v217:FindFirstChild("Health") then
								state = 336
							else
								state = 332
							end
						elseif state == 336 then
							if _stateVars2.v217.Health.Value > 0 then
								state = 337
							else
								state = 332
							end
						elseif state == 337 then
							if not (GetDistance(_stateVars2.v217.PrimaryPart) < 2000) then
								state = 332
							else
								state = 338
							end
						elseif state == 338 then
							v61 = _stateVars2.v217

							do
								local v306
								v306, v66 = _stateVars2.v215(_stateVars2.v216, v157)
								v157 = v306

								if v306 ~= nil then
									state = 354
								else
									state = 339
								end
							end
						elseif state == 339 then
							if v61 then
								state = 355
							else
								state = 340
							end
						elseif state == 340 then
							state = 341
						elseif state == 341 then
							_stateVars2.__fit11134, _stateVars2.__fis11134, _stateVars2.__fic11134 = pairs(workspace.Enemies:GetChildren())
							state = 342
						elseif state == 342 then
							t95, _stateVars2.v218 = (_stateVars2.__fit11134(_stateVars2.__fis11134, _stateVars2.__fic11134))
							_stateVars2.__fic11134 = t95

							if t95 == nil then
								state = 353
							else
								state = 343
							end
						elseif state == 343 then
							_stateVars2.n26 = _stateVars2.n19 - 192735657

							if _stateVars2.v218:GetAttribute("IsBoat") == true then
								state = 344
							else
								state = 352
							end
						elseif state == 344 then
							if _stateVars2.v218:FindFirstChild("Humanoid") then
								state = 345
							else
								state = 352
							end
						elseif state == 345 then
							if _stateVars2.v218:FindFirstChild("Health") then
								state = 346
							else
								state = 352
							end
						elseif state == 346 then
							if _stateVars2.v218.Health.Value > 0 then
								state = 347
							else
								state = 352
							end
						elseif state == 347 then
							if GetDistance(_stateVars2.v218.PrimaryPart) < 2000 then
								state = 348
							else
								state = 352
							end
						elseif state == 348 then
							if v61 then
								state = 350
							else
								state = 349
							end
						elseif state == 349 then
							v61 = _stateVars2.v218
							state = 352
						elseif state == 350 then
							if not (v61.Humanoid.Value < v61.Humanoid.Value) then
								state = 352
							else
								state = 351
							end
						elseif state == 351 then
							v61 = _stateVars2.v218
							state = 352
						elseif state == 352 then
							_stateVars2.n19 = _stateVars2.n26 + 192735657
							state = 342
						elseif state == 353 then
							state = 355
						elseif state == 354 then
							_stateVars2.v217 = v66
							state = 334
						elseif state == 355 then
							_stateVars2.n27 = _stateVars2.n25 // 185
							_stateVars2.v219 = GetBoat()

							if v61 then
								state = 379
							else
								state = 356
							end
						elseif state == 356 then
							if _stateVars2.v219 then
								state = 357
							else
								state = 361
							end
						elseif state == 357 then
							if not (_stateVars2.v219.Humanoid.Value <= 0) then
								state = 358
							else
								state = 359
							end
						elseif state == 358 then
							if not (_stateVars2.v219.VehicleSeat.Position.Y < 0) then
								state = 379
							else
								state = 359
							end
						elseif state == 359 then
							if not (_stateVars2.v219.Humanoid.Value <= 0) then
								state = 361
							else
								state = 360
							end
						elseif state == 360 then
							localPlayer2.Character.Humanoid.Health = 0
							state = 361
						end
					elseif state <= 420 then
						if state == 361 then
							do
								local v306, v307, v308 = pairs(workspace._WorldOrigin.BoatSpawns:GetChildren())
								_stateVars2.v220 = nil
								_stateVars2.v221 = v306
								v158 = v307
								v159 = v308
							end

							state = 362
						elseif state == 362 then
							local v306
							v306, v67 = _stateVars2.v221(v158, v159)
							v159 = v306

							if v306 ~= nil then
								state = 363
							else
								state = 369
							end
						elseif state == 363 then
							v68 = v67
							state = 364
						elseif state == 364 then
							_stateVars2.magnitude2 = (workspace._WorldOrigin.Locations["Tiki Outpost"].Position - v68.Position).Magnitude

							if _stateVars2.v220 then
								state = 367
							else
								state = 365
							end
						elseif state == 365 then
							_stateVars2.v220 = v68

							do
								local v306
								v306, v69 = _stateVars2.v221(v158, v159)
								v159 = v306

								if v306 ~= nil then
									state = 366
								else
									state = 369
								end
							end
						elseif state == 366 then
							v68 = v69
							state = 364
						elseif state == 367 then
							if not (_stateVars2.magnitude2 < (workspace._WorldOrigin.Locations["Tiki Outpost"].Position - _stateVars2.v220.Position).Magnitude) then
								state = 362
							else
								state = 368
							end
						elseif state == 368 then
							_stateVars2.v220 = v68

							do
								local v306
								v306, v70 = _stateVars2.v221(v158, v159)
								v159 = v306

								if v306 ~= nil then
									state = 378
								else
									state = 369
								end
							end
						elseif state == 369 then
							state = 370
						elseif state == 370 then
							task.wait()
							tbl14:To(_stateVars2.v220.CFrame)

							if not (GetDistance(_stateVars2.v220) < 10) then
								state = 370
							else
								state = 371
							end
						elseif state == 371 then
							if tbl9.Unlockables.SwanShip then
								state = 376
							else
								state = 372
							end
						elseif state == 372 then
							_stateVars2.name = localPlayer2.Team.Name
							_stateVars2.n28 = _stateVars2.n23 // _stateVars2.n19

							if tbl9.Unlockables[("%*Brigade"):format(_stateVars2.name)] then
								state = 374
							else
								state = 373
							end
						elseif state == 373 then
							do
								local v306 = Invoke
								local str3 = ("%*Brigade"):format(_stateVars2.name)
								v306("CommF_", "BuyBoat", str3)
							end

							state = 375
						elseif state == 374 then
							do
								local v306 = Invoke
								local str3 = ("%*GrandBrigade"):format(_stateVars2.name)
								v306("CommF_", "BuyBoat", str3)
							end

							state = 375
						elseif state == 375 then
							_stateVars2.n23 = _stateVars2.n28 - 1962226364
							state = 377
						elseif state == 376 then
							Invoke("CommF_", "BuyBoat", "Guardian")
							_stateVars2.n19 = _stateVars2.n19 + _stateVars2.n27 - 1274466
							state = 377
						elseif state == 377 then
							wait(1)
							state = 379
						elseif state == 378 then
							v68 = v70
							state = 364
						elseif state == 379 then
							if localPlayer2:GetAttribute("CurrentLocation") ~= "Rough Sea" then
								state = 383
							else
								state = 380
							end
						elseif state == 380 then
							task.wait()

							if localPlayer2.Character.Humanoid.Sit then
								state = 381
							else
								state = 382
							end
						elseif state == 381 then
							localPlayer2.Character.Humanoid:ChangeState(3)
							state = 382
						elseif state == 382 then
							do
								local cFrame2 = localPlayer2.Character.HumanoidRootPart.CFrame
								localPlayer2.Character.HumanoidRootPart.CFrame = CFrame.new(cFrame2.X, 1000, cFrame2.Z)
							end

							if localPlayer2:GetAttribute("CurrentLocation") ~= "Rough Sea" then
								state = 383
							else
								state = 380
							end
						elseif state == 383 then
							if v61 then
								state = 407
							else
								state = 384
							end
						elseif state == 384 then
							if _stateVars2.v219 then
								state = 389
							else
								state = 385
							end
						elseif state == 385 then
							if not (SeaExploration.dangerInfo.level >= 7) then
								state = 476
							else
								state = 386
							end
						elseif state == 386 then
							if localPlayer2.Character.Humanoid.Sit then
								state = 387
							else
								state = 388
							end
						elseif state == 387 then
							localPlayer2.Character.Humanoid:ChangeState(3)
							state = 388
						elseif state == 388 then
							tbl14:To(_stateVars2.v219.VehicleSeat.CFrame * CFrame.new(0, 50, 0))
							state = 476
						elseif state == 389 then
							if localPlayer2.Character.Humanoid.Sit then
								state = 390
							else
								state = 391
							end
						elseif state == 390 then
							if localPlayer2.Character.Humanoid.SeatPart ~= _stateVars2.v219.VehicleSeat then
								state = 391
							else
								state = 395
							end
						elseif state == 391 then
							if localPlayer2.Character.Humanoid.Sit then
								state = 392
							else
								state = 393
							end
						elseif state == 392 then
							localPlayer2.Character.Humanoid:ChangeState(3)
							state = 393
						elseif state == 393 then
							task.wait()
							tbl14:To(_stateVars2.v219.VehicleSeat.CFrame * CFrame.new(0, 10, 0))
							task.wait(1)
							_stateVars2.v219.VehicleSeat:Sit(localPlayer2.Character.Humanoid)

							if localPlayer2.Character.Humanoid.SeatPart == _stateVars2.v219.VehicleSeat then
								state = 395
							else
								state = 394
							end
						elseif state == 394 then
							if not _stateVars2.v219.Parent then
								state = 395
							else
								state = 393
							end
						elseif state == 395 then
							do
								_stateVars2.position3 = _stateVars2.v219.PrimaryPart.Position

								do
									local position10 = workspace._WorldOrigin.Locations["Castle on the Sea"].Position
									_stateVars2.n29 = _stateVars2.n19 + _stateVars2.n27
									_stateVars2.unit = (_stateVars2.position3 - Vector3.new(position10.X, _stateVars2.position3.Y, position10.Z)).Unit
								end
							end

							local dangerInfo = SeaExploration.dangerInfo
							_stateVars2.v222 = bit32.band(_stateVars2.n23, _stateVars2.n27)

							if not (dangerInfo.level > 7) then
								state = 397
							else
								state = 396
							end
						elseif state == 396 then
							_stateVars2.n30 = -100
							state = 398
						elseif state == 397 then
							_stateVars2.n30 = 100
							state = 398
						elseif state == 398 then
							if not (SeaExploration.dangerInfo.level < 2) then
								state = 400
							else
								state = 399
							end
						elseif state == 399 then
							_stateVars2.n30 = 500
							state = 400
						elseif state == 400 then
							local tween

							do
								local cframe

								do
									local n56 = _stateVars2.position3 + _stateVars2.unit * _stateVars2.n30
									cframe = CFrame.new(n56, n56 + _stateVars2.unit)
								end

								_stateVars2.cFrameValue = Instance.new("CFrameValue")
								_stateVars2.cFrameValue.Value = _stateVars2.v219.PrimaryPart.CFrame

								do
									local linear = Enum.EasingStyle.Linear
									tween = TweenService:Create(_stateVars2.cFrameValue, TweenInfo.new(GetDistance(_stateVars2.cFrameValue.Value.p, cframe.p) / 350, linear), { Value = cframe })
								end
							end

							local v306, connect

							do
								_stateVars2.flag9 = nil

								do
									local completed = tween.Completed
									v306 = completed
									connect = completed.Connect
								end
							end

							do
								local n56 = _stateVars2.n27 + 390588206

								local function fn15()
									_stateVars2.flag9 = true
									bit32.bxor(n56, 306970458)
								end

								local v307 = bit32.bxor(_stateVars2.n29, 850753538)
								n56 = bit32.bxor(n56, v307)
								connect(v306, fn15)
							end

							tween:Play()
							state = 401
						elseif state == 401 then
							if not _stateVars2.flag9 then
								state = 402
							else
								state = 406
							end
						elseif state == 402 then
							task.wait()

							if not (SeaExploration.dangerInfo.level >= 7) then
								state = 403
							else
								state = 406
							end
						elseif state == 403 then
							if localPlayer2.Character.Humanoid.Sit then
								state = 404
							else
								state = 406
							end
						elseif state == 404 then
							if localPlayer2.Character.Humanoid.SeatPart ~= _stateVars2.v219.VehicleSeat then
								state = 406
							else
								state = 405
							end
						elseif state == 405 then
							_stateVars2.v219.VehicleSeat.CFrame = _stateVars2.cFrameValue.Value
							state = 401
						elseif state == 406 then
							_stateVars2.cFrameValue:Destroy()
							_stateVars2.n19 = _stateVars2.n29 - 1274466
							_stateVars2.n23 = bit32.bxor(_stateVars2.v222, 2332593413)
							state = 476
						elseif state == 407 then
							if v61:GetAttribute("IsBoat") then
								state = 419
							else
								state = 408
							end
						elseif state == 408 then
							if v61.Parent ~= workspace.SeaBeasts then
								state = 409
							else
								state = 419
							end
						elseif state == 409 then
							task.wait()

							if localPlayer2.Character.Humanoid.Sit then
								state = 410
							else
								state = 411
							end
						elseif state == 410 then
							localPlayer2.Character.Humanoid:ChangeState(3)
							state = 411
						elseif state == 411 then
							if v61.Name ~= "Terrorshark" then
								state = 413
							else
								state = 412
							end
						elseif state == 412 then
							SetDodge(v61)
							state = 413
						elseif state == 413 then
							if v61:GetAttribute("UsingSkill") then
								state = 415
							else
								state = 414
							end
						elseif state == 414 then
							tbl14:To(CFrame.new(v61.PrimaryPart.Position + Vector3.new(0, 50, 0)))
							fn2()
							state = 416
						elseif state == 415 then
							tbl14:To(v61.PrimaryPart.CFrame * CFrame.new(0, 300, 20))
							state = 416
						elseif state == 416 then
							if v61.Parent then
								state = 417
							else
								state = 476
							end
						elseif state == 417 then
							if not (v61.Humanoid.Health <= 0) then
								state = 418
							else
								state = 476
							end
						elseif state == 418 then
							if localPlayer2:GetAttribute("CurrentLocation") ~= "Rough Sea" then
								state = 409
							else
								state = 476
							end
						elseif state == 419 then
							if v61.Parent ~= workspace.SeaBeasts then
								state = 423
							else
								state = 420
							end
						elseif state == 420 then
							task.wait()

							if localPlayer2.Character.Humanoid.Sit then
								state = 421
							else
								state = 422
							end
						end
					elseif state <= 480 then
						if state == 421 then
							localPlayer2.Character.Humanoid:ChangeState(3)
							state = 422
						elseif state == 422 then
							do
								local cFrame2 = localPlayer2.Character.HumanoidRootPart.CFrame
								localPlayer2.Character.HumanoidRootPart.CFrame = CFrame.new(cFrame2.X, 1000, cFrame2.Z)
							end

							if v61.Parent then
								state = 420
							else
								state = 423
							end
						elseif state == 423 then
							if v61.Parent ~= workspace.SeaBeasts then
								state = 426
							else
								state = 424
							end
						elseif state == 424 then
							if not (v61.HumanoidRootPart.CFrame.Y > -190) then
								state = 426
							else
								state = 425
							end
						elseif state == 425 then
							tbl14:To(v61.PrimaryPart.CFrame * CFrame.new(0, math.abs(v61.HumanoidRootPart.CFrame.Y) + 200, 100))
							state = 427
						elseif state == 426 then
							tbl14:To(v61.PrimaryPart.CFrame * CFrame.new(0, 0, 50))
							state = 427
						elseif state == 427 then
							if localPlayer2.Character.Humanoid.Sit then
								state = 428
							else
								state = 429
							end
						elseif state == 428 then
							localPlayer2.Character.Humanoid:ChangeState(3)
							state = 429
						elseif state == 429 then
							HitPart = v61.PrimaryPart

							if v61.Parent == workspace.SeaBeasts then
								state = 430
							else
								state = 432
							end
						elseif state == 430 then
							if not (v61.HumanoidRootPart.CFrame.Y > -190) then
								state = 432
							else
								state = 431
							end
						elseif state == 431 then
							local v306 = GetMagnitude(v61.PrimaryPart.CFrame * CFrame.new(0, math.abs(v61.HumanoidRootPart.CFrame.Y) + 200, 100))
							_stateVars2.n27 = bit32.rshift(_stateVars2.n27, 13) + 1274311

							if v306 < 50 then
								state = 434
							else
								state = 432
							end
						elseif state == 432 then
							if v61.Parent ~= workspace.SeaBeasts then
								state = 433
							else
								state = 476
							end
						elseif state == 433 then
							local v306 = GetMagnitude
							local cFrame2 = v61.PrimaryPart.CFrame
							local cframe = CFrame.new
							local v307 = bit32.lshift(_stateVars2.n23, 20)
							local flag26 = v306(cFrame2 * cframe(0, 0, 50)) < 50
							_stateVars2.n23 = bit32.bxor(v307, 1601883463)

							if flag26 then
								state = 434
							else
								state = 476
							end
						elseif state == 434 then
							_stateVars2.v223, v160, v161 = pairs({ "Melee", "Blox Fruit", "Sword" })
							state = 435
						elseif state == 435 then
							local v306
							v306, v71 = _stateVars2.v223(v160, v161)
							v161 = v306

							if v306 ~= nil then
								state = 436
							else
								state = 475
							end
						elseif state == 436 then
							_stateVars2.v224 = v71
							state = 437
						elseif state == 437 then
							_stateVars2.v225 = getWeapon(_stateVars2.v224)

							if _stateVars2.v225 then
								state = 438
							else
								state = 435
							end
						elseif state == 438 then
							if tbl26[_stateVars2.v224] then
								state = 440
							else
								state = 439
							end
						elseif state == 439 then
							tbl26[_stateVars2.v224] = {}
							state = 440
						elseif state == 440 then
							if tbl26[_stateVars2.v224][_stateVars2.v225.Name] then
								state = 442
							else
								state = 441
							end
						elseif state == 441 then
							tbl26[_stateVars2.v224][_stateVars2.v225.Name] = fn6(_stateVars2.v225)
							state = 442
						elseif state == 442 then
							_stateVars2.v226 = tbl26[_stateVars2.v224][_stateVars2.v225.Name]
							v162, v72, v73 = pairs(_stateVars2.v226.Cooldown)
							state = 443
						elseif state == 443 then
							v74, v75 = v162(v72, v73)
							v73 = v74

							if v74 ~= nil then
								state = 444
							else
								state = 474
							end
						elseif state == 444 then
							_stateVars2.v227 = v74
							_stateVars2.v228 = v75
							state = 445
						elseif state == 445 then
							if _stateVars2.v227 ~= "F" then
								state = 448
							else
								state = 446
							end
						elseif state == 446 then
							v76, v77 = v162(v72, v73)
							v73 = v76

							if v76 ~= nil then
								state = 447
							else
								state = 474
							end
						elseif state == 447 then
							_stateVars2.v227 = v76
							_stateVars2.v228 = v77
							state = 445
						elseif state == 448 then
							if _stateVars2.v227 ~= "V" then
								state = 450
							else
								state = 449
							end
						elseif state == 449 then
							if _stateVars2.v225:FindFirstChild("IsTransformed") then
								state = 443
							else
								state = 450
							end
						elseif state == 450 then
							local v306 = _stateVars2.v226.Lvl[_stateVars2.v227]

							if not (_stateVars2.v225:GetAttribute("Level") < v306) then
								state = 453
							else
								state = 451
							end
						elseif state == 451 then
							v78, v79 = v162(v72, v73)
							v73 = v78

							if v78 ~= nil then
								state = 452
							else
								state = 474
							end
						elseif state == 452 then
							_stateVars2.v227 = v78
							_stateVars2.v228 = v79
							state = 445
						elseif state == 453 then
							if _stateVars2.v225:FindFirstChild("AwakenedMoves") then
								state = 454
							else
								state = 458
							end
						elseif state == 454 then
							if _stateVars2.v225.AwakenedMoves:FindFirstChild(_stateVars2.v227) then
								state = 455
							else
								state = 458
							end
						elseif state == 455 then
							_stateVars2.v229 = _stateVars2.v226.Awakening.Cooldown[_stateVars2.v227]
							_stateVars2.attribute2 = _stateVars2.v225.Data:GetAttribute("Cooldown" .. _stateVars2.v227)

							if _stateVars2.attribute2 then
								state = 457
							else
								state = 456
							end
						elseif state == 456 then
							_stateVars2.attribute2 = 1
							state = 457
						elseif state == 457 then
							_stateVars2.n31 = _stateVars2.v229 * _stateVars2.attribute2

							if _stateVars2.n31 then
								state = 461
							else
								state = 458
							end
						elseif state == 458 then
							_stateVars2.attribute3 = _stateVars2.v225.Data:GetAttribute("Cooldown" .. _stateVars2.v227)

							if _stateVars2.attribute3 then
								state = 460
							else
								state = 459
							end
						elseif state == 459 then
							_stateVars2.attribute3 = 1
							state = 460
						elseif state == 460 then
							_stateVars2.n31 = _stateVars2.v228 * _stateVars2.attribute3
							state = 461
						elseif state == 461 then
							_stateVars2.attribute4 = localPlayer2.Character:GetAttribute(_stateVars2.v227 .. _stateVars2.v225.ToolTip:gsub(" ", "") .. "CooldownClient")

							if v61:FindFirstChild("Humanoid") then
								state = 462
							else
								state = 463
							end
						elseif state == 462 then
							if v61.Humanoid:IsA("Humanoid") then
								state = 465
							else
								state = 463
							end
						elseif state == 463 then
							_stateVars2.n32 = 0

							if v61:FindFirstChild("Health") then
								state = 464
							else
								state = 466
							end
						elseif state == 464 then
							_stateVars2.n32 = v61.Health.Value
							state = 466
						elseif state == 465 then
							_stateVars2.n32 = v61.Humanoid.Health
							state = 466
						elseif state == 466 then
							_stateVars2.flag10 = not _stateVars2.attribute4

							if _stateVars2.attribute4 then
								state = 468
							else
								state = 467
							end
						elseif state == 467 then
							if _stateVars2.flag10 then
								state = 469
							else
								state = 443
							end
						elseif state == 468 then
							if tick() - _stateVars2.attribute4 > _stateVars2.n31 * 1.5 then
								state = 469
							else
								state = 443
							end
						elseif state == 469 then
							if not (_stateVars2.n32 > 0) then
								state = 443
							else
								state = 470
							end
						elseif state == 470 then
							Equip(_stateVars2.v225)

							if _stateVars2.v227 ~= "TAP" then
								state = 473
							else
								state = 471
							end
						elseif state == 471 then
							_stateVars2.v225:Activate()
							_stateVars2.v225:Deactivate()
							v80, v81 = v162(v72, v73)
							v73 = v80

							if v80 ~= nil then
								state = 472
							else
								state = 474
							end
						elseif state == 472 then
							_stateVars2.v227 = v80
							_stateVars2.v228 = v81
							state = 445
						elseif state == 473 then
							VirtualInputManager:SendKeyEvent(true, _stateVars2.v227, false, game)
							wait(0.1)
							VirtualInputManager:SendKeyEvent(false, _stateVars2.v227, false, game)
							v82, v83 = v162(v72, v73)
							v73 = v82

							if v82 ~= nil then
								state = 478
							else
								state = 474
							end
						elseif state == 474 then
							do
								local v306
								v306, v84 = _stateVars2.v223(v160, v161)
								v161 = v306

								if v306 ~= nil then
									state = 477
								else
									state = 475
								end
							end
						elseif state == 475 then
							state = 476
						elseif state == 476 then
							_stateVars2.n16 = _stateVars2.n27 - 1727724484
							state = 625
						elseif state == 477 then
							_stateVars2.v224 = v84
							state = 437
						elseif state == 478 then
							_stateVars2.v227 = v82
							_stateVars2.v228 = v83
							state = 445
						elseif state == 479 then
							_stateVars2.v214 = v64
							state = 318
						elseif state == 480 then
							if cakeLoaf then
								state = 481
							else
								state = 625
							end
						end
					elseif state <= 540 then
						if state == 481 then
							local extentsSize, pivot, v306, v307, v308

							do
								extentsSize = cakeLoaf:GetExtentsSize()
								pivot = cakeLoaf:GetPivot()

								do
									local v309 = table.pack((bit32.band(_stateVars2.n16, 4294967295)))
									v306 = table.pack((bit32.band(_stateVars2.n19, 4294967295)))
									v307 = table.pack((bit32.band(v309[1], 65535)))
									v308 = table.pack((bit32.rshift(v309[1], 16)))
								end
							end

							do
								local v309 = table.pack((bit32.band(v306[1], 65535)))
								_stateVars2.v230 = bit32.band(v307[1] * v309[1] + bit32.lshift(bit32.band(v307[1] * bit32.rshift(v306[1], 16) + v308[1] * v309[1], 65535), 16), 4294967295)
							end

							position = pivot.Position
							_stateVars2.n33 = position - extentsSize / 2
							_stateVars2.n34 = position + extentsSize / 2
							_stateVars2.position4 = localPlayer2.Character.HumanoidRootPart.Position

							if _stateVars2.position4.X >= _stateVars2.n33.X then
								state = 482
							else
								state = 532
							end
						elseif state == 482 then
							_stateVars2.n19 = _stateVars2.n19 - 103623807 + 103623807

							if _stateVars2.position4.X <= _stateVars2.n34.X then
								state = 483
							else
								state = 532
							end
						elseif state == 483 then
							if not (_stateVars2.n33.Y <= _stateVars2.position4.Y) then
								state = 532
							else
								state = 484
							end
						elseif state == 484 then
							if not (_stateVars2.position4.Y <= _stateVars2.n34.Y) then
								state = 532
							else
								state = 485
							end
						elseif state == 485 then
							if not (_stateVars2.n33.Z <= _stateVars2.position4.Z) then
								state = 532
							else
								state = 486
							end
						elseif state == 486 then
							if not (_stateVars2.position4.Z <= _stateVars2.n34.Z) then
								state = 532
							else
								state = 487
							end
						elseif state == 487 then
							_stateVars2.tbl31 = {}
							_stateVars2.v231, v163, v164 = pairs(CollectionService:GetTagged("BasicMob"))
							state = 488
						elseif state == 488 then
							local v306
							v306, v85 = _stateVars2.v231(v163, v164)
							v164 = v306

							if v306 ~= nil then
								state = 489
							else
								state = 505
							end
						elseif state == 489 then
							_stateVars2.v232 = v85
							state = 490
						elseif state == 490 then
							_stateVars2.primaryPart = _stateVars2.v232.PrimaryPart
							_stateVars2.humanoid3 = _stateVars2.v232:FindFirstChildWhichIsA("Humanoid")

							if _stateVars2.primaryPart then
								state = 492
							else
								state = 491
							end
						elseif state == 491 then
							_stateVars2.position5 = _stateVars2.primaryPart
							state = 493
						elseif state == 492 then
							_stateVars2.position5 = _stateVars2.primaryPart.Position
							state = 493
						elseif state == 493 then
							if table.find(_stateVars2.tbl31, _stateVars2.v232.Name) then
								state = 488
							else
								state = 494
							end
						elseif state == 494 then
							if _stateVars2.primaryPart then
								state = 495
							else
								state = 488
							end
						elseif state == 495 then
							if _stateVars2.humanoid3 then
								state = 496
							else
								state = 488
							end
						elseif state == 496 then
							if not (_stateVars2.humanoid3.Health > 0) then
								state = 488
							else
								state = 497
							end
						elseif state == 497 then
							if not (_stateVars2.n33.X <= _stateVars2.position5.X) then
								state = 488
							else
								state = 498
							end
						elseif state == 498 then
							if not (_stateVars2.position5.X <= _stateVars2.n34.X) then
								state = 488
							else
								state = 499
							end
						elseif state == 499 then
							_stateVars2.n35 = _stateVars2.n19 + _stateVars2.n23

							if not (_stateVars2.n33.Y <= _stateVars2.position5.Y) then
								state = 504
							else
								state = 500
							end
						elseif state == 500 then
							if not (_stateVars2.position5.Y <= _stateVars2.n34.Y) then
								state = 504
							else
								state = 501
							end
						elseif state == 501 then
							if not (_stateVars2.n33.Z <= _stateVars2.position5.Z) then
								state = 504
							else
								state = 502
							end
						elseif state == 502 then
							if not (_stateVars2.position5.Z <= _stateVars2.n34.Z) then
								state = 504
							else
								state = 503
							end
						elseif state == 503 then
							table.insert(_stateVars2.tbl31, _stateVars2.v232.Name)
							state = 504
						elseif state == 504 then
							_stateVars2.n19 = _stateVars2.n35 + 1962226361

							do
								local v306
								v306, v86 = _stateVars2.v231(v163, v164)
								v164 = v306

								if v306 ~= nil then
									state = 531
								else
									state = 505
								end
							end
						elseif state == 505 then
							if not (#_stateVars2.tbl31 > 0) then
								state = 516
							else
								state = 506
							end
						elseif state == 506 then
							_stateVars2.v233 = fn5(_stateVars2.tbl31)

							if _stateVars2.v233 then
								state = 510
							else
								state = 507
							end
						elseif state == 507 then
							_stateVars2.v234 = EnemySpawns(_stateVars2.tbl31)

							if _stateVars2.v234 then
								state = 508
							else
								state = 533
							end
						elseif state == 508 then
							tbl14:To(_stateVars2.v234.CFrame * CFrame.new(0, 50, 0))

							if not (GetDistance(_stateVars2.v234) < 500) then
								state = 533
							else
								state = 509
							end
						elseif state == 509 then
							task.wait()
							tbl14:To(_stateVars2.v234.CFrame * CFrame.new(0, 50, 0))

							if not (GetDistance(_stateVars2.v234) < 50) then
								state = 509
							else
								state = 533
							end
						elseif state == 510 then
							_stateVars2.now4 = tick()
							state = 511
						elseif state == 511 then
							task.wait()

							if AttackTarget(_stateVars2.v233) then
								state = 512
							else
								state = 533
							end
						elseif state == 512 then
							if tick() - _stateVars2.now4 > 30 then
								state = 513
							else
								state = 514
							end
						elseif state == 513 then
							if _stateVars2.v233.Humanoid.Health == _stateVars2.v233.Humanoid.MaxHealth then
								state = 533
							else
								state = 514
							end
						elseif state == 514 then
							if _stateVars2.v233.Parent then
								state = 515
							else
								state = 533
							end
						elseif state == 515 then
							if not (_stateVars2.v233.Humanoid.Health <= 0) then
								state = 511
							else
								state = 533
							end
						elseif state == 516 then
							_stateVars2.tbl32 = {}

							do
								local v306 = pairs
								local v307 = GuideModule
								_stateVars2.v235 = bit32.band(_stateVars2.n23, _stateVars2.v230)
								_stateVars2.v236, v165, v166 = v306(v307.Data.NPCList)
							end

							state = 517
						elseif state == 517 then
							local v306
							v306, v87 = _stateVars2.v236(v165, v166)
							v166 = v306

							if v306 ~= nil then
								state = 518
							else
								state = 527
							end
						elseif state == 518 then
							_stateVars2.v237 = v87
							state = 519
						elseif state == 519 then
							_stateVars2.position6 = _stateVars2.v237.Position

							if table.find(_stateVars2.tbl32, _stateVars2.position6) then
								state = 517
							else
								state = 520
							end
						elseif state == 520 then
							if not (_stateVars2.n33.X <= _stateVars2.position6.X) then
								state = 517
							else
								state = 521
							end
						elseif state == 521 then
							if not (_stateVars2.position6.X <= _stateVars2.n34.X) then
								state = 517
							else
								state = 522
							end
						elseif state == 522 then
							if not (_stateVars2.n33.Y <= _stateVars2.position6.Y) then
								state = 517
							else
								state = 523
							end
						elseif state == 523 then
							if not (_stateVars2.position6.Y <= _stateVars2.n34.Y) then
								state = 517
							else
								state = 524
							end
						elseif state == 524 then
							if not (_stateVars2.n33.Z <= _stateVars2.position6.Z) then
								state = 517
							else
								state = 525
							end
						elseif state == 525 then
							if not (_stateVars2.position6.Z <= _stateVars2.n34.Z) then
								state = 517
							else
								state = 526
							end
						elseif state == 526 then
							table.insert(_stateVars2.tbl32, _stateVars2.position6)

							do
								local v306
								v306, v88 = _stateVars2.v236(v165, v166)
								v166 = v306

								if v306 ~= nil then
									state = 530
								else
									state = 527
								end
							end
						elseif state == 527 then
							_stateVars2.v238 = _stateVars2.tbl32[math.random(1, #_stateVars2.tbl32)]
							state = 528
						elseif state == 528 then
							task.wait()
							tbl14:To(_stateVars2.v238)

							if not (GetDistance(_stateVars2.v238) < 50) then
								state = 528
							else
								state = 529
							end
						elseif state == 529 then
							_stateVars2.n23 = _stateVars2.v235 - 2096477881
							state = 533
						elseif state == 530 then
							_stateVars2.v237 = v88
							state = 519
						elseif state == 531 then
							_stateVars2.v232 = v86
							state = 490
						elseif state == 532 then
							tbl14:To(position)
							state = 533
						elseif state == 533 then
							_stateVars2.n16 = _stateVars2.v230 - 3747160090
							state = 625
						elseif state == 534 then
							_stateVars2.bones2 = tbl5[str].Bones

							if _stateVars2.bones2.Monsters then
								state = 535
							else
								state = 625
							end
						elseif state == 535 then
							_stateVars2.v239 = fn5(_stateVars2.bones2.Monsters)

							if _stateVars2.v239 then
								state = 539
							else
								state = 536
							end
						elseif state == 536 then
							v89 = EnemySpawns(_stateVars2.bones2.Monsters)

							if v89 then
								state = 537
							else
								state = 625
							end
						elseif state == 537 then
							tbl14:To(v89.CFrame * CFrame.new(0, 50, 0))

							if not (GetDistance(v89) < 500) then
								state = 625
							else
								state = 538
							end
						elseif state == 538 then
							task.wait()
							tbl14:To(v89.CFrame * CFrame.new(0, 50, 0))

							if not (GetDistance(v89) < 50) then
								state = 538
							else
								state = 625
							end
						elseif state == 539 then
							_stateVars2.now5 = tick()
							state = 540
						elseif state == 540 then
							task.wait()

							if AttackTarget(_stateVars2.v239) then
								state = 541
							else
								state = 625
							end
						end
					elseif state <= 600 then
						if state == 541 then
							if not (tick() - _stateVars2.now5 > 30) then
								state = 543
							else
								state = 542
							end
						elseif state == 542 then
							if _stateVars2.v239.Humanoid.Health ~= _stateVars2.v239.Humanoid.MaxHealth then
								state = 543
							else
								state = 625
							end
						elseif state == 543 then
							if _stateVars2.v239.Parent then
								state = 544
							else
								state = 625
							end
						elseif state == 544 then
							if not (_stateVars2.v239.Humanoid.Health <= 0) then
								state = 540
							else
								state = 625
							end
						elseif state == 545 then
							cakeLoaf = obj.CakeLoaf

							do
								local extentsSize = cakeLoaf:GetExtentsSize()
								position2 = cakeLoaf:GetPivot().Position
								_stateVars2.n36 = position2 - extentsSize / 2
								_stateVars2.n37 = position2 + extentsSize / 2
							end

							_stateVars2.position7 = localPlayer2.Character.HumanoidRootPart.Position

							if not (_stateVars2.n36.X <= _stateVars2.position7.X) then
								state = 592
							else
								state = 546
							end
						elseif state == 546 then
							if not (_stateVars2.position7.X <= _stateVars2.n37.X) then
								state = 592
							else
								state = 547
							end
						elseif state == 547 then
							if not (_stateVars2.n36.Y <= _stateVars2.position7.Y) then
								state = 592
							else
								state = 548
							end
						elseif state == 548 then
							if not (_stateVars2.position7.Y <= _stateVars2.n37.Y) then
								state = 592
							else
								state = 549
							end
						elseif state == 549 then
							if not (_stateVars2.n36.Z <= _stateVars2.position7.Z) then
								state = 592
							else
								state = 550
							end
						elseif state == 550 then
							if not (_stateVars2.position7.Z <= _stateVars2.n37.Z) then
								state = 592
							else
								state = 551
							end
						elseif state == 551 then
							_stateVars2.tbl33 = {}
							_stateVars2.v240, _stateVars2.v241, v167 = pairs(CollectionService:GetTagged("BasicMob"))
							state = 552
						elseif state == 552 then
							local v306
							v306, v90 = _stateVars2.v240(_stateVars2.v241, v167)
							v167 = v306

							if v306 ~= nil then
								state = 553
							else
								state = 565
							end
						elseif state == 553 then
							_stateVars2.v242 = v90
							state = 554
						elseif state == 554 then
							_stateVars2.primaryPart2 = _stateVars2.v242.PrimaryPart
							_stateVars2.humanoid4 = _stateVars2.v242:FindFirstChildWhichIsA("Humanoid")
							_stateVars2.position8 = _stateVars2.primaryPart2.Position

							if table.find(_stateVars2.tbl33, _stateVars2.v242.Name) then
								state = 552
							else
								state = 555
							end
						elseif state == 555 then
							if _stateVars2.primaryPart2 then
								state = 556
							else
								state = 552
							end
						elseif state == 556 then
							if _stateVars2.humanoid4 then
								state = 557
							else
								state = 552
							end
						elseif state == 557 then
							if not (_stateVars2.humanoid4.Health > 0) then
								state = 552
							else
								state = 558
							end
						elseif state == 558 then
							if not (_stateVars2.n36.X <= _stateVars2.position8.X) then
								state = 552
							else
								state = 559
							end
						elseif state == 559 then
							if not (_stateVars2.position8.X <= _stateVars2.n37.X) then
								state = 552
							else
								state = 560
							end
						elseif state == 560 then
							if not (_stateVars2.n36.Y <= _stateVars2.position8.Y) then
								state = 552
							else
								state = 561
							end
						elseif state == 561 then
							if not (_stateVars2.position8.Y <= _stateVars2.n37.Y) then
								state = 552
							else
								state = 562
							end
						elseif state == 562 then
							if not (_stateVars2.n36.Z <= _stateVars2.position8.Z) then
								state = 552
							else
								state = 563
							end
						elseif state == 563 then
							if not (_stateVars2.position8.Z <= _stateVars2.n37.Z) then
								state = 552
							else
								state = 564
							end
						elseif state == 564 then
							table.insert(_stateVars2.tbl33, _stateVars2.v242.Name)

							do
								local v306
								v306, v91 = _stateVars2.v240(_stateVars2.v241, v167)
								v167 = v306

								if v306 ~= nil then
									state = 591
								else
									state = 565
								end
							end
						elseif state == 565 then
							if not (#_stateVars2.tbl33 > 0) then
								state = 577
							else
								state = 566
							end
						elseif state == 566 then
							_stateVars2.v243 = fn5(_stateVars2.tbl33)

							if _stateVars2.v243 then
								state = 571
							else
								state = 567
							end
						elseif state == 567 then
							_stateVars2.v244 = EnemySpawns(_stateVars2.tbl33)

							if _stateVars2.v244 then
								state = 568
							else
								state = 625
							end
						elseif state == 568 then
							local v306, v307, v308, v309

							do
								tbl14:To(_stateVars2.v244.CFrame * CFrame.new(0, 50, 0))
								v306 = GetDistance(_stateVars2.v244)

								do
									local v310 = table.pack((bit32.band(_stateVars2.n23, 4294967295)))
									v307 = table.pack((bit32.band(_stateVars2.n16, 4294967295)))
									v308 = table.pack((bit32.band(v310[1], 65535)))
									v309 = table.pack((bit32.rshift(v310[1], 16)))
								end
							end

							do
								local v310 = table.pack((bit32.band(v307[1], 65535)))
								_stateVars2.v245 = bit32.band(v308[1] * v310[1] + bit32.lshift(bit32.band(v308[1] * bit32.rshift(v307[1], 16) + v309[1] * v310[1], 65535), 16), 4294967295)
							end

							if not (v306 < 500) then
								state = 570
							else
								state = 569
							end
						elseif state == 569 then
							task.wait()
							tbl14:To(_stateVars2.v244.CFrame * CFrame.new(0, 50, 0))

							if not (GetDistance(_stateVars2.v244) < 50) then
								state = 569
							else
								state = 570
							end
						elseif state == 570 then
							_stateVars2.n23 = _stateVars2.v245 + 303653237
							state = 625
						elseif state == 571 then
							_stateVars2.now6 = tick()
							state = 572
						elseif state == 572 then
							task.wait()

							if AttackTarget(_stateVars2.v243) then
								state = 573
							else
								state = 625
							end
						elseif state == 573 then
							if not (tick() - _stateVars2.now6 > 30) then
								state = 575
							else
								state = 574
							end
						elseif state == 574 then
							if _stateVars2.v243.Humanoid.Health ~= _stateVars2.v243.Humanoid.MaxHealth then
								state = 575
							else
								state = 625
							end
						elseif state == 575 then
							if _stateVars2.v243.Parent then
								state = 576
							else
								state = 625
							end
						elseif state == 576 then
							if not (_stateVars2.v243.Humanoid.Health <= 0) then
								state = 572
							else
								state = 625
							end
						elseif state == 577 then
							_stateVars2.tbl34 = {}
							_stateVars2.v246, _stateVars2.v247, v168 = pairs(GuideModule.Data.NPCList)
							state = 578
						elseif state == 578 then
							local v306
							v306, v92 = _stateVars2.v246(_stateVars2.v247, v168)
							v168 = v306

							if v306 ~= nil then
								state = 579
							else
								state = 588
							end
						elseif state == 579 then
							_stateVars2.v248 = v92
							state = 580
						elseif state == 580 then
							_stateVars2.position9 = _stateVars2.v248.Position

							if table.find(_stateVars2.tbl34, _stateVars2.position9) then
								state = 578
							else
								state = 581
							end
						elseif state == 581 then
							if not (_stateVars2.n36.X <= _stateVars2.position9.X) then
								state = 578
							else
								state = 582
							end
						elseif state == 582 then
							if not (_stateVars2.position9.X <= _stateVars2.n37.X) then
								state = 578
							else
								state = 583
							end
						elseif state == 583 then
							if not (_stateVars2.n36.Y <= _stateVars2.position9.Y) then
								state = 578
							else
								state = 584
							end
						elseif state == 584 then
							if not (_stateVars2.position9.Y <= _stateVars2.n37.Y) then
								state = 578
							else
								state = 585
							end
						elseif state == 585 then
							if not (_stateVars2.n36.Z <= _stateVars2.position9.Z) then
								state = 578
							else
								state = 586
							end
						elseif state == 586 then
							if not (_stateVars2.position9.Z <= _stateVars2.n37.Z) then
								state = 578
							else
								state = 587
							end
						elseif state == 587 then
							table.insert(_stateVars2.tbl34, _stateVars2.position9)

							do
								local v306
								v306, v93 = _stateVars2.v246(_stateVars2.v247, v168)
								v168 = v306

								if v306 ~= nil then
									state = 590
								else
									state = 588
								end
							end
						elseif state == 588 then
							_stateVars2.v249 = _stateVars2.tbl34[math.random(1, #_stateVars2.tbl34)]
							state = 589
						elseif state == 589 then
							task.wait()
							tbl14:To(_stateVars2.v249)

							if not (GetDistance(_stateVars2.v249) < 50) then
								state = 589
							else
								state = 625
							end
						elseif state == 590 then
							_stateVars2.v248 = v93
							state = 580
						elseif state == 591 then
							_stateVars2.v242 = v91
							state = 554
						elseif state == 592 then
							tbl14:To(position2)
							state = 625
						elseif state == 593 then
							_stateVars2.v250 = GetQuests()

							if _stateVars2.v250 then
								state = 594
							else
								state = 625
							end
						elseif state == 594 then
							if _stateVars2.v250.NPC then
								state = 595
							else
								state = 625
							end
						elseif state == 595 then
							if v38 then
								state = 599
							else
								state = 596
							end
						elseif state == 596 then
							local position10 = _stateVars2.v250.NPC.Position
							tbl14:To(position10)
							wait(1.2)

							if not (GetDistance(position10) < 5) then
								state = 599
							else
								state = 597
							end
						elseif state == 597 then
							Invoke("CommF_", "StartQuest", _stateVars2.v250.QuestId, _stateVars2.v250.QuestIdx)

							if tbl9.TushitaProgress then
								state = 598
							else
								state = 599
							end
						elseif state == 598 then
							state = 599
						elseif state == 599 then
							if v38 then
								state = 600
							else
								state = 625
							end
						elseif state == 600 then
							do
								local v306, v307, v308 = pairs(v38.Progress)
								_stateVars2.v251 = _stateVars2.n23
								_stateVars2.v252 = v306
								_stateVars2.v253 = v307
								v94, v95 = _stateVars2.v252(_stateVars2.v253, v308)
							end

							v169 = v94

							if v94 ~= nil then
								state = 601
							else
								state = 624
							end
						end
					elseif state <= 660 then
						if state == 601 then
							_stateVars2.v254 = v94
							_stateVars2.v255 = v95
							state = 602
						elseif state == 602 then
							v96 = v38.Info.Task[_stateVars2.v254]

							if not (v96 <= _stateVars2.v255) then
								state = 605
							else
								state = 603
							end
						elseif state == 603 then
							v97, v98 = _stateVars2.v252(_stateVars2.v253, v169)
							v169 = v97

							if v97 ~= nil then
								state = 604
							else
								state = 624
							end
						elseif state == 604 then
							_stateVars2.v254 = v97
							_stateVars2.v255 = v98
							state = 602
						elseif state == 605 then
							_stateVars2.v256 = fn5(_stateVars2.v254)

							if _stateVars2.v256 then
								state = 608
							else
								state = 606
							end
						elseif state == 606 then
							_stateVars2.v257 = EnemySpawns(_stateVars2.v254)

							if _stateVars2.v257 then
								state = 607
							else
								state = 620
							end
						elseif state == 607 then
							tbl14:To(_stateVars2.v257.CFrame * CFrame.new(0, 50, 0))
							state = 620
						elseif state == 608 then
							_stateVars2.now7 = tick()
							state = 609
						elseif state == 609 then
							task.wait()

							do
								local v306 = AttackTarget(_stateVars2.v256)
								_stateVars2.flag11 = not v306

								if v306 then
									state = 610
								else
									state = 611
								end
							end
						elseif state == 610 then
							_stateVars2.flag11 = tick() - _stateVars2.now7 > 30

							if _stateVars2.flag11 then
								state = 612
							else
								state = 611
							end
						elseif state == 611 then
							if _stateVars2.flag11 then
								state = 620
							else
								state = 613
							end
						elseif state == 612 then
							if _stateVars2.v256.Humanoid.Health == _stateVars2.v256.Humanoid.MaxHealth then
								state = 620
							else
								state = 613
							end
						elseif state == 613 then
							_stateVars2.flag12 = not v38

							if v38 then
								state = 615
							else
								state = 614
							end
						elseif state == 614 then
							if _stateVars2.flag12 then
								state = 620
							else
								state = 616
							end
						elseif state == 615 then
							if v38.Progress[_stateVars2.v254] >= v38.Info.Task[_stateVars2.v254] then
								state = 620
							else
								state = 616
							end
						elseif state == 616 then
							if _stateVars2.v256.Name ~= _stateVars2.v254 then
								state = 620
							else
								state = 617
							end
						elseif state == 617 then
							if not _stateVars2.v256.Parent then
								state = 620
							else
								state = 618
							end
						elseif state == 618 then
							if _stateVars2.v256.Humanoid.Health <= 0 then
								state = 620
							else
								state = 619
							end
						elseif state == 619 then
							if _stateVars2.v256:GetAttribute("LocalEnemy") then
								state = 620
							else
								state = 609
							end
						elseif state == 620 then
							_stateVars2.n38 = _stateVars2.n19 + _stateVars2.n23

							if v96 ~= 1 then
								state = 623
							else
								state = 621
							end
						elseif state == 621 then
							if _stateVars2.v256 then
								state = 623
							else
								state = 622
							end
						elseif state == 622 then
							Invoke("CommF_", "AbandonQuest")
							state = 623
						elseif state == 623 then
							_stateVars2.n19 = _stateVars2.n38 + 1962226361
							v99, v100 = _stateVars2.v252(_stateVars2.v253, v169)
							v169 = v99

							if v99 ~= nil then
								state = 626
							else
								state = 624
							end
						elseif state == 624 then
							_stateVars2.n16 = _stateVars2.v251 + 235776343
							state = 625
						elseif state == 625 then
							_stateVars2.n18 = _stateVars2.n23 + 457409891
							state = 1057
						elseif state == 626 then
							_stateVars2.v254 = v99
							_stateVars2.v255 = v100
							state = 602
						elseif state == 627 then
							printf("Race V3")

							if tbl9.Wenlocktoad ~= 0 then
								state = 629
							else
								state = 628
							end
						elseif state == 628 then
							Invoke("CommF_", "Wenlocktoad", "2")
							_stateVars2.n16 = _stateVars2.n16 // _stateVars2.n18 + 2568517278
							state = 1057
						elseif state == 629 then
							if tbl9.Wenlocktoad ~= 1 then
								state = 1057
							else
								state = 630
							end
						elseif state == 630 then
							if localPlayer2.Data.Race.Value ~= "Mink" then
								state = 634
							else
								state = 631
							end
						elseif state == 631 then
							_stateVars2.n39 = _stateVars2.n19 + _stateVars2.n16
							_stateVars2.v258 = getChest()

							if _stateVars2.v258 then
								state = 632
							else
								state = 633
							end
						elseif state == 632 then
							wait()
							tbl14:To(_stateVars2.v258.CFrame, true)

							if _stateVars2.v258:GetAttribute("IsDisabled") then
								state = 633
							else
								state = 632
							end
						elseif state == 633 then
							_stateVars2.n19 = _stateVars2.n39 + 1726450018
							state = 1057
						elseif state == 634 then
							if localPlayer2.Data.Race.Value ~= "Human" then
								state = 1057
							else
								state = 635
							end
						elseif state == 635 then
							v101 = fn5({ "Diamond", "Jeremy", "Orbitus" })

							if v101 then
								state = 636
							else
								state = 1057
							end
						elseif state == 636 then
							if v101:IsA("Part") then
								state = 641
							else
								state = 637
							end
						elseif state == 637 then
							if v101:IsA("Model") then
								state = 638
							else
								state = 1057
							end
						elseif state == 638 then
							task.wait()
							AttackTarget(v101)

							if tbl8["Race V3"] then
								state = 639
							else
								state = 1057
							end
						elseif state == 639 then
							if v101.Parent then
								state = 640
							else
								state = 1057
							end
						elseif state == 640 then
							if not (v101.Humanoid.Health <= 0) then
								state = 638
							else
								state = 1057
							end
						elseif state == 641 then
							tbl14:To(v101.CFrame * CFrame.new(0, 30, 0))
							state = 1057
						elseif state == 642 then
							local cakePrince = tbl9["Cake Prince"]
							_stateVars2.n40 = _stateVars2.n19 - 71075895

							if cakePrince:find("open the portal") then
								state = 643
							else
								state = 649
							end
						elseif state == 643 then
							printf("Cake Prince Spawn")

							if ItemCheck("God's Chalice", true) then
								state = 644
							else
								state = 648
							end
						elseif state == 644 then
							local conjuredCocoa2 = tbl12["Conjured Cocoa"]
							_stateVars2.n16 = bit32.bxor(bit32.bxor(_stateVars2.n16, _stateVars2.n18), 2790150826)

							if conjuredCocoa2 then
								state = 645
							else
								state = 648
							end
						elseif state == 645 then
							if not (tbl12["Conjured Cocoa"].Count >= 10) then
								state = 648
							else
								state = 646
							end
						elseif state == 646 then
							Invoke("CommF_", "SweetChaliceNpc")
							wait(0.1)

							if ItemCheck("Sweet Chalice", true) then
								state = 648
							else
								state = 647
							end
						elseif state == 647 then
							if not ItemCheck("God's Chalice", true) then
								state = 648
							else
								state = 646
							end
						elseif state == 648 then
							Invoke("CommF_", "CakePrinceSpawner")
							state = 649
						elseif state == 649 then
							_stateVars2.cakeRaidBoss = tbl8["Cake Raid Boss"]

							if _stateVars2.cakeRaidBoss then
								state = 650
							else
								state = 664
							end
						elseif state == 650 then
							if _stateVars2.cakeRaidBoss:IsA("Part") then
								state = 651
							else
								state = 654
							end
						elseif state == 651 then
							if not (GetDistance(_stateVars2.cakeRaidBoss) > 1000) then
								state = 654
							else
								state = 652
							end
						elseif state == 652 then
							if obj.CakeLoaf:FindFirstChild("BigMirror") then
								state = 653
							else
								state = 664
							end
						elseif state == 653 then
							firetouchinterest(localPlayer2.Character.HumanoidRootPart, obj.CakeLoaf.BigMirror.Main, 0)
							firetouchinterest(localPlayer2.Character.HumanoidRootPart, obj.CakeLoaf.BigMirror.Main, 1)
							tbl14:To(obj.CakeLoaf.BigMirror.Main.CFrame)
							state = 664
						elseif state == 654 then
							if _stateVars2.cakeRaidBoss:IsA("Model") then
								state = 655
							else
								state = 664
							end
						elseif state == 655 then
							task.wait()

							if GetDistance(_stateVars2.cakeRaidBoss.HumanoidRootPart) > 1000 then
								state = 656
							else
								state = 657
							end
						elseif state == 656 then
							if obj.CakeLoaf:FindFirstChild("BigMirror") then
								state = 658
							else
								state = 657
							end
						elseif state == 657 then
							AttackTarget(_stateVars2.cakeRaidBoss)
							state = 661
						elseif state == 658 then
							if obj.CakeLoaf.BigMirror:FindFirstChild("Main") then
								state = 660
							else
								state = 659
							end
						elseif state == 659 then
							AttackTarget(_stateVars2.cakeRaidBoss)
							state = 661
						elseif state == 660 then
							firetouchinterest(localPlayer2.Character.HumanoidRootPart, obj.CakeLoaf.BigMirror.Main, 0)
							firetouchinterest(localPlayer2.Character.HumanoidRootPart, obj.CakeLoaf.BigMirror.Main, 1)
							tbl14:To(obj.CakeLoaf.BigMirror.Main.CFrame)
							state = 661
						end
					elseif state <= 720 then
						if state == 661 then
							if tbl8["Cake Prince"] then
								state = 662
							else
								state = 664
							end
						elseif state == 662 then
							if _stateVars2.cakeRaidBoss.Parent then
								state = 663
							else
								state = 664
							end
						elseif state == 663 then
							if not (_stateVars2.cakeRaidBoss.Humanoid.Health <= 0) then
								state = 655
							else
								state = 664
							end
						elseif state == 664 then
							_stateVars2.n19 = _stateVars2.n40 + 71075895
							state = 1057
						elseif state == 665 then
							printf("Castle Raid")

							if not (GetDistance(obj["Boat Castle"].WorldPivot) > 1000) then
								state = 668
							else
								state = 666
							end
						elseif state == 666 then
							task.wait()
							tbl14:To(obj["Boat Castle"].WorldPivot)

							if GetDistance(obj["Boat Castle"].WorldPivot) <= 1000 then
								state = 668
							else
								state = 667
							end
						elseif state == 667 then
							if not tbl9["Pirate Raid"] then
								state = 668
							else
								state = 666
							end
						elseif state == 668 then
							if tbl9["Pirate Raid"] then
								state = 669
							else
								state = 1057
							end
						elseif state == 669 then
							state = 670
						elseif state == 670 then
							_stateVars2.__fit5096, _stateVars2.__fis5096, _stateVars2.__fic5096 = pairs(workspace.Enemies:GetChildren())
							state = 671
						elseif state == 671 then
							t73, _stateVars2.v259 = (_stateVars2.__fit5096(_stateVars2.__fis5096, _stateVars2.__fic5096))
							_stateVars2.__fic5096 = t73

							if t73 == nil then
								state = 681
							else
								state = 672
							end
						elseif state == 672 then
							_stateVars2.humanoid5 = _stateVars2.v259:FindFirstChildWhichIsA("Humanoid")

							if _stateVars2.v259:FindFirstChild("HumanoidRootPart") then
								state = 673
							else
								state = 671
							end
						elseif state == 673 then
							if _stateVars2.humanoid5 then
								state = 674
							else
								state = 671
							end
						elseif state == 674 then
							if _stateVars2.humanoid5.Health > 0 then
								state = 675
							else
								state = 671
							end
						elseif state == 675 then
							if GetDistance(obj["Boat Castle"].WorldPivot.Position, _stateVars2.v259.HumanoidRootPart.Position) < 1000 then
								state = 676
							else
								state = 671
							end
						elseif state == 676 then
							tick()
							state = 677
						elseif state == 677 then
							task.wait()
							AttackTarget(_stateVars2.v259)

							do
								local pirateRaid = tbl9["Pirate Raid"]
								_stateVars2.flag13 = not pirateRaid

								if pirateRaid then
									state = 679
								else
									state = 678
								end
							end
						elseif state == 678 then
							if _stateVars2.flag13 then
								state = 671
							else
								state = 680
							end
						elseif state == 679 then
							if not _stateVars2.v259.Parent then
								state = 671
							else
								state = 680
							end
						elseif state == 680 then
							if _stateVars2.v259.Humanoid.Health <= 0 then
								state = 671
							else
								state = 677
							end
						elseif state == 681 then
							state = 1057
						elseif state == 682 then
							printf("Hallow Scythe")
							soulReaper = fn5("Soul Reaper")

							if soulReaper then
								state = 684
							else
								state = 683
							end
						elseif state == 683 then
							Equip("Hallow Essence")
							tbl14:To(CFrame.new(-8932.85938, 142.875, 6063.31299, 0, 0, -1, 0, 1, 0, 1, 0, 0))
							state = 1057
						elseif state == 684 then
							if soulReaper:IsA("Part") then
								state = 689
							else
								state = 685
							end
						elseif state == 685 then
							if soulReaper:IsA("Model") then
								state = 686
							else
								state = 1057
							end
						elseif state == 686 then
							task.wait()
							AttackTarget(soulReaper)

							if tbl8["Hallow Scythe"] then
								state = 687
							else
								state = 1057
							end
						elseif state == 687 then
							if soulReaper.Parent then
								state = 688
							else
								state = 1057
							end
						elseif state == 688 then
							if not (soulReaper.Humanoid.Health <= 0) then
								state = 686
							else
								state = 1057
							end
						elseif state == 689 then
							tbl14:To(soulReaper.CFrame * CFrame.new(0, 30, 0))
							state = 1057
						elseif state == 690 then
							printf("Cursed Dual Katana Quest")

							if tbl9.CDKQuest.Opened then
								state = 693
							else
								state = 691
							end
						elseif state == 691 then
							if obj.Turtle:FindFirstChild("Cursed") then
								state = 693
							else
								state = 692
							end
						elseif state == 692 then
							tbl14:To(obj.Turtle.WorldPivot)
							return
						elseif state == 693 then
							if tbl9.CDKQuest.Opened then
								state = 696
							else
								state = 694
							end
						elseif state == 694 then
							if obj.Turtle.Cursed:FindFirstChild("Breakable") then
								state = 695
							else
								state = 696
							end
						elseif state == 695 then
							Invoke("CommF_", "CDKQuest", "OpenDoor", true)
							obj.Turtle.Cursed:FindFirstChild("Breakable"):Destroy()
							state = 696
						elseif state == 696 then
							local cdkQuest = tbl9.CDKQuest
							_stateVars2.v260 = bit32.band(_stateVars2.n16, _stateVars2.n19)

							if cdkQuest.Evil ~= 0 then
								state = 698
							else
								state = 697
							end
						elseif state == 697 then
							printf("CDK Yama Quest 1")
							Invoke("CommF_", "CDKQuest", "StartTrial", "Evil")
							state = 698
						elseif state == 698 then
							if tbl9.CDKQuest.Evil ~= -3 then
								state = 742
							else
								state = 699
							end
						elseif state == 699 then
							printf("CDK Yama Quest 1")

							do
								local v306, v307, v308 = pairs(CollectionService:GetTagged("BasicMob"))
								v102 = nil
								_stateVars2.v261 = v306
								v170 = v307
								v171 = v308
							end

							state = 700
						elseif state == 700 then
							local v306
							v306, v103 = _stateVars2.v261(v170, v171)
							v171 = v306

							if v306 ~= nil then
								state = 701
							else
								state = 712
							end
						elseif state == 701 then
							_stateVars2.v262 = v103
							state = 702
						elseif state == 702 then
							if _stateVars2.v262:GetAttribute("IsBoss") then
								state = 704
							else
								state = 703
							end
						elseif state == 703 then
							if _stateVars2.v262:FindFirstChild("HasBuso") then
								state = 704
							else
								state = 700
							end
						elseif state == 704 then
							_stateVars2.humanoid6 = _stateVars2.v262:FindFirstChildWhichIsA("Humanoid")

							if _stateVars2.v262:FindFirstChild("HumanoidRootPart") then
								state = 705
							else
								state = 700
							end
						elseif state == 705 then
							if _stateVars2.humanoid6 then
								state = 706
							else
								state = 700
							end
						elseif state == 706 then
							if not (_stateVars2.humanoid6.Health > 0) then
								state = 700
							else
								state = 707
							end
						elseif state == 707 then
							if v102 then
								state = 710
							else
								state = 708
							end
						elseif state == 708 then
							v102 = _stateVars2.v262

							do
								local v306
								v306, v104 = _stateVars2.v261(v170, v171)
								v171 = v306

								if v306 ~= nil then
									state = 709
								else
									state = 712
								end
							end
						elseif state == 709 then
							_stateVars2.v262 = v104
							state = 702
						elseif state == 710 then
							if not (v102:GetAttribute("Level") < _stateVars2.v262:GetAttribute("Level")) then
								state = 700
							else
								state = 711
							end
						elseif state == 711 then
							v102 = _stateVars2.v262

							do
								local v306
								v306, v105 = _stateVars2.v261(v170, v171)
								v171 = v306

								if v306 ~= nil then
									state = 741
								else
									state = 712
								end
							end
						elseif state == 712 then
							if v102 then
								state = 737
							else
								state = 713
							end
						elseif state == 713 then
							_stateVars2.v263, v172, v173 = pairs(CollectionService:GetTagged("BasicMob"))
							state = 714
						elseif state == 714 then
							local v306
							v306, v106 = _stateVars2.v263(v172, v173)
							v173 = v306

							if v306 ~= nil then
								state = 715
							else
								state = 725
							end
						elseif state == 715 then
							_stateVars2.v264 = v106
							state = 716
						elseif state == 716 then
							if _stateVars2.v264:FindFirstChild("HasBuso") then
								state = 717
							else
								state = 714
							end
						elseif state == 717 then
							_stateVars2.humanoid7 = _stateVars2.v264:FindFirstChildWhichIsA("Humanoid")

							if _stateVars2.v264:FindFirstChild("HumanoidRootPart") then
								state = 718
							else
								state = 714
							end
						elseif state == 718 then
							if _stateVars2.humanoid7 then
								state = 719
							else
								state = 714
							end
						elseif state == 719 then
							if not (_stateVars2.humanoid7.Health > 0) then
								state = 714
							else
								state = 720
							end
						elseif state == 720 then
							if v102 then
								state = 723
							else
								state = 721
							end
						end
					elseif state <= 780 then
						if state == 721 then
							v102 = _stateVars2.v264

							do
								local v306
								v306, v107 = _stateVars2.v263(v172, v173)
								v173 = v306

								if v306 ~= nil then
									state = 722
								else
									state = 725
								end
							end
						elseif state == 722 then
							_stateVars2.v264 = v107
							state = 716
						elseif state == 723 then
							if not (v102:GetAttribute("Level") < _stateVars2.v264:GetAttribute("Level")) then
								state = 714
							else
								state = 724
							end
						elseif state == 724 then
							v102 = _stateVars2.v264

							do
								local v306
								v306, v108 = _stateVars2.v263(v172, v173)
								v173 = v306

								if v306 ~= nil then
									state = 736
								else
									state = 725
								end
							end
						elseif state == 725 then
							if v102 then
								state = 737
							else
								state = 726
							end
						elseif state == 726 then
							_stateVars2.n41 = _stateVars2.n19 - 81360103
							_stateVars2.v265, _stateVars2.v266, v174 = pairs(workspace._WorldOrigin.EnemySpawns:GetChildren())
							state = 727
						elseif state == 727 then
							local v306
							v306, v109 = _stateVars2.v265(_stateVars2.v266, v174)
							v174 = v306

							if v306 ~= nil then
								state = 728
							else
								state = 734
							end
						elseif state == 728 then
							_stateVars2.v267 = v109
							state = 729
						elseif state == 729 then
							_stateVars2.num = tonumber(_stateVars2.v267.Name:match("%d+"))

							if v102 then
								state = 732
							else
								state = 730
							end
						elseif state == 730 then
							v102 = _stateVars2.v267

							do
								local v306
								v306, v110 = _stateVars2.v265(_stateVars2.v266, v174)
								v174 = v306

								if v306 ~= nil then
									state = 731
								else
									state = 734
								end
							end
						elseif state == 731 then
							_stateVars2.v267 = v110
							state = 729
						elseif state == 732 then
							if not (tonumber(v102.Name:match("%d+")) < _stateVars2.num) then
								state = 727
							else
								state = 733
							end
						elseif state == 733 then
							v102 = _stateVars2.v267

							do
								local v306
								v306, v111 = _stateVars2.v265(_stateVars2.v266, v174)
								v174 = v306

								if v306 ~= nil then
									state = 735
								else
									state = 734
								end
							end
						elseif state == 734 then
							_stateVars2.n19 = _stateVars2.n41 + 81360103

							if v102 then
								state = 737
							else
								state = 742
							end
						elseif state == 735 then
							_stateVars2.v267 = v111
							state = 729
						elseif state == 736 then
							_stateVars2.v264 = v108
							state = 716
						elseif state == 737 then
							if v102:IsA("Part") then
								state = 740
							else
								state = 738
							end
						elseif state == 738 then
							if v102:IsA("Model") then
								state = 739
							else
								state = 742
							end
						elseif state == 739 then
							tbl14:To(v102.PrimaryPart.CFrame * CFrame.new(0, 0, 2))
							state = 742
						elseif state == 740 then
							tbl14:To(v102.CFrame * CFrame.new(0, 0, 2))
							state = 742
						elseif state == 741 then
							_stateVars2.v262 = v105
							state = 702
						elseif state == 742 then
							if tbl9.CDKQuest.Good ~= 0 then
								state = 744
							else
								state = 743
							end
						elseif state == 743 then
							printf("Accpet CDK Tushita Quest 1")
							Invoke("CommF_", "CDKQuest", "StartTrial", "Good")
							state = 744
						elseif state == 744 then
							if tbl9.CDKQuest.Good ~= -3 then
								state = 753
							else
								state = 745
							end
						elseif state == 745 then
							printf("Clear CDK Tushita Quest 1")
							_stateVars2.v268, v175, v176 = pairs(v12)
							state = 746
						elseif state == 746 then
							do
								local v306
								v112, v306 = _stateVars2.v268(v175, v176)
							end

							v176 = v112

							if v112 ~= nil then
								state = 747
							else
								state = 751
							end
						elseif state == 747 then
							_stateVars2.v269 = v112
							state = 748
						elseif state == 748 then
							if _stateVars2.v269.Name:match("Boat Dealer$") then
								state = 749
							else
								state = 746
							end
						elseif state == 749 then
							if Invoke("CommF_", "CDKQuest", "BoatQuest", _stateVars2.v269, "Check") then
								state = 750
							else
								state = 746
							end
						elseif state == 750 then
							Invoke("CommF_", "CDKQuest", "BoatQuest", _stateVars2.v269)

							do
								local v306
								v113, v306 = _stateVars2.v268(v175, v176)
							end

							v176 = v113

							if v113 ~= nil then
								state = 752
							else
								state = 751
							end
						elseif state == 751 then
							state = 753
						elseif state == 752 then
							_stateVars2.v269 = v113
							state = 748
						elseif state == 753 then
							if tbl9.CDKQuest.Good ~= 1 then
								state = 756
							else
								state = 754
							end
						elseif state == 754 then
							if tbl9["Pirate Raid"] then
								state = 755
							else
								state = 756
							end
						elseif state == 755 then
							printf("CDK Tushita Quest 2")
							Invoke("CommF_", "CDKQuest", "StartTrial", "Good")
							state = 756
						elseif state == 756 then
							local cdkQuest = tbl9.CDKQuest
							_stateVars2.n42 = bit32.bxor(_stateVars2.n18, 4294967295)

							if cdkQuest.Good ~= -4 then
								state = 773
							else
								state = 757
							end
						elseif state == 757 then
							if tbl9["Pirate Raid"] then
								state = 758
							else
								state = 773
							end
						elseif state == 758 then
							printf("CDK Tushita Quest 2")

							if not (GetDistance(obj["Boat Castle"].WorldPivot) > 500) then
								state = 760
							else
								state = 759
							end
						elseif state == 759 then
							task.wait()
							tbl14:To(obj["Boat Castle"].WorldPivot)
							_stateVars2.n19 = _stateVars2.n19 - 215359512 + 215359512

							if not (GetDistance(obj["Boat Castle"].WorldPivot) <= 500) then
								state = 759
							else
								state = 760
							end
						elseif state == 760 then
							state = 761
						elseif state == 761 then
							_stateVars2.__fit6207, _stateVars2.__fis6207, _stateVars2.__fic6207 = pairs(workspace.Enemies:GetChildren())
							state = 762
						elseif state == 762 then
							t49, _stateVars2.v270 = (_stateVars2.__fit6207(_stateVars2.__fis6207, _stateVars2.__fic6207))
							_stateVars2.__fic6207 = t49

							if t49 == nil then
								state = 772
							else
								state = 763
							end
						elseif state == 763 then
							_stateVars2.humanoid8 = _stateVars2.v270:FindFirstChildWhichIsA("Humanoid")

							if _stateVars2.v270:FindFirstChild("HumanoidRootPart") then
								state = 764
							else
								state = 762
							end
						elseif state == 764 then
							if _stateVars2.humanoid8 then
								state = 765
							else
								state = 762
							end
						elseif state == 765 then
							if _stateVars2.humanoid8.Health > 0 then
								state = 766
							else
								state = 762
							end
						elseif state == 766 then
							if GetDistance(obj["Boat Castle"].WorldPivot.Position, _stateVars2.v270.HumanoidRootPart.Position) < 1000 then
								state = 767
							else
								state = 762
							end
						elseif state == 767 then
							tick()
							state = 768
						elseif state == 768 then
							task.wait()
							AttackTarget(_stateVars2.v270)

							do
								local cursedDualKatana = tbl8["Cursed Dual Katana"]
								_stateVars2.flag14 = not cursedDualKatana

								if cursedDualKatana then
									state = 770
								else
									state = 769
								end
							end
						elseif state == 769 then
							if _stateVars2.flag14 then
								state = 762
							else
								state = 771
							end
						elseif state == 770 then
							if not _stateVars2.v270.Parent then
								state = 762
							else
								state = 771
							end
						elseif state == 771 then
							if _stateVars2.v270.Humanoid.Health <= 0 then
								state = 762
							else
								state = 768
							end
						elseif state == 772 then
							state = 773
						elseif state == 773 then
							cakeQueen = fn5("Cake Queen")

							do
								local flag26 = tbl9.CDKQuest.Good == 2
								_stateVars2.n43 = bit32.band(_stateVars2.v260, _stateVars2.n42)

								if flag26 then
									state = 774
								else
									state = 776
								end
							end
						elseif state == 774 then
							if cakeQueen then
								state = 775
							else
								state = 776
							end
						elseif state == 775 then
							printf("Accept CDK Tushita Quest 3")
							Invoke("CommF_", "CDKQuest", "StartTrial", "Good")
							state = 776
						elseif state == 776 then
							if tbl9.CDKQuest.Good ~= -5 then
								state = 808
							else
								state = 777
							end
						elseif state == 777 then
							if cakeQueen then
								state = 779
							else
								state = 778
							end
						elseif state == 778 then
							if HeavenlyDimension() then
								state = 779
							else
								state = 808
							end
						elseif state == 779 then
							printf("Clear CDK Tushita Quest 3")
							_stateVars2.v271 = HeavenlyDimension()

							if _stateVars2.v271 then
								state = 787
							else
								state = 780
							end
						elseif state == 780 then
							if cakeQueen then
								state = 781
							else
								state = 808
							end
						end
					elseif state <= 840 then
						if state == 781 then
							if cakeQueen:IsA("Part") then
								state = 786
							else
								state = 782
							end
						elseif state == 782 then
							if cakeQueen:IsA("Model") then
								state = 783
							else
								state = 808
							end
						elseif state == 783 then
							task.wait()
							AttackTarget(cakeQueen)

							if tbl8["Cursed Dual Katana"] then
								state = 784
							else
								state = 808
							end
						elseif state == 784 then
							if cakeQueen.Parent then
								state = 785
							else
								state = 808
							end
						elseif state == 785 then
							if not (cakeQueen.Humanoid.Health <= 0) then
								state = 783
							else
								state = 808
							end
						elseif state == 786 then
							tbl14:To(cakeQueen.CFrame * CFrame.new(0, 30, 0))
							state = 808
						elseif state == 787 then
							state = 788
						elseif state == 788 then
							_stateVars2.__fit7217, _stateVars2.__fis7217, _stateVars2.__fic7217 = pairs(_stateVars2.v271:GetChildren())
							state = 789
						elseif state == 789 then
							t52, _stateVars2.v272 = (_stateVars2.__fit7217(_stateVars2.__fis7217, _stateVars2.__fic7217))
							_stateVars2.__fic7217 = t52

							if t52 == nil then
								state = 795
							else
								state = 790
							end
						elseif state == 790 then
							if _stateVars2.v272:FindFirstChild("ProximityPrompt") then
								state = 791
							else
								state = 789
							end
						elseif state == 791 then
							if _stateVars2.v272.ProximityPrompt.Enabled then
								state = 792
							else
								state = 789
							end
						elseif state == 792 then
							task.wait()
							tbl14:To(_stateVars2.v272.CFrame)
							fireproximityprompt(_stateVars2.v272.ProximityPrompt)

							do
								local enabled = _stateVars2.v272.ProximityPrompt.Enabled
								_stateVars2.flag15 = not enabled

								if enabled then
									state = 794
								else
									state = 793
								end
							end
						elseif state == 793 then
							if _stateVars2.flag15 then
								state = 789
							else
								state = 792
							end
						elseif state == 794 then
							if workspace.Enemies:FindFirstChildOfClass("Model") then
								state = 789
							else
								state = 792
							end
						elseif state == 795 then
							state = 796
						elseif state == 796 then
							_stateVars2.__fit7613, _stateVars2.__fis7613, _stateVars2.__fic7613 = pairs(workspace.Enemies:GetChildren())
							state = 797
						elseif state == 797 then
							t56, _stateVars2.v273 = (_stateVars2.__fit7613(_stateVars2.__fis7613, _stateVars2.__fic7613))
							_stateVars2.__fic7613 = t56

							if t56 == nil then
								state = 806
							else
								state = 798
							end
						elseif state == 798 then
							if _stateVars2.v273:FindFirstChild("Humanoid") then
								state = 799
							else
								state = 797
							end
						elseif state == 799 then
							if _stateVars2.v273.Humanoid.Health > 0 then
								state = 800
							else
								state = 797
							end
						elseif state == 800 then
							if _stateVars2.v273:FindFirstChild("HumanoidRootPart") then
								state = 801
							else
								state = 797
							end
						elseif state == 801 then
							if (_stateVars2.v271.Spawn.Position - _stateVars2.v273.HumanoidRootPart.Position).Magnitude < 1000 then
								state = 802
							else
								state = 797
							end
						elseif state == 802 then
							task.wait()
							AttackTarget(_stateVars2.v273)

							do
								local cursedDualKatana = tbl8["Cursed Dual Katana"]
								_stateVars2.flag16 = not cursedDualKatana

								if cursedDualKatana then
									state = 804
								else
									state = 803
								end
							end
						elseif state == 803 then
							if _stateVars2.flag16 then
								state = 797
							else
								state = 805
							end
						elseif state == 804 then
							if not _stateVars2.v273.Parent then
								state = 797
							else
								state = 805
							end
						elseif state == 805 then
							if _stateVars2.v273.Humanoid.Health <= 0 then
								state = 797
							else
								state = 802
							end
						elseif state == 806 then
							if _stateVars2.v271.Exit.Color ~= _stateVars2.v271.Exit:GetAttribute("ActiveColor") then
								state = 808
							else
								state = 807
							end
						elseif state == 807 then
							_stateVars2.v271.Exit.Size = Vector3.new(30, 30, 30)
							firetouchinterest(localPlayer2.Character.HumanoidRootPart, _stateVars2.v271.Exit, 0)
							firetouchinterest(localPlayer2.Character.HumanoidRootPart, _stateVars2.v271.Exit, 1)
							tbl14:To(_stateVars2.v271.Exit.CFrame)
							_stateVars2.n43 = bit32.bxor(_stateVars2.n43 // 164, 135026973)
							state = 808
						elseif state == 808 then
							if tbl9.CDKQuest.Evil ~= 1 then
								state = 810
							else
								state = 809
							end
						elseif state == 809 then
							printf("CDK Yama Quest 2")
							Invoke("CommF_", "CDKQuest", "StartTrial", "Evil")
							state = 810
						elseif state == 810 then
							if tbl9.CDKQuest.Evil ~= -4 then
								state = 844
							else
								state = 811
							end
						elseif state == 811 then
							if localPlayer2:FindFirstChild("QuestHaze") then
								state = 812
							else
								state = 844
							end
						elseif state == 812 then
							printf("CDK Yama Quest 2")
							_stateVars2.n44 = _stateVars2.n19 + _stateVars2.n43

							do
								local v306, v307, v308 = pairs(localPlayer2.QuestHaze:GetChildren())
								_stateVars2.v274 = nil
								_stateVars2.v275 = v306
								_stateVars2.v276 = v307
								v177 = v308
							end

							state = 813
						elseif state == 813 then
							local v306
							v306, v114 = _stateVars2.v275(_stateVars2.v276, v177)
							v177 = v306

							if v306 ~= nil then
								state = 814
							else
								state = 821
							end
						elseif state == 814 then
							_stateVars2.v277 = v114
							state = 815
						elseif state == 815 then
							if not (_stateVars2.v277.Value > 0) then
								state = 813
							else
								state = 816
							end
						elseif state == 816 then
							if _stateVars2.v274 then
								state = 819
							else
								state = 817
							end
						elseif state == 817 then
							_stateVars2.v274 = _stateVars2.v277

							do
								local v306
								v306, v115 = _stateVars2.v275(_stateVars2.v276, v177)
								v177 = v306

								if v306 ~= nil then
									state = 818
								else
									state = 821
								end
							end
						elseif state == 818 then
							_stateVars2.v277 = v115
							state = 815
						elseif state == 819 then
							local v306 = GetDistance(_stateVars2.v274:GetAttribute("Position"))

							if not (GetDistance(_stateVars2.v277:GetAttribute("Position")) < v306) then
								state = 813
							else
								state = 820
							end
						elseif state == 820 then
							_stateVars2.v274 = _stateVars2.v277

							do
								local v306
								v306, v116 = _stateVars2.v275(_stateVars2.v276, v177)
								v177 = v306

								if v306 ~= nil then
									state = 843
								else
									state = 821
								end
							end
						elseif state == 821 then
							do
								local v306, v307, v308 = pairs(CollectionService:GetTagged("BasicMob"))
								v117 = nil
								_stateVars2.v278 = v306
								_stateVars2.v279 = v307
								v178 = v308
							end

							state = 822
						elseif state == 822 then
							local v306
							v306, v118 = _stateVars2.v278(_stateVars2.v279, v178)
							v178 = v306

							if v306 ~= nil then
								state = 823
							else
								state = 834
							end
						elseif state == 823 then
							_stateVars2.v280 = v118
							state = 824
						elseif state == 824 then
							if _stateVars2.v280.Name ~= _stateVars2.v274.Name then
								state = 822
							else
								state = 825
							end
						elseif state == 825 then
							_stateVars2.humanoidRootPart2 = _stateVars2.v280:FindFirstChild("HumanoidRootPart")
							_stateVars2.humanoid9 = _stateVars2.v280:FindFirstChildWhichIsA("Humanoid")

							if _stateVars2.humanoid9 then
								state = 826
							else
								state = 822
							end
						elseif state == 826 then
							if _stateVars2.humanoid9.Health > 0 then
								state = 827
							else
								state = 822
							end
						elseif state == 827 then
							if _stateVars2.humanoidRootPart2 then
								state = 828
							else
								state = 822
							end
						elseif state == 828 then
							if _stateVars2.v280:FindFirstChild("HazeESP") then
								state = 829
							else
								state = 822
							end
						elseif state == 829 then
							if v117 then
								state = 832
							else
								state = 830
							end
						elseif state == 830 then
							v117 = _stateVars2.v280

							do
								local v306
								v306, v119 = _stateVars2.v278(_stateVars2.v279, v178)
								v178 = v306

								if v306 ~= nil then
									state = 831
								else
									state = 834
								end
							end
						elseif state == 831 then
							_stateVars2.v280 = v119
							state = 824
						elseif state == 832 then
							local v306 = GetDistance(v117.HumanoidRootPart)

							if not (GetDistance(_stateVars2.humanoidRootPart2) < v306) then
								state = 822
							else
								state = 833
							end
						elseif state == 833 then
							v117 = _stateVars2.v280

							do
								local v306
								v306, v120 = _stateVars2.v278(_stateVars2.v279, v178)
								v178 = v306

								if v306 ~= nil then
									state = 842
								else
									state = 834
								end
							end
						elseif state == 834 then
							if v117 then
								state = 838
							else
								state = 835
							end
						elseif state == 835 then
							_stateVars2.v281 = EnemySpawns(_stateVars2.v274.Name)

							if _stateVars2.v281 then
								state = 836
							else
								state = 841
							end
						elseif state == 836 then
							tbl14:To(_stateVars2.v281.CFrame * CFrame.new(0, 50, 0))

							if not (GetMagnitude(_stateVars2.v281) < 500) then
								state = 841
							else
								state = 837
							end
						elseif state == 837 then
							task.wait()
							tbl14:To(_stateVars2.v281.CFrame * CFrame.new(0, 50, 0))

							if not (GetMagnitude(_stateVars2.v281.CFrame * CFrame.new(0, 50, 0)) < 50) then
								state = 837
							else
								state = 841
							end
						elseif state == 838 then
							task.wait()
							AttackTarget(v117)

							if tbl8["Cursed Dual Katana"] then
								state = 839
							else
								state = 841
							end
						elseif state == 839 then
							if v117.Parent then
								state = 840
							else
								state = 841
							end
						elseif state == 840 then
							if not (v117.Humanoid.Health <= 0) then
								state = 838
							else
								state = 841
							end
						end
					elseif state <= 900 then
						if state == 841 then
							_stateVars2.n19 = _stateVars2.n44 - 134226948
							state = 844
						elseif state == 842 then
							_stateVars2.v280 = v120
							state = 824
						elseif state == 843 then
							_stateVars2.v277 = v116
							state = 815
						elseif state == 844 then
							if tbl9.CDKQuest.Evil ~= 2 then
								state = 848
							else
								state = 845
							end
						elseif state == 845 then
							_stateVars2.n45 = _stateVars2.n42 + _stateVars2.n43

							if tbl8["Hallow Scythe"] then
								state = 846
							else
								state = 847
							end
						elseif state == 846 then
							printf("CDK Yama Quest 3")
							Invoke("CommF_", "CDKQuest", "StartTrial", "Evil")
							state = 847
						elseif state == 847 then
							_stateVars2.n42 = bit32.bxor(_stateVars2.n45, 939555852)
							state = 848
						elseif state == 848 then
							if tbl9.CDKQuest.Evil ~= -5 then
								state = 885
							else
								state = 849
							end
						elseif state == 849 then
							if tbl8["Hallow Scythe"] then
								state = 851
							else
								state = 850
							end
						elseif state == 850 then
							if HellDimension() then
								state = 851
							else
								state = 885
							end
						elseif state == 851 then
							printf("CDK Yama Quest 3")
							soulReaper2 = fn5("Soul Reaper")
							_stateVars2.v282 = HellDimension()

							if _stateVars2.v282 then
								state = 864
							else
								state = 852
							end
						elseif state == 852 then
							if soulReaper2 then
								state = 854
							else
								state = 853
							end
						elseif state == 853 then
							Equip("Hallow Essence")
							tbl14:To(CFrame.new(-8932.85938, 142.875, 6063.31299, 0, 0, -1, 0, 1, 0, 1, 0, 0))
							state = 885
						elseif state == 854 then
							_stateVars2.flag17 = localPlayer2.Data.DevilFruit.Value == "Buddha-Buddha"

							if _stateVars2.flag17 then
								state = 855
							else
								state = 857
							end
						elseif state == 855 then
							_stateVars2.flag17 = localPlayer2.Character.HumanoidRootPart:FindFirstChild("Buddha")

							if _stateVars2.flag17 then
								state = 857
							else
								state = 856
							end
						elseif state == 856 then
							do
								local humanoidRootPart3 = localPlayer2.Character.HumanoidRootPart
								_stateVars2.n19 = _stateVars2.n19 + 191348741 - 191348741

								if humanoidRootPart3:FindFirstChild("Buddha2") then
									state = 858
								else
									state = 860
								end
							end
						elseif state == 857 then
							if _stateVars2.flag17 then
								state = 858
							else
								state = 860
							end
						elseif state == 858 then
							wait()
							Equip(localPlayer2.Data.DevilFruit.Value)
							VirtualInputManager:SendKeyEvent(true, "Z", false, game)
							wait(0.1)
							VirtualInputManager:SendKeyEvent(false, "Z", false, game)

							if localPlayer2.Character.HumanoidRootPart:FindFirstChild("Buddha") then
								state = 858
							else
								state = 859
							end
						elseif state == 859 then
							if localPlayer2.Character.HumanoidRootPart:FindFirstChild("Buddha2") then
								state = 858
							else
								state = 860
							end
						elseif state == 860 then
							if soulReaper2:IsA("Part") then
								state = 863
							else
								state = 861
							end
						elseif state == 861 then
							if soulReaper2:IsA("Model") then
								state = 862
							else
								state = 885
							end
						elseif state == 862 then
							tbl14:To(soulReaper2.PrimaryPart.CFrame * CFrame.new(0, 0, 2))
							state = 885
						elseif state == 863 then
							tbl14:To(soulReaper2.CFrame * CFrame.new(0, 30, 0))
							state = 885
						elseif state == 864 then
							state = 865
						elseif state == 865 then
							_stateVars2.__fit7366, _stateVars2.__fis7366, _stateVars2.__fic7366 = pairs(_stateVars2.v282:GetChildren())
							state = 866
						elseif state == 866 then
							t66, _stateVars2.v283 = (_stateVars2.__fit7366(_stateVars2.__fis7366, _stateVars2.__fic7366))
							_stateVars2.__fic7366 = t66

							if t66 == nil then
								state = 872
							else
								state = 867
							end
						elseif state == 867 then
							if _stateVars2.v283:FindFirstChild("ProximityPrompt") then
								state = 868
							else
								state = 866
							end
						elseif state == 868 then
							if _stateVars2.v283.ProximityPrompt.Enabled then
								state = 869
							else
								state = 866
							end
						elseif state == 869 then
							task.wait()
							tbl14:To(_stateVars2.v283.CFrame)
							fireproximityprompt(_stateVars2.v283.ProximityPrompt)

							do
								local enabled = _stateVars2.v283.ProximityPrompt.Enabled
								_stateVars2.flag18 = not enabled

								if enabled then
									state = 871
								else
									state = 870
								end
							end
						elseif state == 870 then
							if _stateVars2.flag18 then
								state = 866
							else
								state = 869
							end
						elseif state == 871 then
							if workspace.Enemies:FindFirstChildOfClass("Model") then
								state = 866
							else
								state = 869
							end
						elseif state == 872 then
							state = 873
						elseif state == 873 then
							_stateVars2.__fit7955, _stateVars2.__fis7955, _stateVars2.__fic7955 = pairs(workspace.Enemies:GetChildren())
							state = 874
						elseif state == 874 then
							t69, _stateVars2.v284 = (_stateVars2.__fit7955(_stateVars2.__fis7955, _stateVars2.__fic7955))
							_stateVars2.__fic7955 = t69

							if t69 == nil then
								state = 883
							else
								state = 875
							end
						elseif state == 875 then
							if _stateVars2.v284:FindFirstChild("Humanoid") then
								state = 876
							else
								state = 874
							end
						elseif state == 876 then
							if _stateVars2.v284.Humanoid.Health > 0 then
								state = 877
							else
								state = 874
							end
						elseif state == 877 then
							if _stateVars2.v284:FindFirstChild("HumanoidRootPart") then
								state = 878
							else
								state = 874
							end
						elseif state == 878 then
							if (_stateVars2.v282.Spawn.Position - _stateVars2.v284.HumanoidRootPart.Position).Magnitude < 1000 then
								state = 879
							else
								state = 874
							end
						elseif state == 879 then
							task.wait()
							AttackTarget(_stateVars2.v284)

							do
								local cursedDualKatana = tbl8["Cursed Dual Katana"]
								_stateVars2.flag19 = not cursedDualKatana

								if cursedDualKatana then
									state = 881
								else
									state = 880
								end
							end
						elseif state == 880 then
							if _stateVars2.flag19 then
								state = 874
							else
								state = 882
							end
						elseif state == 881 then
							if not _stateVars2.v284.Parent then
								state = 874
							else
								state = 882
							end
						elseif state == 882 then
							if _stateVars2.v284.Humanoid.Health <= 0 then
								state = 874
							else
								state = 879
							end
						elseif state == 883 then
							if _stateVars2.v282.Exit.Color ~= _stateVars2.v282.Exit:GetAttribute("ActiveColor") then
								state = 885
							else
								state = 884
							end
						elseif state == 884 then
							_stateVars2.v282.Exit.Size = Vector3.new(30, 30, 30)
							firetouchinterest(localPlayer2.Character.HumanoidRootPart, _stateVars2.v282.Exit, 0)

							do
								local v306 = firetouchinterest
								local humanoidRootPart3 = localPlayer2.Character.HumanoidRootPart
								local v307 = bit32.bxor(_stateVars2.n42, 1539063423)
								v306(humanoidRootPart3, _stateVars2.v282.Exit, 1)
								tbl14:To(_stateVars2.v282.Exit.CFrame)
								_stateVars2.n42 = v307 + 1470372395
							end

							state = 885
						elseif state == 885 then
							if tbl9.CDKQuest.Evil ~= 3 then
								state = 887
							else
								state = 886
							end
						elseif state == 886 then
							Invoke("CommF_", "CDKQuest", "Progress", "Evil")
							state = 887
						elseif state == 887 then
							if tbl9.CDKQuest.Good ~= 3 then
								state = 889
							else
								state = 888
							end
						elseif state == 888 then
							Invoke("CommF_", "CDKQuest", "Progress", "Good")
							state = 889
						elseif state == 889 then
							if tbl9.CDKQuest.Evil ~= 4 then
								state = 905
							else
								state = 890
							end
						elseif state == 890 then
							if tbl9.CDKQuest.Good ~= 4 then
								state = 905
							else
								state = 891
							end
						elseif state == 891 then
							_stateVars2.n43 = _stateVars2.n43 - _stateVars2.n42 + 1504816469

							if tbl9.CDKQuest.Finished then
								state = 905
							else
								state = 892
							end
						elseif state == 892 then
							_stateVars2.cursedSkeletonBoss = fn5("Cursed Skeleton Boss")

							if _stateVars2.cursedSkeletonBoss then
								state = 896
							else
								state = 893
							end
						elseif state == 893 then
							if not (GetDistance(obj.Turtle.Cursed.Pedestal3.CFrame) < 100) then
								state = 895
							else
								state = 894
							end
						elseif state == 894 then
							obj.Turtle.Cursed.Pedestal3:WaitForChild("ProximityPrompt").Enabled = false
							Invoke("CommF_", "CDKQuest", "StartTrial", "Boss")
							Invoke("CommF_", "CDKQuest", "SpawnBoss")
							state = 905
						elseif state == 895 then
							tbl14:To(obj.Turtle.Cursed.WorldPivot)
							state = 905
						elseif state == 896 then
							if ItemCheck("Yama", true) then
								state = 898
							else
								state = 897
							end
						elseif state == 897 then
							Invoke("CommF_", "LoadItem", "Yama")
							wait(1)
							state = 898
						elseif state == 898 then
							_stateVars2.n46 = _stateVars2.n43 - 3910954109

							if ItemCheck("Yama", true) then
								state = 899
							else
								state = 904
							end
						elseif state == 899 then
							task.wait()
							ForceWeapon = "Yama"
							AttackTarget(_stateVars2.cursedSkeletonBoss)

							if tbl8["Cursed Dual Katana"] then
								state = 900
							else
								state = 903
							end
						elseif state == 900 then
							if ItemCheck("Yama", true) then
								state = 901
							else
								state = 903
							end
						end
					elseif state <= 960 then
						if state == 901 then
							if _stateVars2.cursedSkeletonBoss.Parent then
								state = 902
							else
								state = 903
							end
						elseif state == 902 then
							if not (_stateVars2.cursedSkeletonBoss.Humanoid.Health <= 0) then
								state = 899
							else
								state = 903
							end
						elseif state == 903 then
							ForceWeapon = nil
							state = 904
						elseif state == 904 then
							_stateVars2.n43 = _stateVars2.n46 + 3910954109
							state = 905
						elseif state == 905 then
							_stateVars2.n18 = bit32.bxor(_stateVars2.n42, 4294967295)
							_stateVars2.n16 = _stateVars2.n43 - 1860676966
							state = 1057
						elseif state == 906 then
							printf("Tushita Quest")

							if tbl9.TushitaProgress.OpenedDoor then
								state = 935
							else
								state = 907
							end
						elseif state == 907 then
							if fn5("rip_indra True Form") then
								state = 924
							else
								state = 908
							end
						elseif state == 908 then
							do
								local v306, v307, v308 = pairs(tbl9.Summoners)
								_stateVars2.n47 = 0
								_stateVars2.v285 = v306
								v179 = v307
								v180 = v308
							end

							state = 909
						elseif state == 909 then
							v121, v122 = _stateVars2.v285(v179, v180)
							v180 = v121

							if v121 ~= nil then
								state = 910
							else
								state = 919
							end
						elseif state == 910 then
							_stateVars2.v286 = v121
							_stateVars2.v287 = v122
							state = 911
						elseif state == 911 then
							if _stateVars2.v287.Part.Color ~= Color3.new(0, 1, 0) then
								state = 915
							else
								state = 912
							end
						elseif state == 912 then
							if _stateVars2.v287.Part.Color ~= Color3.new(0, 1, 0) then
								state = 909
							else
								state = 913
							end
						elseif state == 913 then
							_stateVars2.n47 += 1
							v123, v124 = _stateVars2.v285(v179, v180)
							v180 = v123

							if v123 ~= nil then
								state = 914
							else
								state = 919
							end
						elseif state == 914 then
							_stateVars2.v286 = v123
							_stateVars2.v287 = v124
							state = 911
						elseif state == 915 then
							if tbl16[_stateVars2.v286] then
								state = 916
							else
								state = 909
							end
						elseif state == 916 then
							state = 917
						elseif state == 917 then
							wait()

							if EquipAuraSkins(_stateVars2.v286) ~= true then
								state = 917
							else
								state = 918
							end
						elseif state == 918 then
							firetouchinterest(localPlayer2.Character.HumanoidRootPart, _stateVars2.v287, 0)
							firetouchinterest(localPlayer2.Character.HumanoidRootPart, _stateVars2.v287, 1)
							v125, v126 = _stateVars2.v285(v179, v180)
							v180 = v125

							if v125 ~= nil then
								state = 923
							else
								state = 919
							end
						elseif state == 919 then
							if _stateVars2.n47 ~= 3 then
								state = 935
							else
								state = 920
							end
						elseif state == 920 then
							if not (GetDistance(obj.Waterfall.WorldPivot) < 50) then
								state = 922
							else
								state = 921
							end
						elseif state == 921 then
							firetouchinterest(localPlayer2.Character.HumanoidRootPart, obj["Boat Castle"].Summoner.Detection, 0)
							firetouchinterest(localPlayer2.Character.HumanoidRootPart, obj["Boat Castle"].Summoner.Detection, 1)
							state = 922
						elseif state == 922 then
							tbl14:To(obj.Waterfall.WorldPivot)
							state = 935
						elseif state == 923 then
							_stateVars2.v286 = v125
							_stateVars2.v287 = v126
							state = 911
						elseif state == 924 then
							if ItemCheck("Holy Torch", true) then
								state = 934
							else
								state = 925
							end
						elseif state == 925 then
							_stateVars2.hitbox = obj.Waterfall.IslandModel:FindFirstChild("Hitbox", true)

							if _stateVars2.hitbox then
								state = 932
							else
								state = 926
							end
						elseif state == 926 then
							local spawnPoint, v306, v307, v308

							do
								_stateVars2.v288 = GetDistance(workspace._WorldOrigin.PlayerSpawns.Pirates.Hydra1.WorldPivot)
								spawnPoint = localPlayer2.Data.SpawnPoint

								do
									local v309 = table.pack((bit32.band(_stateVars2.n18, 4294967295)))
									v306 = table.pack((bit32.band(_stateVars2.n16, 4294967295)))
									v307 = table.pack((bit32.band(v309[1], 65535)))
									v308 = table.pack((bit32.rshift(v309[1], 16)))
								end
							end

							do
								local v309 = table.pack((bit32.band(v306[1], 65535)))
								_stateVars2.v289 = bit32.band(v307[1] * v309[1] + bit32.lshift(bit32.band(v307[1] * bit32.rshift(v306[1], 16) + v308[1] * v309[1], 65535), 16), 4294967295)
							end

							if spawnPoint.Value ~= "Hydra1" then
								state = 931
							else
								state = 927
							end
						elseif state == 927 then
							if not (_stateVars2.v288 > 1000) then
								state = 931
							else
								state = 928
							end
						elseif state == 928 then
							if tbl9.Unlockables.DefeatedIndraTrueForm then
								state = 931
							else
								state = 929
							end
						elseif state == 929 then
							Invoke("CommF_", "TeleportToSpawn")
							state = 930
						elseif state == 930 then
							task.wait()

							if not (GetDistance(workspace._WorldOrigin.PlayerSpawns.Pirates.Hydra1.WorldPivot) < 1000) then
								state = 930
							else
								state = 931
							end
						elseif state == 931 then
							tbl14:To(obj.Waterfall.WorldPivot)
							_stateVars2.n18 = _stateVars2.v289 + 2381115838
							state = 935
						elseif state == 932 then
							tbl14:To(_stateVars2.hitbox.CFrame * CFrame.new(0, 0, -4), true)

							if not (GetMagnitude(_stateVars2.hitbox.CFrame * CFrame.new(0, 0, -4)) < 50) then
								state = 935
							else
								state = 933
							end
						elseif state == 933 then
							firetouchinterest(localPlayer2.Character.HumanoidRootPart, _stateVars2.hitbox, 0)
							wait(1)
							tbl14:To(_stateVars2.hitbox.CFrame, true)

							do
								local v306 = firetouchinterest
								local v307 = localPlayer2
								local v308 = bit32.bor(_stateVars2.n16, _stateVars2.n18)
								v306(v307.Character.HumanoidRootPart, _stateVars2.hitbox, 1)
								wait(1)
								_stateVars2.n16 = v308 + 3652845536
							end

							state = 935
						elseif state == 934 then
							Invoke("CommF_", "TushitaProgress", "Torch", 1)
							Invoke("CommF_", "TushitaProgress", "Torch", 2)

							do
								local v306 = Invoke
								local v307 = bit32.bor(_stateVars2.n16, _stateVars2.n18)
								v306("CommF_", "TushitaProgress", "Torch", 3)
								Invoke("CommF_", "TushitaProgress", "Torch", 4)
								Invoke("CommF_", "TushitaProgress", "Torch", 5)
								_stateVars2.n16 = bit32.bxor(v307, 642121760)
							end

							state = 935
						elseif state == 935 then
							_stateVars2.n48 = _stateVars2.n19 + _stateVars2.n16

							if tbl9.TushitaProgress.OpenedDoor then
								state = 936
							else
								state = 943
							end
						elseif state == 936 then
							Longma = fn5("Longma")

							if Longma then
								state = 937
							else
								state = 943
							end
						elseif state == 937 then
							if Longma:IsA("Part") then
								state = 942
							else
								state = 938
							end
						elseif state == 938 then
							if Longma:IsA("Model") then
								state = 939
							else
								state = 943
							end
						elseif state == 939 then
							task.wait()
							AttackTarget(Longma)

							do
								local parent = Longma.Parent
								_stateVars2.flag20 = not parent

								if parent then
									state = 941
								else
									state = 940
								end
							end
						elseif state == 940 then
							if _stateVars2.flag20 then
								state = 943
							else
								state = 939
							end
						elseif state == 941 then
							if Longma.Humanoid.Health <= 0 then
								state = 943
							else
								state = 939
							end
						elseif state == 942 then
							tbl14:To(Longma.CFrame * CFrame.new(0, 30, 0))
							state = 943
						elseif state == 943 then
							_stateVars2.n19 = _stateVars2.n48 + 1726450018
							state = 1057
						elseif state == 944 then
							printf("Defeat rip_indra")
							v127 = fn5("rip_indra True Form")

							if v127 then
								state = 961
							else
								state = 945
							end
						elseif state == 945 then
							do
								local v306, v307, v308 = pairs(tbl9.Summoners)
								_stateVars2.n49 = 0
								_stateVars2.v290 = v306
								v181 = v307
								v182 = v308
							end

							state = 946
						elseif state == 946 then
							v128, v129 = _stateVars2.v290(v181, v182)
							v182 = v128

							if v128 ~= nil then
								state = 947
							else
								state = 956
							end
						elseif state == 947 then
							_stateVars2.v291 = v128
							_stateVars2.v292 = v129
							state = 948
						elseif state == 948 then
							if _stateVars2.v292.Part.Color ~= Color3.new(0, 1, 0) then
								state = 952
							else
								state = 949
							end
						elseif state == 949 then
							if _stateVars2.v292.Part.Color ~= Color3.new(0, 1, 0) then
								state = 946
							else
								state = 950
							end
						elseif state == 950 then
							_stateVars2.n49 += 1
							v130, v131 = _stateVars2.v290(v181, v182)
							v182 = v130

							if v130 ~= nil then
								state = 951
							else
								state = 956
							end
						elseif state == 951 then
							_stateVars2.v291 = v130
							_stateVars2.v292 = v131
							state = 948
						elseif state == 952 then
							if tbl16[_stateVars2.v291] then
								state = 953
							else
								state = 946
							end
						elseif state == 953 then
							state = 954
						elseif state == 954 then
							wait()

							if EquipAuraSkins(_stateVars2.v291) ~= true then
								state = 954
							else
								state = 955
							end
						elseif state == 955 then
							firetouchinterest(localPlayer2.Character.HumanoidRootPart, _stateVars2.v292, 0)
							firetouchinterest(localPlayer2.Character.HumanoidRootPart, _stateVars2.v292, 1)
							v132, v133 = _stateVars2.v290(v181, v182)
							v182 = v132

							if v132 ~= nil then
								state = 960
							else
								state = 956
							end
						elseif state == 956 then
							if _stateVars2.n49 ~= 3 then
								state = 1057
							else
								state = 957
							end
						elseif state == 957 then
							if not (GetDistance(obj["Boat Castle"].Summoner.Detection) < 100) then
								state = 959
							else
								state = 958
							end
						elseif state == 958 then
							do
								local v306 = firetouchinterest
								local humanoidRootPart3 = localPlayer2.Character.HumanoidRootPart
								local boatCastle2 = obj["Boat Castle"]
								local v307 = bit32.bxor(_stateVars2.n18, 2404614132)
								v306(humanoidRootPart3, boatCastle2.Summoner.Detection, 0)
								firetouchinterest(localPlayer2.Character.HumanoidRootPart, obj["Boat Castle"].Summoner.Detection, 1)
								_stateVars2.n18 = bit32.bxor(v307, 2404614132)
							end

							state = 1057
						elseif state == 959 then
							tbl14:To(obj["Boat Castle"].Summoner.Detection.CFrame * CFrame.new(0, 0, 10))
							state = 1057
						elseif state == 960 then
							_stateVars2.v291 = v132
							_stateVars2.v292 = v133
							state = 948
						end
					elseif state <= 1020 then
						if state == 961 then
							if v127:IsA("Part") then
								state = 966
							else
								state = 962
							end
						elseif state == 962 then
							if v127:IsA("Model") then
								state = 963
							else
								state = 1057
							end
						elseif state == 963 then
							task.wait()
							AttackTarget(v127)

							do
								local parent = v127.Parent
								_stateVars2.flag21 = not parent

								if parent then
									state = 965
								else
									state = 964
								end
							end
						elseif state == 964 then
							if _stateVars2.flag21 then
								state = 1057
							else
								state = 963
							end
						elseif state == 965 then
							if v127.Humanoid.Health <= 0 then
								state = 1057
							else
								state = 963
							end
						elseif state == 966 then
							tbl14:To(v127.CFrame * CFrame.new(0, 30, 0))
							state = 1057
						elseif state == 967 then
							printf("Evo Race V2")

							if tbl9.Alchemist ~= 0 then
								state = 969
							else
								state = 968
							end
						elseif state == 968 then
							Invoke("CommF_", "Alchemist", "2")
							state = 1057
						elseif state == 969 then
							if tbl9.Alchemist ~= 1 then
								state = 1057
							else
								state = 970
							end
						elseif state == 970 then
							_stateVars2.n50 = _stateVars2.n19 + 27965690

							if ItemCheck("Flower 1", true) then
								state = 973
							else
								state = 971
							end
						elseif state == 971 then
							if IsNight() then
								state = 972
							else
								state = 973
							end
						elseif state == 972 then
							tbl14:To(workspace.Flower1.CFrame)
							localPlayer2.Character.Humanoid:ChangeState(3)
							_stateVars2.n16 = _stateVars2.n16 + 1283927966 - 1283927966
							state = 975
						elseif state == 973 then
							if ItemCheck("Flower 2", true) then
								state = 975
							else
								state = 974
							end
						elseif state == 974 then
							tbl14:To(workspace.Flower2.CFrame)
							localPlayer2.Character.Humanoid:ChangeState(3)
							state = 975
						elseif state == 975 then
							_stateVars2.n19 = _stateVars2.n50 - 27965690
							state = 1057
						elseif state == 976 then
							printf("Bartilo Quest")
							_stateVars2.CommF_2 = Invoke("CommF_", "BartiloQuestProgress")

							if _stateVars2.CommF_2.KilledBandits then
								state = 1010
							else
								state = 977
							end
						elseif state == 977 then
							if v38 then
								state = 981
							else
								state = 978
							end
						elseif state == 978 then
							local humanoidRootPart3 = GetNPC("Bartilo").HumanoidRootPart
							tbl14:To(humanoidRootPart3.CFrame)
							wait(1)
							local v306 = GetMagnitude
							_stateVars2.v293 = bit32.rshift(_stateVars2.n18, 5)

							if not (v306(humanoidRootPart3.CFrame) < 5) then
								state = 980
							else
								state = 979
							end
						elseif state == 979 then
							Invoke("CommF_", "StartQuest", "BartiloQuest", 1)
							state = 980
						elseif state == 980 then
							_stateVars2.n18 = bit32.bxor(_stateVars2.v293, 2742820927)
							state = 981
						elseif state == 981 then
							if v38 then
								state = 982
							else
								state = 1057
							end
						elseif state == 982 then
							_stateVars2.v294, v183, v184 = pairs(v38.Progress)
							state = 983
						elseif state == 983 then
							v134, v135 = _stateVars2.v294(v183, v184)
							v184 = v134

							if v134 ~= nil then
								state = 984
							else
								state = 1002
							end
						elseif state == 984 then
							_stateVars2.v295 = v134
							_stateVars2.v296 = v135
							state = 985
						elseif state == 985 then
							if not (v38.Info.Task[_stateVars2.v295] <= _stateVars2.v296) then
								state = 988
							else
								state = 986
							end
						elseif state == 986 then
							v136, v137 = _stateVars2.v294(v183, v184)
							v184 = v136

							if v136 ~= nil then
								state = 987
							else
								state = 1002
							end
						elseif state == 987 then
							_stateVars2.v295 = v136
							_stateVars2.v296 = v137
							state = 985
						elseif state == 988 then
							do
								local v306, v307, v308 = pairs(workspace.Enemies:GetChildren())
								_stateVars2.huge2 = math.huge
								v138 = nil
								v185 = v306
								v186 = v307
								v139 = v308
							end

							state = 989
						elseif state == 989 then
							local v306
							v306, v140 = v185(v186, v139)
							v139 = v306

							if v306 ~= nil then
								state = 990
							else
								state = 997
							end
						elseif state == 990 then
							_stateVars2.v297 = v140
							state = 991
						elseif state == 991 then
							if _stateVars2.v297.Name ~= _stateVars2.v295 then
								state = 989
							else
								state = 992
							end
						elseif state == 992 then
							_stateVars2.humanoid10 = _stateVars2.v297:FindFirstChildWhichIsA("Humanoid")

							if _stateVars2.v297:FindFirstChild("HumanoidRootPart") then
								state = 993
							else
								state = 989
							end
						elseif state == 993 then
							_stateVars2.v298 = GetDistance(_stateVars2.v297.HumanoidRootPart)

							if _stateVars2.humanoid10 then
								state = 994
							else
								state = 989
							end
						elseif state == 994 then
							if _stateVars2.humanoid10.Health > 0 then
								state = 995
							else
								state = 989
							end
						elseif state == 995 then
							if not (_stateVars2.v298 < _stateVars2.huge2) then
								state = 989
							else
								state = 996
							end
						elseif state == 996 then
							_stateVars2.huge2 = _stateVars2.v298
							v138 = _stateVars2.v297

							do
								local v306
								v306, v141 = v185(v186, v139)
								v139 = v306

								if v306 ~= nil then
									state = 1009
								else
									state = 997
								end
							end
						elseif state == 997 then
							if v138 then
								state = 1004
							else
								state = 998
							end
						elseif state == 998 then
							_stateVars2.v299 = EnemySpawns(_stateVars2.v295)

							if _stateVars2.v299 then
								state = 999
							else
								state = 983
							end
						elseif state == 999 then
							tbl14:To(_stateVars2.v299.CFrame * CFrame.new(0, 50, 0))

							if not (GetMagnitude(_stateVars2.v299) < 500) then
								state = 983
							else
								state = 1000
							end
						elseif state == 1000 then
							task.wait()
							tbl14:To(_stateVars2.v299.CFrame * CFrame.new(0, 50, 0))

							if not (GetMagnitude(_stateVars2.v299.CFrame * CFrame.new(0, 50, 0)) < 50) then
								state = 1000
							else
								state = 1001
							end
						elseif state == 1001 then
							v142, v143 = _stateVars2.v294(v183, v184)
							v184 = v142

							if v142 ~= nil then
								state = 1003
							else
								state = 1002
							end
						elseif state == 1002 then
							state = 1057
						elseif state == 1003 then
							_stateVars2.v295 = v142
							_stateVars2.v296 = v143
							state = 985
						elseif state == 1004 then
							task.wait()

							if AttackTarget(v138) then
								state = 1005
							else
								state = 983
							end
						elseif state == 1005 then
							_stateVars2.flag22 = not v38

							if v38 then
								state = 1007
							else
								state = 1006
							end
						elseif state == 1006 then
							if _stateVars2.flag22 then
								state = 983
							else
								state = 1008
							end
						elseif state == 1007 then
							if not v138.Parent then
								state = 983
							else
								state = 1008
							end
						elseif state == 1008 then
							if v138.Humanoid.Health <= 0 then
								state = 983
							else
								state = 1004
							end
						elseif state == 1009 then
							_stateVars2.v297 = v141
							state = 991
						elseif state == 1010 then
							if _stateVars2.CommF_2.KilledSpring then
								state = 1018
							else
								state = 1011
							end
						elseif state == 1011 then
							Jeremy = fn5("Jeremy")

							if Jeremy then
								state = 1012
							else
								state = 1057
							end
						elseif state == 1012 then
							if Jeremy:IsA("Part") then
								state = 1017
							else
								state = 1013
							end
						elseif state == 1013 then
							if Jeremy:IsA("Model") then
								state = 1014
							else
								state = 1057
							end
						elseif state == 1014 then
							task.wait()
							AttackTarget(Jeremy)

							do
								local parent = Jeremy.Parent
								_stateVars2.flag23 = not parent

								if parent then
									state = 1016
								else
									state = 1015
								end
							end
						elseif state == 1015 then
							if _stateVars2.flag23 then
								state = 1057
							else
								state = 1014
							end
						elseif state == 1016 then
							if Jeremy.Humanoid.Health <= 0 then
								state = 1057
							else
								state = 1014
							end
						elseif state == 1017 then
							tbl14:To(Jeremy.CFrame * CFrame.new(0, 30, 0))
							state = 1057
						elseif state == 1018 then
							if _stateVars2.CommF_2.DidPlates then
								state = 1057
							else
								state = 1019
							end
						elseif state == 1019 then
							Invoke("CommF_", "BartiloQuestProgress", "DidPlates")
							state = 1057
						elseif state == 1020 then
							printf("Defeat Don Swan")
							donSwan = fn5("Don Swan")

							if donSwan then
								state = 1021
							else
								state = 1057
							end
						end
					elseif state <= 1080 then
						if state == 1021 then
							if donSwan:IsA("Part") then
								state = 1026
							else
								state = 1022
							end
						elseif state == 1022 then
							if donSwan:IsA("Model") then
								state = 1023
							else
								state = 1057
							end
						elseif state == 1023 then
							task.wait()
							AttackTarget(donSwan)

							if tbl8["Don Swan"] then
								state = 1024
							else
								state = 1057
							end
						elseif state == 1024 then
							if donSwan.Parent then
								state = 1025
							else
								state = 1057
							end
						elseif state == 1025 then
							if not (donSwan.Humanoid.Health <= 0) then
								state = 1023
							else
								state = 1057
							end
						elseif state == 1026 then
							tbl14:To(donSwan.CFrame * CFrame.new(0, 30, 0))
							state = 1057
						elseif state == 1027 then
							printf("Defeat Awaken Ice Admiral")
							awakenedIceAdmiral = fn5("Awakened Ice Admiral")

							if awakenedIceAdmiral then
								state = 1028
							else
								state = 1057
							end
						elseif state == 1028 then
							if awakenedIceAdmiral:IsA("Part") then
								state = 1033
							else
								state = 1029
							end
						elseif state == 1029 then
							if awakenedIceAdmiral:IsA("Model") then
								state = 1030
							else
								state = 1057
							end
						elseif state == 1030 then
							task.wait()
							AttackTarget(awakenedIceAdmiral)

							if tbl8["Awakened Ice Admiral"] then
								state = 1031
							else
								state = 1057
							end
						elseif state == 1031 then
							if awakenedIceAdmiral.Parent then
								state = 1032
							else
								state = 1057
							end
						elseif state == 1032 then
							if not (awakenedIceAdmiral.Humanoid.Health <= 0) then
								state = 1030
							else
								state = 1057
							end
						elseif state == 1033 then
							tbl14:To(awakenedIceAdmiral.CFrame * CFrame.new(0, 30, 5))
							state = 1057
						elseif state == 1034 then
							do
								local v306 = printf
								_stateVars2.v300 = bit32.bxor(_stateVars2.n16, 4294967295)
								v306("Defeat Tide Keeper")
							end

							tideKeeper = fn5("Tide Keeper")

							if tideKeeper then
								state = 1035
							else
								state = 1041
							end
						elseif state == 1035 then
							if tideKeeper:IsA("Part") then
								state = 1040
							else
								state = 1036
							end
						elseif state == 1036 then
							if tideKeeper:IsA("Model") then
								state = 1037
							else
								state = 1041
							end
						elseif state == 1037 then
							task.wait()
							AttackTarget(tideKeeper)

							if tbl8["Tide Keeper"] then
								state = 1038
							else
								state = 1041
							end
						elseif state == 1038 then
							if tideKeeper.Parent then
								state = 1039
							else
								state = 1041
							end
						elseif state == 1039 then
							if not (tideKeeper.Humanoid.Health <= 0) then
								state = 1037
							else
								state = 1041
							end
						elseif state == 1040 then
							tbl14:To(tideKeeper.CFrame * CFrame.new(0, 30, 0))
							state = 1041
						elseif state == 1041 then
							_stateVars2.n16 = _stateVars2.v300 - 3452900035
							state = 1057
						elseif state == 1042 then
							printf("Defeat Cursed Captain")
							cursedCaptain = fn5("Cursed Captain")
							_stateVars2.n51 = _stateVars2.n18 - _stateVars2.n16

							if cursedCaptain then
								state = 1043
							else
								state = 1049
							end
						elseif state == 1043 then
							if cursedCaptain:IsA("Part") then
								state = 1048
							else
								state = 1044
							end
						elseif state == 1044 then
							if cursedCaptain:IsA("Model") then
								state = 1045
							else
								state = 1049
							end
						elseif state == 1045 then
							task.wait()
							AttackTarget(cursedCaptain)

							if tbl8["Cursed Captain"] then
								state = 1046
							else
								state = 1049
							end
						elseif state == 1046 then
							if cursedCaptain.Parent then
								state = 1047
							else
								state = 1049
							end
						elseif state == 1047 then
							if not (cursedCaptain.Humanoid.Health <= 0) then
								state = 1045
							else
								state = 1049
							end
						elseif state == 1048 then
							tbl14:To(cursedCaptain.CFrame * CFrame.new(0, 30, 0))
							state = 1049
						elseif state == 1049 then
							_stateVars2.n18 = _stateVars2.n51 - 1726450018
							state = 1057
						elseif state == 1050 then
							printf("Destroy Factory Core")
							Core = fn5("Core")

							if Core then
								state = 1051
							else
								state = 1057
							end
						elseif state == 1051 then
							if Core:IsA("Part") then
								state = 1056
							else
								state = 1052
							end
						elseif state == 1052 then
							if Core:IsA("Model") then
								state = 1053
							else
								state = 1057
							end
						elseif state == 1053 then
							task.wait()
							AttackTarget(Core)

							if tbl8.Factory then
								state = 1054
							else
								state = 1057
							end
						elseif state == 1054 then
							if Core.Parent then
								state = 1055
							else
								state = 1057
							end
						elseif state == 1055 then
							if not (Core.Humanoid.Health <= 0) then
								state = 1053
							else
								state = 1057
							end
						elseif state == 1056 then
							tbl14:To(Core.CFrame * CFrame.new(0, 30, 0))
							state = 1057
						elseif state == 1057 then
							_stateVars2.n17 = _stateVars2.n19 - 258068791
							state = 1061
						elseif state == 1058 then
							if v42 then
								state = 1060
							else
								state = 1059
							end
						elseif state == 1059 then
							ReachFightingStyleNpc("Electro")
							state = 1061
						elseif state == 1060 then
							tbl14:To(v42.CFrame)
							Equip()
							state = 1061
						elseif state == 1061 then
							if localPlayer2:GetAttribute("IslandRaiding") then
								state = 1285
							else
								state = 1062
							end
						elseif state == 1062 then
							if ImportantCondition() then
								state = 1285
							else
								state = 1063
							end
						elseif state == 1063 then
							if tbl9.Superhuman then
								state = 1064
							else
								state = 1119
							end
						elseif state == 1064 then
							if tbl9.Superhuman.Bought then
								state = 1119
							else
								state = 1065
							end
						elseif state == 1065 then
							printf("Superhuman")

							if tbl9.BlackLeg.Bought then
								state = 1072
							else
								state = 1066
							end
						elseif state == 1066 then
							local flag26 = localPlayer2.Data.Beli.Value >= 150000
							_stateVars2.n18 = bit32.lshift(_stateVars2.n18, 18) - 2757340502

							if flag26 then
								state = 1067
							else
								state = 1072
							end
						elseif state == 1067 then
							wait(1)

							if ReachFightingStyleNpc("BlackLeg") then
								state = 1068
							else
								state = 1069
							end
						elseif state == 1068 then
							Invoke("CommF_", "BuyBlackLeg")
							state = 1069
						elseif state == 1069 then
							if ItemCheck("Black Leg", true) then
								state = 1285
							else
								state = 1070
							end
						elseif state == 1070 then
							if not (localPlayer2.Data.Beli.Value < 150000) then
								state = 1071
							else
								state = 1285
							end
						elseif state == 1071 then
							if ImportantCondition() then
								state = 1285
							else
								state = 1067
							end
						elseif state == 1072 then
							if tbl9.BlackLeg.Bought then
								state = 1073
							else
								state = 1080
							end
						elseif state == 1073 then
							if FightingStyles["Black Leg"] then
								state = 1074
							else
								state = 1080
							end
						elseif state == 1074 then
							if not (FightingStyles["Black Leg"].Mastery < 300) then
								state = 1080
							else
								state = 1075
							end
						elseif state == 1075 then
							if ItemCheck("Black Leg", true) then
								state = 1285
							else
								state = 1076
							end
						elseif state == 1076 then
							wait(1)

							if ReachFightingStyleNpc("BlackLeg") then
								state = 1077
							else
								state = 1078
							end
						elseif state == 1077 then
							Invoke("CommF_", "BuyBlackLeg")
							state = 1078
						elseif state == 1078 then
							if ItemCheck("Black Leg", true) then
								state = 1285
							else
								state = 1079
							end
						elseif state == 1079 then
							if ImportantCondition() then
								state = 1285
							else
								state = 1076
							end
						elseif state == 1080 then
							if tbl9.Electro.Bought then
								state = 1087
							else
								state = 1081
							end
						end
					elseif state <= 1140 then
						if state == 1081 then
							if not (localPlayer2.Data.Beli.Value >= 500000) then
								state = 1087
							else
								state = 1082
							end
						elseif state == 1082 then
							wait(1)

							if ReachFightingStyleNpc("Electro") then
								state = 1083
							else
								state = 1084
							end
						elseif state == 1083 then
							Invoke("CommF_", "BuyElectro")
							state = 1084
						elseif state == 1084 then
							if ItemCheck("Electro", true) then
								state = 1285
							else
								state = 1085
							end
						elseif state == 1085 then
							if not (localPlayer2.Data.Beli.Value < 500000) then
								state = 1086
							else
								state = 1285
							end
						elseif state == 1086 then
							if ImportantCondition() then
								state = 1285
							else
								state = 1082
							end
						elseif state == 1087 then
							_stateVars2.n52 = _stateVars2.n17 + 132179425

							if tbl9.Electro.Bought then
								state = 1088
							else
								state = 1098
							end
						elseif state == 1088 then
							if FightingStyles.Electro then
								state = 1089
							else
								state = 1098
							end
						elseif state == 1089 then
							if not (FightingStyles.Electro.Mastery < 300) then
								state = 1098
							else
								state = 1090
							end
						elseif state == 1090 then
							if ItemCheck("Electro", true) then
								state = 1118
							else
								state = 1091
							end
						elseif state == 1091 then
							wait(1)

							if ReachFightingStyleNpc("Electro") then
								state = 1092
							else
								state = 1093
							end
						elseif state == 1092 then
							Invoke("CommF_", "BuyElectro")
							state = 1093
						elseif state == 1093 then
							if ItemCheck("Electro", true) then
								state = 1095
							else
								state = 1094
							end
						elseif state == 1094 then
							if ImportantCondition() then
								state = 1095
							else
								state = 1091
							end
						elseif state == 1095 then
							_stateVars2.electro = localPlayer2.Character:FindFirstChild("Electro")

							if _stateVars2.electro then
								state = 1097
							else
								state = 1096
							end
						elseif state == 1096 then
							_stateVars2.electro = localPlayer2.Backpack:FindFirstChild("Electro")

							if _stateVars2.electro then
								state = 1097
							else
								state = 1118
							end
						elseif state == 1097 then
							tbl9.Electro.Mastery = _stateVars2.electro:GetAttribute("Level")
							state = 1118
						elseif state == 1098 then
							if tbl9.FishmanKarate.Bought then
								state = 1105
							else
								state = 1099
							end
						elseif state == 1099 then
							if not (localPlayer2.Data.Beli.Value >= 750000) then
								state = 1105
							else
								state = 1100
							end
						elseif state == 1100 then
							wait(1)

							if ReachFightingStyleNpc("FishmanKarate") then
								state = 1101
							else
								state = 1102
							end
						elseif state == 1101 then
							Invoke("CommF_", "BuyFishmanKarate")
							state = 1102
						elseif state == 1102 then
							if ItemCheck("Fishman Karate", true) then
								state = 1118
							else
								state = 1103
							end
						elseif state == 1103 then
							if not (localPlayer2.Data.Beli.Value < 750000) then
								state = 1104
							else
								state = 1118
							end
						elseif state == 1104 then
							if ImportantCondition() then
								state = 1118
							else
								state = 1100
							end
						elseif state == 1105 then
							if tbl9.FishmanKarate.Bought then
								state = 1106
							else
								state = 1117
							end
						elseif state == 1106 then
							if FightingStyles["Fishman Karate"] then
								state = 1107
							else
								state = 1117
							end
						elseif state == 1107 then
							if not (FightingStyles["Fishman Karate"].Mastery < 300) then
								state = 1117
							else
								state = 1108
							end
						elseif state == 1108 then
							local n56 = _stateVars2.n16 + _stateVars2.n52

							if ItemCheck("Fishman Karate", true) then
								state = 1116
							else
								state = 1109
							end
						elseif state == 1109 then
							wait(1)

							if ReachFightingStyleNpc("FishmanKarate") then
								state = 1110
							else
								state = 1111
							end
						elseif state == 1110 then
							Invoke("CommF_", "BuyFishmanKarate")
							state = 1111
						elseif state == 1111 then
							if ItemCheck("Fishman Karate", true) then
								state = 1113
							else
								state = 1112
							end
						elseif state == 1112 then
							if ImportantCondition() then
								state = 1113
							else
								state = 1109
							end
						elseif state == 1113 then
							_stateVars2.fishmanKarate = localPlayer2.Character:FindFirstChild("Fishman Karate")

							if _stateVars2.fishmanKarate then
								state = 1115
							else
								state = 1114
							end
						elseif state == 1114 then
							_stateVars2.fishmanKarate = localPlayer2.Backpack:FindFirstChild("Fishman Karate")

							if _stateVars2.fishmanKarate then
								state = 1115
							else
								state = 1116
							end
						elseif state == 1115 then
							tbl9.FishmanKarate.Mastery = _stateVars2.fishmanKarate:GetAttribute("Level")
							state = 1116
						elseif state == 1116 then
							state = 1118
						elseif state == 1117 then
							state = 1118
						elseif state == 1118 then
							state = 1285
						elseif state == 1119 then
							if tbl9.DeathStep then
								state = 1120
							else
								state = 1141
							end
						elseif state == 1120 then
							if tbl9.DeathStep.Bought then
								state = 1141
							else
								state = 1121
							end
						elseif state == 1121 then
							if tbl9.OpenLibrary then
								state = 1122
							else
								state = 1141
							end
						elseif state == 1122 then
							if tbl9.DeathStep.Progress ~= 3 then
								state = 1123
							else
								state = 1126
							end
						elseif state == 1123 then
							if tbl9.DeathStep.Progress ~= 0 then
								state = 1141
							else
								state = 1124
							end
						elseif state == 1124 then
							if not (localPlayer2.Data.Fragments.Value >= 5000) then
								state = 1141
							else
								state = 1125
							end
						elseif state == 1125 then
							if not (localPlayer2.Data.Beli.Value >= 2500000) then
								state = 1141
							else
								state = 1126
							end
						elseif state == 1126 then
							printf("DeathStep")
							local n56 = _stateVars2.n17 + _stateVars2.n18

							if tbl9.BlackLeg.Bought then
								state = 1133
							else
								state = 1127
							end
						elseif state == 1127 then
							if not (localPlayer2.Data.Beli.Value >= 150000) then
								state = 1133
							else
								state = 1128
							end
						elseif state == 1128 then
							wait(1)

							if ReachFightingStyleNpc("BlackLeg") then
								state = 1129
							else
								state = 1130
							end
						elseif state == 1129 then
							Invoke("CommF_", "BuyBlackLeg")
							state = 1130
						elseif state == 1130 then
							if ItemCheck("Black Leg", true) then
								state = 1140
							else
								state = 1131
							end
						elseif state == 1131 then
							if not (localPlayer2.Data.Beli.Value < 150000) then
								state = 1132
							else
								state = 1140
							end
						elseif state == 1132 then
							if ImportantCondition() then
								state = 1140
							else
								state = 1128
							end
						elseif state == 1133 then
							if tbl9.BlackLeg.Bought then
								state = 1134
							else
								state = 1140
							end
						elseif state == 1134 then
							if tbl9.DeathStep.Progress ~= 3 then
								state = 1140
							else
								state = 1135
							end
						elseif state == 1135 then
							if ItemCheck("Black Leg", true) then
								state = 1140
							else
								state = 1136
							end
						elseif state == 1136 then
							wait(1)

							if ReachFightingStyleNpc("BlackLeg") then
								state = 1137
							else
								state = 1138
							end
						elseif state == 1137 then
							Invoke("CommF_", "BuyBlackLeg")
							state = 1138
						elseif state == 1138 then
							if ItemCheck("Black Leg", true) then
								state = 1140
							else
								state = 1139
							end
						elseif state == 1139 then
							if ImportantCondition() then
								state = 1140
							else
								state = 1136
							end
						elseif state == 1140 then
							state = 1285
						end
					elseif state <= 1200 then
						if state == 1141 then
							if tbl9.SharkmanKarate then
								state = 1142
							else
								state = 1163
							end
						elseif state == 1142 then
							local bought = tbl9.SharkmanKarate.Bought
							_stateVars2.n16 = bit32.bxor(bit32.band(_stateVars2.n16, _stateVars2.n17), 2148536338)

							if bought then
								state = 1163
							else
								state = 1143
							end
						elseif state == 1143 then
							if type(tbl9.SharkmanKarate.Progress) ~= "string" then
								state = 1149
							else
								state = 1144
							end
						elseif state == 1144 then
							if tbl9.SharkmanKarate.Progress ~= 3 then
								state = 1145
							else
								state = 1149
							end
						elseif state == 1145 then
							_stateVars2.n53 = _stateVars2.n16 // 3
							_stateVars2.flag24 = tbl9.SharkmanKarate.Progress == 0

							if _stateVars2.flag24 then
								state = 1146
							else
								state = 1148
							end
						elseif state == 1146 then
							_stateVars2.flag24 = localPlayer2.Data.Fragments.Value >= 5000

							if _stateVars2.flag24 then
								state = 1147
							else
								state = 1148
							end
						elseif state == 1147 then
							_stateVars2.flag24 = localPlayer2.Data.Beli.Value >= 2500000
							state = 1148
						elseif state == 1148 then
							_stateVars2.n16 = _stateVars2.n53 - 2582622444

							if _stateVars2.flag24 then
								state = 1149
							else
								state = 1163
							end
						elseif state == 1149 then
							printf("SharkmanKarate")

							if tbl9.FishmanKarate.Bought then
								state = 1156
							else
								state = 1150
							end
						elseif state == 1150 then
							_stateVars2.n18 = _stateVars2.n18 + _stateVars2.n16 - 2568517278

							if localPlayer2.Data.Beli.Value >= 750000 then
								state = 1151
							else
								state = 1156
							end
						elseif state == 1151 then
							wait(1)

							if ReachFightingStyleNpc("FishmanKarate") then
								state = 1152
							else
								state = 1153
							end
						elseif state == 1152 then
							Invoke("CommF_", "BuyFishmanKarate")
							state = 1153
						elseif state == 1153 then
							if ItemCheck("Fishman Karate", true) then
								state = 1285
							else
								state = 1154
							end
						elseif state == 1154 then
							if not (localPlayer2.Data.Beli.Value < 750000) then
								state = 1155
							else
								state = 1285
							end
						elseif state == 1155 then
							if ImportantCondition() then
								state = 1285
							else
								state = 1151
							end
						elseif state == 1156 then
							if tbl9.FishmanKarate.Bought then
								state = 1157
							else
								state = 1285
							end
						elseif state == 1157 then
							if tbl9.SharkmanKarate.Progress ~= 3 then
								state = 1285
							else
								state = 1158
							end
						elseif state == 1158 then
							if ItemCheck("Fishman Karate", true) then
								state = 1285
							else
								state = 1159
							end
						elseif state == 1159 then
							wait(1)

							if ReachFightingStyleNpc("FishmanKarate") then
								state = 1160
							else
								state = 1161
							end
						elseif state == 1160 then
							Invoke("CommF_", "BuyFishmanKarate")
							state = 1161
						elseif state == 1161 then
							if ItemCheck("Fishman Karate", true) then
								state = 1285
							else
								state = 1162
							end
						elseif state == 1162 then
							if ImportantCondition() then
								state = 1285
							else
								state = 1159
							end
						elseif state == 1163 then
							_stateVars2.electricClaw = tbl9.ElectricClaw

							if _stateVars2.electricClaw then
								state = 1164
							else
								state = 1170
							end
						elseif state == 1164 then
							local bought = tbl9.ElectricClaw.Bought
							_stateVars2.electricClaw = not bought

							if bought then
								state = 1170
							else
								state = 1165
							end
						elseif state == 1165 then
							_stateVars2.n54 = _stateVars2.n17 + 62969800
							_stateVars2.flag25 = type(tbl9.ElectricClaw.Progress) == "string"

							if _stateVars2.flag25 then
								state = 1169
							else
								state = 1166
							end
						elseif state == 1166 then
							_stateVars2.flag25 = tbl9.ElectricClaw.Progress == 0

							if _stateVars2.flag25 then
								state = 1167
							else
								state = 1169
							end
						elseif state == 1167 then
							_stateVars2.flag25 = localPlayer2.Data.Fragments.Value >= 5000

							if _stateVars2.flag25 then
								state = 1168
							else
								state = 1169
							end
						elseif state == 1168 then
							_stateVars2.flag25 = localPlayer2.Data.Beli.Value >= 3000000

							do
								local v306 = table.pack((bit32.band(_stateVars2.n18, 4294967295)))
								local v307 = table.pack((bit32.band(v306[1], 65535)))
								_stateVars2.n18 = bit32.band(v307[1] * 49704 + bit32.lshift(bit32.band(v307[1] * 0 + bit32.rshift(v306[1], 16) * 49704, 65535), 16), 4294967295) - 2962451430
							end

							state = 1169
						elseif state == 1169 then
							_stateVars2.n17 = _stateVars2.n54 - 62969800

							if _stateVars2.flag25 then
								state = 1261
							else
								state = 1171
							end
						elseif state == 1170 then
							if _stateVars2.electricClaw then
								state = 1261
							else
								state = 1171
							end
						elseif state == 1171 then
							_stateVars2.dragonTalon = tbl9.DragonTalon

							if _stateVars2.dragonTalon then
								state = 1172
							else
								state = 1177
							end
						elseif state == 1172 then
							local bought = tbl9.DragonTalon.Bought
							_stateVars2.dragonTalon = not bought

							if bought then
								state = 1177
							else
								state = 1173
							end
						elseif state == 1173 then
							_stateVars2.dragonTalon = tbl9.DragonTalon.Progress == 3

							if _stateVars2.dragonTalon then
								state = 1177
							else
								state = 1174
							end
						elseif state == 1174 then
							_stateVars2.dragonTalon = tbl9.DragonTalon.Progress == 0
							_stateVars2.n17 = _stateVars2.n17 + 457309030 - 457309030

							if _stateVars2.dragonTalon then
								state = 1175
							else
								state = 1177
							end
						elseif state == 1175 then
							_stateVars2.dragonTalon = localPlayer2.Data.Fragments.Value >= 5000
							_stateVars2.n16 = bit32.bxor(bit32.bxor(_stateVars2.n16, _stateVars2.n18), 2790150826)

							if _stateVars2.dragonTalon then
								state = 1176
							else
								state = 1177
							end
						elseif state == 1176 then
							if localPlayer2.Data.Beli.Value >= 3000000 then
								state = 1248
							else
								state = 1178
							end
						elseif state == 1177 then
							if _stateVars2.dragonTalon then
								state = 1248
							else
								state = 1178
							end
						elseif state == 1178 then
							if tbl9.Godhuman then
								state = 1179
							else
								state = 1221
							end
						elseif state == 1179 then
							if tbl9.Godhuman.Bought then
								state = 1221
							else
								state = 1180
							end
						elseif state == 1180 then
							if tbl9.DragonTalon then
								state = 1181
							else
								state = 1190
							end
						elseif state == 1181 then
							if tbl9.DragonTalon.Bought then
								state = 1182
							else
								state = 1190
							end
						elseif state == 1182 then
							if tbl9.ElectricClaw then
								state = 1183
							else
								state = 1190
							end
						elseif state == 1183 then
							_stateVars2.n16 = _stateVars2.n16 - _stateVars2.n18 + 2790150826

							if tbl9.ElectricClaw.Bought then
								state = 1184
							else
								state = 1190
							end
						elseif state == 1184 then
							if tbl9.SharkmanKarate then
								state = 1185
							else
								state = 1190
							end
						elseif state == 1185 then
							if tbl9.SharkmanKarate.Bought then
								state = 1186
							else
								state = 1190
							end
						elseif state == 1186 then
							if tbl9.DeathStep then
								state = 1187
							else
								state = 1190
							end
						elseif state == 1187 then
							if tbl9.DeathStep.Bought then
								state = 1188
							else
								state = 1190
							end
						elseif state == 1188 then
							if tbl9.Superhuman then
								state = 1189
							else
								state = 1190
							end
						elseif state == 1189 then
							if tbl9.Superhuman.Bought then
								state = 1193
							else
								state = 1190
							end
						elseif state == 1190 then
							do
								local progress = tbl9.Godhuman.Progress
								_stateVars2.n16 = bit32.rshift(_stateVars2.n16, 10) - 1728958335

								if progress == 0 then
									state = 1191
								else
									state = 1221
								end
							end
						elseif state == 1191 then
							if not (localPlayer2.Data.Beli.Value >= 5000000) then
								state = 1221
							else
								state = 1192
							end
						elseif state == 1192 then
							if not (localPlayer2.Data.Fragments.Value >= 5000) then
								state = 1221
							else
								state = 1193
							end
						elseif state == 1193 then
							printf("Godhuman")

							if tbl9.Godhuman.Progress ~= 0 then
								state = 1195
							else
								state = 1194
							end
						elseif state == 1194 then
							tbl8.Godhuman = false
							state = 1195
						elseif state == 1195 then
							if tbl9.Godhuman.Progress ~= 0 then
								state = 1204
							else
								state = 1196
							end
						elseif state == 1196 then
							local bought = tbl9.Godhuman.Bought
							_stateVars2.n18 = bit32.bxor(_stateVars2.n18 - _stateVars2.n16, 2877001382)

							if bought then
								state = 1204
							else
								state = 1197
							end
						elseif state == 1197 then
							if not (localPlayer2.Data.Beli.Value >= 5000000) then
								state = 1204
							else
								state = 1198
							end
						elseif state == 1198 then
							if not (localPlayer2.Data.Fragments.Value >= 5000) then
								state = 1204
							else
								state = 1199
							end
						elseif state == 1199 then
							wait(1)

							if ReachFightingStyleNpc("Godhuman") then
								state = 1200
							else
								state = 1201
							end
						elseif state == 1200 then
							Invoke("CommF_", "BuyGodhuman")
							state = 1201
						end
					elseif state <= 1260 then
						if state == 1201 then
							if ItemCheck("Godhuman", true) then
								state = 1285
							else
								state = 1202
							end
						elseif state == 1202 then
							if not (localPlayer2.Data.Beli.Value < 5000000) then
								state = 1203
							else
								state = 1285
							end
						elseif state == 1203 then
							if not (localPlayer2.Data.Fragments.Value < 5000) then
								state = 1199
							else
								state = 1285
							end
						elseif state == 1204 then
							_stateVars2.n55 = _stateVars2.n17 + _stateVars2.n16 + 1726450018

							if tbl9.ElectricClaw.Bought then
								state = 1205
							else
								state = 1214
							end
						elseif state == 1205 then
							if not (FightingStyles["Electric Claw"].Mastery < 400) then
								state = 1214
							else
								state = 1206
							end
						elseif state == 1206 then
							if ItemCheck("Electric Claw", true) then
								state = 1211
							else
								state = 1207
							end
						elseif state == 1207 then
							wait(1)

							if ReachFightingStyleNpc("ElectricClaw") then
								state = 1208
							else
								state = 1209
							end
						elseif state == 1208 then
							Invoke("CommF_", "BuyElectricClaw")
							state = 1209
						elseif state == 1209 then
							if ItemCheck("Electric Claw", true) then
								state = 1211
							else
								state = 1210
							end
						elseif state == 1210 then
							if ImportantCondition() then
								state = 1211
							else
								state = 1207
							end
						elseif state == 1211 then
							_stateVars2.electricClaw2 = localPlayer2.Character:FindFirstChild("Electric Claw")

							if _stateVars2.electricClaw2 then
								state = 1213
							else
								state = 1212
							end
						elseif state == 1212 then
							_stateVars2.electricClaw2 = localPlayer2.Backpack:FindFirstChild("Electric Claw")

							if _stateVars2.electricClaw2 then
								state = 1213
							else
								state = 1285
							end
						elseif state == 1213 then
							tbl9.ElectricClaw.Mastery = _stateVars2.electricClaw2:GetAttribute("Level")
							state = 1285
						elseif state == 1214 then
							do
								local bought = tbl9.DragonTalon.Bought
								local n56 = bit32.bor(_stateVars2.n16, _stateVars2.n55) + 4259315679

								if bought then
									state = 1215
								else
									state = 1285
								end
							end
						elseif state == 1215 then
							if not (FightingStyles["Dragon Talon"].Mastery < 400) then
								state = 1285
							else
								state = 1216
							end
						elseif state == 1216 then
							if ItemCheck("Dragon Talon", true) then
								state = 1285
							else
								state = 1217
							end
						elseif state == 1217 then
							wait(1)

							if ReachFightingStyleNpc("DragonTalon") then
								state = 1218
							else
								state = 1219
							end
						elseif state == 1218 then
							Invoke("CommF_", "BuyDragonTalon")
							state = 1219
						elseif state == 1219 then
							if ItemCheck("Dragon Talon", true) then
								state = 1285
							else
								state = 1220
							end
						elseif state == 1220 then
							if ImportantCondition() then
								state = 1285
							else
								state = 1217
							end
						elseif state == 1221 then
							_stateVars2.v301, _stateVars2.v302, v187 = pairs({
								"Superhuman",
								"Death Step",
								"Sharkman Karate",
								"Electric Claw",
								"Dragon Talon",
								"Godhuman",
							})

							state = 1222
						elseif state == 1222 then
							local v306
							v306, v144 = _stateVars2.v301(_stateVars2.v302, v187)
							v187 = v306

							if v306 ~= nil then
								state = 1223
							else
								state = 1246
							end
						elseif state == 1223 then
							_stateVars2.v303 = v144
							_stateVars2.str2 = _stateVars2.v303:gsub(" ", "")

							if tbl30[_stateVars2.str2] then
								state = 1224
							else
								state = 1222
							end
						elseif state == 1224 then
							if tbl9[_stateVars2.str2] then
								state = 1225
							else
								state = 1222
							end
						elseif state == 1225 then
							if tbl9[_stateVars2.str2].Bought then
								state = 1226
							else
								state = 1222
							end
						elseif state == 1226 then
							if tbl26.Melee[_stateVars2.v303] then
								state = 1228
							else
								state = 1227
							end
						elseif state == 1227 then
							local styleInfo = FightingStyles[_stateVars2.v303]
							if styleInfo then
								tbl26.Melee[_stateVars2.v303] = ItemReplicationService:ReadItem(KEYS.COMBAT_DATA, styleInfo.ItemId)
								tbl9[_stateVars2.str2].Mastery = styleInfo.Mastery
								state = 1228
							else
								state = 1222
							end
						elseif state == 1228 then
							if tbl26.Melee[_stateVars2.v303] then
								state = 1229
							else
								state = 1222
							end
						elseif state == 1229 then
							_stateVars2.v304 = tbl26.Melee[_stateVars2.v303]
							_stateVars2.cap = _stateVars2.v304.Cap

							if _stateVars2.cap then
								state = 1231
							else
								state = 1230
							end
						elseif state == 1230 then
							_stateVars2.cap = 0
							state = 1231
						elseif state == 1231 then
							if _stateVars2.v304.Lvl then
								state = 1232
							else
								state = 1238
							end
						elseif state == 1232 then
							v188, v189, v145 = pairs(_stateVars2.v304.Lvl)
							state = 1233
						elseif state == 1233 then
							local v306
							v306, v146 = v188(v189, v145)
							v145 = v306

							if v306 ~= nil then
								state = 1234
							else
								state = 1237
							end
						elseif state == 1234 then
							_stateVars2.v305 = v146
							state = 1235
						elseif state == 1235 then
							if not (_stateVars2.cap < _stateVars2.v305) then
								state = 1233
							else
								state = 1236
							end
						elseif state == 1236 then
							_stateVars2.cap = _stateVars2.v305

							do
								local v306
								v306, v147 = v188(v189, v145)
								v145 = v306

								if v306 ~= nil then
									state = 1247
								else
									state = 1237
								end
							end
						elseif state == 1237 then
							state = 1238
						elseif state == 1238 then
							if not (FightingStyles[_stateVars2.v303].Mastery < _stateVars2.cap) then
								state = 1222
							else
								state = 1239
							end
						elseif state == 1239 then
							if ItemCheck(_stateVars2.v303, true) then
								state = 1244
							else
								state = 1240
							end
						elseif state == 1240 then
							if ReachFightingStyleNpc(_stateVars2.str2) then
								state = 1241
							else
								state = 1242
							end
						elseif state == 1241 then
							Invoke("CommF_", "Buy" .. _stateVars2.str2)
							state = 1242
						elseif state == 1242 then
							wait(1)

							if ItemCheck(_stateVars2.v303, true) then
								state = 1244
							else
								state = 1243
							end
						elseif state == 1243 then
							if ImportantCondition() then
								state = 1244
							else
								state = 1240
							end
						elseif state == 1244 then
							if ItemCheck(_stateVars2.v303, true) then
								state = 1245
							else
								state = 1246
							end
						elseif state == 1245 then
							tbl9[_stateVars2.str2].Mastery = PrimaryWeapon:GetAttribute("Level")
							state = 1246
						elseif state == 1246 then
							state = 1285
						elseif state == 1247 then
							_stateVars2.v305 = v147
							state = 1235
						elseif state == 1248 then
							printf("DragonTalon")

							if tbl9.DragonTalon.Bought then
								state = 1260
							else
								state = 1249
							end
						elseif state == 1249 then
							if tbl9.DragonTalon.Progress ~= 0 then
								state = 1260
							else
								state = 1250
							end
						elseif state == 1250 then
							if not (localPlayer2.Data.Fragments.Value >= 5000) then
								state = 1260
							else
								state = 1251
							end
						elseif state == 1251 then
							local flag26 = localPlayer2.Data.Beli.Value >= 3000000
							_stateVars2.n18 = bit32.bxor(_stateVars2.n18, 242425629) - 32439053

							if flag26 then
								state = 1252
							else
								state = 1260
							end
						elseif state == 1252 then
							if not (localPlayer2.Data.Fragments.Value >= 5000) then
								state = 1285
							else
								state = 1253
							end
						elseif state == 1253 then
							if not (localPlayer2.Data.Beli.Value >= 3000000) then
								state = 1285
							else
								state = 1254
							end
						elseif state == 1254 then
							wait(1)

							if ReachFightingStyleNpc("DragonTalon") then
								state = 1255
							else
								state = 1256
							end
						elseif state == 1255 then
							Invoke("CommF_", "BuyDragonTalon")
							state = 1256
						elseif state == 1256 then
							if tbl9.DragonTalon.Bought then
								state = 1285
							else
								state = 1257
							end
						elseif state == 1257 then
							if not (localPlayer2.Data.Fragments.Value < 5000) then
								state = 1258
							else
								state = 1285
							end
						elseif state == 1258 then
							if not (localPlayer2.Data.Beli.Value < 3000000) then
								state = 1259
							else
								state = 1285
							end
						elseif state == 1259 then
							if ImportantCondition() then
								state = 1285
							else
								state = 1254
							end
						elseif state == 1260 then
							state = 1285
						end
					else
						if state == 1261 then
							printf("ElectricClaw")

							if tbl9.ElectricClaw.Bought then
								state = 1271
							else
								state = 1262
							end
						elseif state == 1262 then
							if tbl9.ElectricClaw.Progress ~= 0 then
								state = 1271
							else
								state = 1263
							end
						elseif state == 1263 then
							if not (localPlayer2.Data.Fragments.Value >= 5000) then
								state = 1271
							else
								state = 1264
							end
						elseif state == 1264 then
							if not (localPlayer2.Data.Beli.Value >= 3000000) then
								state = 1271
							else
								state = 1265
							end
						elseif state == 1265 then
							wait(1)

							if ReachFightingStyleNpc("ElectricClaw") then
								state = 1266
							else
								state = 1267
							end
						elseif state == 1266 then
							Invoke("CommF_", "BuyElectricClaw")
							state = 1267
						elseif state == 1267 then
							if tbl9.ElectricClaw.Bought then
								state = 1285
							else
								state = 1268
							end
						elseif state == 1268 then
							if not (localPlayer2.Data.Fragments.Value < 5000) then
								state = 1269
							else
								state = 1285
							end
						elseif state == 1269 then
							if not (localPlayer2.Data.Beli.Value < 3000000) then
								state = 1270
							else
								state = 1285
							end
						elseif state == 1270 then
							if ImportantCondition() then
								state = 1285
							else
								state = 1265
							end
						elseif state == 1271 then
							if tbl9.Electro.Bought then
								state = 1278
							else
								state = 1272
							end
						elseif state == 1272 then
							if not (localPlayer2.Data.Beli.Value >= 500000) then
								state = 1278
							else
								state = 1273
							end
						elseif state == 1273 then
							wait(1)

							if ReachFightingStyleNpc("Electro") then
								state = 1274
							else
								state = 1275
							end
						elseif state == 1274 then
							Invoke("CommF_", "BuyElectro")
							state = 1275
						elseif state == 1275 then
							if ItemCheck("Electro", true) then
								state = 1285
							else
								state = 1276
							end
						elseif state == 1276 then
							if not (localPlayer2.Data.Beli.Value < 500000) then
								state = 1277
							else
								state = 1285
							end
						elseif state == 1277 then
							if ImportantCondition() then
								state = 1285
							else
								state = 1273
							end
						elseif state == 1278 then
							if tbl9.Electro.Bought then
								state = 1279
							else
								state = 1285
							end
						elseif state == 1279 then
							if type(tbl9.ElectricClaw.Progress) ~= "string" then
								state = 1285
							else
								state = 1280
							end
						elseif state == 1280 then
							if ItemCheck("Electro", true) then
								state = 1285
							else
								state = 1281
							end
						elseif state == 1281 then
							wait(1)

							if ReachFightingStyleNpc("Electro") then
								state = 1282
							else
								state = 1283
							end
						elseif state == 1282 then
							Invoke("CommF_", "BuyElectro")
							state = 1283
						elseif state == 1283 then
							if ItemCheck("Electro", true) then
								state = 1285
							else
								state = 1284
							end
						elseif state == 1284 then
							if ImportantCondition() then
								state = 1285
							else
								state = 1281
							end
						elseif state == 1285 then
							return
						end
					end
				end
			end
		end)

		if not ok then
			printf("Main Thread", result)
		end
	end
end)

local attachment = Instance.new("Attachment")
local alignPosition = Instance.new("AlignPosition")
alignPosition.Mode = Enum.PositionAlignmentMode.OneAttachment
alignPosition.Position = Vector3.new(0, 20, 0)
alignPosition.Responsiveness = 200
alignPosition.MaxForce = math.huge
alignPosition.Parent = attachment
alignPosition.Attachment0 = attachment

local function fn15(arg)
	local humanoidRootPart = arg:WaitForChild("HumanoidRootPart")
	local humanoid = arg:WaitForChild("Humanoid")
	local clone = attachment:Clone()
	local alignPosition2 = clone.AlignPosition
	clone.Parent = humanoidRootPart

	if arg then
		while arg.Parent ~= nil do
			if arg:HasTag("BRING_TAG") then
				if not arg:GetAttribute("IsBoss") then
					if humanoid then
						if not (humanoid.Health <= 0) then
							if humanoidRootPart then
								if humanoidRootPart.Parent == arg then
									local v46 = v23

									if v46 then
										if v46.Parent then
											if (cFrame.Position - humanoidRootPart.Position).Magnitude <= 300 then
												if alignPosition2.Position ~= cFrame.Position then
													alignPosition2.Position = cFrame.Position
												end

												task.wait()
												continue
											end
										end
									end
								end
							end
						end
					end
				end
			end

			break
		end

		if arg:HasTag("BRING_TAG") then
			arg:RemoveTag("BRING_TAG")
			if clone then
				clone:Destroy()
				return
			end
		elseif clone then
			clone:Destroy()
			return
		end
	elseif clone then
		clone:Destroy()
		return
	end
end

local instanceAddedSignal = CollectionService:GetInstanceAddedSignal("BRING_TAG")
bit32.bxor(v40, 72350767)
instanceAddedSignal:Connect(fn15)
local tbl31 = {}

task.spawn(function()
	while true do
		task.wait(0)

		local ok, result = pcall(function()
			local n15 = 1072366899
			local n16 = 2692772980
			local n17 = 46554965

			if Alive() then
				if cFrame then
					if v23.Parent then
						if v23.Humanoid.Health > 0 then
							if not localPlayer2:GetAttribute("IslandRaiding") then
								if tbl8.EvoRaceV2 then
									for _, child in pairs(workspace.Enemies:GetChildren()) do
										local humanoid = child:FindFirstChildWhichIsA("Humanoid")
										local humanoidRootPart = child:FindFirstChild("HumanoidRootPart")

										if child.Name == v23.Name then
											if humanoidRootPart then
												if humanoid then
													if humanoid.Health > 0 then
														if v24(humanoidRootPart) then
															if GetMagnitude(humanoidRootPart, cFrame) < 250 then
																sethiddenproperty(localPlayer2, "SimulationRadius", math.huge)
																sethiddenproperty(localPlayer2, "MaxSimulationRadius", math.huge)
																local cFrame2 = child.HumanoidRootPart.CFrame
																child.HumanoidRootPart.CFrame = cFrame
																local delay = task.delay
																local n18 = n16 - 2211949315

																local function fn16()
																	local attribute2 = child:GetAttribute("LastDamageTick")

																	if attribute2 then
																		if not (workspace:GetServerTimeNow() - attribute2 > 1) then
																			return
																		end
																	end

																	child.HumanoidRootPart.CFrame = cFrame2
																	table.insert(tbl31, child)
																end

																local v46 = bit32.bxor(n17, 340364418)
																n18 = bit32.bxor(n18, v46)
																delay(0.2, fn16)
															end
														end
													end
												end
											end
										end
									end

									return
								end

								if tbl8.Godhuman then
									local fishTail

									if tbl12["Dragon Scale"] then
										local v46 = tbl12
										local v47 = table.pack(bit32.band(n15, 4294967295))
										local v48 = table.pack(bit32.band(v47[1], 65535))
										local v49 = bit32.band(v48[1] * 14038 + bit32.lshift(bit32.band(v48[1] * 0 + bit32.rshift(v47[1], 16) * 14038, 65535), 16), 4294967295)

										if not (v46["Dragon Scale"].Count < 20) then
											if tbl12["Fish Tail"] then
												if tbl12["Fish Tail"].Count < 20 then
													fishTail = tbl5[str]["Fish Tail"]
												elseif tbl12["Magma Ore"] then
													if not (tbl12["Magma Ore"].Count < 20) then
														if tbl12["Mystic Droplet"] then
															fishTail = nil

															if tbl12["Mystic Droplet"].Count < 20 then
																fishTail = tbl5[str]["Mystic Droplet"]
																n16 = bit32.band(n16, 1724901583) - 2147478480
															end
														else
															fishTail = tbl5[str]["Mystic Droplet"]
															bit32.bxor(bit32.bxor(n17, n16), 2692772980)
														end
													else
														fishTail = tbl5[str]["Magma Ore"]
													end
												else
													fishTail = tbl5[str]["Magma Ore"]
												end
											else
												fishTail = tbl5[str]["Fish Tail"]
											end
										else
											fishTail = tbl5[str]["Dragon Scale"]
										end

										n15 = v49 - 3248756079
									else
										fishTail = tbl5[str]["Dragon Scale"]
										bit32.bxor(bit32.bxor(n17, n15), 1072366899)
									end

									for _, child in pairs(workspace.Enemies:GetChildren()) do
										local humanoid = child:FindFirstChildWhichIsA("Humanoid")
										local humanoidRootPart = child:FindFirstChild("HumanoidRootPart")

										if table.find(fishTail.Monsters, child.Name) then
											if humanoidRootPart then
												if humanoid then
													if humanoid.Health > 0 then
														if v24(humanoidRootPart) then
															if GetMagnitude(humanoidRootPart, cFrame) < 250 then
																sethiddenproperty(localPlayer2, "SimulationRadius", math.huge)
																sethiddenproperty(localPlayer2, "MaxSimulationRadius", math.huge)
																local cFrame2 = child.HumanoidRootPart.CFrame
																child.HumanoidRootPart.CFrame = cFrame
																local delay = task.delay
																local n18 = n15 + 3715450592

																local function fn16()
																	local attribute2 = child:GetAttribute("LastDamageTick")

																	if attribute2 then
																		if not (workspace:GetServerTimeNow() - attribute2 > 1) then
																			return
																		end
																		child.HumanoidRootPart.CFrame = cFrame2
																		return
																	end

																	child.HumanoidRootPart.CFrame = cFrame2
																end

																n18 = bit32.bxor(n18, n16 - 2650377004)
																delay(0.2, fn16)
															end
														end
													end
												end
											end
										end
									end

									return
								end

								if not (attribute <= localPlayer2.Data.Level.Value) then
									local v46 = bit32.bor(n15, n16)

									if v38 then
										if v38.InternalQuestName then
											pcall(sethiddenproperty, localPlayer2, "SimulationRadius", math.huge)

											if not v23:HasTag("BRING_TAG") then
												v23:AddTag("BRING_TAG")
											end

											local v47, v48, v49 = pairs(workspace.Enemies:GetChildren())

											while true do
												local v50, v51 = v47(v48, v49)
												v49 = v50

												if v50 ~= nil then
													local v52 = v51
													local exitTo = nil

													while true do
														local v53, v54

														if not (#CollectionService:GetTagged("BRING_TAG") >= 2) then
															if v52:GetAttribute("LocalEnemy") then
																exitTo = 1
																break
															elseif v52.Name ~= v23.Name then
																exitTo = 1
																break
															elseif v52:HasTag("BRING_TAG") then
																exitTo = 1
																break
															elseif v52:FindFirstChild("CharacterReady") then
																v52.Humanoid.WalkSpeed = 0
																v52.Humanoid.JumpPower = 0
																v52:AddTag("BRING_TAG")
																v53, v54 = v47(v48, v49)
																v49 = v53
																if v53 ~= nil then
																	v52 = v54
																	continue
																end
															else
																exitTo = 1
																break
															end

															break
														else
															if localPlayer2.Character.HumanoidRootPart:FindFirstChild("Buddha") then
																if v52:GetAttribute("LocalEnemy") then
																	exitTo = 1
																	break
																elseif v52.Name ~= v23.Name then
																	exitTo = 1
																	break
																elseif v52:HasTag("BRING_TAG") then
																	exitTo = 1
																	break
																elseif v52:FindFirstChild("CharacterReady") then
																	v52.Humanoid.WalkSpeed = 0
																	v52.Humanoid.JumpPower = 0
																	v52:AddTag("BRING_TAG")
																	v53, v54 = v47(v48, v49)
																	v49 = v53
																	if v53 ~= nil then
																		v52 = v54
																		continue
																	end
																else
																	exitTo = 1
																	break
																end
															end

															break
														end
													end

													if exitTo == 1 then
														continue
													end
													break
												else
													break
												end
											end
										end
									end

									return
								end

								pcall(sethiddenproperty, localPlayer2, "SimulationRadius", math.huge)

								if not v23:HasTag("BRING_TAG") then
									v23:AddTag("BRING_TAG")
								end

								local v46, v47, v48 = pairs(workspace.Enemies:GetChildren())

								while true do
									local v49, v50 = v46(v47, v48)
									v48 = v49

									if v49 ~= nil then
										local v51 = v50
										local exitTo2 = nil

										while true do
											local v52, v53

											if not (#CollectionService:GetTagged("BRING_TAG") >= 2) then
												if v51:GetAttribute("LocalEnemy") then
													exitTo2 = 1
													break
												elseif v51:HasTag("BRING_TAG") then
													exitTo2 = 1
													break
												elseif v51:FindFirstChild("CharacterReady") then
													v51.Humanoid.WalkSpeed = 0
													v51.Humanoid.JumpPower = 0
													v51:AddTag("BRING_TAG")
													v52, v53 = v46(v47, v48)
													v48 = v52
													if v52 ~= nil then
														v51 = v53
														continue
													end
												else
													exitTo2 = 1
													break
												end

												break
											else
												if localPlayer2.Character.HumanoidRootPart:FindFirstChild("Buddha") then
													if v51:GetAttribute("LocalEnemy") then
														exitTo2 = 1
														break
													elseif v51:HasTag("BRING_TAG") then
														exitTo2 = 1
														break
													elseif v51:FindFirstChild("CharacterReady") then
														v51.Humanoid.WalkSpeed = 0
														v51.Humanoid.JumpPower = 0
														v51:AddTag("BRING_TAG")
														v52, v53 = v46(v47, v48)
														v48 = v52
														if v52 ~= nil then
															v51 = v53
															continue
														end
													else
														exitTo2 = 1
														break
													end
												end

												break
											end
										end

										if exitTo2 == 1 then
											continue
										end
										break
									else
										break
									end
								end

								return
							end
						end
					end
				end
			end
		end)

		if not ok then
			printf("Magnet", result)
		end
	end
end)

task.spawn(function()
	while true do
		wait()

		pcall(function()
			local n15 = 2196276886
			local n16 = 2816901733
			local v46, v47, v48 = pairs({ "Superhuman", "Death Step", "Sharkman Karate", "Electric Claw", "Dragon Talon", "Godhuman" })
			local flag6

			while true do
				flag6 = false
				local v49, v50 = v46(v47, v48)
				v48 = v49

				if v49 ~= nil then
					local v51 = v50
					local str2 = v51:gsub(" ", "")

					if tbl30[str2] then
						if tbl9[str2] then
							if tbl9[str2].Bought then
								if not tbl26.Melee[v51] then
									tbl26.Melee[v51] = ItemReplicationService:ReadItem(KEYS.COMBAT_DATA, FightingStyles[v51].ItemId)
									tbl9[str2].Mastery = FightingStyles[v51].Mastery
								end

								if tbl26.Melee[v51] then
									local v52 = tbl26.Melee[v51]
									local cap = v52.Cap or 0

									if v52.Lvl then
										local v53, v54, v55 = pairs(v52.Lvl)

										while true do
											local v56, v57 = v53(v54, v55)
											v55 = v56

											if v56 ~= nil then
												local v58 = v57
												local exitTo = nil

												while true do
													if not (cap < v58) then
														exitTo = 1
														break
													else
														cap = v58
														local v59, v60 = v53(v54, v55)
														v55 = v59
														if v59 ~= nil then
															v58 = v60
															continue
														end
														break
													end
												end

												if exitTo == 1 then
													continue
												end
												break
											else
												break
											end
										end
									end

									if FightingStyles[v51].Mastery < cap then
										flag6 = true
										break
									end
								end
							end
						end
					end
				else
					break
				end
			end

			if flag6 then
				tbl8["Mastery Sword"] = false
				local v49 = tbl8
				local v50 = table.pack(bit32.band(n15, 4294967295))
				local v51 = table.pack(bit32.band(n16, 4294967295))
				local v52 = table.pack(bit32.band(v50[1], 65535))
				local v53 = table.pack(bit32.rshift(v50[1], 16))
				local v54 = table.pack(bit32.band(v51[1], 65535))
				local v55 = bit32.band(v52[1] * v54[1] + bit32.lshift(bit32.band(v52[1] * bit32.rshift(v51[1], 16) + v53[1] * v54[1], 65535), 16), 4294967295)
				v49["Mastery Fruit"] = false
				return
			end

			if attribute <= localPlayer2.Data.Level.Value then
				if localPlayer2.Data.DevilFruit.Value ~= "" then
					if not IsFruitMasteryCap() then
						tbl8["Mastery Fruit"] = true
						return
					end
				end
			end

			if not (attribute <= localPlayer2.Data.Level.Value) then
				tbl8["Mastery Sword"] = false
				tbl8["Mastery Fruit"] = false
				return
			end

			if tbl8["Mastery Fruit"] then
				tbl8["Mastery Sword"] = false
				tbl8["Mastery Fruit"] = false
				return
			end

			if IsAllSwordCap() then
				tbl8["Mastery Sword"] = false
				tbl8["Mastery Fruit"] = false
				local v49 = table.pack(bit32.band(n16, 4294967295))
				local v50 = table.pack(bit32.band(v49[1], 65535))
				local n17 = bit32.band(v50[1] * 24998 + bit32.lshift(bit32.band(v50[1] * 0 + bit32.rshift(v49[1], 16) * 24998, 65535), 16), 4294967295) - 2398769177
				return
			end

			tbl8["Mastery Sword"] = true
		end)
	end
end)

local function fn16(arg)
	if arg then
		local humanoid = arg:FindFirstChildOfClass("Humanoid")
		local rootPart

		if humanoid then
			rootPart = humanoid.RootPart

			if rootPart then
				rootPart.AssemblyLinearVelocity = Vector3.zero
				rootPart.AssemblyAngularVelocity = Vector3.zero
			else
				rootPart = arg:FindFirstChild("HumanoidRootPart")

				if rootPart then
					rootPart.AssemblyLinearVelocity = Vector3.zero
					rootPart.AssemblyAngularVelocity = Vector3.zero
				else
					rootPart = arg:FindFirstChild("Torso")

					if rootPart then
						rootPart.AssemblyLinearVelocity = Vector3.zero
						rootPart.AssemblyAngularVelocity = Vector3.zero
					end
				end
			end
		else
			rootPart = arg:FindFirstChild("HumanoidRootPart")

			if rootPart then
				rootPart.AssemblyLinearVelocity = Vector3.zero
				rootPart.AssemblyAngularVelocity = Vector3.zero
			else
				rootPart = arg:FindFirstChild("Torso")

				if rootPart then
					rootPart.AssemblyLinearVelocity = Vector3.zero
					rootPart.AssemblyAngularVelocity = Vector3.zero
				end
			end
		end

		local v46, v47, v48 = ipairs(arg:GetDescendants())

		while true do
			local v49, v50 = v46(v47, v48)
			v48 = v49

			if v49 ~= nil then
				local v51 = v50
				local exitTo = nil

				while true do
					if v51:IsA("BasePart") then
						v51.CanCollide = false
						local v52, v53 = v46(v47, v48)
						v48 = v52
						if v52 ~= nil then
							v51 = v53
							continue
						end
						break
					else
						exitTo = 1
						break
					end
				end

				if exitTo == 1 then
					continue
				end
				break
			else
				break
			end
		end

		return
	end
end

AddSignal(game:GetService("RunService").Stepped, function()
	pcall(function()
		if localPlayer2.Character.Humanoid.Sit then
			return
		end

		if not localPlayer2.Character.HumanoidRootPart:FindFirstChild("Noclip") then
			local bodyVelocity = Instance.new("BodyVelocity")
			bodyVelocity.Name = "Noclip"
			bodyVelocity.Parent = localPlayer2.Character.HumanoidRootPart
			bodyVelocity.MaxForce = Vector3.new(10000, 10000, 10000)
			bodyVelocity.Velocity = Vector3.zero
		end

		fn16(localPlayer2.Character)
	end)
end)

for _, v46 in pairs(getconnections(ReplicatedStorage.Remotes.FX.OnClientEvent)) do
	v46:Disable()
end

local v46 = AddSignal
bit32.bor(v45, 1069420707)

v46(localPlayer2.Idled, function()
	VirtualUser:Button2Down(Vector2.new(0, 0), workspace.CurrentCamera.CFrame)
	wait(1)
	VirtualUser:Button2Up(Vector2.new(0, 0), workspace.CurrentCamera.CFrame)
end)

for _, v47 in pairs(tbl2) do
	Invoke("Redeem", v47)
end

task.spawn(function()
	while true do
		wait(2)

		if localPlayer2.Data.Stats.Melee.Level.Value < attribute then
			if localPlayer2.Data.Points.Value > 0 then
				Invoke("CommF_", "AddPoint", "Melee", 9999)
				continue
			end
		end

		if localPlayer2.Data.Stats.Defense.Level.Value < attribute then
			if localPlayer2.Data.Points.Value > 0 then
				Invoke("CommF_", "AddPoint", "Defense", 9999)
				continue
			end
		end

		if tbl8["Mastery Fruit"] then
			if localPlayer2.Data.Points.Value <= 0 then
				if localPlayer2.Data.Stats["Demon Fruit"].Level.Value < attribute then
					if not (localPlayer2.Data.StatRefunds.Value > 0) then
						if localPlayer2.Data.Fragments.Value > 2500 then
							Invoke("CommF_", "BlackbeardReward", "Refund", "2")
						end
					else
						Invoke("CommF_", "redeemRefundPoints", "Refund Points")
					end

					wait(1)
				end
			end

			if not (localPlayer2.Data.Points.Value > 0) then
				continue
			end
			Invoke("CommF_", "AddPoint", "Demon Fruit", 9999)
			continue
		end

		if tbl8["Mastery Sword"] then
			if localPlayer2.Data.Points.Value <= 0 then
				if localPlayer2.Data.Stats.Sword.Level.Value < attribute then
					if not (localPlayer2.Data.StatRefunds.Value > 0) then
						if localPlayer2.Data.Fragments.Value > 2500 then
							Invoke("CommF_", "BlackbeardReward", "Refund", "2")
						end
					else
						Invoke("CommF_", "redeemRefundPoints", "Refund Points")
					end

					wait(1)
				end
			end

			if not (localPlayer2.Data.Points.Value > 0) then
				continue
			end
			Invoke("CommF_", "AddPoint", "Sword", 9999)
		end
	end
end)

local n15 = 0

task.spawn(function()
	while true do
		wait()

		pcall(function()
			local circle = workspace.Map["Boat Castle"].Summoner.Circle
			local n16 = #circle:GetChildren()
			local flag6 = true

			if n16 == 4 then
				local v47 = bit32.band(n16 // 4, 16383)
				local v48 = circle
				local getChildren = circle.GetChildren

				for _, v49 in pairs(getChildren(v48)) do
					if v49:FindFirstChild("Part") then
						if v49.Part.Color ~= Color3.new(0, 1, 0) then
							flag6 = false
							break
						end
					end
				end
			end

			if tick() - n15 > 30 then
				if not flag6 then
				end
			end
		end)
	end
end)

local function fn17(arg)
	if arg.Name ~= "ErrorPrompt" then
		return
	end

	if not arg.Visible then
		AddSignal(arg:GetPropertyChangedSignal("Visible"), function()
			if arg.Visible then
				TeleportService:Teleport(game.PlaceId)
				return
			end
		end)

		return
	end

	while true do
		TeleportService:Teleport(game.PlaceId)
		wait(1)
	end
end

for _, child in pairs(game.CoreGui.RobloxPromptGui.promptOverlay:GetChildren()) do
	fn17(child)
end

AddSignal(game.CoreGui.RobloxPromptGui.promptOverlay.ChildAdded, fn17)
local EXPFunction = require(game.ReplicatedStorage:WaitForChild("EXPFunction"))

AddSignal(localPlayer2.Data.Exp.Changed, function()
	local v47 = EXPFunction(localPlayer2.Data.Level.Value)

	if v47 <= localPlayer2.Data.Exp.Value then
		if localPlayer2.Data.Level.Value < attribute then
			local exp2 = localPlayer2.Data.Exp
			exp2.Value = exp2.Value - v47
			local level = localPlayer2.Data.Level
			level.Value = level.Value + 1
			return
		end
	end
end)

print([[ 
 ______  __  __  ______  ______ ______ __  __  ______    
/\  __ \/\ \/\ \/\  __ \/\  == /\__  _/\ \_\ \/\___  \   
\ \ \/\_\ \ \_\ \ \  __ \ \  __\/_/\ \\ \____ \/_/  /__  
 \ \___\_\ \_____\ \_\ \_\ \_\ \_\\ \_\\/\_____\/\_____\ 
  \/___/_/\/_____/\/_/\/_/\/_/ /_/ \/_/ \/_____/\/_____/ 
             ______  ______  ______  __  ______  ______  
            /\  ___\/\  ___\/\  == \/\ \/\  == \/\__  _\ 
            \ \___  \ \ \___\ \  __<\ \ \ \  _-/\/_/\ \/ 
             \/\_____\ \_____\ \_\ \_\ \_\ \_\     \ \_\ 
              \/_____/\/_____/\/_/ /_/\/_/\/_/      \/_/ 
                                            
]])

--// ==========================================
--// STAR HUB UI LIBRARY (GITHUB IMAGE INTEGRATED)
--// ==========================================
local TweenService = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")
local CoreGui = game:GetService("CoreGui")
local Players = game:GetService("Players")

local StarUi = {}
StarUi.__index = StarUi

-- ==========================================
-- ลิงก์รูปโลโก้ของ STAR HUB
-- ==========================================
local DefaultLogoUrl = "https://raw.githubusercontent.com/wutthiphong-11/Ui/main/starhubbb.jpeg"

local function HttpFetch(url)
    -- แปลงลิงก์ GitHub /blob/ ให้เป็นลิงก์รูปภาพตรง (raw) อัตโนมัติ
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

    -- ดาวน์โหลดรูปจากลิงก์และแปลงเป็น Asset ใช้งานในเกม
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

-- โทนสีหลัก
local Theme = {
    MainBg = Color3.fromRGB(30, 30, 30),
    TabBarBg = Color3.fromRGB(22, 22, 22),
    ContentBg = Color3.fromRGB(24, 24, 24),
    PageBg = Color3.fromRGB(32, 32, 32),
    ElementBg = Color3.fromRGB(36, 36, 36),
    ValueBoxBg = Color3.fromRGB(26, 26, 26),
    LogoBg = Color3.fromRGB(21, 22, 27),
    Accent = Color3.fromRGB(56, 178, 156),     -- สีเขียวมิ้นต์
    CyanGlow = Color3.fromRGB(65, 205, 235),   -- สีฟ้าไฮไลต์ตามโลโก้
    RedAccent = Color3.fromRGB(215, 75, 75),   -- สีแดง (ตอนปิด Toggle)
    TextWhite = Color3.fromRGB(240, 240, 240),
    TextGray = Color3.fromRGB(130, 130, 130),
    SwitchBg = Color3.fromRGB(245, 245, 245)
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

-- สร้างโลโก้รูปภาพสำหรับใส่ใน UI (TopBar และปุ่มกด)
local function CreateLogoIcon(parent, size, pos, logoAsset, cornerRadius, isLarge)
    local holder = Create("Frame", {
        Parent = parent,
        BackgroundColor3 = Theme.LogoBg,
        Size = size or UDim2.new(0, 24, 0, 24),
        Position = pos or UDim2.new(0, 12, 0.5, -12),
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
        -- กรณีตัวรันไม่รองรับ getcustomasset จะแสดงตัวอักษรสำรอง
        Create("TextLabel", {
            Parent = holder,
            BackgroundTransparency = 1,
            Size = UDim2.new(1, 0, 1, 0),
            Font = Enum.Font.GothamBlack,
            Text = "S★",
            TextColor3 = Theme.CyanGlow,
            TextSize = isLarge and 22 or 13
        })
    end

    return holder
end

-- สร้างไอคอนรูปคนในวงกลมสำหรับ Toggle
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
        ZIndexBehavior = Enum.ZIndexBehavior.Sibling
    })

    local ok = pcall(function() ScreenGui.Parent = guiParent end)
    if not ok then
        ScreenGui.Parent = Players.LocalPlayer:WaitForChild("PlayerGui")
    end

    -- หน้าต่างหลัก (ปรับขนาดให้พอดีกับจอมือถือและคอม)
    local MainFrame = Create("Frame", {
        Name = "MainFrame",
        Parent = ScreenGui,
        BackgroundColor3 = Theme.MainBg,
        Position = UDim2.new(0.5, -260, 0.5, -150),
        Size = UDim2.new(0, 520, 0, 300),
        BorderSizePixel = 0,
        Visible = true
    }, {
        Create("UICorner", { CornerRadius = UDim.new(0, 6) }),
        Create("UIStroke", { Color = Color3.fromRGB(45, 45, 45), Thickness = 1 })
    })

    -- ==========================================
    -- ปุ่มเปิด-ปิด UI แบบลอย (ใช้รูปโลโก้ & ลากย้ายได้)
    -- ==========================================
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
            Color = Theme.CyanGlow,
            Thickness = 1.8
        })
    })

    CreateLogoIcon(OpenToggleBtn, UDim2.new(1, 0, 1, 0), UDim2.new(0, 0, 0, 0), ActiveLogo, 12, true)

    -- ระบบลากปุ่มเปิด-ปิด + กดสลับเปิด/ปิดหน้าต่าง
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

    -- แถบด้านบน (TopBar) + โลโก้ด้านใน UI
    local TopBar = Create("Frame", {
        Name = "TopBar",
        Parent = MainFrame,
        BackgroundTransparency = 1,
        Size = UDim2.new(1, 0, 0, 38)
    })

    CreateLogoIcon(TopBar, UDim2.new(0, 26, 0, 26), UDim2.new(0, 12, 0.5, -13), ActiveLogo, 6, false)

    Create("TextLabel", {
        Parent = TopBar,
        BackgroundTransparency = 1,
        Position = UDim2.new(0, 46, 0, 0),
        Size = UDim2.new(0, 280, 1, 0),
        Font = Enum.Font.GothamBold,
        RichText = true,
        Text = string.format(
            '<font color="rgb(240,240,240)">%s</font> <font color="rgb(130,130,130)">%s</font>  <font color="rgb(115,115,115)" size="12">[ RightControl ]</font>',
            firstWord, restWords
        ),
        TextSize = 15,
        TextXAlignment = Enum.TextXAlignment.Left
    })

    Create("TextLabel", {
        Parent = TopBar,
        BackgroundTransparency = 1,
        Position = UDim2.new(1, -115, 0, 2),
        Size = UDim2.new(0, 105, 1, -4),
        Font = Enum.Font.GothamMedium,
        Text = creditText,
        TextColor3 = Theme.Accent,
        TextSize = 11,
        TextXAlignment = Enum.TextXAlignment.Left,
        TextYAlignment = Enum.TextYAlignment.Center
    })

    -- ระบบลากหน้าต่างหลัก (Draggable)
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

    -- กด RightControl เพื่อซ่อน/แสดง UI
    UserInputService.InputBegan:Connect(function(input, gameProcessed)
        if not gameProcessed and input.KeyCode == Enum.KeyCode.RightControl then
            MainFrame.Visible = not MainFrame.Visible
        end
    end)

    -- แถบเลือกเมนู (Tab Bar)
    local TabBar = Create("Frame", {
        Name = "TabBar",
        Parent = MainFrame,
        BackgroundColor3 = Theme.TabBarBg,
        Position = UDim2.new(0, 12, 0, 40),
        Size = UDim2.new(1, -24, 0, 30)
    }, {
        Create("UICorner", { CornerRadius = UDim.new(0, 6) }),
        Create("UIPadding", { PaddingLeft = UDim.new(0, 14), PaddingRight = UDim.new(0, 14) }),
        Create("UIListLayout", {
            FillDirection = Enum.FillDirection.Horizontal,
            SortOrder = Enum.SortOrder.LayoutOrder,
            Padding = UDim.new(0, 18),
            VerticalAlignment = Enum.VerticalAlignment.Center
        })
    })

    -- พื้นที่เนื้อหาหลัก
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
            TextColor3 = WindowObj.FirstTab and Theme.TextWhite or Theme.TextGray,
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
            TabBtn.TextColor3 = Theme.TextWhite
        end)

        local MenuObj = {}

        function MenuObj:Page()
            local PageCard = Create("Frame", {
                Name = "PageCard",
                Parent = MenuContainer,
                BackgroundColor3 = Theme.PageBg,
                Size = UDim2.new(0.49, 0, 1, 0)
            }, {
                Create("UICorner", { CornerRadius = UDim.new(0, 8) })
            })

            local Scroll = Create("ScrollingFrame", {
                Parent = PageCard,
                BackgroundTransparency = 1,
                Size = UDim2.new(1, -4, 1, -8),
                Position = UDim2.new(0, 0, 0, 4),
                CanvasSize = UDim2.new(0, 0, 0, 0),
                AutomaticCanvasSize = Enum.AutomaticSize.Y,
                ScrollBarThickness = 3,
                ScrollBarImageColor3 = Color3.fromRGB(185, 185, 185),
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

            -- 1. Label
            function PageObj:Label(text)
                return Create("TextLabel", {
                    Parent = Scroll,
                    BackgroundTransparency = 1,
                    Size = UDim2.new(1, 0, 0, 24),
                    Font = Enum.Font.GothamBold,
                    Text = tostring(text or "Label"),
                    TextColor3 = Theme.TextWhite,
                    TextSize = 14
                })
            end

            -- 2. Button (มีโลโก้ด้านหน้าปุ่ม)
            function PageObj:Button(text, arg2, callback)
                if type(arg2) == "function" then
                    callback = arg2
                end
                callback = callback or function() end

                local Btn = Create("TextButton", {
                    Parent = Scroll,
                    BackgroundColor3 = Theme.ElementBg,
                    Size = UDim2.new(1, 0, 0, 35),
                    AutoButtonColor = false,
                    Text = ""
                }, {
                    Create("UICorner", { CornerRadius = UDim.new(0, 6) }),
                    Create("UIStroke", { Color = Theme.Accent, Thickness = 1.2 })
                })

                CreateLogoIcon(Btn, UDim2.new(0, 22, 0, 22), UDim2.new(0, 10, 0.5, -11), ActiveLogo, 5, false)

                Create("TextLabel", {
                    Parent = Btn,
                    BackgroundTransparency = 1,
                    Position = UDim2.new(0, 36, 0, 0),
                    Size = UDim2.new(1, -44, 1, 0),
                    Font = Enum.Font.GothamMedium,
                    Text = tostring(text or "Button"),
                    TextColor3 = Theme.Accent,
                    TextSize = 13
                })

                Btn.MouseButton1Click:Connect(function()
                    TweenService:Create(Btn, TweenInfo.new(0.1), { BackgroundColor3 = Color3.fromRGB(48, 48, 48) }):Play()
                    task.delay(0.1, function()
                        TweenService:Create(Btn, TweenInfo.new(0.15), { BackgroundColor3 = Theme.ElementBg }):Play()
                    end)
                    task.spawn(callback)
                end)

                return Btn
            end

            -- 3. Toggle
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
                    TextSize = 13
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

                local function UpdateToggle(newState)
                    state = newState
                    local info = TweenInfo.new(0.18, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
                    TweenService:Create(Stroke, info, {
                        Color = state and Theme.Accent or Theme.RedAccent
                    }):Play()
                    TweenService:Create(Knob, info, {
                        BackgroundColor3 = state and Theme.Accent or Theme.RedAccent,
                        Position = state and UDim2.new(1, -16, 0.5, -7) or UDim2.new(0, 2, 0.5, -7)
                    }):Play()
                    task.spawn(callback, state)
                end

                ToggleBtn.MouseButton1Click:Connect(function()
                    UpdateToggle(not state)
                end)

                return { Set = UpdateToggle }
            end

            -- 4. Slider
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
                    TextSize = 13,
                    TextXAlignment = Enum.TextXAlignment.Left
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
                    TextColor3 = Theme.Accent,
                    TextSize = 18
                })

                local PlusBtn = Create("TextButton", {
                    Parent = SliderBox,
                    BackgroundTransparency = 1,
                    Position = UDim2.new(1, -28, 0, 34),
                    Size = UDim2.new(0, 20, 0, 20),
                    Font = Enum.Font.GothamBold,
                    Text = "+",
                    TextColor3 = Theme.Accent,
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
                    BackgroundColor3 = Theme.Accent,
                    AnchorPoint = Vector2.new(0.5, 0.5),
                    Position = UDim2.new(initialAlpha, 0, 0.5, 0),
                    Size = UDim2.new(0, 13, 0, 13)
                }, {
                    Create("UICorner", { CornerRadius = UDim.new(1, 0) })
                })

                local function SetValue(val)
                    val = math.clamp(math.floor(val + 0.5), min, max)
                    currentVal = val
                    local alpha = (val - min) / math.max(max - min, 1)
                    ValueLabel.Text = tostring(val)
                    FillBar.Size = UDim2.new(alpha, 0, 1, 0)
                    Thumb.Position = UDim2.new(alpha, 0, 0.5, 0)
                    task.spawn(callback, val)
                end

                local sliding = false
                local function UpdateFromInput(input)
                    local relX = math.clamp((input.Position.X - TrackBg.AbsolutePosition.X) / TrackBg.AbsoluteSize.X, 0, 1)
                    SetValue(min + (max - min) * relX)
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
                    SetValue(currentVal - 1)
                end)

                PlusBtn.MouseButton1Click:Connect(function()
                    SetValue(currentVal + 1)
                end)

                return { Set = SetValue }
            end

            return PageObj
        end

        return MenuObj
    end

    return WindowObj
end


--// ==========================================
--// STAR HUB UI INTEGRATION
--// UI settings are connected to the script's existing configuration table.
--// ==========================================
local StarHubWindow = StarUi:create("STAR HUB", "OneClick\nPowered by StarHub")

local MainMenu = StarHubWindow:Menu("Main")
local MainLeft = MainMenu:Page()
local MainRight = MainMenu:Page()

MainLeft:Label("ONECLICK CONTROL")
MainLeft:Toggle("Focus On Level", false, tbl.FucusOnLevel == true, false, function(enabled)
    tbl.FucusOnLevel = enabled
end)
MainLeft:Toggle("Shark Anchor", false, tbl.Swords["Shark Anchor"] == true, false, function(enabled)
    tbl.Swords["Shark Anchor"] = enabled
end)
MainLeft:Slider("Fragments Cap", 0, 100000, tonumber(tbl["Fragments Cap"]) or 50000, function(value)
    tbl["Fragments Cap"] = value
end)

MainRight:Label("SCRIPT STATUS")
MainRight:Label("Mode: " .. tostring(getgenv().Mode or "OneClick"))
MainRight:Label("Team: " .. tostring(tbl.Team or "Pirates"))
MainRight:Label("Level: " .. tostring(localPlayer2.Data.Level.Value))
MainRight:Label("Fruit: " .. tostring(localPlayer2.Data.DevilFruit.Value))
MainRight:Button("Refresh Status", false, function()
    print("[STAR HUB] Level:", localPlayer2.Data.Level.Value, "Fruit:", localPlayer2.Data.DevilFruit.Value)
end)

local FruitMenu = StarHubWindow:Menu("Fruits")
local FruitLeft = FruitMenu:Page()
local FruitRight = FruitMenu:Page()
FruitLeft:Label("PRIMARY FRUITS")
FruitLeft:Label("Configured primary fruits:")
for _, fruitName in ipairs(tbl.Fruits.Primary or {}) do
    FruitLeft:Label("• " .. tostring(fruitName))
end
FruitRight:Label("NORMAL FRUITS")
FruitRight:Label("Configured normal fruits:")
for _, fruitName in ipairs(tbl.Fruits.Normal or {}) do
    FruitRight:Label("• " .. tostring(fruitName))
end

local InfoMenu = StarHubWindow:Menu("Info")
local InfoPage = InfoMenu:Page()
InfoPage:Label("STAR HUB | ONECLICK")
InfoPage:Label("UI integrated with the supplied OneClick script.")
InfoPage:Label("RightControl or the floating logo toggles the window.")
