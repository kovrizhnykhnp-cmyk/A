--[[
  🔥 PRO HACK MENU v4.1 - КОМПАКТНАЯ ВЕРСИЯ 🔥
  - Уменьшенный размер для удобства
  - Закрытие: ПКМ по меню, кнопка ✕, клавиша INSERT
  - Сохранены все функции
]]

if not game:IsLoaded() then game.Loaded:Wait() end

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")
local Lighting = game:GetService("Lighting")
local LocalPlayer = Players.LocalPlayer
local Camera = workspace.CurrentCamera
local Mouse = LocalPlayer:GetMouse()

-- Состояния
local Enabled = {
    ESP = false, Invis = false, Speed = false, Jump = false,
    Noclip = false, Fly = false, AntiAFK = false, AutoGrab = false,
    FullBright = false, Teleport = false
}

-- Значения
local Values = { Speed = 2, Jump = 2.5, Fly = 50 }

-- Коннекты и объекты
local Connections = {}
local Highlights = {}
local MenuOpen = true

-- Цвета
local Colors = {
    Background = Color3.fromRGB(20, 20, 30),
    Secondary = Color3.fromRGB(30, 30, 45),
    Accent = Color3.fromRGB(100, 60, 255),
    Green = Color3.fromRGB(40, 200, 100),
    Red = Color3.fromRGB(255, 60, 60),
    Text = Color3.fromRGB(255, 255, 255),
    TextSecondary = Color3.fromRGB(160, 160, 180)
}

-- Создание GUI
local Gui = Instance.new("ScreenGui")
Gui.Name = "ProHackMenu"
Gui.ResetOnSpawn = false
Gui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
Gui.Parent = LocalPlayer:WaitForChild("PlayerGui")

-- Главный контейнер (компактный размер)
local Main = Instance.new("Frame")
Main.Name = "Main"
Main.Size = UDim2.new(0, 420, 0, 460)  -- Уменьшенный размер
Main.Position = UDim2.new(0.5, -210, 0.5, -230)
Main.BackgroundColor3 = Colors.Background
Main.BorderSizePixel = 0
Main.ClipsDescendants = true
Main.Active = true
Main.Draggable = true
Main.Parent = Gui

-- Тень
local Shadow = Instance.new("Frame")
Shadow.Size = UDim2.new(1, 12, 1, 12)
Shadow.Position = UDim2.new(0, -6, 0, -6)
Shadow.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
Shadow.BackgroundTransparency = 0.5
Shadow.BorderSizePixel = 0
Shadow.ZIndex = 0
Shadow.Parent = Main

-- Скругление
local MainCorner = Instance.new("UICorner")
MainCorner.CornerRadius = UDim.new(0, 8)
MainCorner.Parent = Main

-- Градиентная полоса сверху
local TopBar = Instance.new("Frame")
TopBar.Size = UDim2.new(1, 0, 0, 3)
TopBar.BackgroundColor3 = Colors.Accent
TopBar.BorderSizePixel = 0
TopBar.Parent = Main

-- Компактный заголовок
local Header = Instance.new("Frame")
Header.Size = UDim2.new(1, 0, 0, 36)
Header.BackgroundColor3 = Color3.fromRGB(15, 15, 25)
Header.BorderSizePixel = 0
Header.Parent = Main

local HeaderCorner = Instance.new("UICorner")
HeaderCorner.CornerRadius = UDim.new(0, 8)
HeaderCorner.Parent = Header

-- Название
local TitleText = Instance.new("TextLabel")
TitleText.Size = UDim2.new(0, 150, 1, 0)
TitleText.Position = UDim2.new(0, 12, 0, 0)
TitleText.BackgroundTransparency = 1
TitleText.Text = "⚡ HACK MENU PRO"
TitleText.TextColor3 = Colors.Text
TitleText.TextScaled = true
TitleText.Font = Enum.Font.GothamBold
TitleText.TextXAlignment = Enum.TextXAlignment.Left
TitleText.Parent = Header

-- Версия
local Version = Instance.new("TextLabel")
Version.Size = UDim2.new(0, 45, 0, 18)
Version.Position = UDim2.new(0, 170, 0, 9)
Version.BackgroundColor3 = Colors.Accent
Version.BorderSizePixel = 0
Version.Text = "v4.1"
Version.TextColor3 = Colors.Text
Version.TextScaled = true
Version.Font = Enum.Font.GothamBold
Version.Parent = Header

local VersionCorner = Instance.new("UICorner")
VersionCorner.CornerRadius = UDim.new(0, 4)
VersionCorner.Parent = Version

-- Кнопка закрытия
local CloseBtn = Instance.new("TextButton")
CloseBtn.Size = UDim2.new(0, 24, 0, 24)
CloseBtn.Position = UDim2.new(1, -32, 0, 6)
CloseBtn.BackgroundColor3 = Color3.fromRGB(255, 255, 255, 0.1)
CloseBtn.BorderSizePixel = 0
CloseBtn.Text = "✕"
CloseBtn.TextColor3 = Colors.Text
CloseBtn.TextScaled = true
CloseBtn.Font = Enum.Font.GothamBold
CloseBtn.Parent = Header

local CloseCorner = Instance.new("UICorner")
CloseCorner.CornerRadius = UDim.new(0, 6)
CloseCorner.Parent = CloseBtn

-- Функция закрытия меню
local function HideMenu()
    MenuOpen = false
    Main.Visible = false
end

local function ShowMenu()
    MenuOpen = true
    Main.Visible = true
end

-- Закрытие по кнопке
CloseBtn.MouseButton1Click:Connect(HideMenu)

-- Закрытие по ПКМ на меню
Main.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton2 then
        HideMenu()
    end
end)

-- Анимация кнопки закрытия
CloseBtn.MouseEnter:Connect(function()
    TweenService:Create(CloseBtn, TweenInfo.new(0.15), {BackgroundColor3 = Colors.Red}):Play()
end)
CloseBtn.MouseLeave:Connect(function()
    TweenService:Create(CloseBtn, TweenInfo.new(0.15), {BackgroundColor3 = Color3.fromRGB(255, 255, 255, 0.1)}):Play()
end)

-- Вкладки
local tabNames = {"Главное", "Игрок", "Мир", "Настройки"}
local TabButtons = {}

local TabBar = Instance.new("Frame")
TabBar.Size = UDim2.new(1, 0, 0, 28)
TabBar.Position = UDim2.new(0, 0, 0, 36)
TabBar.BackgroundColor3 = Color3.fromRGB(25, 25, 38)
TabBar.BorderSizePixel = 0
TabBar.Parent = Main

for i, name in ipairs(tabNames) do
    local btn = Instance.new("TextButton")
    btn.Size = UDim2.new(0.25, -2, 1, 0)
    btn.Position = UDim2.new((i-1) * 0.25, 0, 0, 0)
    btn.BackgroundColor3 = i == 1 and Colors.Accent or Color3.fromRGB(25, 25, 38)
    btn.BorderSizePixel = 0
    btn.Text = name
    btn.TextColor3 = Colors.Text
    btn.TextScaled = true
    btn.Font = Enum.Font.GothamSemibold
    btn.Parent = TabBar
    table.insert(TabButtons, btn)
end

-- Страницы контента
local Pages = {}
for i = 1, 4 do
    local page = Instance.new("ScrollingFrame")
    page.Size = UDim2.new(1, 0, 1, -64)
    page.Position = UDim2.new(0, 0, 0, 64)
    page.BackgroundTransparency = 1
    page.BorderSizePixel = 0
    page.ScrollBarThickness = 2
    page.ScrollBarImageColor3 = Colors.Accent
    page.CanvasSize = UDim2.new(0, 0, 0, 800)
    page.Visible = i == 1
    page.Parent = Main
    
    local content = Instance.new("Frame")
    content.Size = UDim2.new(1, 0, 0, 800)
    content.BackgroundTransparency = 1
    content.Parent = page
    Pages[i] = page
end

-- Переключение вкладок
for i, btn in ipairs(TabButtons) do
    btn.MouseButton1Click:Connect(function()
        for j, b in ipairs(TabButtons) do
            b.BackgroundColor3 = Color3.fromRGB(25, 25, 38)
        end
        btn.BackgroundColor3 = Colors.Accent
        
        for j, page in ipairs(Pages) do
            page.Visible = j == i
        end
    end)
end

-- Функция создания кнопки (компактная)
local function CreateButton(parent, y, text, color, callback)
    local Btn = Instance.new("TextButton")
    Btn.Size = UDim2.new(1, -16, 0, 36)
    Btn.Position = UDim2.new(0, 8, 0, y)
    Btn.BackgroundColor3 = color or Colors.Secondary
    Btn.BorderSizePixel = 0
    Btn.Text = text
    Btn.TextColor3 = Colors.Text
    Btn.TextScaled = true
    Btn.Font = Enum.Font.GothamSemibold
    Btn.AutoButtonColor = false
    Btn.Parent = parent
    
    local Corner = Instance.new("UICorner")
    Corner.CornerRadius = UDim.new(0, 5)
    Corner.Parent = Btn
    
    Btn.MouseEnter:Connect(function()
        TweenService:Create(Btn, TweenInfo.new(0.12), {BackgroundColor3 = (color or Colors.Secondary):Lerp(Color3.fromRGB(255,255,255), 0.08)}):Play()
    end)
    Btn.MouseLeave:Connect(function()
        TweenService:Create(Btn, TweenInfo.new(0.12), {BackgroundColor3 = color or Colors.Secondary}):Play()
    end)
    
    Btn.MouseButton1Click:Connect(callback)
    return Btn
end

-- Функция создания слайдера
local function CreateSlider(parent, y, label, val, max, callback)
    local Frame = Instance.new("Frame")
    Frame.Size = UDim2.new(1, -16, 0, 36)
    Frame.Position = UDim2.new(0, 8, 0, y)
    Frame.BackgroundColor3 = Colors.Secondary
    Frame.BorderSizePixel = 0
    Frame.Parent = parent
    
    local Corner = Instance.new("UICorner")
    Corner.CornerRadius = UDim.new(0, 5)
    Corner.Parent = Frame
    
    local Lbl = Instance.new("TextLabel")
    Lbl.Size = UDim2.new(0.45, 0, 1, 0)
    Lbl.Position = UDim2.new(0, 8, 0, 0)
    Lbl.BackgroundTransparency = 1
    Lbl.Text = label .. ": x" .. val
    Lbl.TextColor3 = Colors.TextSecondary
    Lbl.TextScaled = true
    Lbl.Font = Enum.Font.Gotham
    Lbl.TextXAlignment = Enum.TextXAlignment.Left
    Lbl.Parent = Frame
    
    local Input = Instance.new("TextBox")
    Input.Size = UDim2.new(0.4, 0, 0.55, 0)
    Input.Position = UDim2.new(0.55, 0, 0.225, 0)
    Input.BackgroundColor3 = Color3.fromRGB(40, 40, 55)
    Input.BorderSizePixel = 0
    Input.Text = tostring(val)
    Input.TextColor3 = Colors.Text
    Input.TextScaled = true
    Input.Font = Enum.Font.Gotham
    Input.ClearTextOnFocus = false
    Input.Parent = Frame
    
    local InputCorner = Instance.new("UICorner")
    InputCorner.CornerRadius = UDim.new(0, 4)
    InputCorner.Parent = Input
    
    Input.FocusLost:Connect(function(enter)
        if enter then
            local num = tonumber(Input.Text)
            if num and num > 0 and num <= max then
                callback(num)
                Lbl.Text = label .. ": x" .. num
            else
                Input.Text = tostring(val)
            end
        end
    end)
    
    return Lbl
end

-- Заполнение страниц
local MainPage = Pages[1]:FindFirstChildOfClass("Frame")
local yPos = 8

local ESPBtn = CreateButton(MainPage, yPos, "🎯 ESP [OFF]", Colors.Secondary, function()
    Enabled.ESP = not Enabled.ESP
    ESPBtn.Text = "🎯 ESP [" .. (Enabled.ESP and "ON" or "OFF") .. "]"
    ESPBtn.BackgroundColor3 = Enabled.ESP and Colors.Green or Colors.Secondary
    if Enabled.ESP then StartESP() else StopESP() end
end)
yPos += 42

local InvisBtn = CreateButton(MainPage, yPos, "👻 Невидимость [OFF]", Colors.Secondary, function()
    Enabled.Invis = not Enabled.Invis
    InvisBtn.Text = "👻 Невидимость [" .. (Enabled.Invis and "ON" or "OFF") .. "]"
    InvisBtn.BackgroundColor3 = Enabled.Invis and Colors.Green or Colors.Secondary
    ToggleInvisibility()
end)
yPos += 42

local SpeedBtn = CreateButton(MainPage, yPos, "⚡ Скорость [OFF]", Colors.Secondary, function()
    Enabled.Speed = not Enabled.Speed
    SpeedBtn.Text = "⚡ Скорость [" .. (Enabled.Speed and "ON" or "OFF") .. "]"
    SpeedBtn.BackgroundColor3 = Enabled.Speed and Colors.Green or Colors.Secondary
    UpdateSpeed()
end)
yPos += 42

CreateSlider(MainPage, yPos, "Множитель скорости", Values.Speed, 10, function(v) Values.Speed = v; if Enabled.Speed then UpdateSpeed() end end)
yPos += 42

local JumpBtn = CreateButton(MainPage, yPos, "🦘 Прыжок [OFF]", Colors.Secondary, function()
    Enabled.Jump = not Enabled.Jump
    JumpBtn.Text = "🦘 Прыжок [" .. (Enabled.Jump and "ON" or "OFF") .. "]"
    JumpBtn.BackgroundColor3 = Enabled.Jump and Colors.Green or Colors.Secondary
    UpdateJump()
end)
yPos += 42

CreateSlider(MainPage, yPos, "Множитель прыжка", Values.Jump, 5, function(v) Values.Jump = v; if Enabled.Jump then UpdateJump() end end)
yPos += 42

local FlyBtn = CreateButton(MainPage, yPos, "🕊️ Полёт [OFF]", Colors.Secondary, function()
    Enabled.Fly = not Enabled.Fly
    FlyBtn.Text = "🕊️ Полёт [" .. (Enabled.Fly and "ON" or "OFF") .. "]"
    FlyBtn.BackgroundColor3 = Enabled.Fly and Colors.Green or Colors.Secondary
    ToggleFly()
end)
yPos += 42

local NoclipBtn = CreateButton(MainPage, yPos, "🧱 Noclip [OFF]", Colors.Secondary, function()
    Enabled.Noclip = not Enabled.Noclip
    NoclipBtn.Text = "🧱 Noclip [" .. (Enabled.Noclip and "ON" or "OFF") .. "]"
    NoclipBtn.BackgroundColor3 = Enabled.Noclip and Colors.Green or Colors.Secondary
    ToggleNoclip()
end)

-- Страница Игрок
local PlayerPage = Pages[2]:FindFirstChildOfClass("Frame")
local pyPos = 8

local AntiAFKBtn = CreateButton(PlayerPage, pyPos, "⏰ Anti-AFK [OFF]", Colors.Secondary, function()
    Enabled.AntiAFK = not Enabled.AntiAFK
    AntiAFKBtn.Text = "⏰ Anti-AFK [" .. (Enabled.AntiAFK and "ON" or "OFF") .. "]"
    AntiAFKBtn.BackgroundColor3 = Enabled.AntiAFK and Colors.Green or Colors.Secondary
    ToggleAntiAFK()
end)
pyPos += 42

local AutoGrabBtn = CreateButton(PlayerPage, pyPos, "🔫 Автоподбор [OFF]", Colors.Secondary, function()
    Enabled.AutoGrab = not Enabled.AutoGrab
    AutoGrabBtn.Text = "🔫 Автоподбор [" .. (Enabled.AutoGrab and "ON" or "OFF") .. "]"
    AutoGrabBtn.BackgroundColor3 = Enabled.AutoGrab and Colors.Green or Colors.Secondary
    if Enabled.AutoGrab then StartAutoGrab() else StopAutoGrab() end
end)
pyPos += 42

local TeleportBtn = CreateButton(PlayerPage, pyPos, "📡 Телепорт [OFF]", Colors.Secondary, function()
    Enabled.Teleport = not Enabled.Teleport
    TeleportBtn.Text = "📡 Телепорт [" .. (Enabled.Teleport and "ON" or "OFF") .. "]"
    TeleportBtn.BackgroundColor3 = Enabled.Teleport and Colors.Green or Colors.Secondary
end)

-- Страница Мир
local WorldPage = Pages[3]:FindFirstChildOfClass("Frame")
local wyPos = 8

local FullBrightBtn = CreateButton(WorldPage, wyPos, "☀️ FullBright [OFF]", Colors.Secondary, function()
    Enabled.FullBright = not Enabled.FullBright
    FullBrightBtn.Text = "☀️ FullBright [" .. (Enabled.FullBright and "ON" or "OFF") .. "]"
    FullBrightBtn.BackgroundColor3 = Enabled.FullBright and Colors.Green or Colors.Secondary
    ToggleFullBright()
end)

-- Страница Настройки
local SettingsPage = Pages[4]:FindFirstChildOfClass("Frame")
local syPos = 8

local InfoFrame = Instance.new("Frame")
InfoFrame.Size = UDim2.new(1, -16, 0, 120)
InfoFrame.Position = UDim2.new(0, 8, 0, syPos)
InfoFrame.BackgroundColor3 = Colors.Secondary
InfoFrame.BorderSizePixel = 0
InfoFrame.Parent = SettingsPage

local InfoCorner = Instance.new("UICorner")
InfoCorner.CornerRadius = UDim.new(0, 5)
InfoCorner.Parent = InfoFrame

local InfoText = Instance.new("TextLabel")
InfoText.Size = UDim2.new(1, -12, 1, -12)
InfoText.Position = UDim2.new(0, 6, 0, 6)
InfoText.BackgroundTransparency = 1
InfoText.Text = "🔑 УПРАВЛЕНИЕ\n\nZ - ESP | X - Невидимость\nC - Скорость | V - Прыжок\nN - Noclip | G - Телепорт\nINSERT - Скрыть/Показать\nПКМ - Закрыть меню"
InfoText.TextColor3 = Colors.TextSecondary
InfoText.TextScaled = true
InfoText.Font = Enum.Font.Gotham
InfoText.TextXAlignment = Enum.TextXAlignment.Left
InfoText.TextYAlignment = Enum.TextYAlignment.Top
InfoText.RichText = true
InfoText.Parent = InfoFrame

-- ФУНКЦИИ (без изменений, но добавлены проверки)

function StartESP()
    StopESP()
    for _, plr in pairs(Players:GetPlayers()) do
        if plr ~= LocalPlayer and plr.Character then
            local hl = Instance.new("Highlight")
            hl.FillColor = Color3.fromRGB(255, 50, 50)
            hl.FillTransparency = 0.4
            hl.OutlineColor = Color3.fromRGB(255, 255, 255)
            hl.OutlineTransparency = 0.3
            hl.Parent = plr.Character
            Highlights[plr] = hl
        end
    end
end

function StopESP()
    for _, hl in pairs(Highlights) do
        if hl then hl:Destroy() end
    end
    Highlights = {}
end

function ToggleInvisibility()
    local char = LocalPlayer.Character
    if not char then return end
    for _, part in pairs(char:GetDescendants()) do
        if part:IsA("BasePart") then
            part.Transparency = Enabled.Invis and 1 or 0
            part.CanCollide = not Enabled.Invis
        end
    end
end

function UpdateSpeed()
    local hum = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("Humanoid")
    if hum then
        hum.WalkSpeed = Enabled.Speed and (16 * Values.Speed) or 16
    end
end

function UpdateJump()
    local hum = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("Humanoid")
    if hum then
        hum.JumpPower = Enabled.Jump and (50 * Values.Jump) or 50
    end
end

function ToggleFly()
    local char = LocalPlayer.Character
    if not char then return end
    local hum = char:FindFirstChild("Humanoid")
    local root = char:FindFirstChild("HumanoidRootPart")
    if not hum or not root then return end
    
    if Connections.Fly then Connections.Fly:Disconnect(); Connections.Fly = nil end
    
    if Enabled.Fly then
        local bg = Instance.new("BodyGyro")
        bg.CFrame = root.CFrame
        bg.MaxTorque = Vector3.new(400000, 400000, 400000)
        bg.P = 3000
        bg.Parent = root
        
        local bv = Instance.new("BodyVelocity")
        bv.MaxForce = Vector3.new(400000, 400000, 400000)
        bv.Velocity = Vector3.zero
        bv.P = 500
        bv.Parent = root
        
        Connections.Fly = RunService.RenderStepped:Connect(function()
            if not Enabled.Fly or not root or not bg or not bv then
                if Connections.Fly then Connections.Fly:Disconnect(); Connections.Fly = nil end
                pcall(function() bg:Destroy() end)
                pcall(function() bv:Destroy() end)
                if hum then hum.PlatformStand = false end
                return
            end
            
            bg.CFrame = Camera.CFrame
            
            local move = Vector3.zero
            if UserInputService:IsKeyDown(Enum.KeyCode.W) then move += Camera.CFrame.LookVector end
            if UserInputService:IsKeyDown(Enum.KeyCode.S) then move -= Camera.CFrame.LookVector end
            if UserInputService:IsKeyDown(Enum.KeyCode.A) then move -= Camera.CFrame.RightVector end
            if UserInputService:IsKeyDown(Enum.KeyCode.D) then move += Camera.CFrame.RightVector end
            if UserInputService:IsKeyDown(Enum.KeyCode.Space) then move += Vector3.new(0, 1, 0) end
            if UserInputService:IsKeyDown(Enum.KeyCode.LeftShift) then move -= Vector3.new(0, 1, 0) end
            
            bv.Velocity = move.Magnitude > 0 and move.Unit * Values.Fly or Vector3.zero
        end)
        
        hum.PlatformStand = true
    else
        hum.PlatformStand = false
    end
end

function ToggleNoclip()
    if Connections.Noclip then Connections.Noclip:Disconnect(); Connections.Noclip = nil end
    
    if Enabled.Noclip then
        Connections.Noclip = RunService.Stepped:Connect(function()
            local char = LocalPlayer.Character
            if char then
                for _, part in pairs(char:GetDescendants()) do
                    if part:IsA("BasePart") then part.CanCollide = false end
                end
            end
        end)
    else
        local char = LocalPlayer.Character
        if char then
            for _, part in pairs(char:GetDescendants()) do
                if part:IsA("BasePart") then part.CanCollide = true end
            end
        end
    end
end

function ToggleAntiAFK()
    if Connections.AntiAFK then Connections.AntiAFK:Disconnect(); Connections.AntiAFK = nil end
    
    if Enabled.AntiAFK then
        Connections.AntiAFK = RunService.RenderStepped:Connect(function()
            local hum = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("Humanoid")
            if hum then hum:ChangeState(Enum.HumanoidStateType.Running) end
        end)
    end
end

function ToggleFullBright()
    if Enabled.FullBright then
        Lighting.Brightness = 8
        Lighting.Ambient = Color3.fromRGB(255, 255, 255)
        Lighting.OutdoorAmbient = Color3.fromRGB(255, 255, 255)
    else
        Lighting.Brightness = 1
        Lighting.Ambient = Color3.fromRGB(127, 127, 127)
        Lighting.OutdoorAmbient = Color3.fromRGB(127, 127, 127)
    end
end

function StartAutoGrab()
    if Connections.AutoGrab then Connections.AutoGrab:Disconnect() end
    
    Connections.AutoGrab = RunService.RenderStepped:Connect(function()
        if not Enabled.AutoGrab then return end
        local char = LocalPlayer.Character
        if not char then return end
        local root = char:FindFirstChild("HumanoidRootPart")
        if not root then return end
        
        for _, obj in pairs(workspace:GetDescendants()) do
            if obj:IsA("Tool") then
                local name = obj.Name:lower()
                if name:match("gun") or name:match("sheriff") or name:match("revolver") or name:match("pistol") or name:match("rifle") then
                    if not char:FindFirstChild(obj.Name) and not LocalPlayer.Backpack:FindFirstChild(obj.Name) then
                        firetouchinterest(root, obj, 0)
                        task.wait()
                        firetouchinterest(root, obj, 1)
                    end
                end
            end
        end
    end)
end

function StopAutoGrab()
    if Connections.AutoGrab then Connections.AutoGrab:Disconnect(); Connections.AutoGrab = nil end
end

-- ГОРЯЧИЕ КЛАВИШИ
UserInputService.InputBegan:Connect(function(input, processed)
    if processed then return end
    
    local key = input.KeyCode
    
    -- Открыть/закрыть меню по INSERT
    if key == Enum.KeyCode.Insert then
        if MenuOpen then HideMenu() else ShowMenu() end
        return
    end
    
    if not MenuOpen then return end  -- Не обрабатывать горячие клавиши, если меню скрыто
    
    if key == Enum.KeyCode.Z then
        Enabled.ESP = not Enabled.ESP
        ESPBtn.Text = "🎯 ESP [" .. (Enabled.ESP and "ON" or "OFF") .. "]"
        ESPBtn.BackgroundColor3 = Enabled.ESP and Colors.Green or Colors.Secondary
        if Enabled.ESP then StartESP() else StopESP() end
    elseif key == Enum.KeyCode.X then
        Enabled.Invis = not Enabled.Invis
        InvisBtn.Text = "👻 Невидимость [" .. (Enabled.Invis and "ON" or "OFF") .. "]"
        InvisBtn.BackgroundColor3 = Enabled.Invis and Colors.Green or Colors.Secondary
        ToggleInvisibility()
    elseif key == Enum.KeyCode.C then
        Enabled.Speed = not Enabled.Speed
        SpeedBtn.Text = "⚡ Скорость [" .. (Enabled.Speed and "ON" or "OFF") .. "]"
        SpeedBtn.BackgroundColor3 = Enabled.Speed and Colors.Green or Colors.Secondary
        UpdateSpeed()
    elseif key == Enum.KeyCode.V then
        Enabled.Jump = not Enabled.Jump
        JumpBtn.Text = "🦘 Прыжок [" .. (Enabled.Jump and "ON" or "OFF") .. "]"
        JumpBtn.BackgroundColor3 = Enabled.Jump and Colors.Green or Colors.Secondary
        UpdateJump()
    elseif key == Enum.KeyCode.N then
        Enabled.Noclip = not Enabled.Noclip
        NoclipBtn.Text = "🧱 Noclip [" .. (Enabled.Noclip and "ON" or "OFF") .. "]"
        NoclipBtn.BackgroundColor3 = Enabled.Noclip and Colors.Green or Colors.Secondary
        ToggleNoclip()
    elseif key == Enum.KeyCode.G and Enabled.Teleport then
        local char = LocalPlayer.Character
        if char then
            local root = char:FindFirstChild("HumanoidRootPart")
            if root then
                root.CFrame = CFrame.new(Mouse.Hit.Position + Vector3.new(0, 3, 0))
            end
        end
    end
end)

-- Обработка респавна
LocalPlayer.CharacterAdded:Connect(function(char)
    task.wait(0.3)
    if Enabled.Speed then UpdateSpeed() end
    if Enabled.Jump then UpdateJump() end
    if Enabled.Invis then ToggleInvisibility() end
    if Enabled.Noclip then ToggleNoclip() end
    if Enabled.Fly then ToggleFly() end
end)

-- Отслеживание игроков для ESP
Players.PlayerAdded:Connect(function(plr)
    plr.CharacterAdded:Connect(function()
        if Enabled.ESP and plr ~= LocalPlayer then
            local hl = Instance.new("Highlight")
            hl.FillColor = Color3.fromRGB(255, 50, 50)
            hl.FillTransparency = 0.4
            hl.OutlineColor = Color3.fromRGB(255, 255, 255)
            hl.OutlineTransparency = 0.3
            hl.Parent = plr.Character
            Highlights[plr] = hl
        end
    end)
end)

Players.PlayerRemoving:Connect(function(plr)
    if Highlights[plr] then Highlights[plr]:Destroy(); Highlights[plr] = nil end
end)

print("✅ PRO HACK MENU v4.1 ЗАГРУЖЕН!")
print("📏 Размер: 420x460 (компактный)")
print("🖱️ Закрытие: ПКМ, кнопка ✕, INSERT")
print("⌨️ Горячие клавиши: Z X C V N G")
