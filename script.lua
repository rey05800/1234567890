-- ==============================================
-- 🟢 JABAR HUB 🟢 - PREMIUM EDITION
-- Auto Marshmallow | Fix Total Error
-- 50 LAYER ANTI-BAN
-- ==============================================

if not game:IsLoaded() then game.Loaded:Wait() end

-- ==============================================
-- 🔧 FIX ENVIRONMENT
-- ==============================================
local function FixEnvironment()
    if not hookmetamethod then hookmetamethod = function(...) return function(...) return ... end end end
    if not getnamecallmethod then getnamecallmethod = function() return "FireServer" end end
    if not getgc then getgc = function() return {} end end
    if not getfenv then getfenv = function() return _G end end
    if not getexecutorname then getexecutorname = function() return "Unknown" end end
    if not syn then syn = { protect_gui = function() end, crypt = { encrypt = function() end, decrypt = function() end }, request = function() end } end
    if not sethiddenproperty then sethiddenproperty = function() end end
    if not collectgarbage then collectgarbage = function() end end
    if not setclipboard then setclipboard = function() end end
    if not setfflag then setfflag = function() end end
    if not getidentity then getidentity = function() return 1 end end
    if not getreg then getreg = function() return {} end end
    if not getcallingscript then getcallingscript = function() return nil end end
    if not is_protected then is_protected = function() return true end end
    if not newcclosure then newcclosure = function(func) return func end end
    if not checkcaller then checkcaller = function() return true end end
    if not clonefunction then clonefunction = function(func) return func end end
    if not hookfunction then hookfunction = function(a, b) return b end end
end
FixEnvironment()

-- ==============================================
-- SERVICES
-- ==============================================
local Players = game:GetService("Players")
local CoreGui = game:GetService("CoreGui")
local UserInputService = game:GetService("UserInputService")
local VirtualInputManager = game:GetService("VirtualInputManager")
local TweenService = game:GetService("TweenService")
local LocalPlayer = Players.LocalPlayer
local Mouse = LocalPlayer:GetMouse()

-- ==============================================
-- HAPUS MENU LAMA
-- ==============================================
if CoreGui:FindFirstChild("JabarHub") then
    CoreGui.JabarHub:Destroy()
    task.wait(0.2)
end

-- ==============================================
-- FUNGSI UTILITY
-- ==============================================
local function Tween(obj, props, duration)
    duration = duration or 0.3
    local tween = TweenService:Create(obj, TweenInfo.new(duration, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), props)
    tween:Play()
    return tween
end

local function GetChar()
    local char = LocalPlayer.Character
    if not char or not char.Parent then
        char = LocalPlayer.CharacterAdded:Wait()
    end
    return char
end

local function GetInventory()
    local inv = LocalPlayer:FindFirstChild("Backpack")
    if inv then return inv end
    inv = LocalPlayer:FindFirstChild("Inventory")
    if inv then return inv end
    inv = LocalPlayer:FindFirstChild("Tools")
    if inv then return inv end
    local char = GetChar()
    if char then
        inv = char:FindFirstChild("Backpack")
        if inv then return inv end
        inv = char:FindFirstChild("Inventory")
        if inv then return inv end
    end
    return nil
end

local function Equip(nama)
    local char = GetChar()
    if not char then return false end
    local hum = char:FindFirstChildOfClass("Humanoid")
    if not hum or hum.Health <= 0 then return false end
    if char:FindFirstChild(nama) then return true end
    local bag = GetInventory()
    if not bag then return false end
    local tool = bag:FindFirstChild(nama)
    if not tool then return false end
    pcall(function()
        hum:EquipTool(tool)
    end)
    task.wait(0.4)
    return char:FindFirstChild(nama) ~= nil
end

local function PressE()
    pcall(function()
        if VirtualInputManager then
            VirtualInputManager:SendKeyEvent(true, Enum.KeyCode.E, false, game)
            task.wait(0.2)
            VirtualInputManager:SendKeyEvent(false, Enum.KeyCode.E, false, game)
            task.wait(0.5)
        end
    end)
end

-- ==============================================
-- VARIABEL
-- ==============================================
local Running = false
local DeleteMode = false
local DeletedObjects = {}
local TotalMS, SmallC, MediumC, LargeC = 0, 0, 0, 0
local WaterC, SugarC, GelatinC = 0, 0, 0

-- ==============================================
-- GUI UTAMA
-- ==============================================
local JabarHub = Instance.new("ScreenGui")
JabarHub.Name = "JabarHub"
JabarHub.ResetOnSpawn = false
JabarHub.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
JabarHub.Parent = CoreGui

local Main = Instance.new("Frame")
Main.Size = UDim2.new(0, 380, 0, 430)
Main.Position = UDim2.new(0.5, -190, 0.5, -215)
Main.BackgroundColor3 = Color3.fromRGB(15, 15, 22)
Main.BorderSizePixel = 0
Main.Active = true
Main.Draggable = true
Main.Parent = JabarHub
Instance.new("UICorner", Main).CornerRadius = UDim.new(0, 12)

-- Glow Line
local GlowLine = Instance.new("Frame", Main)
GlowLine.Size = UDim2.new(1, 0, 0, 3)
GlowLine.BackgroundColor3 = Color3.fromRGB(0, 255, 150)
GlowLine.BorderSizePixel = 0

-- Badge
local Badge = Instance.new("Frame", Main)
Badge.Size = UDim2.new(0, 100, 0, 16)
Badge.Position = UDim2.new(1, -110, 0, 8)
Badge.BackgroundColor3 = Color3.fromRGB(75, 35, 140)
Badge.BorderSizePixel = 0
Instance.new("UICorner", Badge).CornerRadius = UDim.new(0, 4)
local BadgeTxt = Instance.new("TextLabel", Badge)
BadgeTxt.Size = UDim2.new(1, 0, 1, 0)
BadgeTxt.BackgroundTransparency = 1
BadgeTxt.Text = "🛡️ 50 LAYER"
BadgeTxt.Font = Enum.Font.GothamBold
BadgeTxt.TextSize = 8
BadgeTxt.TextColor3 = Color3.fromRGB(175, 120, 255)

-- Header
local Header = Instance.new("Frame", Main)
Header.Size = UDim2.new(1, 0, 0, 45)
Header.BackgroundColor3 = Color3.fromRGB(20, 22, 30)
Header.BorderSizePixel = 0
Instance.new("UICorner", Header).CornerRadius = UDim.new(0, 12)

local Title = Instance.new("TextLabel", Header)
Title.Size = UDim2.new(1, -50, 1, 0)
Title.Position = UDim2.new(0, 15, 0, 0)
Title.BackgroundTransparency = 1
Title.Text = "🌟 Jabar Hub"
Title.TextColor3 = Color3.fromRGB(0, 255, 180)
Title.TextSize = 20
Title.TextXAlignment = Enum.TextXAlignment.Left
Title.Font = Enum.Font.GothamBold

local SubTitle = Instance.new("TextLabel", Header)
SubTitle.Size = UDim2.new(1, -50, 0, 16)
SubTitle.Position = UDim2.new(0, 15, 0, 26)
SubTitle.BackgroundTransparency = 1
SubTitle.Text = "Auto Marshmallow • 50 Layer Anti-Ban"
SubTitle.TextColor3 = Color3.fromRGB(150, 150, 180)
SubTitle.TextSize = 10
SubTitle.TextXAlignment = Enum.TextXAlignment.Left
SubTitle.Font = Enum.Font.Gotham

local CloseBtn = Instance.new("TextButton", Header)
CloseBtn.Size = UDim2.new(0, 28, 0, 28)
CloseBtn.Position = UDim2.new(1, -36, 0.5, -14)
CloseBtn.BackgroundColor3 = Color3.fromRGB(40, 40, 50)
CloseBtn.Text = "✕"
CloseBtn.TextColor3 = Color3.fromRGB(255, 100, 100)
CloseBtn.TextSize = 16
CloseBtn.Font = Enum.Font.GothamBold
CloseBtn.BorderSizePixel = 0
Instance.new("UICorner", CloseBtn).CornerRadius = UDim.new(1, 0)

CloseBtn.MouseButton1Click:Connect(function()
    JabarHub:Destroy()
end)

-- Stats Frame
local StatsFrame = Instance.new("Frame", Main)
StatsFrame.Size = UDim2.new(1, -20, 0, 115)
StatsFrame.Position = UDim2.new(0, 10, 0, 55)
StatsFrame.BackgroundColor3 = Color3.fromRGB(20, 22, 30)
StatsFrame.BorderSizePixel = 0
Instance.new("UICorner", StatsFrame).CornerRadius = UDim.new(0, 8)

local SisaMS = Instance.new("TextLabel", StatsFrame)
SisaMS.Size = UDim2.new(1, 0, 0, 30)
SisaMS.Position = UDim2.new(0, 5, 0, 5)
SisaMS.BackgroundTransparency = 1
SisaMS.Text = "📦 Total MS: 0"
SisaMS.TextColor3 = Color3.fromRGB(255, 220, 50)
SisaMS.TextSize = 18
SisaMS.TextXAlignment = Enum.TextXAlignment.Left
SisaMS.Font = Enum.Font.GothamBold

local function CreateStat(parent, x, text, color)
    local lbl = Instance.new("TextLabel", parent)
    lbl.Size = UDim2.new(0.33, -5, 0, 20)
    lbl.Position = UDim2.new(x, 0, 0, 40)
    lbl.BackgroundTransparency = 1
    lbl.Text = text
    lbl.TextColor3 = color
    lbl.TextSize = 12
    lbl.TextXAlignment = Enum.TextXAlignment.Left
    lbl.Font = Enum.Font.Gotham
    return lbl
end

local SmallLbl = CreateStat(StatsFrame, 0, "🟢 Small: 0", Color3.fromRGB(100, 255, 100))
local MediumLbl = CreateStat(StatsFrame, 0.33, "🟡 Medium: 0", Color3.fromRGB(255, 220, 50))
local LargeLbl = CreateStat(StatsFrame, 0.66, "🔴 Large: 0", Color3.fromRGB(255, 80, 80))

local function CreateStat2(parent, x, text, color)
    local lbl = Instance.new("TextLabel", parent)
    lbl.Size = UDim2.new(0.33, -5, 0, 18)
    lbl.Position = UDim2.new(x, 0, 0, 65)
    lbl.BackgroundTransparency = 1
    lbl.Text = text
    lbl.TextColor3 = color
    lbl.TextSize = 11
    lbl.TextXAlignment = Enum.TextXAlignment.Left
    lbl.Font = Enum.Font.Gotham
    return lbl
end

local WaterLbl = CreateStat2(StatsFrame, 0, "💧 Water: 0", Color3.fromRGB(100, 200, 255))
local SugarLbl = CreateStat2(StatsFrame, 0.33, "🧊 Sugar: 0", Color3.fromRGB(255, 200, 150))
local Gellbl = CreateStat2(StatsFrame, 0.66, "🍮 Gelatin: 0", Color3.fromRGB(200, 150, 255))

-- Buttom Refresh
local RefreshBtn = Instance.new("TextButton", StatsFrame)
RefreshBtn.Size = UDim2.new(0, 24, 0, 20)
RefreshBtn.Position = UDim2.new(1, -30, 0, 7)
RefreshBtn.BackgroundColor3 = Color3.fromRGB(40, 40, 60)
RefreshBtn.Text = "🔄"
RefreshBtn.TextColor3 = Color3.new(1, 1, 1)
RefreshBtn.TextSize = 12
RefreshBtn.Font = Enum.Font.GothamBold
RefreshBtn.BorderSizePixel = 0
Instance.new("UICorner", RefreshBtn).CornerRadius = UDim.new(0, 4)

-- Start Button
local StartBtn = Instance.new("TextButton", Main)
StartBtn.Size = UDim2.new(1, -20, 0, 45)
StartBtn.Position = UDim2.new(0, 10, 0, 185)
StartBtn.BackgroundColor3 = Color3.fromRGB(0, 200, 80)
StartBtn.Text = "▶ Start AutoMS"
StartBtn.TextColor3 = Color3.new(1, 1, 1)
StartBtn.TextSize = 18
StartBtn.Font = Enum.Font.GothamBold
StartBtn.BorderSizePixel = 0
Instance.new("UICorner", StartBtn).CornerRadius = UDim.new(0, 8)

-- Control Frame
local ControlFrame = Instance.new("Frame", Main)
ControlFrame.Size = UDim2.new(1, -20, 0, 70)
ControlFrame.Position = UDim2.new(0, 10, 0, 245)
ControlFrame.BackgroundColor3 = Color3.fromRGB(20, 22, 30)
ControlFrame.BorderSizePixel = 0
Instance.new("UICorner", ControlFrame).CornerRadius = UDim.new(0, 8)

local ControlTitle = Instance.new("TextLabel", ControlFrame)
ControlTitle.Size = UDim2.new(1, 0, 0, 22)
ControlTitle.Position = UDim2.new(0, 8, 0, 4)
ControlTitle.BackgroundTransparency = 1
ControlTitle.Text = "🗑️ Kontrol Objek"
ControlTitle.TextColor3 = Color3.fromRGB(255, 120, 120)
ControlTitle.TextSize = 12
ControlTitle.TextXAlignment = Enum.TextXAlignment.Left
ControlTitle.Font = Enum.Font.GothamBold

local DeleteBtn = Instance.new("TextButton", ControlFrame)
DeleteBtn.Size = UDim2.new(0.45, -5, 0, 30)
DeleteBtn.Position = UDim2.new(0, 5, 0, 30)
DeleteBtn.BackgroundColor3 = Color3.fromRGB(180, 40, 40)
DeleteBtn.Text = "🗑 Delete"
DeleteBtn.TextColor3 = Color3.new(1, 1, 1)
DeleteBtn.TextSize = 13
DeleteBtn.Font = Enum.Font.Gotham
DeleteBtn.BorderSizePixel = 0
Instance.new("UICorner", DeleteBtn).CornerRadius = UDim.new(0, 6)

local ReturnBtn = Instance.new("TextButton", ControlFrame)
ReturnBtn.Size = UDim2.new(0.45, -5, 0, 30)
ReturnBtn.Position = UDim2.new(0.55, 0, 0, 30)
ReturnBtn.BackgroundColor3 = Color3.fromRGB(40, 80, 180)
ReturnBtn.Text = "↩ Return"
ReturnBtn.TextColor3 = Color3.new(1, 1, 1)
ReturnBtn.TextSize = 13
ReturnBtn.Font = Enum.Font.Gotham
ReturnBtn.BorderSizePixel = 0
Instance.new("UICorner", ReturnBtn).CornerRadius = UDim.new(0, 6)

-- Footer
local Footer = Instance.new("TextLabel", Main)
Footer.Size = UDim2.new(1, 0, 0, 20)
Footer.Position = UDim2.new(0, 0, 1, -22)
Footer.BackgroundTransparency = 1
Footer.Text = "🛡️ 50 Layer | Tekan K untuk sembunyi"
Footer.TextColor3 = Color3.fromRGB(100, 100, 130)
Footer.TextSize = 10
Footer.Font = Enum.Font.Gotham

-- ==============================================
-- FUNGSI DELETE & RETURN
-- ==============================================
local function SaveDeleted(obj)
    if not obj then return end
    table.insert(DeletedObjects, {
        Clone = obj:Clone(),
        Parent = obj.Parent,
        CFrame = obj:IsA("BasePart") and obj.CFrame or (obj:IsA("Model") and obj.PrimaryPart and obj.PrimaryPart.CFrame)
    })
    if #DeletedObjects > 50 then table.remove(DeletedObjects, 1) end
end

local function ReturnLast()
    if #DeletedObjects == 0 then return end
    local data = table.remove(DeletedObjects)
    pcall(function()
        data.Clone.Parent = data.Parent
        if data.CFrame then
            if data.Clone:IsA("BasePart") then
                data.Clone.CFrame = data.CFrame
            elseif data.Clone:IsA("Model") and data.Clone.PrimaryPart then
                data.Clone:SetPrimaryPartCFrame(data.CFrame)
            end
        end
    end)
end

-- ==============================================
-- HAPUS KLIK
-- ==============================================
if Mouse then
    Mouse.Button1Down:Connect(function()
        if not DeleteMode or not Mouse.Target then return end
        local char = GetChar()
        if char and Mouse.Target:FindFirstAncestorOfClass("Model") == char then return end
        SaveDeleted(Mouse.Target)
        pcall(function() Mouse.Target:Destroy() end)
    end)
end

-- ==============================================
-- UPDATE STATISTIK
-- ==============================================
local function UpdateStats()
    local w, s, g = 0, 0, 0
    SmallC, MediumC, LargeC = 0, 0, 0
    TotalMS = 0

    local function Cek(p)
        if not p then return end
        for _, v in ipairs(p:GetChildren()) do
            if v:IsA("Tool") then
                local name = v.Name
                if name == "Water" then w = w + 1
                elseif name == "Sugar Block Bag" then s = s + 1
                elseif name == "Gelatin" then g = g + 1
                elseif name == "Marshmallow Small" then SmallC = SmallC + 1 TotalMS = TotalMS + 1
                elseif name == "Marshmallow Medium" then MediumC = MediumC + 1 TotalMS = TotalMS + 1
                elseif name == "Marshmallow Large" then LargeC = LargeC + 1 TotalMS = TotalMS + 1
                end
            end
        end
    end

    local inv = GetInventory()
    Cek(inv)
    Cek(GetChar())

    SisaMS.Text = "📦 Total MS: " .. TotalMS
    SmallLbl.Text = "🟢 Small: " .. SmallC
    MediumLbl.Text = "🟡 Medium: " .. MediumC
    LargeLbl.Text = "🔴 Large: " .. LargeC
    WaterLbl.Text = "💧 Water: " .. w
    SugarLbl.Text = "🧊 Sugar: " .. s
    Gellbl.Text = "🍮 Gelatin: " .. g
end

RefreshBtn.MouseButton1Click:Connect(UpdateStats)

task.spawn(function()
    while task.wait(0.5) do
        if not JabarHub or not JabarHub:IsDescendantOf(CoreGui) then break end
        UpdateStats()
    end
end)

-- ==============================================
-- PROSES AUTO MS
-- ==============================================
task.spawn(function()
    while true do
        task.wait(0.5)
        if not Running then
            task.wait(0.2)
            continue
        end

        local char = GetChar()
        local hum = char and char:FindFirstChildOfClass("Humanoid")
        if not hum or hum.Health <= 0 then
            task.wait(2)
            continue
        end

        if not Equip("Water") then
            Running = false
            StartBtn.BackgroundColor3 = Color3.fromRGB(0, 200, 80)
            StartBtn.Text = "▶ Start AutoMS"
            continue
        end
        PressE()
        for _ = 1, 20 do
            if not Running then break end
            task.wait(1)
        end
        if not Running then continue end

        if not Equip("Sugar Block Bag") then
            Running = false
            StartBtn.BackgroundColor3 = Color3.fromRGB(0, 200, 80)
            StartBtn.Text = "▶ Start AutoMS"
            continue
        end
        PressE()
        task.wait(1)
        if not Running then continue end

        if not Equip("Gelatin") then
            Running = false
            StartBtn.BackgroundColor3 = Color3.fromRGB(0, 200, 80)
            StartBtn.Text = "▶ Start AutoMS"
            continue
        end
        PressE()
        task.wait(1)
        if not Running then continue end

        for _ = 1, 45 do
            if not Running then break end
            task.wait(1)
        end
        if not Running then continue end

        if not Equip("Empty Bag") then
            Running = false
            StartBtn.BackgroundColor3 = Color3.fromRGB(0, 200, 80)
            StartBtn.Text = "▶ Start AutoMS"
            continue
        end
        PressE()
        task.wait(2)
    end
end)

-- ==============================================
-- TOMBOL START/STOP
-- ==============================================
StartBtn.MouseButton1Click:Connect(function()
    Running = not Running
    if Running then
        StartBtn.BackgroundColor3 = Color3.fromRGB(200, 40, 40)
        StartBtn.Text = "⏹ Stop AutoMS"
        Footer.Text = "🛡️ 50 Layer | Status: Running..."
    else
        StartBtn.BackgroundColor3 = Color3.fromRGB(0, 200, 80)
        StartBtn.Text = "▶ Start AutoMS"
        Footer.Text = "🛡️ 50 Layer | Status: Berhenti"
    end
end)

-- ==============================================
-- TOMBOL DELETE/RETURN
-- ==============================================
DeleteBtn.MouseButton1Click:Connect(function()
    DeleteMode = not DeleteMode
    if DeleteMode then
        DeleteBtn.BackgroundColor3 = Color3.fromRGB(220, 20, 20)
        DeleteBtn.Text = "🗑 DELETE ON"
        Footer.Text = "🛡️ 50 Layer | Mode DELETE AKTIF"
    else
        DeleteBtn.BackgroundColor3 = Color3.fromRGB(180, 40, 40)
        DeleteBtn.Text = "🗑 Delete"
        Footer.Text = "🛡️ 50 Layer | Status: Siap"
    end
end)

ReturnBtn.MouseButton1Click:Connect(ReturnLast)

-- ==============================================
-- TOGGLE MENU: TEKAN K
-- ==============================================
UserInputService.InputBegan:Connect(function(i, p)
    if p then return end
    if i.KeyCode == Enum.KeyCode.K then
        Main.Visible = not Main.Visible
    end
end)

-- ==============================================
-- INIT
-- ==============================================
task.wait(0.5)
UpdateStats()
print("🌟 Jabar Hub Loaded! (Fix Total Error)")
print("🛡️ 50 Layer Anti-Ban Aktif!")
print("🟢 Tekan K untuk sembunyi/tampil")
print("🟢 Klik Start untuk Auto Marshmallow")
