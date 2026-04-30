-- ULTRA TROLL SCRIPT 9000 by Nobody (NUR FUER EIGENES SPIEL!!)
-- LocalScript -> StarterPlayerScripts

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")
local Chat = game:GetService("Chat")
local Lighting = game:GetService("Lighting")

local lp = Players.LocalPlayer
local mouse = lp:GetMouse()

-- ============================================================
-- STATE
-- ============================================================
local toggles = {
    speed       = false,
    jump        = false,
    fly         = false,
    noclip      = false,
    infjump     = false,
    spin        = false,
    god         = false,
    invisible   = false,
    gravity     = false,
    fog         = false,
    rainbowSky  = false,
    ambientChaos= false,
    chatSpam    = false,
    follow      = false,
    orbit       = false,
    rainbow     = false,
    particles   = false,
    afk         = false,
}

local connections = {}
local flyBodyVel, flyBodyGyro

local SPAM_MESSAGES = {
    "LOL xDDDD",
    "haha noob",
    "ich bin unsichtbar",
    "WARUM KANN ICH FLIEGEN???",
    "help mich",
    "wer hat die gravitation kaputt gemacht",
    "NEIN NEIN NEIN",
    "das script ist harmlos versprochen",
    "ich teste nur kurz",
    "AAAAAAAAA",
}

-- ============================================================
-- HELPERS
-- ============================================================
local function getChar()
    return lp.Character or lp.CharacterAdded:Wait()
end

local function getRoot()
    local c = getChar()
    return c and c:FindFirstChild("HumanoidRootPart")
end

local function getHum()
    local c = getChar()
    return c and c:FindFirstChildOfClass("Humanoid")
end

local function scaleCharacter(target, scale)
    local char = target.Character
    if not char then return end
    local hum = char:FindFirstChildOfClass("Humanoid")
    if not hum then return end
    local desc = hum:GetAppliedDescription()
    desc.HeadScale    = scale
    desc.BodyWidthScale  = scale
    desc.BodyHeightScale = scale
    desc.BodyDepthScale  = scale
    hum:ApplyDescription(desc)
end

local function clearConnection(key)
    if connections[key] then
        connections[key]:Disconnect()
        connections[key] = nil
    end
end

local function addEffect(char, class, props)
    local root = char:FindFirstChild("HumanoidRootPart")
    if not root then return end
    if root:FindFirstChildOfClass(class) then return end
    local e = Instance.new(class)
    for k,v in pairs(props) do e[k] = v end
    e.Parent = root
end

-- ============================================================
-- FEATURES – PLAYER TAB
-- ============================================================
local function toggleSpeed()
    toggles.speed = not toggles.speed
    local hum = getHum()
    if hum then
        hum.WalkSpeed = toggles.speed and 100 or 16
    end
    return toggles.speed
end

local function toggleJump()
    toggles.jump = not toggles.jump
    local hum = getHum()
    if hum then
        hum.JumpPower = toggles.jump and 250 or 50
    end
    return toggles.jump
end

local function toggleFly()
    toggles.fly = not toggles.fly
    local char = getChar()
    local root = getRoot()
    if not root then return toggles.fly end
    if toggles.fly then
        local hum = getHum()
        if hum then hum.PlatformStand = true end

        flyBodyVel = Instance.new("BodyVelocity")
        flyBodyVel.Velocity = Vector3.new(0,0,0)
        flyBodyVel.MaxForce = Vector3.new(1e5,1e5,1e5)
        flyBodyVel.Parent = root

        flyBodyGyro = Instance.new("BodyGyro")
        flyBodyGyro.MaxTorque = Vector3.new(1e5,1e5,1e5)
        flyBodyGyro.D = 50
        flyBodyGyro.Parent = root

        connections["fly"] = RunService.Heartbeat:Connect(function()
            if not flyBodyVel or not flyBodyVel.Parent then return end
            local dir = Vector3.new(0,0,0)
            local cf = workspace.CurrentCamera.CFrame
            if UserInputService:IsKeyDown(Enum.KeyCode.W) then dir = dir + cf.LookVector end
            if UserInputService:IsKeyDown(Enum.KeyCode.S) then dir = dir - cf.LookVector end
            if UserInputService:IsKeyDown(Enum.KeyCode.A) then dir = dir - cf.RightVector end
            if UserInputService:IsKeyDown(Enum.KeyCode.D) then dir = dir + cf.RightVector end
            if UserInputService:IsKeyDown(Enum.KeyCode.Space) then dir = dir + Vector3.new(0,1,0) end
            if UserInputService:IsKeyDown(Enum.KeyCode.LeftControl) then dir = dir - Vector3.new(0,1,0) end
            flyBodyVel.Velocity = dir * 60
            flyBodyGyro.CFrame = cf
        end)
    else
        clearConnection("fly")
        if flyBodyVel then flyBodyVel:Destroy() end
        if flyBodyGyro then flyBodyGyro:Destroy() end
        local hum = getHum()
        if hum then hum.PlatformStand = false end
    end
    return toggles.fly
end

local function toggleNoclip()
    toggles.noclip = not toggles.noclip
    if toggles.noclip then
        connections["noclip"] = RunService.Stepped:Connect(function()
            local char = lp.Character
            if not char then return end
            for _, part in ipairs(char:GetDescendants()) do
                if part:IsA("BasePart") and part.Name ~= "HumanoidRootPart" then
                    part.CanCollide = false
                end
            end
        end)
    else
        clearConnection("noclip")
    end
    return toggles.noclip
end

local function toggleInfJump()
    toggles.infjump = not toggles.infjump
    if toggles.infjump then
        connections["infjump"] = UserInputService.JumpRequest:Connect(function()
            local hum = getHum()
            if hum then hum:ChangeState(Enum.HumanoidStateType.Jumping) end
        end)
    else
        clearConnection("infjump")
    end
    return toggles.infjump
end

local function toggleSpin()
    toggles.spin = not toggles.spin
    local root = getRoot()
    if not root then return toggles.spin end
    if toggles.spin then
        local bav = Instance.new("BodyAngularVelocity")
        bav.Name = "TrollSpin"
        bav.AngularVelocity = Vector3.new(0, 20, 0)
        bav.MaxTorque = Vector3.new(0, 1e5, 0)
        bav.Parent = root
    else
        local s = root:FindFirstChild("TrollSpin")
        if s then s:Destroy() end
    end
    return toggles.spin
end

local function toggleGod()
    toggles.god = not toggles.god
    if toggles.god then
        connections["god"] = RunService.Heartbeat:Connect(function()
            local hum = getHum()
            if hum then
                hum.MaxHealth = 1e9
                hum.Health    = 1e9
            end
        end)
    else
        clearConnection("god")
        local hum = getHum()
        if hum then hum.MaxHealth = 100 end
    end
    return toggles.god
end

local function toggleInvisible()
    toggles.invisible = not toggles.invisible
    local char = getChar()
    if not char then return toggles.invisible end
    for _, part in ipairs(char:GetDescendants()) do
        if part:IsA("BasePart") then
            part.LocalTransparencyModifier = toggles.invisible and 1 or 0
        end
    end
    return toggles.invisible
end

local function setGiant()  scaleCharacter(lp, 5)  end
local function setTiny()   scaleCharacter(lp, 0.3) end

local function toggleAfk()
    toggles.afk = not toggles.afk
    if toggles.afk then
        connections["afk"] = RunService.Heartbeat:Connect(function()
            -- keep alive by simulating tiny movement flag
            lp.Character and lp.Character:FindFirstChild("HumanoidRootPart")
        end)
    else
        clearConnection("afk")
    end
    return toggles.afk
end

-- ============================================================
-- FEATURES – WORLD TAB
-- ============================================================
local function toggleGravity()
    toggles.gravity = not toggles.gravity
    workspace.Gravity = toggles.gravity and 5 or 196.2
    return toggles.gravity
end

local function toggleFog()
    toggles.fog = not toggles.fog
    Lighting.FogEnd   = toggles.fog and 20 or 100000
    Lighting.FogStart = toggles.fog and 0  or 0
    Lighting.FogColor = Color3.fromRGB(255, 0, 255)
    return toggles.fog
end

local function setNight() Lighting.ClockTime = 0 end
local function setDay()   Lighting.ClockTime = 14 end

local function toggleRainbowSky()
    toggles.rainbowSky = not toggles.rainbowSky
    if toggles.rainbowSky then
        local hue = 0
        connections["rainbowSky"] = RunService.Heartbeat:Connect(function(dt)
            hue = (hue + dt * 0.2) % 1
            Lighting.Ambient       = Color3.fromHSV(hue, 1, 1)
            Lighting.OutdoorAmbient = Color3.fromHSV((hue+0.33)%1, 1, 1)
        end)
    else
        clearConnection("rainbowSky")
        Lighting.Ambient        = Color3.fromRGB(70,70,70)
        Lighting.OutdoorAmbient = Color3.fromRGB(128,128,128)
    end
    return toggles.rainbowSky
end

local function toggleAmbientChaos()
    toggles.ambientChaos = not toggles.ambientChaos
    if toggles.ambientChaos then
        connections["ambientChaos"] = RunService.Heartbeat:Connect(function()
            Lighting.Ambient = Color3.fromRGB(math.random(0,255), math.random(0,255), math.random(0,255))
        end)
    else
        clearConnection("ambientChaos")
        Lighting.Ambient = Color3.fromRGB(70,70,70)
    end
    return toggles.ambientChaos
end

-- ============================================================
-- FEATURES – CHAOS TAB
-- ============================================================
local function flingPlayers()
    for _, p in ipairs(Players:GetPlayers()) do
        if p ~= lp and p.Character then
            local root = p.Character:FindFirstChild("HumanoidRootPart")
            if root then
                local bv = Instance.new("BodyVelocity")
                bv.Velocity   = Vector3.new(math.random(-200,200), math.random(100,400), math.random(-200,200))
                bv.MaxForce   = Vector3.new(1e5,1e5,1e5)
                bv.Parent     = root
                game:GetService("Debris"):AddItem(bv, 0.3)
            end
        end
    end
end

local function freezePlayers()
    for _, p in ipairs(Players:GetPlayers()) do
        if p ~= lp and p.Character then
            local root = p.Character:FindFirstChild("HumanoidRootPart")
            if root then root.Anchored = true end
        end
    end
end

local function unfreezePlayers()
    for _, p in ipairs(Players:GetPlayers()) do
        if p and p.Character then
            local root = p.Character:FindFirstChild("HumanoidRootPart")
            if root then root.Anchored = false end
        end
    end
end

local function teleportToMe()
    local myRoot = getRoot()
    if not myRoot then return end
    for _, p in ipairs(Players:GetPlayers()) do
        if p ~= lp and p.Character then
            local root = p.Character:FindFirstChild("HumanoidRootPart")
            if root then
                root.CFrame = myRoot.CFrame + Vector3.new(math.random(-3,3), 0, math.random(-3,3))
            end
        end
    end
end

local function giantAll()
    for _, p in ipairs(Players:GetPlayers()) do
        if p ~= lp then scaleCharacter(p, 5) end
    end
end

local function tinyAll()
    for _, p in ipairs(Players:GetPlayers()) do
        if p ~= lp then scaleCharacter(p, 0.3) end
    end
end

local function killAll()
    for _, p in ipairs(Players:GetPlayers()) do
        if p ~= lp and p.Character then
            local hum = p.Character:FindFirstChildOfClass("Humanoid")
            if hum then hum.Health = 0 end
        end
    end
end

local function spinAll()
    for _, p in ipairs(Players:GetPlayers()) do
        if p ~= lp and p.Character then
            local root = p.Character:FindFirstChild("HumanoidRootPart")
            if root and not root:FindFirstChild("TrollSpin") then
                local bav = Instance.new("BodyAngularVelocity")
                bav.Name = "TrollSpin"
                bav.AngularVelocity = Vector3.new(0, 25, 0)
                bav.MaxTorque = Vector3.new(0, 1e5, 0)
                bav.Parent = root
            end
        end
    end
end

local function fireAll()
    for _, p in ipairs(Players:GetPlayers()) do
        if p ~= lp and p.Character then
            addEffect(p.Character, "Fire", {Size=10, Heat=25, Color=Color3.fromRGB(255,100,0)})
        end
    end
end

local function smokeAll()
    for _, p in ipairs(Players:GetPlayers()) do
        if p ~= lp and p.Character then
            addEffect(p.Character, "Smoke", {Size=5, Opacity=1})
        end
    end
end

local function explosionRain()
    for i = 1, 15 do
        local myRoot = getRoot()
        if not myRoot then break end
        local ex = Instance.new("Explosion")
        ex.Position = myRoot.Position + Vector3.new(math.random(-30,30), 0, math.random(-30,30))
        ex.BlastRadius = 8
        ex.BlastPressure = 0
        ex.DestroyJointRadiusPercent = 0
        ex.Parent = workspace
        task.wait(0.08)
    end
end

-- ============================================================
-- FEATURES – FUN TAB
-- ============================================================
local function toggleChatSpam()
    toggles.chatSpam = not toggles.chatSpam
    if toggles.chatSpam then
        connections["chatSpam"] = RunService.Heartbeat:Connect(function()
            -- throttled via a counter
        end)
        task.spawn(function()
            while toggles.chatSpam do
                local msg = SPAM_MESSAGES[math.random(1, #SPAM_MESSAGES)]
                Chat:Chat(lp.Character and lp.Character.Head, msg, Enum.ChatColor.Red)
                task.wait(1.5)
            end
        end)
    else
        clearConnection("chatSpam")
    end
    return toggles.chatSpam
end

local function dance()
    local hum = getHum()
    if not hum then return end
    local anim = Instance.new("Animation")
    anim.AnimationId = "rbxassetid://507770239"
    local track = hum:LoadAnimation(anim)
    track:Play()
end

local followTarget = nil

local function toggleFollow(targetName)
    toggles.follow = not toggles.follow
    if toggles.follow then
        followTarget = Players:FindFirstChild(targetName or "")
        connections["follow"] = RunService.Heartbeat:Connect(function()
            if not followTarget or not followTarget.Character then return end
            local myRoot    = getRoot()
            local theirRoot = followTarget.Character:FindFirstChild("HumanoidRootPart")
            local hum       = getHum()
            if myRoot and theirRoot and hum then
                hum:MoveTo(theirRoot.Position)
            end
        end)
    else
        clearConnection("follow")
    end
    return toggles.follow
end

local orbitTarget = nil
local orbitAngle  = 0

local function toggleOrbit(targetName)
    toggles.orbit = not toggles.orbit
    if toggles.orbit then
        orbitTarget = Players:FindFirstChild(targetName or "")
        connections["orbit"] = RunService.Heartbeat:Connect(function(dt)
            if not orbitTarget or not orbitTarget.Character then return end
            local theirRoot = orbitTarget.Character:FindFirstChild("HumanoidRootPart")
            local myRoot    = getRoot()
            if not theirRoot or not myRoot then return end
            orbitAngle = orbitAngle + dt * 2
            local radius = 8
            local ox = theirRoot.Position.X + math.cos(orbitAngle) * radius
            local oz = theirRoot.Position.Z + math.sin(orbitAngle) * radius
            myRoot.CFrame = CFrame.new(ox, theirRoot.Position.Y, oz)
        end)
    else
        clearConnection("orbit")
    end
    return toggles.orbit
end

local function toggleParticles()
    toggles.particles = not toggles.particles
    local root = getRoot()
    if not root then return toggles.particles end
    if toggles.particles then
        local pe = Instance.new("ParticleEmitter")
        pe.Name         = "TrollParticles"
        pe.Rate         = 200
        pe.Lifetime     = NumberRange.new(1, 3)
        pe.Speed        = NumberRange.new(10, 30)
        pe.Color        = ColorSequence.new{
            ColorSequenceKeypoint.new(0, Color3.fromRGB(255,0,255)),
            ColorSequenceKeypoint.new(0.5, Color3.fromRGB(0,255,0)),
            ColorSequenceKeypoint.new(1, Color3.fromRGB(0,200,255)),
        }
        pe.Parent = root
    else
        local pe = root:FindFirstChild("TrollParticles")
        if pe then pe:Destroy() end
    end
    return toggles.particles
end

local function toggleRainbowName()
    toggles.rainbow = not toggles.rainbow
    local char = getChar()
    if not char then return toggles.rainbow end
    if toggles.rainbow then
        local bb = Instance.new("BillboardGui")
        bb.Name           = "RainbowName"
        bb.Size           = UDim2.new(0, 200, 0, 50)
        bb.StudsOffset    = Vector3.new(0, 3, 0)
        bb.AlwaysOnTop    = true
        bb.Parent         = char:FindFirstChild("Head") or char

        local lbl = Instance.new("TextLabel")
        lbl.Size            = UDim2.new(1,0,1,0)
        lbl.BackgroundTransparency = 1
        lbl.Text            = lp.Name
        lbl.TextScaled      = true
        lbl.Font            = Enum.Font.SciFi
        lbl.Parent          = bb

        local hue = 0
        connections["rainbow"] = RunService.Heartbeat:Connect(function(dt)
            hue = (hue + dt * 0.5) % 1
            lbl.TextColor3 = Color3.fromHSV(hue, 1, 1)
        end)
    else
        clearConnection("rainbow")
        local head = char:FindFirstChild("Head")
        if head then
            local bb = head:FindFirstChild("RainbowName")
            if bb then bb:Destroy() end
        end
    end
    return toggles.rainbow
end

local function playMusic()
    local ids = {142376088, 130776500, 153475156, 130983429}
    local snd = Instance.new("Sound")
    snd.SoundId = "rbxassetid://" .. tostring(ids[math.random(1,#ids)])
    snd.Volume  = 2
    snd.Parent  = workspace
    snd:Play()
    game:GetService("Debris"):AddItem(snd, 30)
end

local function stopAllChaos()
    for key, conn in pairs(connections) do
        conn:Disconnect()
        connections[key] = nil
    end
    for k in pairs(toggles) do toggles[k] = false end
    local hum = getHum()
    if hum then
        hum.WalkSpeed    = 16
        hum.JumpPower    = 50
        hum.MaxHealth    = 100
        hum.PlatformStand = false
    end
    if flyBodyVel  then flyBodyVel:Destroy()  end
    if flyBodyGyro then flyBodyGyro:Destroy() end
    workspace.Gravity  = 196.2
    Lighting.FogEnd    = 100000
    Lighting.ClockTime = 14
    Lighting.Ambient   = Color3.fromRGB(70,70,70)
end

-- ============================================================
-- UI
-- ============================================================
local function rgb(r,g,b) return Color3.fromRGB(r,g,b) end

local gui = Instance.new("ScreenGui")
gui.Name            = "TROLLGUI_9000"
gui.ResetOnSpawn    = false
gui.ZIndexBehavior  = Enum.ZIndexBehavior.Sibling
gui.Parent          = lp:WaitForChild("PlayerGui")

-- MAIN FRAME
local main = Instance.new("Frame")
main.Name            = "MainFrame"
main.Size            = UDim2.new(0, 420, 0, 520)
main.Position        = UDim2.new(0.5, -210, 0.5, -260)
main.BackgroundColor3 = rgb(20, 0, 40)
main.BorderSizePixel = 8
main.BorderColor3    = rgb(255, 0, 255)
main.Active          = true
main.Draggable       = true
main.Parent          = gui

-- TITLE BAR
local titleBar = Instance.new("Frame")
titleBar.Size            = UDim2.new(1, 0, 0, 40)
titleBar.BackgroundColor3 = rgb(255, 0, 128)
titleBar.BorderSizePixel = 0
titleBar.Parent          = main

local titleLabel = Instance.new("TextLabel")
titleLabel.Size            = UDim2.new(1, -40, 1, 0)
titleLabel.BackgroundTransparency = 1
titleLabel.Text            = "*** ULTRA TROLL SCRIPT 9000 ***"
titleLabel.TextColor3      = rgb(255, 255, 0)
titleLabel.Font            = Enum.Font.SciFi
titleLabel.TextScaled      = true
titleLabel.Parent          = titleBar

-- close button
local closeBtn = Instance.new("TextButton")
closeBtn.Size            = UDim2.new(0, 36, 0, 36)
closeBtn.Position        = UDim2.new(1, -38, 0, 2)
closeBtn.BackgroundColor3 = rgb(255, 0, 0)
closeBtn.BorderSizePixel = 4
closeBtn.BorderColor3    = rgb(0,0,0)
closeBtn.Text            = "X"
closeBtn.TextColor3      = rgb(255, 255, 0)
closeBtn.Font            = Enum.Font.GothamBold
closeBtn.TextScaled      = true
closeBtn.Parent          = titleBar
closeBtn.MouseButton1Click:Connect(function() main.Visible = not main.Visible end)

-- rainbow title tween
local titleHue = 0
RunService.Heartbeat:Connect(function(dt)
    titleHue = (titleHue + dt * 0.8) % 1
    titleBar.BackgroundColor3 = Color3.fromHSV(titleHue, 1, 1)
    titleLabel.TextColor3     = Color3.fromHSV((titleHue + 0.5) % 1, 1, 1)
end)

-- SUBTEXT
local subLabel = Instance.new("TextLabel")
subLabel.Size            = UDim2.new(1, 0, 0, 18)
subLabel.Position        = UDim2.new(0, 0, 0, 40)
subLabel.BackgroundColor3 = rgb(0, 255, 0)
subLabel.BorderSizePixel = 3
subLabel.BorderColor3    = rgb(255,0,255)
subLabel.Text            = ">> NUR FUER EIGENE SPIELE!! <<"
subLabel.TextColor3      = rgb(0, 0, 0)
subLabel.Font            = Enum.Font.Antique
subLabel.TextScaled      = true
subLabel.Parent          = main

-- TAB BUTTONS ROW
local tabRow = Instance.new("Frame")
tabRow.Size            = UDim2.new(1, 0, 0, 34)
tabRow.Position        = UDim2.new(0, 0, 0, 58)
tabRow.BackgroundColor3 = rgb(40, 0, 60)
tabRow.BorderSizePixel = 0
tabRow.Parent          = main

local tabNames   = {"PLAYER", "WELT", "CHAOS", "FUN"}
local tabColors  = {rgb(255,0,128), rgb(0,200,0), rgb(255,100,0), rgb(0,180,255)}
local tabFrames  = {}
local tabButtons = {}

for i, name in ipairs(tabNames) do
    local btn = Instance.new("TextButton")
    btn.Size            = UDim2.new(0.25, -2, 1, -4)
    btn.Position        = UDim2.new((i-1)*0.25, 1, 0, 2)
    btn.BackgroundColor3 = tabColors[i]
    btn.BorderSizePixel = 3
    btn.BorderColor3    = rgb(0,0,0)
    btn.Text            = name
    btn.TextColor3      = rgb(255,255,0)
    btn.Font            = Enum.Font.SciFi
    btn.TextScaled      = true
    btn.Parent          = tabRow
    tabButtons[i]       = btn
end

-- CONTENT AREA
local contentArea = Instance.new("Frame")
contentArea.Size            = UDim2.new(1, 0, 1, -130)
contentArea.Position        = UDim2.new(0, 0, 0, 92)
contentArea.BackgroundTransparency = 1
contentArea.ClipsDescendants = true
contentArea.Parent          = main

-- Create tab scroll frames
for i = 1, 4 do
    local sf = Instance.new("ScrollingFrame")
    sf.Size            = UDim2.new(1, 0, 1, 0)
    sf.Position        = UDim2.new(0,0,0,0)
    sf.BackgroundColor3 = rgb(10, 0, 30)
    sf.BorderSizePixel = 0
    sf.ScrollBarThickness = 8
    sf.ScrollBarImageColor3 = tabColors[i]
    sf.CanvasSize      = UDim2.new(0, 0, 0, 0)
    sf.AutomaticCanvasSize = Enum.AutomaticSize.Y
    sf.Visible         = (i == 1)
    sf.Parent          = contentArea
    tabFrames[i]       = sf

    local layout = Instance.new("UIGridLayout")
    layout.CellSize     = UDim2.new(0.48, 0, 0, 44)
    layout.CellPadding  = UDim2.new(0.01, 0, 0, 6)
    layout.SortOrder    = Enum.SortOrder.LayoutOrder
    layout.Parent       = sf
end

-- Tab switching
for i, btn in ipairs(tabButtons) do
    btn.MouseButton1Click:Connect(function()
        for j, f in ipairs(tabFrames) do
            f.Visible = (j == i)
            tabButtons[j].BackgroundColor3 = (j == i) and tabColors[j] or rgb(60,60,60)
        end
    end)
end

-- STOP ALL BUTTON at bottom
local stopBtn = Instance.new("TextButton")
stopBtn.Size            = UDim2.new(1, -10, 0, 32)
stopBtn.Position        = UDim2.new(0, 5, 1, -38)
stopBtn.BackgroundColor3 = rgb(255, 0, 0)
stopBtn.BorderSizePixel = 5
stopBtn.BorderColor3    = rgb(255, 255, 0)
stopBtn.Text            = "!! STOP ALL CHAOS !!"
stopBtn.TextColor3      = rgb(255, 255, 255)
stopBtn.Font            = Enum.Font.GothamBold
stopBtn.TextScaled      = true
stopBtn.Parent          = main
stopBtn.MouseButton1Click:Connect(stopAllChaos)

-- ============================================================
-- BUTTON FACTORY
-- ============================================================
local btnColors = {
    rgb(255,0,180), rgb(0,255,80), rgb(255,165,0), rgb(0,200,255),
    rgb(200,0,255), rgb(255,255,0), rgb(0,255,200), rgb(255,80,80),
}
local colorIdx = 0

local function makeButton(parent, text, onclick)
    colorIdx = colorIdx + 1
    local col = btnColors[(colorIdx % #btnColors) + 1]

    local btn = Instance.new("TextButton")
    btn.BackgroundColor3 = col
    btn.BorderSizePixel  = 4
    btn.BorderColor3     = rgb(0,0,0)
    btn.Text             = text
    btn.TextColor3       = rgb(0,0,0)
    btn.Font             = Enum.Font.SciFi
    btn.TextScaled       = true
    btn.LayoutOrder      = colorIdx
    btn.AutoButtonColor  = true
    btn.Parent           = parent

    local activeOverlay = Instance.new("Frame")
    activeOverlay.Size            = UDim2.new(1,0,1,0)
    activeOverlay.BackgroundColor3 = rgb(0,0,0)
    activeOverlay.BackgroundTransparency = 1
    activeOverlay.BorderSizePixel = 0
    activeOverlay.ZIndex          = btn.ZIndex + 1
    activeOverlay.Parent          = btn

    btn.MouseButton1Click:Connect(function()
        local result = onclick()
        if result == true then
            activeOverlay.BackgroundTransparency = 0.5
            btn.TextColor3 = rgb(255, 255, 0)
        elseif result == false then
            activeOverlay.BackgroundTransparency = 1
            btn.TextColor3 = rgb(0, 0, 0)
        end
    end)

    return btn
end

local function makeSimpleButton(parent, text, onclick)
    colorIdx = colorIdx + 1
    local col = btnColors[(colorIdx % #btnColors) + 1]
    local btn = Instance.new("TextButton")
    btn.BackgroundColor3 = col
    btn.BorderSizePixel  = 4
    btn.BorderColor3     = rgb(0,0,0)
    btn.Text             = text
    btn.TextColor3       = rgb(0,0,0)
    btn.Font             = Enum.Font.Antique
    btn.TextScaled       = true
    btn.LayoutOrder      = colorIdx
    btn.AutoButtonColor  = true
    btn.Parent           = parent
    btn.MouseButton1Click:Connect(onclick)
    return btn
end

-- ============================================================
-- POPULATE TABS
-- ============================================================

-- TAB 1 – PLAYER
makeButton(tabFrames[1], "SPEED HACK xD",       toggleSpeed)
makeButton(tabFrames[1], "MEGA JUMP!!!",         toggleJump)
makeButton(tabFrames[1], "FLY (WASD+SPACE)",     toggleFly)
makeButton(tabFrames[1], "NOCLIP",               toggleNoclip)
makeButton(tabFrames[1], "INF JUMP",             toggleInfJump)
makeButton(tabFrames[1], "SPIN DREHEN",          toggleSpin)
makeButton(tabFrames[1], "GOD MODE >:)",         toggleGod)
makeButton(tabFrames[1], "INVISIBLE",            toggleInvisible)
makeSimpleButton(tabFrames[1], "RIESEN GROSS",   setGiant)
makeSimpleButton(tabFrames[1], "WINZIG KLEIN",   setTiny)
makeButton(tabFrames[1], "ANTI-AFK",             toggleAfk)

-- TAB 2 – WELT
makeButton(tabFrames[2], "SCHWERKRAFT AUS",       toggleGravity)
makeButton(tabFrames[2], "NEBEL CHAOS",           toggleFog)
makeSimpleButton(tabFrames[2], "NACHT",           setNight)
makeSimpleButton(tabFrames[2], "TAG",             setDay)
makeButton(tabFrames[2], "RAINBOW SKY",           toggleRainbowSky)
makeButton(tabFrames[2], "AMBIENT WAHNSINN",      toggleAmbientChaos)

-- TAB 3 – CHAOS
makeSimpleButton(tabFrames[3], "FLING ALLE!!!",   flingPlayers)
makeSimpleButton(tabFrames[3], "EINFRIEREN",      freezePlayers)
makeSimpleButton(tabFrames[3], "AUFTAUEN",        unfreezePlayers)
makeSimpleButton(tabFrames[3], "TELE ZU MIR",     teleportToMe)
makeSimpleButton(tabFrames[3], "ALLE RIESIG",     giantAll)
makeSimpleButton(tabFrames[3], "ALLE WINZIG",     tinyAll)
makeSimpleButton(tabFrames[3], "ALLE STERBEN",    killAll)
makeSimpleButton(tabFrames[3], "ALLE DREHEN",     spinAll)
makeSimpleButton(tabFrames[3], "FEUER!!",         fireAll)
makeSimpleButton(tabFrames[3], "RAUCH!!",         smokeAll)
makeSimpleButton(tabFrames[3], "EXPLOSION RAIN",  function()
    task.spawn(explosionRain)
end)

-- TAB 4 – FUN
makeButton(tabFrames[4], "CHAT SPAM",             toggleChatSpam)
makeSimpleButton(tabFrames[4], "TANZEN!!",        dance)
makeButton(tabFrames[4], "PARTIKEL STORM",        toggleParticles)
makeButton(tabFrames[4], "RAINBOW NAME",          toggleRainbowName)
makeSimpleButton(tabFrames[4], "MUSIK SPAM",      playMusic)

-- Follow / Orbit need player name input
local nameInput = Instance.new("TextBox")
nameInput.Size            = UDim2.new(1, -10, 0, 34)
nameInput.Position        = UDim2.new(0, 5, 0, 0)
nameInput.BackgroundColor3 = rgb(255, 255, 0)
nameInput.BorderSizePixel = 4
nameInput.BorderColor3    = rgb(255, 0, 255)
nameInput.PlaceholderText = "SPIELER NAME EINGEBEN..."
nameInput.Text            = ""
nameInput.TextColor3      = rgb(0, 0, 0)
nameInput.Font            = Enum.Font.Antique
nameInput.TextScaled      = true
nameInput.LayoutOrder     = 99
nameInput.Parent          = tabFrames[4]

makeButton(tabFrames[4], "FOLGEN",    function() return toggleFollow(nameInput.Text) end)
makeButton(tabFrames[4], "UMKREISEN", function() return toggleOrbit(nameInput.Text) end)

-- ============================================================
-- NOTIFY ON SPAWN (so the UI resets after respawn)
-- ============================================================
lp.CharacterAdded:Connect(function()
    for k, v in pairs(toggles) do
        if v then
            toggles[k] = false
        end
    end
    for key, conn in pairs(connections) do
        conn:Disconnect()
        connections[key] = nil
    end
end)

print("TROLL SCRIPT 9000 GELADEN!! viel spass :)")
