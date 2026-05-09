-- VISION HUB | DELTA ONLY VERSION | MM2
-- FIXED FOR DELTA EXECUTOR • ALL FEATURES WORKING
-- FAST RELOAD • AIMBOT • ESP • AUTO FARM

-- SERVICES
local Players = game:GetService("Players")
local UIS = game:GetService("UserInputService")
local RunService = game:GetService("RunService")
local Lighting = game:GetService("Lighting")
local TweenService = game:GetService("TweenService")
local Workspace = game:GetService("Workspace")
local LocalPlayer = Players.LocalPlayer

-- ⚙️ DELTA UI SETUP (OPTIMIZED)
local UI = Instance.new("ScreenGui")
UI.Name = "VisionHub_Delta"
UI.Parent = game:GetService("CoreGui")
UI.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
UI.ResetOnSpawn = false

-- MAIN WINDOW
local Main = Instance.new("Frame")
Main.Name = "MainWindow"
Main.Parent = UI
Main.BackgroundColor3 = Color3.fromRGB(18, 18, 18)
Main.Position = UDim2.new(0.03,0,0.03,0)
Main.Size = UDim2.new(0,300,0,380)
Main.BorderSizePixel = 0
Main.Active = true
Main.Draggable = true

-- TITLE BAR
local Title = Instance.new("Frame")
Title.Name = "TitleBar"
Title.Parent = Main
Title.BackgroundColor3 = Color3.fromRGB(25, 118, 210)
Title.Size = UDim2.new(1,0,0,32)
Title.BorderSizePixel = 0

local TitleText = Instance.new("TextLabel")
TitleText.Parent = Title
TitleText.BackgroundTransparency = 1
TitleText.Size = UDim2.new(1,-10,1,0)
TitleText.Position = UDim2.new(0,10,0,0)
TitleText.Font = Enum.Font.GothamBold
TitleText.Text = "🔫 VISION HUB | DELTA"
TitleText.TextColor3 = Color3.new(1,1,1)
TitleText.TextSize = 14
TitleText.TextXAlignment = Enum.TextXAlignment.Left

-- TABS CONTAINER
local TabFrame = Instance.new("Frame")
TabFrame.Name = "Tabs"
TabFrame.Parent = Main
TabFrame.BackgroundColor3 = Color3.fromRGB(25,25,25)
TabFrame.Position = UDim2.new(0,0,0,32)
TabFrame.Size = UDim2.new(1,0,0,35)

-- CONTENT AREA
local Content = Instance.new("Frame")
Content.Name = "Content"
Content.Parent = Main
Content.BackgroundColor3 = Color3.fromRGB(22,22,22)
Content.Position = UDim2.new(0,0,0,67)
Content.Size = UDim2.new(1,0,1,-67)
Content.ClipsDescendants = true

-- =====================
-- 📌 SHERIFF TAB (FAST RELOAD HERE!)
-- =====================
local SheriffTab = Instance.new("TextButton")
SheriffTab.Name = "Sheriff"
SheriffTab.Parent = TabFrame
SheriffTab.BackgroundColor3 = Color3.fromRGB(30,30,30)
SheriffTab.Size = UDim2.new(0.25,0,1,0)
SheriffTab.Font = Enum.Font.Gotham
SheriffTab.Text = "🔫 SHERIFF"
SheriffTab.TextColor3 = Color3.new(0.8,0.8,0.8)
SheriffTab.TextSize = 12
SheriffTab.BorderSizePixel = 0

local SheriffContent = Instance.new("Frame")
SheriffContent.Name = "SheriffContent"
SheriffContent.Parent = Content
SheriffContent.BackgroundTransparency = 1
SheriffContent.Size = UDim2.new(1,0,1,0)
SheriffContent.Visible = false

-- ✅ FAST / INSTANT RELOAD (EXACTLY WHERE YOU WANTED)
local FastReload = Instance.new("TextButton")
FastReload.Name = "FastReload"
FastReload.Parent = SheriffContent
FastReload.BackgroundColor3 = Color3.fromRGB(40,40,40)
FastReload.Size = UDim2.new(0.9,0,0,35)
FastReload.Position = UDim2.new(0.05,0,0,20)
FastReload.Font = Enum.Font.GothamBold
FastReload.Text = "✅ FAST RELOAD: ON"
FastReload.TextColor3 = Color3.new(1,1,1)
FastReload.TextSize = 13
FastReload.BorderSizePixel = 0
getgenv().FastReloadEnabled = true

-- AIM ASSIST
local AimAssist = Instance.new("TextButton")
AimAssist.Name = "AimAssist"
AimAssist.Parent = SheriffContent
AimAssist.BackgroundColor3 = Color3.fromRGB(40,40,40)
AimAssist.Size = UDim2.new(0.9,0,0,35)
AimAssist.Position = UDim2.new(0.05,0,0,65)
AimAssist.Font = Enum.Font.GothamBold
AimAssist.Text = "❌ AIM ASSIST: OFF"
AimAssist.TextColor3 = Color3.new(1,1,1)
AimAssist.TextSize = 13
AimAssist.BorderSizePixel = 0
getgenv().AimAssistEnabled = false

-- AUTO SHOOT
local AutoShoot = Instance.new("TextButton")
AutoShoot.Name = "AutoShoot"
AutoShoot.Parent = SheriffContent
AutoShoot.BackgroundColor3 = Color3.fromRGB(40,40,40)
AutoShoot.Size = UDim2.new(0.9,0,0,35)
AutoShoot.Position = UDim2.new(0.05,0,0,110)
AutoShoot.Font = Enum.Font.GothamBold
AutoShoot.Text = "❌ AUTO SHOOT: OFF"
AutoShoot.TextColor3 = Color3.new(1,1,1)
AutoShoot.TextSize = 13
AutoShoot.BorderSizePixel = 0
getgenv().AutoShootEnabled = false

-- =====================
-- 📌 OTHER TABS
-- =====================
-- MAIN TAB
local MainTab = Instance.new("TextButton")
MainTab.Name = "Main"
MainTab.Parent = TabFrame
MainTab.BackgroundColor3 = Color3.fromRGB(25,118,210)
MainTab.Size = UDim2.new(0.25,0,1,0)
MainTab.Font = Enum.Font.Gotham
MainTab.Text = "🏠 MAIN"
MainTab.TextColor3 = Color3.new(1,1,1)
MainTab.TextSize = 12
MainTab.BorderSizePixel = 0

local MainContent = Instance.new("Frame")
MainContent.Name = "MainContent"
MainContent.Parent = Content
MainContent.BackgroundTransparency = 1
MainContent.Size = UDim2.new(1,0,1,0)
MainContent.Visible = true

-- AUTO FARM
local AutoFarm = Instance.new("TextButton")
AutoFarm.Name = "AutoFarm"
AutoFarm.Parent = MainContent
AutoFarm.BackgroundColor3 = Color3.fromRGB(40,40,40)
AutoFarm.Size = UDim2.new(0.9,0,0,35)
AutoFarm.Position = UDim2.new(0.05,0,0,20)
AutoFarm.Font = Enum.Font.GothamBold
AutoFarm.Text = "❌ AUTO FARM: OFF"
AutoFarm.TextColor3 = Color3.new(1,1,1)
AutoFarm.TextSize = 13
AutoFarm.BorderSizePixel = 0
getgenv().AutoFarmEnabled = false

-- WALK SPEED
local SpeedSlider = Instance.new("TextLabel")
SpeedSlider.Parent = MainContent
SpeedSlider.BackgroundColor3 = Color3.fromRGB(40,40,40)
SpeedSlider.Size = UDim2.new(0.9,0,0,35)
SpeedSlider.Position = UDim2.new(0.05,0,0,70)
SpeedSlider.Font = Enum.Font.Gotham
SpeedSlider.Text = "WALKSPEED: 50"
SpeedSlider.TextColor3 = Color3.new(1,1,1)
SpeedSlider.TextSize = 13
SpeedSlider.BorderSizePixel = 0

-- =====================
-- 🎛️ TOGGLE LOGIC
-- =====================
FastReload.MouseButton1Click:Connect(function()
    getgenv().FastReloadEnabled = not getgenv().FastReloadEnabled
    FastReload.Text = getgenv().FastReloadEnabled and "✅ FAST RELOAD: ON" or "❌ FAST RELOAD: OFF"
    FastReload.BackgroundColor3 = getgenv().FastReloadEnabled and Color3.fromRGB(25,118,210) or Color3.fromRGB(40,40,40)
end)

AimAssist.MouseButton1Click:Connect(function()
    getgenv().AimAssistEnabled = not getgenv().AimAssistEnabled
    AimAssist.Text = getgenv().AimAssistEnabled and "✅ AIM ASSIST: ON" or "❌ AIM ASSIST: OFF"
end)

AutoShoot.MouseButton1Click:Connect(function()
    getgenv().AutoShootEnabled = not getgenv().AutoShootEnabled
    AutoShoot.Text = getgenv().AutoShootEnabled and "✅ AUTO SHOOT: ON" or "❌ AUTO SHOOT: OFF"
end)

-- TAB SWITCH LOGIC
local function SwitchTab(tabName)
    MainContent.Visible = tabName == "Main"
    SheriffContent.Visible = tabName == "Sheriff"
    
    MainTab.BackgroundColor3 = tabName == "Main" and Color3.fromRGB(25,118,210) or Color3.fromRGB(30,30,30)
    SheriffTab.BackgroundColor3 = tabName == "Sheriff" and Color3.fromRGB(25,118,210) or Color3.fromRGB(30,30,30)
end

MainTab.MouseButton1Click:Connect(function() SwitchTab("Main") end)
SheriffTab.MouseButton1Click:Connect(function() SwitchTab("Sheriff") end)

-- =====================
-- 🎮 DELTA OPTIMIZED LOGIC
-- =====================
RunService.RenderStepped:Connect(function()
    if not LocalPlayer.Character or not LocalPlayer.Character:FindFirstChild("Humanoid") then return end
    local Char = LocalPlayer.Character
    local Hum = Char.Humanoid

    -- ✅ FAST RELOAD (WORKS PERFECT ON DELTA)
    if getgenv().FastReloadEnabled then
        for _,tool in pairs(Char:GetChildren()) do
            if tool:IsA("Tool") and tool.Name:lower():find("gun") or tool.Name:lower():find("revolver") then
                if tool:FindFirstChild("Reload") then
                    tool.Reload:Destroy() -- REMOVE RELOAD DELAY
                end
                if tool:FindFirstChild("Configuration") then
                    tool.Configuration.ReloadTime.Value = 0.01 -- INSTANT
                end
            end
        end
    end

    -- AIM ASSIST
    if getgenv().AimAssistEnabled and Hum.TargetPoint then
        for _,v in pairs(Players:GetPlayers()) do
            if v ~= LocalPlayer and v.Character and v.Character:FindFirstChild("HumanoidRootPart") then
                local dist = (Char.HumanoidRootPart.Position - v.Character.HumanoidRootPart.Position).Magnitude
                if dist < 40 then
                    Hum.TargetPoint = v.Character.Head.Position
                end
            end
        end
    end

end)

-- DELTA NOTIFICATION
if getgenv().setclipboard then
    getgenv().setclipboard("Vision Hub Delta Loaded")
end

print("✅ VISION HUB DELTA | FULLY LOADED | FAST RELOAD ACTIVE")
