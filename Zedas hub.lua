local Players = game:GetService("Players")
local UIS = game:GetService("UserInputService")

local player = Players.LocalPlayer

pcall(function()
    if player.PlayerGui:FindFirstChild("Zedas hub") then
        player.PlayerGui.KauanHub:Destroy()
    end
end)

local character = player.Character or player.CharacterAdded:Wait()
local humanoid = character:WaitForChild("Humanoid")
local hrp = character:WaitForChild("HumanoidRootPart")

player.CharacterAdded:Connect(function(char)
    character = char
    humanoid = char:WaitForChild("Humanoid")
    hrp = char:WaitForChild("HumanoidRootPart")
end)

local infJump = false
local minimized = false
local gapIndex = 1
local forward = true

local spawnMachines = Vector3.new(907.615, 7.294, 52.078)

local gaps = {
    Vector3.new(200,-6,0),
    Vector3.new(284,-6,0),
    Vector3.new(542,-6,0),
    Vector3.new(756,-6,0),
    Vector3.new(1078,-6,0),
    Vector3.new(1568,-6,0),
    Vector3.new(2273,-6,0),
    Vector3.new(2587,-6,0),
    Vector3.new(2628,-6,0)
}

local gui = Instance.new("ScreenGui")
gui.Name = "Zedas hub"
gui.ResetOnSpawn = false
gui.Parent = player:WaitForChild("PlayerGui")

local main = Instance.new("Frame", gui)
main.Size = UDim2.new(0,220,0,200)
main.Position = UDim2.new(0.5,-110,0.5,-100)
main.BackgroundColor3 = Color3.fromRGB(35,35,35)
main.BorderSizePixel = 0
main.Active = true
main.Draggable = true
Instance.new("UICorner", main)

local top = Instance.new("Frame", main)
top.Size = UDim2.new(1,0,0,30)
top.BackgroundColor3 = Color3.fromRGB(50,50,50)

local title = Instance.new("TextLabel", top)
title.Size = UDim2.new(1,-30,1,0)
title.Position = UDim2.new(0,8,0,0)
title.Text = "Zedas hub"
title.BackgroundTransparency = 1
title.TextColor3 = Color3.new(1,1,1)
title.Font = Enum.Font.GothamBold
title.TextSize = 13
title.TextXAlignment = Enum.TextXAlignment.Left

local minimizeBtn = Instance.new("TextButton", top)
minimizeBtn.Size = UDim2.new(0,30,1,0)
minimizeBtn.Position = UDim2.new(1,-30,0,0)
minimizeBtn.Text = "_"
minimizeBtn.BackgroundTransparency = 1
minimizeBtn.TextColor3 = Color3.new(1,1,1)

local container = Instance.new("Frame", main)
container.Size = UDim2.new(1,0,1,-30)
container.Position = UDim2.new(0,0,0,30)
container.BackgroundTransparency = 1

local layout = Instance.new("UIListLayout", container)
layout.Padding = UDim.new(0,6)

local function newButton(text)
    local b = Instance.new("TextButton")
    b.Size = UDim2.new(1,-10,0,35)
    b.Position = UDim2.new(0,5,0,0)
    b.BackgroundColor3 = Color3.fromRGB(65,65,65)
    b.TextColor3 = Color3.new(1,1,1)
    b.Text = text
    b.Font = Enum.Font.Gotham
    b.TextSize = 12
    b.Parent = container
    Instance.new("UICorner", b)
    return b
end

local gapBtn = newButton("TP Gap")

gapBtn.MouseButton1Click:Connect(function()
    if not hrp then return end

    hrp.CFrame = CFrame.new(gaps[gapIndex])

    if forward then
        gapIndex = gapIndex + 1
        if gapIndex > #gaps then
            gapIndex = #gaps
            forward = false
        end
    else
        gapIndex = gapIndex - 1
        if gapIndex < 1 then
            gapIndex = 1
            forward = true
        end
    end
end)

local machineBtn = newButton("TP Spawn Machines")
machineBtn.MouseButton1Click:Connect(function()
    if hrp then
        hrp.CFrame = CFrame.new(spawnMachines)
    end
end)

local infBtn = newButton("Infinite Jump: OFF")

UIS.JumpRequest:Connect(function()
    if infJump and humanoid then
        humanoid:ChangeState(Enum.HumanoidStateType.Jumping)
    end
end)

infBtn.MouseButton1Click:Connect(function()
    infJump = not infJump
    infBtn.Text = infJump and "Infinite Jump: ON" or "Infinite Jump: OFF"
end)

minimizeBtn.MouseButton1Click:Connect(function()
    minimized = not minimized
    container.Visible = not minimized
    main.Size = minimized and UDim2.new(0,220,0,30) or UDim2.new(0,220,0,200)
end)
