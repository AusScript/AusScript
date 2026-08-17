-- AUS SCRIPTS | Murder Mystery 2 (v3 Ultimate Edition)
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local Lighting = game:GetService("Lighting")
local UserInputService = game:GetService("UserInputService")

local player = Players.LocalPlayer
local camera = workspace.CurrentCamera

-- Главный GUI
local gui = Instance.new("ScreenGui")
gui.Name = "AUS_SCRIPTS_MM2"
gui.ResetOnSpawn = false
gui.Parent = game:GetService("CoreGui") or player:WaitForChild("PlayerGui")

-- Кнопка открытия/закрытия
local toggle = Instance.new("TextButton")
toggle.Size = UDim2.new(0, 110, 0, 38)
toggle.Position = UDim2.new(0, 15, 0, 15)
toggle.BackgroundColor3 = Color3.fromRGB(15, 15, 15)
toggle.TextColor3 = Color3.fromRGB(150, 255, 0)
toggle.Text = "AUS MENU"
toggle.TextSize = 15
toggle.Font = Enum.Font.GothamBold
toggle.Parent = gui

local corner = Instance.new("UICorner")
corner.CornerRadius = UDim.new(0, 8)
corner.Parent = toggle

-- Главное окно
local main = Instance.new("Frame")
main.Size = UDim2.new(0, 620, 0, 350)
main.Position = UDim2.new(0.5, -310, 0.5, -175)
main.BackgroundColor3 = Color3.fromRGB(8, 8, 8)
main.BorderSizePixel = 0
main.Visible = true
main.Active = true
main.Draggable = true
main.Parent = gui

local mainCorner = Instance.new("UICorner")
mainCorner.CornerRadius = UDim.new(0, 12)
mainCorner.Parent = main

-- Заголовок
local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, -60, 0, 45)
title.Position = UDim2.new(0, 15, 0, 5)
title.BackgroundTransparency = 1
title.Text = "AUS SCRIPTS | MM2 Ultimate"
title.TextColor3 = Color3.fromRGB(150, 255, 0)
title.TextSize = 20
title.Font = Enum.Font.GothamBold
title.TextXAlignment = Enum.TextXAlignment.Left
title.Parent = main

-- Кнопка X (Закрыть)
local close = Instance.new("TextButton")
close.Size = UDim2.new(0, 35, 0, 35)
close.Position = UDim2.new(1, -40, 0, 5)
close.BackgroundTransparency = 1
close.Text = "×"
close.TextColor3 = Color3.fromRGB(150, 255, 0)
close.TextSize = 28
close.Font = Enum.Font.GothamBold
close.Parent = main

-- Левая боковая панель
local sidebar = Instance.new("Frame")
sidebar.Size = UDim2.new(0, 150, 1, -60)
sidebar.Position = UDim2.new(0, 15, 0, 50)
sidebar.BackgroundColor3 = Color3.fromRGB(13, 13, 13)
sidebar.BorderSizePixel = 0
sidebar.Parent = main

local sideCorner = Instance.new("UICorner")
sideCorner.CornerRadius = UDim.new(0, 8)
sideCorner.Parent = sidebar

-- Правая центральная область
local content = Instance.new("Frame")
content.Size = UDim2.new(1, -185, 1, -60)
content.Position = UDim2.new(0, 175, 0, 50)
content.BackgroundColor3 = Color3.fromRGB(12, 12, 12)
content.BorderSizePixel = 0
content.Parent = main

local contentCorner = Instance.new("UICorner")
contentCorner.CornerRadius = UDim.new(0, 8)
contentCorner.Parent = content

--- ХРАНИЛИЩЕ ВКЛАДОК ---
local tabs = {}

local function createTab(name)
	local tabFrame = Instance.new("ScrollingFrame")
	tabFrame.Size = UDim2.new(1, -20, 1, -20)
	tabFrame.Position = UDim2.new(0, 10, 0, 10)
	tabFrame.BackgroundTransparency = 1
	tabFrame.ScrollBarThickness = 4
	tabFrame.ScrollBarImageColor3 = Color3.fromRGB(150, 255, 0)
	tabFrame.Visible = false
	tabFrame.Parent = content

	local layout = Instance.new("UIListLayout")
	layout.Padding = UDim.new(0, 8)
	layout.HorizontalAlignment = Enum.HorizontalAlignment.Center
	layout.Parent = tabFrame

	tabs[name] = tabFrame
	return tabFrame
end

local homeTab = createTab("HOME")
local featuresTab = createTab("FEATURES")
local visualsTab = createTab("VISUALS")
local settingsTab = createTab("SETTINGS")
local aboutTab = createTab("ABOUT")

homeTab.Visible = true

local function createSideButton(text, y, tabName)
	local button = Instance.new("TextButton")
	button.Size = UDim2.new(1, -20, 0, 38)
	button.Position = UDim2.new(0, 10, 0, y)
	button.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
	button.TextColor3 = Color3.fromRGB(190, 190, 190)
	button.Text = text
	button.TextSize = 13
	button.Font = Enum.Font.GothamMedium
	button.Parent = sidebar

	local c = Instance.new("UICorner")
	c.CornerRadius = UDim.new(0, 6)
	c.Parent = button

	button.MouseButton1Click:Connect(function()
		for name, frame in pairs(tabs) do
			frame.Visible = (name == tabName)
		end
	end)

	return button
end

createSideButton("⌂   HOME", 10, "HOME")
createSideButton("⚡   FEATURES", 52, "FEATURES")
createSideButton("👁   VISUALS", 94, "VISUALS")
createSideButton("⚙   SETTINGS", 136, "SETTINGS")
createSideButton("ⓘ   ABOUT", 178, "ABOUT")

--- КОМПОНЕНТЫ ИНТЕРФЕЙСА ---
local function addToggle(parent, text, defaultState, callback)
	local btn = Instance.new("TextButton")
	btn.Size = UDim2.new(0.95, 0, 0, 40)
	btn.BackgroundColor3 = defaultState and Color3.fromRGB(30, 60, 20) or Color3.fromRGB(20, 20, 20)
	btn.Text = text .. ": " .. (defaultState and "ON" or "OFF")
	btn.TextColor3 = defaultState and Color3.fromRGB(150, 255, 0) or Color3.fromRGB(200, 200, 200)
	btn.Font = Enum.Font.GothamBold
	btn.TextSize = 13
	btn.Parent = parent

	local c = Instance.new("UICorner")
	c.CornerRadius = UDim.new(0, 6)
	c.Parent = btn

	local state = defaultState
	btn.MouseButton1Click:Connect(function()
		state = not state
		btn.Text = text .. ": " .. (state and "ON" or "OFF")
		btn.BackgroundColor3 = state and Color3.fromRGB(30, 60, 20) or Color3.fromRGB(20, 20, 20)
		btn.TextColor3 = state and Color3.fromRGB(150, 255, 0) or Color3.fromRGB(200, 200, 200)
		callback(state)
	end)
end

local function addButton(parent, text, callback)
	local btn = Instance.new("TextButton")
	btn.Size = UDim2.new(0.95, 0, 0, 40)
	btn.BackgroundColor3 = Color3.fromRGB(30, 60, 20)
	btn.Text = text
	btn.TextColor3 = Color3.fromRGB(150, 255, 0)
	btn.Font = Enum.Font.GothamBold
	btn.TextSize = 13
	btn.Parent = parent

	local c = Instance.new("UICorner")
	c.CornerRadius = UDim.new(0, 6)
	c.Parent = btn

	btn.MouseButton1Click:Connect(callback)
end

--- ВКЛАДКА HOME ---
local welcome = Instance.new("TextLabel")
welcome.Size = UDim2.new(1, -20, 0, 35)
welcome.BackgroundTransparency = 1
welcome.Text = "AUS SCRIPTS | MM2 ULTIMATE"
welcome.TextColor3 = Color3.fromRGB(150, 255, 0)
welcome.TextSize = 17
welcome.Font = Enum.Font.GothamBold
welcome.TextXAlignment = Enum.TextXAlignment.Left
welcome.Parent = homeTab

local info = Instance.new("TextLabel")
info.Size = UDim2.new(1, -20, 0, 50)
info.BackgroundTransparency = 1
info.Text = "Добавлено: Kill Aura, Auto Coins, Auto Shoot Murderer и Fling Murderer!"
info.TextColor3 = Color3.fromRGB(160, 160, 160)
info.TextSize = 13
info.Font = Enum.Font.Gotham
info.TextWrapped = true
info.TextXAlignment = Enum.TextXAlignment.Left
info.Parent = homeTab

--- ЛОГИКА ФУНКЦИЙ ---
local Settings = {
	SpeedBoost = false,
	SpeedValue = 24,
	Fly = false,
	FlySpeed = 50,
	Noclip = false,
	ESP = false,
	GunESP = false,
	Shaders = false,
	KillAura = false,
	AutoCoins = false,
	AutoShoot = false,
	FlingMurderer = false
}

-- Вспомогательная функция определения ролей
local function getMM2Role(plr)
	if not plr then return "Innocent" end
	local backpack = plr:FindFirstChild("Backpack")
	local char = plr.Character
	
	local hasKnife = (backpack and backpack:FindFirstChild("Knife")) or (char and char:FindFirstChild("Knife"))
	local hasGun = (backpack and backpack:FindFirstChild("Gun")) or (char and char:FindFirstChild("Gun"))
	
	if hasKnife then return "Murderer" end
	if hasGun then return "Sheriff" end
	return "Innocent"
end

local function getMurderer()
	for _, plr in ipairs(Players:GetPlayers()) do
		if plr ~= player and getMM2Role(plr) == "Murderer" then
			return plr
		end
	end
	return nil
end

-- FEATURES
addToggle(featuresTab, "Noclip (Сквозь стены)", false, function(state)
	Settings.Noclip = state
end)

addToggle(featuresTab, "Speed Boost (Быстрый бег)", false, function(state)
	Settings.SpeedBoost = state
end)

addToggle(featuresTab, "🔪 Kill Aura (Авто-удар ножом)", false, function(state)
	Settings.KillAura = state
end)

addToggle(featuresTab, "🪙 Auto Collect Coins (Сбор монет)", false, function(state)
	Settings.AutoCoins = state
end)

addToggle(featuresTab, "🎯 Sheriff Auto Shoot (Выстрел в Мардера)", false, function(state)
	Settings.AutoShoot = state
end)

addToggle(featuresTab, "🌀 Fling Murderer (Выбросить Мардера)", false, function(state)
	Settings.FlingMurderer = state
end)

-- Поиск и ТП к Выпавшему Пистолету
local function getDroppedGun()
	for _, obj in ipairs(workspace:GetDescendants()) do
		if obj.Name == "GunDrop" or obj.Name == "Gun" then
			return obj
		end
	end
	return nil
end

addButton(featuresTab, "🔫 TP to Dropped Gun (ТП к Песту)", function()
	local char = player.Character
	if not char or not char:FindFirstChild("HumanoidRootPart") then return end
	
	local gun = getDroppedGun()
	if gun then
		local pos = gun:IsA("BasePart") and gun.CFrame or gun:GetPivot()
		char.HumanoidRootPart.CFrame = pos + Vector3.new(0, 3, 0)
	end
end)

-- Fly
local isTouching = false
UserInputService.TouchStarted:Connect(function() isTouching = true end)
UserInputService.TouchEnded:Connect(function() isTouching = false end)

local flyVelocity, flyGyro
addToggle(featuresTab, "Fly (Зажми экран)", false, function(state)
	Settings.Fly = state
	local char = player.Character
	if not char or not char:FindFirstChild("HumanoidRootPart") then return end
	local root = char.HumanoidRootPart

	if Settings.Fly then
		flyVelocity = Instance.new("BodyVelocity")
		flyGyro = Instance.new("BodyGyro")
		
		flyVelocity.MaxForce = Vector3.new(1e9, 1e9, 1e9)
		flyGyro.MaxTorque = Vector3.new(1e9, 1e9, 1e9)
		flyGyro.P = 9e4
		
		flyVelocity.Parent = root
		flyGyro.Parent = root
		
		task.spawn(function()
			while Settings.Fly and root and root.Parent do
				flyGyro.CFrame = camera.CFrame
				if isTouching then
					flyVelocity.Velocity = camera.CFrame.LookVector * Settings.FlySpeed
				else
					flyVelocity.Velocity = Vector3.new(0, 0, 0)
				end
				task.wait()
			end
		end)
	else
		if flyVelocity then flyVelocity:Destroy() end
		if flyGyro then flyGyro:Destroy() end
	end
end)

-- VISUALS
local function applyESP(plr)
	if plr == player then return end
	
	local function updateHighlight(char)
		if not char then return end
		local hl = char:FindFirstChild("AusESP") or Instance.new("Highlight")
		hl.Name = "AusESP"
		
		local role = getMM2Role(plr)
		if role == "Murderer" then
			hl.FillColor = Color3.fromRGB(255, 0, 0)
		elseif role == "Sheriff" then
			hl.FillColor = Color3.fromRGB(0, 150, 255)
		else
			hl.FillColor = Color3.fromRGB(150, 255, 0)
		end
		
		hl.FillTransparency = 0.3
		hl.OutlineTransparency = 0
		hl.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
		hl.Parent = char
	end

	if plr.Character then updateHighlight(plr.Character) end
	plr.CharacterAdded:Connect(function(char)
		if Settings.ESP then
			task.wait(0.5)
			updateHighlight(char)
		end
	end)
end

local function removeESP(plr)
	if plr.Character and plr.Character:FindFirstChild("AusESP") then
		plr.Character.AusESP:Destroy()
	end
end

addToggle(visualsTab, "MM2 Role ESP (Мардер/Шериф)", false, function(state)
	Settings.ESP = state
	if state then
		for _, plr in ipairs(Players:GetPlayers()) do
			applyESP(plr)
		end
	else
		for _, plr in ipairs(Players:GetPlayers()) do
			removeESP(plr)
		end
	end
end)

local function applyGunESP()
	local gun = getDroppedGun()
	if gun and not gun:FindFirstChild("GunESP") then
		local hl = Instance.new("Highlight")
		hl.Name = "GunESP"
		hl.FillColor = Color3.fromRGB(255, 255, 0)
		hl.OutlineColor = Color3.fromRGB(255, 255, 255)
		hl.FillTransparency = 0.2
		hl.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
		hl.Parent = gun
	end
end

local function removeGunESP()
	local gun = getDroppedGun()
	if gun and gun:FindFirstChild("GunESP") then
		gun.GunESP:Destroy()
	end
end

addToggle(visualsTab, "Dropped Gun ESP (Выпавший Пест)", false, function(state)
	Settings.GunESP = state
	if not state then removeGunESP() end
end)

Players.PlayerAdded:Connect(function(plr)
	if Settings.ESP then applyESP(plr) end
end)

addToggle(visualsTab, "Shaders (Графика)", false, function(state)
	Settings.Shaders = state
	if state then
		Lighting.Technology = Enum.Technology.Future
		Lighting.Brightness = 2.5
		Lighting.GlobalShadows = true
		Lighting.ClockTime = 14
		
		if not Lighting:FindFirstChild("AusBloom") then
			local bloom = Instance.new("BloomEffect", Lighting)
			bloom.Name = "AusBloom"
			bloom.Intensity = 0.5
			bloom.Size = 24
			bloom.Threshold = 0.8
		end
	else
		Lighting.Technology = Enum.Technology.Compatibility
		Lighting.Brightness = 1
		if Lighting:FindFirstChild("AusBloom") then Lighting.AusBloom:Destroy() end
	end
end)

--- SETTINGS ---
local ytTitle = Instance.new("TextLabel")
ytTitle.Size = UDim2.new(1, -20, 0, 25)
ytTitle.BackgroundTransparency = 1
ytTitle.Text = "Official YouTube Channel:"
ytTitle.TextColor3 = Color3.fromRGB(150, 255, 0)
ytTitle.TextSize = 14
ytTitle.Font = Enum.Font.GothamBold
ytTitle.TextXAlignment = Enum.TextXAlignment.Left
ytTitle.Parent = settingsTab

local ytBox = Instance.new("TextBox")
ytBox.Size = UDim2.new(0.95, 0, 0, 38)
ytBox.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
ytBox.Text = "https://www.youtube.com/@AusAustraliaScript"
ytBox.TextColor3 = Color3.fromRGB(255, 255, 255)
ytBox.Font = Enum.Font.Gotham
ytBox.TextSize = 12
ytBox.ClearTextOnFocus = false
ytBox.Parent = settingsTab

local ytCorner = Instance.new("UICorner")
ytCorner.CornerRadius = UDim.new(0, 6)
ytCorner.Parent = ytBox

local copyBtn = Instance.new("TextButton")
copyBtn.Size = UDim2.new(0.95, 0, 0, 38)
copyBtn.BackgroundColor3 = Color3.fromRGB(30, 60, 20)
copyBtn.Text = "Скопировать ссылку"
copyBtn.TextColor3 = Color3.fromRGB(150, 255, 0)
copyBtn.Font = Enum.Font.GothamBold
copyBtn.TextSize = 13
copyBtn.Parent = settingsTab

local copyCorner = Instance.new("UICorner")
copyCorner.CornerRadius = UDim.new(0, 6)
copyCorner.Parent = copyBtn

copyBtn.MouseButton1Click:Connect(function()
	if setclipboard then
		setclipboard("https://www.youtube.com/@AusAustraliaScript")
		copyBtn.Text = "COPIED!"
		task.wait(2)
		copyBtn.Text = "Скопировать ссылку"
	else
		ytBox:CaptureFocus()
	end
end)

-- ABOUT
local aboutText = Instance.new("TextLabel")
aboutText.Size = UDim2.new(1, -20, 0, 60)
aboutText.BackgroundTransparency = 1
aboutText.Text = "AusScript MM2 Edition V3 Ultimate\nПолный комплект топовых функций."
aboutText.TextColor3 = Color3.fromRGB(180, 180, 180)
aboutText.TextSize = 13
aboutText.Font = Enum.Font.Gotham
aboutText.TextXAlignment = Enum.TextXAlignment.Left
aboutText.Parent = aboutTab

--- ЛОГИКА НОВЫХ ФУНКЦИЙ В ТАЙМЕРЕ ---

-- Loop for Auto Coins & Kill Aura
task.spawn(function()
	while task.wait(0.1) do
		-- Auto Collect Coins
		if Settings.AutoCoins and player.Character and player.Character:FindFirstChild("HumanoidRootPart") then
			local coinContainer = workspace:FindFirstChild("Normal") or workspace:FindFirstChild("CoinContainer") or workspace
			for _, obj in ipairs(coinContainer:GetDescendants()) do
				if obj.Name == "Coin" or obj.Name == "CoinServer" then
					if obj:IsA("BasePart") then
						firetouchinterest(player.Character.HumanoidRootPart, obj, 0)
						firetouchinterest(player.Character.HumanoidRootPart, obj, 1)
					end
				end
			end
		end

		-- Kill Aura (За Мардера)
		if Settings.KillAura and player.Character then
			local knife = player.Character:FindFirstChild("Knife") or (player.Backpack and player.Backpack:FindFirstChild("Knife"))
			if knife then
				if knife.Parent == player.Backpack then
					knife.Parent = player.Character
				end
				for _, target in ipairs(Players:GetPlayers()) do
					if target ~= player and target.Character and target.Character:FindFirstChild("HumanoidRootPart") then
						local dist = (player.Character.HumanoidRootPart.Position - target.Character.HumanoidRootPart.Position).Magnitude
						if dist <= 14 then
							knife:Activate()
						end
					end
				end
			end
		end

		-- Sheriff Auto Shoot
		if Settings.AutoShoot and player.Character then
			local gun = player.Character:FindFirstChild("Gun") or (player.Backpack and player.Backpack:FindFirstChild("Gun"))
			local murder = getMurderer()
			if gun and murder and murder.Character and murder.Character:FindFirstChild("HumanoidRootPart") then
				if gun.Parent == player.Backpack then
					gun.Parent = player.Character
				end
				local targetPos = murder.Character.HumanoidRootPart.Position
				local knifeRemote = gun:FindFirstChild("KnifeServer") or gun:FindFirstChild("Shoot")
				if knifeRemote and knifeRemote:IsA("RemoteEvent") then
					knifeRemote:FireServer(targetPos)
				else
					gun:Activate()
				end
			end
		end
	end
end)

--- ЦИКЛ ОБРАБОТКИ (RenderStepped) ---
RunService.RenderStepped:Connect(function()
	-- Speed
	if Settings.SpeedBoost and player.Character and player.Character:FindFirstChild("Humanoid") then
		local hum = player.Character.Humanoid
		local root = player.Character:FindFirstChild("HumanoidRootPart")
		if hum and root and hum.MoveDirection.Magnitude > 0 then
			root.CFrame = root.CFrame + (hum.MoveDirection * (Settings.SpeedValue / 50))
		end
	end

	-- Noclip
	if Settings.Noclip and player.Character then
		for _, part in ipairs(player.Character:GetChildren()) do
			if part:IsA("BasePart") then part.CanCollide = false end
		end
	end

	-- Fling Murderer
	if Settings.FlingMurderer and player.Character and player.Character:FindFirstChild("HumanoidRootPart") then
		local murder = getMurderer()
		if murder and murder.Character and murder.Character:FindFirstChild("HumanoidRootPart") then
			local root = player.Character.HumanoidRootPart
			local mRoot = murder.Character.HumanoidRootPart
			
			root.CFrame = mRoot.CFrame
			root.Velocity = Vector3.new(99999, 99999, 99999)
		end
	end

	-- ESP Updates
	if Settings.ESP then
		for _, plr in ipairs(Players:GetPlayers()) do
			if plr ~= player and plr.Character and plr.Character:FindFirstChild("AusESP") then
				local hl = plr.Character.AusESP
				local role = getMM2Role(plr)
				
				if role == "Murderer" then
					hl.FillColor = Color3.fromRGB(255, 0, 0)
				elseif role == "Sheriff" then
					hl.FillColor = Color3.fromRGB(0, 150, 255)
				else
					hl.FillColor = Color3.fromRGB(150, 255, 0)
				end
			end
		end
	end
	
	if Settings.GunESP then
		applyGunESP()
	end
end)

toggle.MouseButton1Click:Connect(function()
	main.Visible = not main.Visible
end)

close.MouseButton1Click:Connect(function()
	main.Visible = false
end)
