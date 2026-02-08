--// ThanhDuy Farm Kill V1
--// By ThanhDuy 

repeat task.wait() until game:IsLoaded()

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local VirtualInputManager = game:GetService("VirtualInputManager")
local UIS = game:GetService("UserInputService")
local LocalPlayer = Players.LocalPlayer

local Farming = false
local TargetPlayer = nil
local Angle = 0
local Minimized = false

--// UI
local ScreenGui = Instance.new("ScreenGui", game.CoreGui)
ScreenGui.Name = "ThanhDuyFarmKill"

local Main = Instance.new("Frame", ScreenGui)
Main.Size = UDim2.fromOffset(320, 230)
Main.Position = UDim2.fromScale(0.5, 0.5)
Main.AnchorPoint = Vector2.new(0.5, 0.5)
Main.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
Main.BorderSizePixel = 0
Main.Active = true

-- Title Bar
local TopBar = Instance.new("Frame", Main)
TopBar.Size = UDim2.new(1, 0, 0, 40)
TopBar.BackgroundColor3 = Color3.fromRGB(30,30,30)
TopBar.BorderSizePixel = 0

local Title = Instance.new("TextLabel", TopBar)
Title.Size = UDim2.new(1, -40, 1, 0)
Title.Text = "🔥 ThanhDuy Farm Kill V1 🔥"
Title.TextColor3 = Color3.new(1,1,1)
Title.Font = Enum.Font.GothamBold
Title.TextSize = 15
Title.BackgroundTransparency = 1

-- Minimize Button
local MinBtn = Instance.new("TextButton", TopBar)
MinBtn.Size = UDim2.fromOffset(35, 35)
MinBtn.Position = UDim2.fromOffset(280, 2)
MinBtn.Text = "-"
MinBtn.TextSize = 20
MinBtn.Font = Enum.Font.GothamBold
MinBtn.BackgroundColor3 = Color3.fromRGB(60,60,60)
MinBtn.TextColor3 = Color3.new(1,1,1)

-- Content
local Content = Instance.new("Frame", Main)
Content.Position = UDim2.fromOffset(0, 40)
Content.Size = UDim2.new(1, 0, 1, -40)
Content.BackgroundTransparency = 1

-- Dropdown
local Dropdown = Instance.new("TextButton", Content)
Dropdown.Position = UDim2.fromOffset(20, 15)
Dropdown.Size = UDim2.fromOffset(280, 35)
Dropdown.Text = "Chọn người chơi"
Dropdown.BackgroundColor3 = Color3.fromRGB(35,35,35)
Dropdown.TextColor3 = Color3.new(1,1,1)

local ListFrame = Instance.new("Frame", Content)
ListFrame.Position = UDim2.fromOffset(20, 55)
ListFrame.Size = UDim2.fromOffset(280, 90)
ListFrame.Visible = false
ListFrame.BackgroundColor3 = Color3.fromRGB(30,30,30)

local UIList = Instance.new("UIListLayout", ListFrame)

-- Buttons
local StartBtn = Instance.new("TextButton", Content)
StartBtn.Position = UDim2.fromOffset(20, 155)
StartBtn.Size = UDim2.fromOffset(130, 30)
StartBtn.Text = "▶ Start"
StartBtn.BackgroundColor3 = Color3.fromRGB(0,170,0)
StartBtn.TextColor3 = Color3.new(1,1,1)

local StopBtn = Instance.new("TextButton", Content)
StopBtn.Position = UDim2.fromOffset(170, 155)
StopBtn.Size = UDim2.fromOffset(130, 30)
StopBtn.Text = "■ Stop"
StopBtn.BackgroundColor3 = Color3.fromRGB(170,0,0)
StopBtn.TextColor3 = Color3.new(1,1,1)

-- Minimize logic
MinBtn.MouseButton1Click:Connect(function()
    Minimized = not Minimized
    Content.Visible = not Minimized
    Main.Size = Minimized and UDim2.fromOffset(320, 40) or UDim2.fromOffset(320, 230)
    MinBtn.Text = Minimized and "+" or "-"
end)

-- Drag UI
local dragging, dragInput, dragStart, startPos

TopBar.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1
    or input.UserInputType == Enum.UserInputType.Touch then
        dragging = true
        dragStart = input.Position
        startPos = Main.Position
        input.Changed:Connect(function()
            if input.UserInputState == Enum.UserInputState.End then
                dragging = false
            end
        end)
    end
end)

TopBar.InputChanged:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseMovement
    or input.UserInputType == Enum.UserInputType.Touch then
        dragInput = input
    end
end)

UIS.InputChanged:Connect(function(input)
    if input == dragInput and dragging then
        local delta = input.Position - dragStart
        Main.Position = UDim2.new(
            startPos.X.Scale,
            startPos.X.Offset + delta.X,
            startPos.Y.Scale,
            startPos.Y.Offset + delta.Y
        )
    end
end)

-- Player list
local function RefreshPlayers()
    for _,v in pairs(ListFrame:GetChildren()) do
        if v:IsA("TextButton") then v:Destroy() end
    end

    for _,plr in pairs(Players:GetPlayers()) do
        if plr ~= LocalPlayer then
            local Btn = Instance.new("TextButton", ListFrame)
            Btn.Size = UDim2.fromOffset(280, 30)
            Btn.Text = plr.Name
            Btn.BackgroundColor3 = Color3.fromRGB(40,40,40)
            Btn.TextColor3 = Color3.new(1,1,1)

            Btn.MouseButton1Click:Connect(function()
                TargetPlayer = plr
                Dropdown.Text = "Target: "..plr.Name
                ListFrame.Visible = false
            end)
        end
    end
end

Dropdown.MouseButton1Click:Connect(function()
    ListFrame.Visible = not ListFrame.Visible
    RefreshPlayers()
end)

-- Skill spam
task.spawn(function()
    while task.wait(0.6) do
        if Farming then
            for i = 1,4 do
                VirtualInputManager:SendKeyEvent(true, tostring(i), false, game)
                task.wait(0.05)
                VirtualInputManager:SendKeyEvent(false, tostring(i), false, game)
            end
        end
    end
end)

-- Orbit
RunService.Heartbeat:Connect(function()
    if Farming and TargetPlayer
    and TargetPlayer.Character
    and TargetPlayer.Character:FindFirstChild("HumanoidRootPart")
    and LocalPlayer.Character
    and LocalPlayer.Character:FindFirstChild("HumanoidRootPart") then

        Angle += 0.1
        local r = 4
        local tHRP = TargetPlayer.Character.HumanoidRootPart
        local offset = Vector3.new(math.cos(Angle)*r, 0, math.sin(Angle)*r)

        LocalPlayer.Character.HumanoidRootPart.CFrame =
            CFrame.new(tHRP.Position + offset, tHRP.Position)
    end
end)

StartBtn.MouseButton1Click:Connect(function()
    if TargetPlayer then Farming = true end
end)

StopBtn.MouseButton1Click:Connect(function()
    Farming = false
end)