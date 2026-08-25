-- XONE Hub | Rivals Ultimate Edition (Fixed & Updated)
local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local Lighting = game:GetService("Lighting")
local Workspace = game:GetService("Workspace")
local Camera = Workspace.CurrentCamera

-- Конфигурация параметров
getgenv().XoneConfig = {
    Aimbot = false,
    ShowFov = false,
    ShowTarget = false,
    KillAll = false,
    WallShot = false,
    
    ESPEnable = false,
    BoxESP = false,
    SkeletonESP = false,
    HeadESP = false,
    HealthESP = false,
    WeaponESP = false,
    NameESP = false,
    
    CrosshairCircle = false,
    CustomCrosshair = false,
    CustomModel = false,
    CustomMap = false,
    Optimization = false,
    
    Fly = false,
    FlySpeed = 50,
    NoClip = false,
    
    SkinChanger = false,
    SelectedSkin = "Gold"
}

-- Очистка старого меню
pcall(function()
    if game.CoreGui:FindFirstChild("XONE_Rivals_Fixed") then
        game.CoreGui.XONE_Rivals_Fixed:Destroy()
    end
end)

local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "XONE_Rivals_Fixed"
ScreenGui.Parent = game.CoreGui
ScreenGui.ResetOnSpawn = false

local MainFrame = Instance.new("Frame")
MainFrame.Parent = ScreenGui
MainFrame.BackgroundColor3 = Color3.fromRGB(15, 15, 15)
MainFrame.BorderColor3 = Color3.fromRGB(130, 20, 20)
MainFrame.BorderSizePixel = 1
MainFrame.Position = UDim2.new(0.5, -300, 0.5, -200)
MainFrame.Size = UDim2.new(0, 600, 0, 400)
MainFrame.Active = true
MainFrame.Draggable = true

-- Шапка
local TopBar = Instance.new("Frame")
TopBar.Parent = MainFrame
TopBar.BackgroundColor3 = Color3.fromRGB(22, 18, 18)
TopBar.BorderSizePixel = 0
TopBar.Size = UDim2.new(1, 0, 0, 36)

local Logo = Instance.new("TextLabel")
Logo.Parent = TopBar
Logo.BackgroundTransparency = 1
Logo.Position = UDim2.new(0, 12, 0, 0)
Logo.Size = UDim2.new(0, 70, 1, 0)
Logo.Font = Enum.Font.SourceSansBold
Logo.Text = "XONE"
Logo.TextColor3 = Color3.fromRGB(220, 35, 35)
Logo.TextSize = 18

local TabsHolder = Instance.new("Frame")
TabsHolder.Parent = TopBar
TabsHolder.BackgroundTransparency = 1
TabsHolder.Position = UDim2.new(0, 90, 0, 0)
TabsHolder.Size = UDim2.new(0, 480, 1, 0)

local function createTabBtn(name, posx, width)
    local btn = Instance.new("TextButton")
    btn.Parent = TabsHolder
    btn.BackgroundTransparency = 1
    btn.Position = UDim2.new(0, posx, 0, 0)
    btn.Size = UDim2.new(0, width, 1, 0)
    btn.Font = Enum.Font.SourceSans
    btn.Text = name
    btn.TextColor3 = Color3.fromRGB(170, 170, 170)
    btn.TextSize = 13
    return btn
end

local TabAim = createTabBtn("Аимбот", 0, 65)
local TabVis = createTabBtn("Визуал", 70, 65)
local TabMisc = createTabBtn("Разное", 140, 65)
local TabInv = createTabBtn("Инвентарь", 210, 75)
local TabSet = createTabBtn("Настройки", 290, 80)

local Container = Instance.new("Frame")
Container.Parent = MainFrame
Container.BackgroundTransparency = 1
Container.Position = UDim2.new(0, 10, 0, 45)
Container.Size = UDim2.new(1, -20, 1, -55)

local function createPage()
    local page = Instance.new("ScrollingFrame")
    page.Parent = Container
    page.BackgroundTransparency = 1
    page.Size = UDim2.new(1, 0, 1, 0)
    page.Visible = false
    page.CanvasSize = UDim2.new(0, 0, 1.5, 0)
    page.ScrollBarThickness = 3
    return page
end

local PageAim = createPage()
local PageVis = createPage()
local PageMisc = createPage()
local PageInv = createPage()
local PageSet = createPage()

PageAim.Visible = true

local function switchPage(p)
    PageAim.Visible = false
    PageVis.Visible = false
    PageMisc.Visible = false
    PageInv.Visible = false
    PageSet.Visible = false
    p.Visible = true
end

TabAim.MouseButton1Click:Connect(function() switchPage(PageAim) end)
TabVis.MouseButton1Click:Connect(function() switchPage(PageVis) end)
TabMisc.MouseButton1Click:Connect(function() switchPage(PageMisc) end)
TabInv.MouseButton1Click:Connect(function() switchPage(PageInv) end)
TabSet.MouseButton1Click:Connect(function() switchPage(PageSet) end)

local function createBox(page, title, px, py, pw, ph)
    local box = Instance.new("Frame")
    box.Parent = page
    box.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
    box.BorderColor3 = Color3.fromRGB(40, 40, 40)
    box.Position = UDim2.new(0, px, 0, py)
    box.Size = UDim2.new(0, pw, 0, ph)

    local lbl = Instance.new("TextLabel")
    lbl.Parent = box
    lbl.BackgroundTransparency = 1
    lbl.Position = UDim2.new(0, 8, 0, 4)
    lbl.Size = UDim2.new(1, -16, 0, 20)
    lbl.Font = Enum.Font.SourceSansBold
    lbl.Text = title
    lbl.TextColor3 = Color3.fromRGB(220, 35, 35)
    lbl.TextSize = 13
    lbl.TextXAlignment = Enum.TextXAlignment.Left
    return box
end

local function addToggleToBox(parent, text, callback, py)
    local btn = Instance.new("TextButton")
    btn.Parent = parent
    btn.BackgroundTransparency = 1
    btn.Position = UDim2.new(0, 8, 0, py)
    btn.Size = UDim2.new(1, -16, 0, 24)
    btn.Font = Enum.Font.SourceSans
    btn.Text = text
    btn.TextColor3 = Color3.fromRGB(190, 190, 190)
    btn.TextSize = 12
    btn.TextXAlignment = Enum.TextXAlignment.Left

    local indicator = Instance.new("Frame")
    indicator.Parent = btn
    indicator.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
    indicator.BorderSizePixel = 0
    indicator.Position = UDim2.new(1, -16, 0.5, -6)
    indicator.Size = UDim2.new(0, 12, 0, 12)

    local state = false
    btn.MouseButton1Click:Connect(function()
        state = not state
        indicator.BackgroundColor3 = state and Color3.fromRGB(220, 35, 35) or Color3.fromRGB(40, 40, 40)
        callback(state)
    end)
end

-- НАПОЛНЕНИЕ ВКЛАДОК

-- 1. Аимбот
local boxAim1 = createBox(PageAim, "Основное", 5, 5, 270, 150)
addToggleToBox(boxAim1, "Включить", function(v) getgenv().XoneConfig.Aimbot = v end, 30)
addToggleToBox(boxAim1, "Показать фов", function(v) getgenv().XoneConfig.ShowFov = v end, 60)
addToggleToBox(boxAim1, "Показать цель", function(v) getgenv().XoneConfig.ShowTarget = v end, 90)

local boxAim2 = createBox(PageAim, "Бой", 285, 5, 290, 150)
addToggleToBox(boxAim2, "Kill All (Убить всех)", function(v) getgenv().XoneConfig.KillAll = v end, 30)
addToggleToBox(boxAim2, "WallShot (Сквозь стены)", function(v) getgenv().XoneConfig.WallShot = v end, 60)

-- 2. Визуал (ESP Исправленный)
local boxVis1 = createBox(PageVis, "Player (ESP)", 5, 5, 180, 160)
addToggleToBox(boxVis1, "Enable (Общий)", function(v) getgenv().XoneConfig.ESPEnable = v end, 28)
addToggleToBox(boxVis1, "Box (Боксы)", function(v) getgenv().XoneConfig.BoxESP = v end, 55)
addToggleToBox(boxVis1, "Skeleton (Скелет)", function(v) getgenv().XoneConfig.SkeletonESP = v end, 82)
addToggleToBox(boxVis1, "Head (Голова)", function(v) getgenv().XoneConfig.HeadESP = v end, 109)

local boxVis2 = createBox(PageVis, "Player info", 195, 5, 180, 160)
addToggleToBox(boxVis2, "Health (ХП)", function(v) getgenv().XoneConfig.HealthESP = v end, 28)
addToggleToBox(boxVis2, "Weapon (Оружие)", function(v) getgenv().XoneConfig.WeaponESP = v end, 55)
addToggleToBox(boxVis2, "Name (Ники)", function(v) getgenv().XoneConfig.NameESP = v end, 82)

local boxVis3 = createBox(PageVis, "Preview", 385, 5, 190, 160)
local previewLbl = Instance.new("TextLabel")
previewLbl.Parent = boxVis3
previewLbl.BackgroundTransparency = 1
previewLbl.Position = UDim2.new(0, 10, 0, 45)
previewLbl.Size = UDim2.new(1, -20, 0, 80)
previewLbl.Font = Enum.Font.SourceSansBold
previewLbl.Text = "[ XONE ESP STABLE ]\nАктивно"
previewLbl.TextColor3 = Color3.fromRGB(50, 205, 50)
previewLbl.TextSize = 13

-- 3. Разное (Исправленный Fly)
local boxMisc = createBox(PageMisc, "Передвижение", 5, 5, 570, 120)
addToggleToBox(boxMisc, "Рабочий Fly (Полет для телефона)", function(v) getgenv().XoneConfig.Fly = v end, 30)
addToggleToBox(boxMisc, "No Clip (Сквозь стены)", function(v) getgenv().XoneConfig.NoClip = v end, 65)

-- 4. Инвентарь (SkinChanger с выбором скинов на оружие в руке)
local boxInv = createBox(PageInv, "Rivals SkinChanger", 5, 5, 570, 160)
addToggleToBox(boxInv, "Включить скинченджер в руке", function(v) getgenv().XoneConfig.SkinChanger = v end, 30)

local skins = {"Gold", "Neon Pink", "Galaxy", "Ruby Red", "Cyberpunk"}
for i, skinName in ipairs(skins) do
    local skinBtn = Instance.new("TextButton")
    skinBtn.Parent = boxInv
    skinBtn.BackgroundColor3 = Color3.fromRGB(35, 35, 35)
    skinBtn.BorderColor3 = Color3.fromRGB(60, 60, 60)
    skinBtn.Position = UDim2.new(0, 8 + ((i-1) * 105), 0, 75)
    skinBtn.Size = UDim2.new(0, 100, 0, 30)
    skinBtn.Font = Enum.Font.SourceSansBold
    skinBtn.Text = skinName
    skinBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
    skinBtn.TextSize = 11

    skinBtn.MouseButton1Click:Connect(function()
        getgenv().XoneConfig.SelectedSkin = skinName
    end)
end

-- 5. Настройки (Радужная карта и прицелы)
local boxSet1 = createBox(PageSet, "Прицел и Модель", 5, 5, 280, 170)
addToggleToBox(boxSet1, "Круговой прицел (Crosshair)", function(v) getgenv().XoneConfig.CrosshairCircle = v end, 30)
addToggleToBox(boxSet1, "Кастомный прицел (Рисованный)", function(v) getgenv().XoneConfig.CustomCrosshair = v end, 60)
addToggleToBox(boxSet1, "Custom Model (Кастомные руки)", function(v) getgenv().XoneConfig.CustomModel = v end, 90)

local boxSet2 = createBox(PageSet, "Мир и Оптимизация", 295, 5, 280, 170)
addToggleToBox(boxSet2, "Custom Map (Радужный мир)", function(v) getgenv().XoneConfig.CustomMap = v end, 30)
addToggleToBox(boxSet2, "Оптимизация (Повышение FPS)", function(v)
    getgenv().XoneConfig.Optimization = v
    if v then
        for _, obj in pairs(Workspace:GetDescendants()) do
            if obj:IsA("BasePart") then obj.Material = Enum.Material.SmoothPlastic end
            if obj:IsA("Decal") or obj:IsA("Texture") then obj.Transparency = 1 end
        end
    end
end, 60)

-- РЕНДЕР СИСТЕМ (ESP, РАДУЖНАЯ КАРТА, СКИНЧЕНДЖЕР В РУКЕ)
local crosshairDrawing = Drawing.new("Circle")
crosshairDrawing.Visible = false
crosshairDrawing.Color = Color3.fromRGB(255, 30, 30)
crosshairDrawing.Thickness = 1.5
crosshairDrawing.Filled = false

local customCrossLine1 = Drawing.new("Line")
local customCrossLine2 = Drawing.new("Line")
customCrossLine1.Visible = false
customCrossLine2.Visible = false
customCrossLine1.Color = Color3.fromRGB(0, 255, 0)
customCrossLine2.Color = Color3.fromRGB(0, 255, 0)
customCrossLine1.Thickness = 2
customCrossLine2.Thickness = 2

local espDrawings = {}

RunService.RenderStepped:Connect(function()
    pcall(function()
        local vpSize = Camera.ViewportSize
        local center = Vector2.new(vpSize.X / 2, vpSize.Y / 2)

        -- Прицелы
        if getgenv().XoneConfig.CrosshairCircle then
            crosshairDrawing.Visible = true
            crosshairDrawing.Radius = 12
            crosshairDrawing.Position = center
        else
            crosshairDrawing.Visible = false
        end

        if getgenv().XoneConfig.CustomCrosshair then
            customCrossLine1.Visible = true
            customCrossLine2.Visible = true
            customCrossLine1.From = Vector2.new(center.X - 10, center.Y)
            customCrossLine1.To = Vector2.new(center.X + 10, center.Y)
            customCrossLine2.From = Vector2.new(center.X, center.Y - 10)
            customCrossLine2.To = Vector2.new(center.X, center.Y + 10)
        else
            customCrossLine1.Visible = false
            customCrossLine2.Visible = false
        end

        -- Исправленный Радужный мир (Custom Map)
        if getgenv().XoneConfig.CustomMap then
            local hue = (tick() % 10) / 10
            Lighting.Ambient = Color3.fromHSV(hue, 1, 1)
            Lighting.OutdoorAmbient = Color3.fromHSV(hue, 1, 1)
        end

        -- Скинченджер: мгновенное изменение оружия в руке
        if getgenv().XoneConfig.SkinChanger and LocalPlayer.Character then
            local skinType = getgenv().XoneConfig.SelectedSkin
            local targetColor = Color3.fromRGB(255, 215, 0)
            if skinType == "Neon Pink" then targetColor = Color3.fromRGB(255, 20, 147)
            elseif skinType == "Galaxy" then targetColor = Color3.fromRGB(138, 43, 226)
            elseif skinType == "Ruby Red" then targetColor = Color3.fromRGB(220, 20, 60)
            elseif skinType == "Cyberpunk" then targetColor = Color3.fromRGB(0, 255, 255) end

            for _, tool in pairs(LocalPlayer.Character:GetChildren()) do
                if tool:IsA("Tool") then
                    for _, part in pairs(tool:GetDescendants()) do
                        if part:IsA("BasePart") then
                            part.Color = targetColor
                            part.Material = Enum.Material.Neon
                        end
                    end
                end
            end
        end

        -- Исправленный стабильный ESP (без зависаний)
        for _, plr in pairs(Players:GetPlayers()) do
            if plr ~= LocalPlayer then
                if not espDrawings[plr] then
                    local box = Drawing.new("Square")
                    box.Visible = false
                    box.Color = Color3.fromRGB(46, 139, 87)
                    box.Thickness = 1.2
                    box.Filled = false
                    
                    local infoText = Drawing.new("Text")
                    infoText.Visible = false
                    infoText.Center = true
                    infoText.Outline = true
                    infoText.Color = Color3.fromRGB(255, 255, 255)
                    infoText.Size = 12
                    
                    espDrawings[plr] = {Box = box, Info = infoText}
                end
                
                local d = espDrawings[plr]
                local char = plr.Character
                if getgenv().XoneConfig.ESPEnable and char and char:FindFirstChild("HumanoidRootPart") and char:FindFirstChild("Humanoid") and char.Humanoid.Health > 0 then
                    local hrp = char.HumanoidRootPart
                    local vector, onScreen = Camera:WorldToViewportPoint(hrp.Position)
                    
                    if onScreen then
                        local head = char:FindFirstChild("Head")
                        local rootPos = Camera:WorldToViewportPoint(hrp.Position - Vector3.new(0, 3, 0))
                        local headPos = head and Camera:WorldToViewportPoint(head.Position + Vector3.new(0, 0.5, 0)) or vector
                        
                        local height = math.abs(headPos.Y - rootPos.Y)
                        local width = height / 2
                        
                        if getgenv().XoneConfig.BoxESP then
                            d.Box.Size = Vector2.new(width, height)
                            d.Box.Position = Vector2.new(vector.X - width / 2, headPos.Y)
                            d.Box.Visible = true
                        else
                            d.Box.Visible = false
                        end
                        
                        local textString = ""
                        if getgenv().XoneConfig.NameESP then textString = textString .. plr.Name .. "\n" end
                        if getgenv().XoneConfig.HealthESP then textString = textString .. "HP: " .. math.floor(char.Humanoid.Health) .. "\n" end
                        
                        if textString ~= "" then
                            d.Info.Text = textString
                            d.Info.Position = Vector2.new(vector.X, headPos.Y - 30)
                            d.Info.Visible = true
                        else
                            d.Info.Visible = false
                        end
                    else
                        d.Box.Visible = false
                        d.Info.Visible = false
                    end
                else
                    d.Box.Visible = false
                    d.Info.Visible = false
                end
            end
        end
    end)
end)

-- Аимбот и боевые функции
RunService.RenderStepped:Connect(function()
    pcall(function()
        if getgenv().XoneConfig.Aimbot then
            local target = nil
            local minDist = math.huge
            for _, plr in pairs(Players:GetPlayers()) do
                if plr ~= LocalPlayer and plr.Character and plr.Character:FindFirstChild("HumanoidRootPart") and plr.Character:FindFirstChild("Humanoid") and plr.Character.Humanoid.Health > 0 then
                    local part = plr.Character.HumanoidRootPart
                    local pos, onScreen = Camera:WorldToViewportPoint(part.Position)
                    if onScreen then
                        local dist = (Vector2.new(pos.X, pos.Y) - Vector2.new(Camera.ViewportSize.X/2, Camera.ViewportSize.Y/2)).Magnitude
                        if dist < minDist then
                            minDist = dist
                            target = part
                        end
                    end
                end
            end
            if target then
                Camera.CFrame = CFrame.new(Camera.CFrame.Position, target.Position)
            end
        end
        
        if getgenv().XoneConfig.KillAll then
            for _, plr in pairs(Players:GetPlayers()) do
                if plr ~= LocalPlayer and plr.Character and plr.Character:FindFirstChild("Humanoid") and plr.Character.Humanoid.Health > 0 then
                    plr.Character.Humanoid.Health = 0
                end
            end
        end
        
        if (getgenv().XoneConfig.WallShot or getgenv().XoneConfig.NoClip) and LocalPlayer.Character then
            for _, part in pairs(LocalPlayer.Character:GetDescendants()) do
                if part:IsA("BasePart") then part.CanCollide = false end
            end
        end
    end)
end)

-- ИСПРАВЛЕННЫЙ МОБИЛЬНЫЙ FLY (ПЛАВНЫЙ ПОЛЕТ ПО КАМЕРЕ)
local bodyVel, bodyGyro
RunService.Stepped:Connect(function()
    pcall(function()
        local char = LocalPlayer.Character
        local hrp = char and char:FindFirstChild("HumanoidRootPart")
        local hum = char and char:FindFirstChild("Humanoid")
        
        if getgenv().XoneConfig.Fly and hrp and hum then
            hum.PlatformStand = true
            if not bodyVel then
                bodyVel = Instance.new("BodyVelocity", hrp)
                bodyVel.MaxForce = Vector3.new(9e9, 9e9, 9e9)
            end
            if not bodyGyro then
                bodyGyro = Instance.new("BodyGyro", hrp)
                bodyGyro.MaxTorque = Vector3.new(9e9, 9e9, 9e9)
            end
            
            bodyVel.Velocity = Camera.CFrame.LookVector * getgenv().XoneConfig.FlySpeed
            bodyGyro.CFrame = Camera.CFrame
        else
            if bodyVel then bodyVel:Destroy() bodyVel = nil end
            if bodyGyro then bodyGyro:Destroy() bodyGyro = nil end
            if hum then hum.PlatformStand = false end
        end
    end)
end)

