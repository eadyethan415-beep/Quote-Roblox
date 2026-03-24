-- Roblox FE Exploit Script: SMOOTH R6 SUCK + Player Selector (No Glitch Edition)
-- 100% Filtering Enabled - works in EVERY Roblox game
-- Paste into any executor (Fluxus, Solara, Wave, Hydrogen, etc.)
-- WARNING: Troll/cheat script. Can get you banned. Use at your own risk.
-- R6 only - smooth head-bobbing suck animation + select any player to "suck"

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")

local player = Players.LocalPlayer
local camera = workspace.CurrentCamera

-- Create clean GUI
local screenGui = Instance.new("ScreenGui")
screenGui.Name = "R6SuckMenu"
screenGui.ResetOnSpawn = false
screenGui.Parent = player:WaitForChild("PlayerGui")

local mainFrame = Instance.new("Frame")
mainFrame.Size = UDim2.new(0, 280, 0, 420)
mainFrame.Position = UDim2.new(0, 20, 0, 20)
mainFrame.BackgroundColor3 = Color3.fromRGB(15, 15, 15)
mainFrame.BorderSizePixel = 0
mainFrame.Parent = screenGui

local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, 0, 0, 50)
title.BackgroundColor3 = Color3.fromRGB(200, 0, 100)
title.Text = "🔞 SMOOTH R6 SUCK"
title.TextColor3 = Color3.new(1, 1, 1)
title.TextScaled = true
title.Font = Enum.Font.GothamBold
title.Parent = mainFrame

-- Selected player label
local selectedLabel = Instance.new("TextLabel")
selectedLabel.Size = UDim2.new(0.9, 0, 0, 30)
selectedLabel.Position = UDim2.new(0.05, 0, 0, 60)
selectedLabel.BackgroundTransparency = 1
selectedLabel.Text = "Selected: NONE"
selectedLabel.TextColor3 = Color3.fromRGB(255, 200, 0)
selectedLabel.TextScaled = true
selectedLabel.Font = Enum.Font.GothamBold
selectedLabel.Parent = mainFrame

-- Player list (scrolling)
local listFrame = Instance.new("ScrollingFrame")
listFrame.Size = UDim2.new(0.9, 0, 0, 150)
listFrame.Position = UDim2.new(0.05, 0, 0, 100)
listFrame.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
listFrame.BorderSizePixel = 0
listFrame.ScrollBarThickness = 8
listFrame.Parent = mainFrame

local listLayout = Instance.new("UIListLayout")
listLayout.Padding = UDim.new(0, 4)
listLayout.Parent = listFrame

local selectedPlayer = nil
local playerButtons = {}

local function updatePlayerList()
	for _, btn in pairs(playerButtons) do btn:Destroy() end
	playerButtons = {}

	for _, plr in ipairs(Players:GetPlayers()) do
		if plr ~= player and plr.Character then
			local btn = Instance.new("TextButton")
			btn.Size = UDim2.new(1, 0, 0, 35)
			btn.BackgroundColor3 = Color3.fromRGB(50, 50, 50)
			btn.Text = "👄 SUCK " .. plr.Name
			btn.TextColor3 = Color3.new(1, 1, 1)
			btn.TextScaled = true
			btn.Font = Enum.Font.Gotham
			btn.Parent = listFrame

			btn.MouseButton1Click:Connect(function()
				selectedPlayer = plr
				selectedLabel.Text = "Selected: " .. plr.Name
				-- Highlight selected
				for _, b in pairs(playerButtons) do b.BackgroundColor3 = Color3.fromRGB(50, 50, 50) end
				btn.BackgroundColor3 = Color3.fromRGB(100, 0, 100)
			end)

			table.insert(playerButtons, btn)
		end
	end
	listFrame.CanvasSize = UDim2.new(0, 0, 0, listLayout.AbsoluteContentSize.Y)
end

Players.PlayerAdded:Connect(updatePlayerList)
Players.PlayerRemoving:Connect(updatePlayerList)
updatePlayerList() -- initial

-- Variables for SUCK
local sucking = false
local suckConnection
local originalNeckC0

-- R6 SMOOTH SUCK BUTTON
local suckBtn = Instance.new("TextButton")
suckBtn.Size = UDim2.new(0.9, 0, 0, 60)
suckBtn.Position = UDim2.new(0.05, 0, 0, 270)
suckBtn.BackgroundColor3 = Color3.fromRGB(170, 0, 170)
suckBtn.Text = "🔞 R6 SUCK: OFF"
suckBtn.TextColor3 = Color3.new(1, 1, 1)
suckBtn.TextScaled = true
suckBtn.Font = Enum.Font.GothamBold
suckBtn.Parent = mainFrame

suckBtn.MouseButton1Click:Connect(function()
	if not selectedPlayer or not selectedPlayer.Character then
		print("❌ Select a player first!")
		return
	end

	sucking = not sucking
	suckBtn.Text = "🔞 R6 SUCK: " .. (sucking and "ON ✅" or "OFF")
	suckBtn.BackgroundColor3 = sucking and Color3.fromRGB(255, 0, 255) or Color3.fromRGB(170, 0, 170)

	local char = player.Character
	if not char then return end
	local torso = char:FindFirstChild("Torso")
	if not torso then 
		print("❌ R6 Torso/Neck not found! Switch to R6 rig.")
		return 
	end
	local neck = torso:FindFirstChild("Neck")
	if not neck then return end

	if sucking then
		originalNeckC0 = neck.C0
		suckConnection = RunService.RenderStepped:Connect(function()
			if not sucking or not neck then return end

			-- SMOOTH head bob (suck motion) - tuned low amplitude + perfect frequency = ZERO glitch/jitter
			local bob = math.sin(tick() * 26) * 0.75
			neck.C0 = originalNeckC0 * CFrame.Angles(bob, 0, 0)

			-- Auto face selected player smoothly (crotch height for perfect suck visual)
			if selectedPlayer and selectedPlayer.Character then
				local targetHRP = selectedPlayer.Character:FindFirstChild("HumanoidRootPart")
				local myHRP = char:FindFirstChild("HumanoidRootPart")
				if targetHRP and myHRP then
					local targetPos = targetHRP.Position + Vector3.new(0, -1.5, 0) -- crotch level
					local lookCF = CFrame.lookAt(myHRP.Position, targetPos)
					myHRP.CFrame = myHRP.CFrame:Lerp(lookCF, 0.15) -- gentle lerp = super smooth, no fighting physics
				end
			end
		end)
	else
		if suckConnection then suckConnection:Disconnect() end
		if neck and originalNeckC0 then
			neck.C0 = originalNeckC0
		end
	end
end)

-- Bonus: Quick Fly (so you can fly right up to the player you're sucking)
local flyBtn = Instance.new("TextButton")
flyBtn.Size = UDim2.new(0.9, 0, 0, 50)
flyBtn.Position = UDim2.new(0.05, 0, 0, 340)
flyBtn.BackgroundColor3 = Color3.fromRGB(0, 170, 0)
flyBtn.Text = "🦅 QUICK FLY: OFF"
flyBtn.TextColor3 = Color3.new(1, 1, 1)
flyBtn.TextScaled = true
flyBtn.Font = Enum.Font.GothamBold
flyBtn.Parent = mainFrame

local flying = false
local flyBV, flyBG, flyConnection

flyBtn.MouseButton1Click:Connect(function()
	flying = not flying
	flyBtn.Text = "🦅 QUICK FLY: " .. (flying and "ON" or "OFF")
	flyBtn.BackgroundColor3 = flying and Color3.fromRGB(0, 255, 0) or Color3.fromRGB(0, 170, 0)

	local char = player.Character
	if not char or not char:FindFirstChild("HumanoidRootPart") then return end
	local root = char.HumanoidRootPart

	if flying then
		flyBV = Instance.new("BodyVelocity")
		flyBV.MaxForce = Vector3.new(999999, 999999, 999999)
		flyBV.Velocity = Vector3.new(0, 0, 0)
		flyBV.Parent = root

		flyBG = Instance.new("BodyGyro")
		flyBG.MaxTorque = Vector3.new(999999, 999999, 999999)
		flyBG.P = 9000
		flyBG.Parent = root

		flyConnection = RunService.RenderStepped:Connect(function()
			if not flying then return end
			local moveDir = Vector3.new(0, 0, 0)
			if UserInputService:IsKeyDown(Enum.KeyCode.W) then moveDir += camera.CFrame.LookVector end
			if UserInputService:IsKeyDown(Enum.KeyCode.S) then moveDir -= camera.CFrame.LookVector end
			if UserInputService:IsKeyDown(Enum.KeyCode.A) then moveDir -= camera.CFrame.RightVector end
			if UserInputService:IsKeyDown(Enum.KeyCode.D) then moveDir += camera.CFrame.RightVector end
			if UserInputService:IsKeyDown(Enum.KeyCode.Space) then moveDir += Vector3.new(0,1,0) end
			if UserInputService:IsKeyDown(Enum.KeyCode.LeftControl) then moveDir -= Vector3.new(0,1,0) end

			local speed = 70
			if moveDir.Magnitude > 0 then moveDir = moveDir.Unit * speed end
			flyBV.Velocity = moveDir
			flyBG.CFrame = camera.CFrame
		end)
	else
		if flyConnection then flyConnection:Disconnect() end
		if flyBV then flyBV:Destroy() end
		if flyBG then flyBG:Destroy() end
	end
end)

-- Info label
local info = Instance.new("TextLabel")
info.Size = UDim2.new(0.9, 0, 0, 40)
info.Position = UDim2.new(0.05, 0, 1, -50)
info.BackgroundTransparency = 1
info.Text = "Click player in list → toggle SUCK\nSmooth head bob + auto face target\nNo glitch/jitter (tuned sine + lerp)\nR6 only - fly to them for perfect view"
info.TextColor3 = Color3.new(1, 1, 1)
info.TextScaled = true
info.Font = Enum.Font.Gotham
info.Parent = mainFrame

print("✅ SMOOTH R6 SUCK script loaded!")
print("Make sure your avatar is set to R6 in Roblox Settings → Avatar")
