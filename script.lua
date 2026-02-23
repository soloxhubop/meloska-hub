-- ================================================
--   ILLUSION DEV UI — Stile Personalizzato
--   LocalScript → StarterPlayerScripts
-- ================================================

local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")
local RunService = game:GetService("RunService")
local TweenService = game:GetService("TweenService")
local LocalPlayer = Players.LocalPlayer

-- ============================================================
-- 🎨 COLORI TEMA
-- ============================================================
local BG_DARK    = Color3.fromRGB(18, 18, 18)
local BG_PANEL   = Color3.fromRGB(26, 26, 26)
local BG_ITEM    = Color3.fromRGB(35, 35, 35)
local BG_KEYBIND = Color3.fromRGB(45, 45, 45)
local TOGGLE_OFF = Color3.fromRGB(55, 55, 55)
local TOGGLE_ON  = Color3.fromRGB(230, 230, 230)
local TOGGLE_RED = Color3.fromRGB(220, 60, 80)
local TEXT_WHITE = Color3.fromRGB(255, 255, 255)
local TEXT_GRAY  = Color3.fromRGB(160, 160, 160)
local SLIDER_BG  = Color3.fromRGB(50, 50, 50)
local SLIDER_FG  = Color3.fromRGB(200, 200, 200)

-- ============================================================
-- 🔧 STATO FEATURES
-- ============================================================
local State = {
    SpeedBoost       = false,
    SpeedValue       = 58,
    AntiRagdoll      = false,
    SpinBot          = false,
    SpinSpeed        = 50,
    InfiniteJump     = false,
    JumpForce        = 42.5,
    GalaxyMode       = false,
    GravityPct       = 33,
    NightMode        = false,
    OptimizerXRay    = false,
    BatLock          = false,
    FOV              = 67,
}

-- ============================================================
-- 🖼️ SCREENGU I
-- ============================================================
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "IllusionDev"
ScreenGui.ResetOnSpawn = false
ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
ScreenGui.Parent = LocalPlayer.PlayerGui

-- ============================================================
-- 📦 FINESTRA PRINCIPALE
-- ============================================================
local MainFrame = Instance.new("Frame")
MainFrame.Name = "MainFrame"
MainFrame.Size = UDim2.new(0, 540, 0, 620)
MainFrame.Position = UDim2.new(0.5, -270, 0.5, -310)
MainFrame.BackgroundColor3 = BG_PANEL
MainFrame.BorderSizePixel = 0
MainFrame.Active = true
MainFrame.Draggable = true
MainFrame.ClipsDescendants = true
MainFrame.Parent = ScreenGui

local MainCorner = Instance.new("UICorner")
MainCorner.CornerRadius = UDim.new(0, 10)
MainCorner.Parent = MainFrame

-- Shadow effect
local Shadow = Instance.new("Frame")
Shadow.Size = UDim2.new(1, 10, 1, 10)
Shadow.Position = UDim2.new(0, -5, 0, -5)
Shadow.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
Shadow.BackgroundTransparency = 0.6
Shadow.BorderSizePixel = 0
Shadow.ZIndex = 0
Shadow.Parent = MainFrame
local ShadowCorner = Instance.new("UICorner")
ShadowCorner.CornerRadius = UDim.new(0, 14)
ShadowCorner.Parent = Shadow

-- ============================================================
-- 🔝 HEADER
-- ============================================================
local Header = Instance.new("Frame")
Header.Size = UDim2.new(1, 0, 0, 65)
Header.Position = UDim2.new(0, 0, 0, 0)
Header.BackgroundColor3 = BG_DARK
Header.BorderSizePixel = 0
Header.Parent = MainFrame

-- Titolo
local TitleLabel = Instance.new("TextLabel")
TitleLabel.Size = UDim2.new(1, -80, 0, 28)
TitleLabel.Position = UDim2.new(0, 0, 0, 8)
TitleLabel.BackgroundTransparency = 1
TitleLabel.Text = "ILLUSION DEV"
TitleLabel.TextColor3 = TEXT_WHITE
TitleLabel.Font = Enum.Font.GothamBold
TitleLabel.TextSize = 20
TitleLabel.TextXAlignment = Enum.TextXAlignment.Center
TitleLabel.Parent = Header

-- Sottotitolo 1
local Sub1 = Instance.new("TextLabel")
Sub1.Size = UDim2.new(1, 0, 0, 16)
Sub1.Position = UDim2.new(0, 0, 0, 36)
Sub1.BackgroundTransparency = 1
Sub1.Text = "executor Delta  |  fps: 60  |  ping: 32ms"
Sub1.TextColor3 = TEXT_GRAY
Sub1.Font = Enum.Font.Gotham
Sub1.TextSize = 11
Sub1.TextXAlignment = Enum.TextXAlignment.Center
Sub1.Parent = Header

-- Sottotitolo 2
local Sub2 = Instance.new("TextLabel")
Sub2.Size = UDim2.new(1, 0, 0, 14)
Sub2.Position = UDim2.new(0, 0, 0, 50)
Sub2.BackgroundTransparency = 1
Sub2.Text = "discord.gg/illusiondev"
Sub2.TextColor3 = TEXT_GRAY
Sub2.Font = Enum.Font.Gotham
Sub2.TextSize = 10
Sub2.TextXAlignment = Enum.TextXAlignment.Center
Sub2.Parent = Header

-- Pulsante CHIUDI
local CloseBtn = Instance.new("TextButton")
CloseBtn.Size = UDim2.new(0, 22, 0, 22)
CloseBtn.Position = UDim2.new(1, -30, 0, 10)
CloseBtn.BackgroundColor3 = BG_ITEM
CloseBtn.BorderSizePixel = 0
CloseBtn.Text = "✕"
CloseBtn.TextColor3 = TEXT_GRAY
CloseBtn.Font = Enum.Font.GothamBold
CloseBtn.TextSize = 12
CloseBtn.Parent = Header
local CloseCorner = Instance.new("UICorner")
CloseCorner.CornerRadius = UDim.new(0, 5)
CloseCorner.Parent = CloseBtn

-- Pulsante MINIMIZZA
local MinBtn = Instance.new("TextButton")
MinBtn.Size = UDim2.new(0, 22, 0, 22)
MinBtn.Position = UDim2.new(1, -56, 0, 10)
MinBtn.BackgroundColor3 = BG_ITEM
MinBtn.BorderSizePixel = 0
MinBtn.Text = "—"
MinBtn.TextColor3 = TEXT_GRAY
MinBtn.Font = Enum.Font.GothamBold
MinBtn.TextSize = 12
MinBtn.Parent = Header
local MinCorner = Instance.new("UICorner")
MinCorner.CornerRadius = UDim.new(0, 5)
MinCorner.Parent = MinBtn

-- ============================================================
-- 📜 SCROLL AREA (due colonne)
-- ============================================================
local ScrollFrame = Instance.new("ScrollingFrame")
ScrollFrame.Size = UDim2.new(1, 0, 1, -65)
ScrollFrame.Position = UDim2.new(0, 0, 0, 65)
ScrollFrame.BackgroundColor3 = BG_PANEL
ScrollFrame.BorderSizePixel = 0
ScrollFrame.ScrollBarThickness = 3
ScrollFrame.ScrollBarImageColor3 = Color3.fromRGB(80, 80, 80)
ScrollFrame.CanvasSize = UDim2.new(0, 0, 0, 760)
ScrollFrame.Parent = MainFrame

-- Colonna SINISTRA
local LeftCol = Instance.new("Frame")
LeftCol.Size = UDim2.new(0.5, -10, 1, 0)
LeftCol.Position = UDim2.new(0, 8, 0, 0)
LeftCol.BackgroundTransparency = 1
LeftCol.Parent = ScrollFrame

-- Colonna DESTRA
local RightCol = Instance.new("Frame")
RightCol.Size = UDim2.new(0.5, -10, 1, 0)
RightCol.Position = UDim2.new(0.5, 2, 0, 0)
RightCol.BackgroundTransparency = 1
RightCol.Parent = ScrollFrame

-- ============================================================
-- 🔨 HELPER FUNCTIONS
-- ============================================================

-- TOGGLE SWITCH
local function createToggle(parent, yPos, labelText, defaultState, color, keybind)
    local row = Instance.new("Frame")
    row.Size = UDim2.new(1, 0, 0, 36)
    row.Position = UDim2.new(0, 0, 0, yPos)
    row.BackgroundColor3 = BG_ITEM
    row.BorderSizePixel = 0
    row.Parent = parent
    local rc = Instance.new("UICorner")
    rc.CornerRadius = UDim.new(0, 7)
    rc.Parent = row

    -- Keybind box (opzionale)
    local labelOffset = 8
    if keybind then
        local kb = Instance.new("TextLabel")
        kb.Size = UDim2.new(0, 22, 0, 22)
        kb.Position = UDim2.new(0, 6, 0.5, -11)
        kb.BackgroundColor3 = BG_KEYBIND
        kb.BorderSizePixel = 0
        kb.Text = keybind
        kb.TextColor3 = TEXT_WHITE
        kb.Font = Enum.Font.GothamBold
        kb.TextSize = 11
        kb.Parent = row
        local kbc = Instance.new("UICorner")
        kbc.CornerRadius = UDim.new(0, 5)
        kbc.Parent = kb
        labelOffset = 34
    end

    -- Label
    local lbl = Instance.new("TextLabel")
    lbl.Size = UDim2.new(1, -80, 1, 0)
    lbl.Position = UDim2.new(0, labelOffset, 0, 0)
    lbl.BackgroundTransparency = 1
    lbl.Text = labelText
    lbl.TextColor3 = TEXT_WHITE
    lbl.Font = Enum.Font.Gotham
    lbl.TextSize = 13
    lbl.TextXAlignment = Enum.TextXAlignment.Left
    lbl.Parent = row

    -- Toggle track
    local track = Instance.new("Frame")
    track.Size = UDim2.new(0, 40, 0, 20)
    track.Position = UDim2.new(1, -48, 0.5, -10)
    track.BackgroundColor3 = defaultState and (color or TOGGLE_ON) or TOGGLE_OFF
    track.BorderSizePixel = 0
    track.Parent = row
    local tc = Instance.new("UICorner")
    tc.CornerRadius = UDim.new(1, 0)
    tc.Parent = track

    -- Toggle knob
    local knob = Instance.new("Frame")
    knob.Size = UDim2.new(0, 16, 0, 16)
    knob.Position = defaultState and UDim2.new(1, -18, 0.5, -8) or UDim2.new(0, 2, 0.5, -8)
    knob.BackgroundColor3 = TEXT_WHITE
    knob.BorderSizePixel = 0
    knob.Parent = track
    local kc = Instance.new("UICorner")
    kc.CornerRadius = UDim.new(1, 0)
    kc.Parent = knob

    local isOn = defaultState or false
    local onColor = color or TOGGLE_ON

    local btn = Instance.new("TextButton")
    btn.Size = UDim2.new(1, 0, 1, 0)
    btn.BackgroundTransparency = 1
    btn.Text = ""
    btn.Parent = row

    btn.MouseButton1Click:Connect(function()
        isOn = not isOn
        local tweenInfo = TweenInfo.new(0.15, Enum.EasingStyle.Quad)
        if isOn then
            TweenService:Create(track, tweenInfo, {BackgroundColor3 = onColor}):Play()
            TweenService:Create(knob, tweenInfo, {Position = UDim2.new(1, -18, 0.5, -8)}):Play()
        else
            TweenService:Create(track, tweenInfo, {BackgroundColor3 = TOGGLE_OFF}):Play()
            TweenService:Create(knob, tweenInfo, {Position = UDim2.new(0, 2, 0.5, -8)}):Play()
        end
    end)

    return row, function() return isOn end
end

-- SLIDER
local function createSlider(parent, yPos, labelText, minVal, maxVal, defaultVal)
    local row = Instance.new("Frame")
    row.Size = UDim2.new(1, 0, 0, 50)
    row.Position = UDim2.new(0, 0, 0, yPos)
    row.BackgroundColor3 = BG_ITEM
    row.BorderSizePixel = 0
    row.Parent = parent
    local rc = Instance.new("UICorner")
    rc.CornerRadius = UDim.new(0, 7)
    rc.Parent = row

    -- Label
    local lbl = Instance.new("TextLabel")
    lbl.Size = UDim2.new(0.7, 0, 0, 18)
    lbl.Position = UDim2.new(0, 8, 0, 5)
    lbl.BackgroundTransparency = 1
    lbl.Text = labelText
    lbl.TextColor3 = TEXT_GRAY
    lbl.Font = Enum.Font.Gotham
    lbl.TextSize = 11
    lbl.TextXAlignment = Enum.TextXAlignment.Left
    lbl.Parent = row

    -- Valore
    local valLabel = Instance.new("TextLabel")
    valLabel.Size = UDim2.new(0.3, -8, 0, 18)
    valLabel.Position = UDim2.new(0.7, 0, 0, 5)
    valLabel.BackgroundTransparency = 1
    valLabel.Text = tostring(defaultVal)
    valLabel.TextColor3 = TEXT_WHITE
    valLabel.Font = Enum.Font.GothamBold
    valLabel.TextSize = 12
    valLabel.TextXAlignment = Enum.TextXAlignment.Right
    valLabel.Parent = row

    -- Track
    local track = Instance.new("Frame")
    track.Size = UDim2.new(1, -16, 0, 4)
    track.Position = UDim2.new(0, 8, 0, 34)
    track.BackgroundColor3 = SLIDER_BG
    track.BorderSizePixel = 0
    track.Parent = row
    local trc = Instance.new("UICorner")
    trc.CornerRadius = UDim.new(1, 0)
    trc.Parent = track

    -- Fill
    local fill = Instance.new("Frame")
    local pct = (defaultVal - minVal) / (maxVal - minVal)
    fill.Size = UDim2.new(pct, 0, 1, 0)
    fill.BackgroundColor3 = SLIDER_FG
    fill.BorderSizePixel = 0
    fill.Parent = track
    local fc = Instance.new("UICorner")
    fc.CornerRadius = UDim.new(1, 0)
    fc.Parent = fill

    -- Thumb
    local thumb = Instance.new("Frame")
    thumb.Size = UDim2.new(0, 12, 0, 12)
    thumb.Position = UDim2.new(pct, -6, 0.5, -6)
    thumb.BackgroundColor3 = TEXT_WHITE
    thumb.BorderSizePixel = 0
    thumb.Parent = track
    local thc = Instance.new("UICorner")
    thc.CornerRadius = UDim.new(1, 0)
    thc.Parent = thumb

    -- Drag logic
    local dragging = false
    local dragBtn = Instance.new("TextButton")
    dragBtn.Size = UDim2.new(1, 0, 0, 20)
    dragBtn.Position = UDim2.new(0, 0, 0, -8)
    dragBtn.BackgroundTransparency = 1
    dragBtn.Text = ""
    dragBtn.Parent = track

    dragBtn.MouseButton1Down:Connect(function()
        dragging = true
    end)
    UserInputService.InputEnded:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 then
            dragging = false
        end
    end)
    RunService.RenderStepped:Connect(function()
        if dragging then
            local mouse = LocalPlayer:GetMouse()
            local trackPos = track.AbsolutePosition.X
            local trackWidth = track.AbsoluteSize.X
            local rel = math.clamp((mouse.X - trackPos) / trackWidth, 0, 1)
            local val = math.floor(minVal + rel * (maxVal - minVal))
            fill.Size = UDim2.new(rel, 0, 1, 0)
            thumb.Position = UDim2.new(rel, -6, 0.5, -6)
            valLabel.Text = tostring(val)
        end
    end)

    return row
end

-- SEPARATOR LINE
local function createSep(parent, yPos)
    local sep = Instance.new("Frame")
    sep.Size = UDim2.new(1, 0, 0, 1)
    sep.Position = UDim2.new(0, 0, 0, yPos)
    sep.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
    sep.BorderSizePixel = 0
    sep.Parent = parent
    return sep
end

-- ============================================================
-- 📋 COLONNA SINISTRA — Items
-- ============================================================
local y = 8

-- Speed Boost
createToggle(LeftCol, y, "Speed Boost", false, TOGGLE_ON, "V")
y = y + 40
createSlider(LeftCol, y, "Speed", 16, 200, 58)
y = y + 54

-- Anti Ragdoll
createToggle(LeftCol, y, "Anti Ragdoll", true, TOGGLE_ON)
y = y + 40

-- Spin Bot
createToggle(LeftCol, y, "Spin Bot", false, TOGGLE_ON, "N")
y = y + 40
createSlider(LeftCol, y, "Spin Speed", 1, 200, 50)
y = y + 54

-- Auto Grab Mobile
createToggle(LeftCol, y, "Auto Grab Mobile", false, TOGGLE_ON)
y = y + 40

-- Auto Grab PC
createToggle(LeftCol, y, "Auto Grab PC", false, TOGGLE_ON)
y = y + 40

-- Take the L
createToggle(LeftCol, y, "Take the L", false, TOGGLE_ON)
y = y + 40

-- Bat Lock
createToggle(LeftCol, y, "Bat Lock", true, TOGGLE_RED)
y = y + 40

-- Auto Left
createToggle(LeftCol, y, "Auto Left", false, TOGGLE_ON, "Z")
y = y + 40

-- Auto Right
createToggle(LeftCol, y, "Auto Right", false, TOGGLE_ON, "C")
y = y + 40

-- Auto Disable Plot
createToggle(LeftCol, y, "Auto Disable Plot", false, TOGGLE_ON)
y = y + 40

-- FOV Slider
createSlider(LeftCol, y, "FOV", 10, 120, 67)
y = y + 54

-- Walk Fling
createToggle(LeftCol, y, "Walk Fling", false, TOGGLE_ON)
y = y + 40

-- SAVE CONFIG BUTTON
local SaveBtn = Instance.new("TextButton")
SaveBtn.Size = UDim2.new(1, 0, 0, 38)
SaveBtn.Position = UDim2.new(0, 0, 0, y + 8)
SaveBtn.BackgroundColor3 = TEXT_WHITE
SaveBtn.BorderSizePixel = 0
SaveBtn.Text = "SAVE CONFIG"
SaveBtn.TextColor3 = BG_DARK
SaveBtn.Font = Enum.Font.GothamBold
SaveBtn.TextSize = 13
SaveBtn.Parent = LeftCol
local SaveCorner = Instance.new("UICorner")
SaveCorner.CornerRadius = UDim.new(0, 8)
SaveCorner.Parent = SaveBtn

SaveBtn.MouseButton1Click:Connect(function()
    SaveBtn.Text = "✅ SAVED!"
    task.delay(1.5, function() SaveBtn.Text = "SAVE CONFIG" end)
end)

-- ============================================================
-- 📋 COLONNA DESTRA — Items
-- ============================================================
local yr = 8

createToggle(RightCol, yr, "Infinite Jump", false, TOGGLE_ON, "M")
yr = yr + 40
createSlider(RightCol, yr, "Jump Force", 1, 200, 42)
yr = yr + 54

createSlider(RightCol, yr, "Fall Limit", 1, 200, 55)
yr = yr + 54

createToggle(RightCol, yr, "Galaxy Mode", false, TOGGLE_ON)
yr = yr + 40

createSlider(RightCol, yr, "Gravity %", 1, 200, 33)
yr = yr + 54

createSlider(RightCol, yr, "Hop Power", 1, 200, 35)
yr = yr + 54

createToggle(RightCol, yr, "Speed While Stealing", false, TOGGLE_ON)
yr = yr + 40
createSlider(RightCol, yr, "SWS Speed", 1, 100, 29)
yr = yr + 54

createToggle(RightCol, yr, "Unwalk", false, TOGGLE_ON)
yr = yr + 40

createToggle(RightCol, yr, "Optimizer + XRay", true, TOGGLE_ON)
yr = yr + 40

createToggle(RightCol, yr, "Night Mode", false, TOGGLE_ON)
yr = yr + 40

createToggle(RightCol, yr, "Dodge Vertical", false, TOGGLE_ON, "G")
yr = yr + 40
createSlider(RightCol, yr, "Dodge Time (s)", 0, 10, 2)
yr = yr + 54

local minimized = false

MinBtn.MouseButton1Click:Connect(function()
    minimized = not minimized
    local tweenInfo = TweenInfo.new(0.2, Enum.EasingStyle.Quad)
    if minimized then
        TweenService:Create(MainFrame, tweenInfo, {Size = UDim2.new(0, 540, 0, 65)}):Play()
    else
        TweenService:Create(MainFrame, tweenInfo, {Size = UDim2.new(0, 540, 0, 620)}):Play()
    end
end)

CloseBtn.MouseButton1Click:Connect(function()
    TweenService:Create(MainFrame, TweenInfo.new(0.2), {
        Size = UDim2.new(0, 0, 0, 0),
        Position = UDim2.new(0.5, 0, 0.5, 0)
    }):Play()
    task.delay(0.25, function() ScreenGui:Destroy() end)
end)

-- ============================================================
-- ✅ FPS COUNTER nel sottotitolo
-- ============================================================
RunService.RenderStepped:Connect(function()
    local fps = math.floor(1 / RunService.RenderStepped:Wait())
    Sub1.Text = string.format("executor Delta  |  fps: %d  |  ping: %dms",
        fps, math.floor(LocalPlayer:GetNetworkPing() * 1000))
end)
