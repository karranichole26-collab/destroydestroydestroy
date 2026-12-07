-- ZERN HUB - Original Style (iOS Delta Fixed)
-- Key: zernjumps91

local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer
local PlayerGui = LocalPlayer:WaitForChild("PlayerGui")

local function StartZernHub()
    local Players = game:GetService("Players")
    local Workspace = game:GetService("Workspace")
    local UserInputService = game:GetService("UserInputService")
    local RunService = game:GetService("RunService")
    local HttpService = game:GetService("HttpService")
    local CollectionService = game:GetService("CollectionService")
    local TweenService = game:GetService("TweenService")
    local LocalPlayer = Players.LocalPlayer
    local PlayerGui = LocalPlayer:WaitForChild("PlayerGui")

    -- Executor detection
    local EXEC_NAME = ""
    pcall(function()
        EXEC_NAME = string.lower((identifyexecutor and identifyexecutor()) or (getexecutorname and getexecutorname()) or "")
    end)
    local IS_SOLARA = EXEC_NAME:find("solara") ~= nil
    local IS_DELTA = EXEC_NAME:find("delta") ~= nil
    local CAN_FIRE_TOUCH = not IS_SOLARA

    local fireTouchInterest = nil
    if CAN_FIRE_TOUCH then
        pcall(function()
            if type(firetouchinterest) == "function" then
                fireTouchInterest = firetouchinterest
            elseif typeof(_G) == "table" and type(_G.firetouchinterest) == "function" then
                fireTouchInterest = _G.firetouchinterest
            end
        end)
    end

    -- Settings (same as original)
    local PULL_ENABLED = true
    local magnetSmoothness = 0.1
    local pullRadius = 30
    local burstStrength = 11
    local WALK_SPEED_ENABLED = true
    local CUSTOM_WALKSPEED = 21.5
    local DEFAULT_WALKSPEED = 16
    local CF_SPEED_ENABLED = false
    local CF_SPEED_BOOST = 5.7
    local HITBOX_ENABLED = true
    local HITBOX_SIZE = 2.3
    local TR_ENABLED = true
    local TR_SIZE = 4.0
    local ROUND_HITBOX_ENABLED = false
    local ROUND_HITBOX_SIZE = 3.5
    local AUTO_STICKY_ENABLED = false
    local balanceRadius = 5.6
    local correctionSpeed = 3.0
    local yOffset = 3.3
    local BOOST_POWER = 50
    local OG_CATCH_ENABLED = false
    local OG_CATCH_ANGLE = 80
    local AUTO_BOOST_ENABLED = false
    local AUTO_BOOST_FORCE = 80
    local ANTI_BALL_PHASE_ENABLED = false
    local AUTO_SIDE_TECH_ENABLED = false
    local AST_DETECT_RANGE = 10
    local EXT_REACH_ENABLED = false
    local EXT_REACH_DISTANCE = 195
    local BALL_TP_ENABLED = false
    local BALL_TP_REACH = 15
    local PREPACKET_ENABLED = false

    local isPulling = false
    local character, humanoid, humanoidRootPart
    local cachedBall = nil

    -- Character binding
    local function bindCharacter(char)
        character = char
        humanoidRootPart = char:WaitForChild("HumanoidRootPart", 5)
        humanoid = char:WaitForChild("Humanoid", 5)
        if humanoid and WALK_SPEED_ENABLED then
            humanoid.WalkSpeed = CUSTOM_WALKSPEED
        end
    end
    if LocalPlayer.Character then bindCharacter(LocalPlayer.Character) end
    LocalPlayer.CharacterAdded:Connect(bindCharacter)

    -- Ball cache
    local function getFootball()
        if cachedBall and cachedBall.Parent then return cachedBall end
        for _, v in ipairs(Workspace:GetDescendants()) do
            if v:IsA("BasePart") and v.Name == "Football" then
                cachedBall = v
                return v
            end
        end
        return nil
    end
    Workspace.DescendantAdded:Connect(function(obj)
        if obj:IsA("BasePart") and obj.Name == "Football" then
            cachedBall = obj
        end
    end)

    -------------------------------------------------
    -- GUI (Original Style - Lightened for iOS)
    -------------------------------------------------
    pcall(function()
        if PlayerGui:FindFirstChild("Zern Hub") then
            PlayerGui["Zern Hub"]:Destroy()
        end
    end)

    local mainGui = Instance.new("ScreenGui")
    mainGui.Name = "Zern Hub"
    mainGui.ResetOnSpawn = false
    mainGui.IgnoreGuiInset = true
    mainGui.Parent = PlayerGui

    local BG = Color3.fromRGB(15, 25, 40)
    local CARD = Color3.fromRGB(25, 45, 65)
    local CARD_HI = Color3.fromRGB(35, 60, 85)
    local ACCENT = Color3.fromRGB(200, 30, 40)
    local GOLD = Color3.fromRGB(255, 255, 255)
    local TEXT = Color3.fromRGB(220, 235, 255)
    local DIM = Color3.fromRGB(130, 160, 190)
    local BORDER = Color3.fromRGB(100, 150, 200)
    local BTN_OFF = Color3.fromRGB(25, 50, 75)

    local function corner(obj, r)
        Instance.new("UICorner", obj).CornerRadius = UDim.new(0, r or 10)
    end
    local function stroke(obj, color, thickness)
        local s = Instance.new("UIStroke")
        s.Color = color or BORDER
        s.Thickness = thickness or 1
        s.Parent = obj
    end

    local panel = Instance.new("Frame")
    panel.Size = UDim2.fromOffset(310, 520)
    panel.Position = UDim2.fromScale(0.5, 0.5)
    panel.AnchorPoint = Vector2.new(0.5, 0.5)
    panel.BackgroundColor3 = BG
    panel.BorderSizePixel = 0
    panel.ClipsDescendants = true
    panel.Parent = mainGui
    corner(panel, 16)
    stroke(panel, GOLD, 2)

    -- Background elves (reduced for iOS)
    local bgFrame = Instance.new("Frame")
    bgFrame.Size = UDim2.new(1, 0, 1, 0)
    bgFrame.BackgroundTransparency = 1
    bgFrame.ClipsDescendants = true
    bgFrame.ZIndex = 1
    bgFrame.Parent = panel

    local elf1 = Instance.new("TextLabel")
    elf1.Size = UDim2.fromOffset(36, 36)
    elf1.Position = UDim2.fromScale(0.08, 0.72)
    elf1.BackgroundTransparency = 1
    elf1.Text = "🧝‍♂️"
    elf1.TextSize = 22
    elf1.Rotation = -12
    elf1.ZIndex = 1
    elf1.Parent = bgFrame

    local elf2 = Instance.new("TextLabel")
    elf2.Size = UDim2.fromOffset(36, 36)
    elf2.Position = UDim2.fromScale(0.82, 0.38)
    elf2.BackgroundTransparency = 1
    elf2.Text = "🧝‍♀️"
    elf2.TextSize = 22
    elf2.Rotation = 12
    elf2.ZIndex = 1
    elf2.Parent = bgFrame

    -- Reduced snow (only 10 flakes)
    local snowflakes = {}
    for i = 1, 10 do
        local snow = Instance.new("TextLabel")
        snow.Size = UDim2.fromOffset(14, 14)
        snow.BackgroundTransparency = 1
        snow.Text = "❄"
        snow.TextColor3 = Color3.fromRGB(255, 255, 255)
        snow.TextTransparency = math.random(40, 70) / 100
        snow.TextSize = math.random(11, 16)
        snow.Position = UDim2.new(math.random(), 0, math.random() - 1, 0)
        snow.ZIndex = 1
        snow.Parent = bgFrame
        table.insert(snowflakes, {gui = snow, speed = math.random(18, 40) / 1000})
    end

    RunService.RenderStepped:Connect(function()
        if not panel.Parent then return end
        for _, flake in ipairs(snowflakes) do
            local p = flake.gui.Position
            local newY = p.Y.Scale + flake.speed
            if newY > 1 then
                newY = -0.1
            end
            flake.gui.Position = UDim2.new(p.X.Scale, 0, newY, 0)
        end
    end)

    -- Header
    local header = Instance.new("Frame")
    header.Size = UDim2.new(1, 0, 0, 52)
    header.BackgroundColor3 = Color3.fromRGB(25, 60, 100)
    header.BorderSizePixel = 0
    header.ZIndex = 2
    header.Parent = panel
    corner(header, 16)

    local title = Instance.new("TextLabel")
    title.Size = UDim2.new(1, -50, 0, 28)
    title.Position = UDim2.fromOffset(14, 8)
    title.BackgroundTransparency = 1
    title.Text = "❄ ZERN HUB ❄"
    title.TextColor3 = GOLD
    title.Font = Enum.Font.GothamBlack
    title.TextSize = 18
    title.TextXAlignment = Enum.TextXAlignment.Left
    title.ZIndex = 3
    title.Parent = header

    local subtitle = Instance.new("TextLabel")
    subtitle.Size = UDim2.new(1, -50, 0, 14)
    subtitle.Position = UDim2.fromOffset(14, 32)
    subtitle.BackgroundTransparency = 1
    subtitle.Text = "made by zern  •  iOS Delta"
    subtitle.TextColor3 = Color3.fromRGB(180, 210, 240)
    subtitle.Font = Enum.Font.Gotham
    subtitle.TextSize = 10
    subtitle.TextXAlignment = Enum.TextXAlignment.Left
    subtitle.ZIndex = 3
    subtitle.Parent = header

    local closeBtn = Instance.new("TextButton")
    closeBtn.Size = UDim2.fromOffset(26, 26)
    closeBtn.Position = UDim2.new(1, -34, 0, 13)
    closeBtn.BackgroundColor3 = Color3.fromRGB(120, 20, 25)
    closeBtn.Text = "✕"
    closeBtn.TextColor3 = GOLD
    closeBtn.Font = Enum.Font.GothamBold
    closeBtn.TextSize = 14
    closeBtn.ZIndex = 3
    closeBtn.Parent = header
    corner(closeBtn, 8)
    closeBtn.MouseButton1Click:Connect(function()
        mainGui.Enabled = false
    end)

    -- Content
    local content = Instance.new("ScrollingFrame")
    content.Size = UDim2.new(1, 0, 1, -60)
    content.Position = UDim2.fromOffset(0, 56)
    content.BackgroundTransparency = 1
    content.ScrollBarThickness = 3
    content.ScrollBarImageColor3 = GOLD
    content.CanvasSize = UDim2.new(0, 0, 0, 700)
    content.ZIndex = 2
    content.Parent = panel

    local list = Instance.new("UIListLayout")
    list.Padding = UDim.new(0, 6)
    list.Parent = content

    local pad = Instance.new("UIPadding")
    pad.PaddingTop = UDim.new(0, 8)
    pad.PaddingLeft = UDim.new(0, 10)
    pad.PaddingRight = UDim.new(0, 10)
    pad.Parent = content

    local function makeToggle(name, default, callback)
        local row = Instance.new("Frame")
        row.Size = UDim2.new(1, 0, 0, 36)
        row.BackgroundColor3 = CARD_HI
        row.ZIndex = 2
        row.Parent = content
        corner(row, 8)

        local lbl = Instance.new("TextLabel")
        lbl.Size = UDim2.new(0.65, 0, 1, 0)
        lbl.Position = UDim2.fromOffset(12, 0)
        lbl.BackgroundTransparency = 1
        lbl.Text = name
        lbl.TextColor3 = TEXT
        lbl.Font = Enum.Font.GothamMedium
        lbl.TextSize = 13
        lbl.TextXAlignment = Enum.TextXAlignment.Left
        lbl.ZIndex = 2
        lbl.Parent = row

        local on = default
        local btn = Instance.new("TextButton")
        btn.Size = UDim2.fromOffset(54, 24)
        btn.Position = UDim2.new(1, -64, 0.5, -12)
        btn.BackgroundColor3 = on and ACCENT or BTN_OFF
        btn.Text = on and "ON" or "OFF"
        btn.TextColor3 = Color3.new(1, 1, 1)
        btn.Font = Enum.Font.GothamBold
        btn.TextSize = 11
        btn.ZIndex = 2
        btn.Parent = row
        corner(btn, 6)

        btn.MouseButton1Click:Connect(function()
            on = not on
            btn.Text = on and "ON" or "OFF"
            btn.BackgroundColor3 = on and ACCENT or BTN_OFF
            callback(on)
        end)
    end

    -- Toggles
    makeToggle("WalkSpeed", true, function(v)
        WALK_SPEED_ENABLED = v
        if humanoid then
            humanoid.WalkSpeed = v and CUSTOM_WALKSPEED or DEFAULT_WALKSPEED
        end
    end)

    makeToggle("Hitbox Expand", true, function(v)
        HITBOX_ENABLED = v
    end)

    makeToggle("Tackle Reach", true, function(v)
        TR_ENABLED = v
    end)

    makeToggle("Pull Vector", true, function(v)
        PULL_ENABLED = v
    end)

    makeToggle("Ball TP", false, function(v)
        BALL_TP_ENABLED = v
    end)

    makeToggle("Extended Reach", false, function(v)
        EXT_REACH_ENABLED = v
    end)

    makeToggle("CFrame Speed", false, function(v)
        CF_SPEED_ENABLED = v
    end)

    makeToggle("Auto Sticky", false, function(v)
        AUTO_STICKY_ENABLED = v
    end)

    makeToggle("OG Catch", false, function(v)
        OG_CATCH_ENABLED = v
    end)

    makeToggle("Auto Side-Tech", false, function(v)
        AUTO_SIDE_TECH_ENABLED = v
    end)

    local info = Instance.new("TextLabel")
    info.Size = UDim2.new(1, 0, 0, 40)
    info.BackgroundTransparency = 1
    info.Text = "RightShift = Hide/Show\nHold M1 / R2 to Pull"
    info.TextColor3 = DIM
    info.Font = Enum.Font.Gotham
    info.TextSize = 12
    info.ZIndex = 2
    info.Parent = content

    -- Dragging
    local dragging, dragStart, startPos
    header.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            dragging = true
            dragStart = input.Position
            startPos = panel.Position
        end
    end)
    UserInputService.InputEnded:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            dragging = false
        end
    end)
    UserInputService.InputChanged:Connect(function(input)
        if dragging and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
            local delta = input.Position - dragStart
            panel.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y)
        end
    end)

    -- Keybinds
    UserInputService.InputBegan:Connect(function(input, gp)
        if gp then return end
        if input.KeyCode == Enum.KeyCode.RightShift then
            mainGui.Enabled = not mainGui.Enabled
        end
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.KeyCode == Enum.KeyCode.ButtonR2 then
            isPulling = true
        end
    end)
    UserInputService.InputEnded:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.KeyCode == Enum.KeyCode.ButtonR2 then
            isPulling = false
        end
    end)

    -- Main loops
    RunService.Heartbeat:Connect(function()
        if humanoid and humanoid.Parent and WALK_SPEED_ENABLED then
            if humanoid.WalkSpeed ~= CUSTOM_WALKSPEED then
                humanoid.WalkSpeed = CUSTOM_WALKSPEED
            end
        end

        if PULL_ENABLED and isPulling and humanoidRootPart then
            local ball = getFootball()
            if ball then
                local dist = (ball.Position - humanoidRootPart.Position).Magnitude
                if dist < pullRadius and dist > 1.5 then
                    local target = ball.Position + Vector3.new(0, 1.6, 0)
                    local dir = (target - humanoidRootPart.Position)
                    humanoidRootPart.CFrame = humanoidRootPart.CFrame:Lerp(
                        CFrame.new(humanoidRootPart.Position + dir.Unit * math.min(dir.Magnitude, 7), target),
                        magnetSmoothness
                    )
                end
            end
        end

        if CF_SPEED_ENABLED and humanoid and humanoidRootPart then
            local move = humanoid.MoveDirection
            if move.Magnitude > 0 then
                humanoidRootPart.CFrame = humanoidRootPart.CFrame + move * (CF_SPEED_BOOST / 60)
            end
        end
    end)

    print("[Zern Hub] Loaded successfully on iOS Delta")
end

-------------------------------------------------
-- KEY SYSTEM + SHORT INTRO (Original Style)
-------------------------------------------------
pcall(function()
    local old = PlayerGui:FindFirstChild("ZernKeyLogin")
    if old then old:Destroy() end
end)

local LoginGui = Instance.new("ScreenGui")
LoginGui.Name = "ZernKeyLogin"
LoginGui.ResetOnSpawn = false
LoginGui.IgnoreGuiInset = true
LoginGui.Parent = PlayerGui

local BG = Color3.fromRGB(15, 25, 40)
local CARD = Color3.fromRGB(25, 45, 65)
local RED = Color3.fromRGB(200, 30, 40)
local WHITE = Color3.fromRGB(255, 255, 255)
local TEXT = Color3.fromRGB(220, 235, 255)
local DIM = Color3.fromRGB(130, 160, 190)

local panel = Instance.new("Frame")
panel.Size = UDim2.fromOffset(320, 210)
panel.Position = UDim2.fromScale(0.5, 0.5)
panel.AnchorPoint = Vector2.new(0.5, 0.5)
panel.BackgroundColor3 = BG
panel.BorderSizePixel = 0
panel.Parent = LoginGui
Instance.new("UICorner", panel).CornerRadius = UDim.new(0, 14)

local header = Instance.new("Frame")
header.Size = UDim2.new(1, 0, 0, 48)
header.BackgroundColor3 = Color3.fromRGB(25, 60, 100)
header.BorderSizePixel = 0
header.Parent = panel
Instance.new("UICorner", header).CornerRadius = UDim.new(0, 14)

local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, -20, 1, 0)
title.Position = UDim2.fromOffset(14, 0)
title.BackgroundTransparency = 1
title.Text = "❄ ZERN HUB KEY ❄"
title.TextColor3 = WHITE
title.Font = Enum.Font.GothamBlack
title.TextSize = 17
title.TextXAlignment = Enum.TextXAlignment.Left
title.Parent = header

local keyBox = Instance.new("TextBox")
keyBox.Size = UDim2.new(1, -30, 0, 38)
keyBox.Position = UDim2.fromOffset(15, 65)
keyBox.BackgroundColor3 = CARD
keyBox.PlaceholderText = "Enter key..."
keyBox.Text = ""
keyBox.TextColor3 = TEXT
keyBox.Font = Enum.Font.Gotham
keyBox.TextSize = 14
keyBox.Parent = panel
Instance.new("UICorner", keyBox).CornerRadius = UDim.new(0, 9)

local enter = Instance.new("TextButton")
enter.Size = UDim2.new(1, -30, 0, 36)
enter.Position = UDim2.fromOffset(15, 115)
enter.BackgroundColor3 = RED
enter.Text = "UNLOCK HUB"
enter.TextColor3 = WHITE
enter.Font = Enum.Font.GothamBold
enter.TextSize = 14
enter.Parent = panel
Instance.new("UICorner", enter).CornerRadius = UDim.new(0, 9)

local status = Instance.new("TextLabel")
status.Size = UDim2.new(1, -20, 0, 20)
status.Position = UDim2.fromOffset(10, 165)
status.BackgroundTransparency = 1
status.Text = ""
status.TextColor3 = DIM
status.Font = Enum.Font.Gotham
status.TextSize = 12
status.Parent = panel

local function checkKey()
    if keyBox.Text == "zernjumps91" then
        status.Text = "ACCESS GRANTED!"
        status.TextColor3 = Color3.fromRGB(120, 255, 150)
        task.wait(0.35)
        LoginGui:Destroy()

        -- Short intro
        local intro = Instance.new("ScreenGui")
        intro.Name = "ZernIntro"
        intro.IgnoreGuiInset = true
        intro.Parent = PlayerGui

        local bg = Instance.new("Frame")
        bg.Size = UDim2.fromScale(1, 1)
        bg.BackgroundColor3 = Color3.fromRGB(12, 20, 32)
        bg.Parent = intro

        local t = Instance.new("TextLabel")
        t.Size = UDim2.fromScale(1, 0.2)
        t.Position = UDim2.fromScale(0, 0.4)
        t.BackgroundTransparency = 1
        t.Text = "ZERN HUB"
        t.TextColor3 = Color3.new(1, 1, 1)
        t.Font = Enum.Font.GothamBlack
        t.TextSize = 48
        t.Parent = intro

        task.wait(1.1)
        intro:Destroy()
        StartZernHub()
    else
        status.Text = "Wrong key. Try again."
        status.TextColor3 = RED
        keyBox.Text = ""
    end
end

enter.MouseButton1Click:Connect(checkKey)
keyBox.FocusLost:Connect(function(enterPressed)
    if enterPressed then checkKey() end
end)
