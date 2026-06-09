local Players = game:GetService("Players")
local player = Players.LocalPlayer

-- REMOVE UI DUPLICADA
if player:WaitForChild("PlayerGui"):FindFirstChild("BeyondHubUI") then
    player.PlayerGui.BeyondHubUI:Destroy()
end

-- SCREEN GUI
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "BeyondHubUI"
ScreenGui.Parent = player.PlayerGui
ScreenGui.ResetOnSpawn = false

-- MAIN FRAME
local MainFrame = Instance.new("Frame")
MainFrame.Parent = ScreenGui
MainFrame.Size = UDim2.new(0, 260, 0, 320)
MainFrame.Position = UDim2.new(0.5, -130, 0.5, -160)
MainFrame.BackgroundColor3 = Color3.fromRGB(15,15,20)
MainFrame.Active = true
MainFrame.Draggable = true

Instance.new("UICorner", MainFrame).CornerRadius = UDim.new(0,12)

-- TITLE
local Title = Instance.new("TextLabel")
Title.Parent = MainFrame
Title.Size = UDim2.new(1,-80,0,35)
Title.Position = UDim2.new(0,10,0,5)
Title.BackgroundTransparency = 1
Title.Text = "BEYOND HUB 🌌"
Title.TextColor3 = Color3.fromRGB(255,255,255)
Title.Font = Enum.Font.GothamBold
Title.TextSize = 15
Title.TextXAlignment = Enum.TextXAlignment.Left

-- CLOSE (X)
local Close = Instance.new("TextButton")
Close.Parent = MainFrame
Close.Size = UDim2.new(0,25,0,22)
Close.Position = UDim2.new(1,-30,0,8)
Close.Text = "X"
Close.BackgroundColor3 = Color3.fromRGB(200,60,60)
Close.TextColor3 = Color3.fromRGB(255,255,255)
Close.Font = Enum.Font.GothamBold
Close.TextSize = 12
Instance.new("UICorner", Close).CornerRadius = UDim.new(0,6)

Close.MouseButton1Click:Connect(function()
    ScreenGui:Destroy()
end)

-- MINIMIZE (-)
local Min = Instance.new("TextButton")
Min.Parent = MainFrame
Min.Size = UDim2.new(0,25,0,22)
Min.Position = UDim2.new(1,-60,0,8)
Min.Text = "-"
Min.BackgroundColor3 = Color3.fromRGB(80,80,90)
Min.TextColor3 = Color3.fromRGB(255,255,255)
Min.Font = Enum.Font.GothamBold
Min.TextSize = 16
Instance.new("UICorner", Min).CornerRadius = UDim.new(0,6)

-- SCROLL
local Scroll = Instance.new("ScrollingFrame")
Scroll.Parent = MainFrame
Scroll.Position = UDim2.new(0,10,0,45)
Scroll.Size = UDim2.new(1,-20,0,235)
Scroll.BackgroundTransparency = 1
Scroll.ScrollBarThickness = 2

local Layout = Instance.new("UIListLayout")
Layout.Parent = Scroll
Layout.Padding = UDim.new(0,6)

-- STATUS
local Status = Instance.new("TextLabel")
Status.Parent = MainFrame
Status.Size = UDim2.new(1,-20,0,20)
Status.Position = UDim2.new(0,10,1,-20)
Status.BackgroundTransparency = 1
Status.Text = "Beyond Hub • Ready"
Status.TextColor3 = Color3.fromRGB(120,120,140)
Status.Font = Enum.Font.Gotham
Status.TextSize = 9
Status.TextXAlignment = Enum.TextXAlignment.Left

-- MINIMIZE LOGIC
local minimized = false
local fullSize = MainFrame.Size

Min.MouseButton1Click:Connect(function()
    minimized = not minimized
    Scroll.Visible = not minimized
    Status.Visible = not minimized

    if minimized then
        MainFrame.Size = UDim2.new(0,260,0,50)
    else
        MainFrame.Size = fullSize
    end
end)

--========================================================
-- 🧩 TOGGLE SYSTEM (FIXADO - BOTÃO INTEIRO CLICÁVEL)
--========================================================
local function CreateToggle(name, order)
    local Frame = Instance.new("TextButton")
    Frame.Parent = Scroll
    Frame.Size = UDim2.new(1,0,0,40)
    Frame.BackgroundColor3 = Color3.fromRGB(22,22,30)
    Frame.LayoutOrder = order
    Frame.Text = ""
    Frame.AutoButtonColor = false

    Instance.new("UICorner", Frame).CornerRadius = UDim.new(0,6)

    local Label = Instance.new("TextLabel")
    Label.Parent = Frame
    Label.BackgroundTransparency = 1
    Label.Size = UDim2.new(1,-50,1,0)
    Label.Position = UDim2.new(0,12,0,0)
    Label.Text = name .. ": OFF"
    Label.TextColor3 = Color3.fromRGB(180,180,200)
    Label.Font = Enum.Font.GothamSemibold
    Label.TextSize = 11
    Label.TextXAlignment = Enum.TextXAlignment.Left

    local Indicator = Instance.new("Frame")
    Indicator.Parent = Frame
    Indicator.Size = UDim2.new(0,18,0,18)
    Indicator.Position = UDim2.new(1,-30,0.5,-9)
    Indicator.BackgroundColor3 = Color3.fromRGB(40,40,50)
    Instance.new("UICorner", Indicator).CornerRadius = UDim.new(0,4)

    return Frame, Label, Indicator
end

--========================================================
-- 🧪 5 TOGGLES DE TESTE
--========================================================

local T1,L1,I1 = CreateToggle("Toggle 1",1)
local S1 = false
T1.MouseButton1Click:Connect(function()
    S1 = not S1
    L1.Text = "Toggle 1: "..(S1 and "ON" or "OFF")
    I1.BackgroundColor3 = S1 and Color3.fromRGB(0,200,100) or Color3.fromRGB(40,40,50)
end)

local T2,L2,I2 = CreateToggle("Toggle 2",2)
local S2 = false
T2.MouseButton1Click:Connect(function()
    S2 = not S2
    L2.Text = "Toggle 2: "..(S2 and "ON" or "OFF")
    I2.BackgroundColor3 = S2 and Color3.fromRGB(0,200,100) or Color3.fromRGB(40,40,50)
end)

local T3,L3,I3 = CreateToggle("Toggle 3",3)
local S3 = false
T3.MouseButton1Click:Connect(function()
    S3 = not S3
    L3.Text = "Toggle 3: "..(S3 and "ON" or "OFF")
    I3.BackgroundColor3 = S3 and Color3.fromRGB(0,200,100) or Color3.fromRGB(40,40,50)
end)

local T4,L4,I4 = CreateToggle("Toggle 4",4)
local S4 = false
T4.MouseButton1Click:Connect(function()
    S4 = not S4
    L4.Text = "Toggle 4: "..(S4 and "ON" or "OFF")
    I4.BackgroundColor3 = S4 and Color3.fromRGB(0,200,100) or Color3.fromRGB(40,40,50)
end)

local T5,L5,I5 = CreateToggle("Toggle 5",5)
local S5 = false
T5.MouseButton1Click:Connect(function()
    S5 = not S5
    L5.Text = "Toggle 5: "..(S5 and "ON" or "OFF")
    I5.BackgroundColor3 = S5 and Color3.fromRGB(0,200,100) or Color3.fromRGB(40,40,50)
end)
