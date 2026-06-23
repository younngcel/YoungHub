local player = game.Players.LocalPlayer
if not player then
    player = game.Players.LocalPlayer or game.Players:WaitForChild("LocalPlayer")
end

local character = player.Character or player.CharacterAdded:Wait()
local humanoid = character:WaitForChild("Humanoid")

local screenGui = Instance.new("ScreenGui")
screenGui.Name = "SpeedJumpMenu"
screenGui.ResetOnSpawn = false
screenGui.Parent = player:WaitForChild("PlayerGui")

local mainFrame = Instance.new("Frame")
mainFrame.Name = "MainFrame"
mainFrame.Size = UDim2.new(0, 350, 0, 750)
mainFrame.Position = UDim2.new(0.5, -175, 0.5, -375)
mainFrame.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
mainFrame.BorderSizePixel = 2
mainFrame.BorderColor3 = Color3.fromRGB(0, 0, 0)
mainFrame.CanvasSize = UDim2.new(0, 0, 0, 0)
mainFrame.Parent = screenGui

local scrollingFrame = Instance.new("ScrollingFrame")
scrollingFrame.Size = UDim2.new(1, 0, 1, 0)
scrollingFrame.BackgroundTransparency = 1
scrollingFrame.BorderSizePixel = 0
scrollingFrame.ScrollBarThickness = 8
scrollingFrame.Parent = mainFrame

local UIListLayout = Instance.new("UIListLayout")
UIListLayout.Parent = scrollingFrame
UIListLayout.Padding = UDim.new(0, 5)
UIListLayout.SortOrder = Enum.SortOrder.LayoutOrder

local usernameLabel = Instance.new("TextLabel")
usernameLabel.Size = UDim2.new(1, -10, 0, 40)
usernameLabel.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
usernameLabel.BorderSizePixel = 0
usernameLabel.TextColor3 = Color3.fromRGB(100, 255, 100)
usernameLabel.TextSize = 20
usernameLabel.Font = Enum.Font.GothamBold
usernameLabel.Text = player.Name
usernameLabel.Parent = scrollingFrame
usernameLabel.LayoutOrder = 1

local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, -10, 0, 35)
title.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
title.BorderSizePixel = 0
title.TextColor3 = Color3.fromRGB(255, 255, 255)
title.TextSize = 18
title.Font = Enum.Font.GothamBold
title.Text = "Grow a Garden 2 Menu"
title.Parent = scrollingFrame
title.LayoutOrder = 2

local speedLabel = Instance.new("TextLabel")
speedLabel.Size = UDim2.new(1, -20, 0, 25)
speedLabel.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
speedLabel.BorderSizePixel = 0
speedLabel.TextColor3 = Color3.fromRGB(200, 200, 200)
speedLabel.TextSize = 14
speedLabel.Font = Enum.Font.Gotham
speedLabel.Text = "WalkSpeed: " .. humanoid.WalkSpeed
speedLabel.TextXAlignment = Enum.TextXAlignment.Left
speedLabel.Parent = scrollingFrame
speedLabel.LayoutOrder = 3

local speedInput = Instance.new("TextBox")
speedInput.Size = UDim2.new(1, -20, 0, 30)
speedInput.BackgroundColor3 = Color3.fromRGB(50, 50, 50)
speedInput.BorderSizePixel = 1
speedInput.BorderColor3 = Color3.fromRGB(80, 80, 80)
speedInput.TextColor3 = Color3.fromRGB(255, 255, 255)
speedInput.TextSize = 14
speedInput.Font = Enum.Font.Gotham
speedInput.Text = tostring(humanoid.WalkSpeed)
speedInput.PlaceholderText = "Enter speed value"
speedInput.Parent = scrollingFrame
speedInput.LayoutOrder = 4

local speedButton = Instance.new("TextButton")
speedButton.Size = UDim2.new(1, -20, 0, 30)
speedButton.BackgroundColor3 = Color3.fromRGB(70, 70, 70)
speedButton.BorderSizePixel = 1
speedButton.BorderColor3 = Color3.fromRGB(100, 100, 100)
speedButton.TextColor3 = Color3.fromRGB(200, 255, 200)
speedButton.TextSize = 14
speedButton.Font = Enum.Font.GothamBold
speedButton.Text = "Apply Speed"
speedButton.Parent = scrollingFrame
speedButton.LayoutOrder = 5

speedButton.MouseButton1Click:Connect(function()
    local speed = tonumber(speedInput.Text)
    if speed then
        humanoid.WalkSpeed = speed
        speedLabel.Text = "WalkSpeed: " .. speed
        speedButton.BackgroundColor3 = Color3.fromRGB(100, 150, 100)
        task.wait(0.2)
        speedButton.BackgroundColor3 = Color3.fromRGB(70, 70, 70)
    end
end)

local jumpLabel = Instance.new("TextLabel")
jumpLabel.Size = UDim2.new(1, -20, 0, 25)
jumpLabel.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
jumpLabel.BorderSizePixel = 0
jumpLabel.TextColor3 = Color3.fromRGB(200, 200, 200)
jumpLabel.TextSize = 14
jumpLabel.Font = Enum.Font.Gotham
jumpLabel.Text = "JumpPower: " .. humanoid.JumpPower
jumpLabel.TextXAlignment = Enum.TextXAlignment.Left
jumpLabel.Parent = scrollingFrame
jumpLabel.LayoutOrder = 6

local jumpInput = Instance.new("TextBox")
jumpInput.Size = UDim2.new(1, -20, 0, 30)
jumpInput.BackgroundColor3 = Color3.fromRGB(50, 50, 50)
jumpInput.BorderSizePixel = 1
jumpInput.BorderColor3 = Color3.fromRGB(80, 80, 80)
jumpInput.TextColor3 = Color3.fromRGB(255, 255, 255)
jumpInput.TextSize = 14
jumpInput.Font = Enum.Font.Gotham
jumpInput.Text = tostring(humanoid.JumpPower)
jumpInput.PlaceholderText = "Enter jump power"
jumpInput.Parent = scrollingFrame
jumpInput.LayoutOrder = 7

local jumpButton = Instance.new("TextButton")
jumpButton.Size = UDim2.new(1, -20, 0, 30)
jumpButton.BackgroundColor3 = Color3.fromRGB(70, 70, 70)
jumpButton.BorderSizePixel = 1
jumpButton.BorderColor3 = Color3.fromRGB(100, 100, 100)
jumpButton.TextColor3 = Color3.fromRGB(200, 255, 200)
jumpButton.TextSize = 14
jumpButton.Font = Enum.Font.GothamBold
jumpButton.Text = "Apply Jump"
jumpButton.Parent = scrollingFrame
jumpButton.LayoutOrder = 8

jumpButton.MouseButton1Click:Connect(function()
    local power = tonumber(jumpInput.Text)
    if power then
        humanoid.JumpPower = power
        jumpLabel.Text = "JumpPower: " .. power
        jumpButton.BackgroundColor3 = Color3.fromRGB(100, 150, 100)
        task.wait(0.2)
        jumpButton.BackgroundColor3 = Color3.fromRGB(70, 70, 70)
    end
end)

local moneyLabel = Instance.new("TextLabel")
moneyLabel.Size = UDim2.new(1, -20, 0, 25)
moneyLabel.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
moneyLabel.BorderSizePixel = 0
moneyLabel.TextColor3 = Color3.fromRGB(200, 200, 200)
moneyLabel.TextSize = 14
moneyLabel.Font = Enum.Font.Gotham
moneyLabel.Text = "Money: $0"
moneyLabel.TextXAlignment = Enum.TextXAlignment.Left
moneyLabel.Parent = scrollingFrame
moneyLabel.LayoutOrder = 9

local moneyInput = Instance.new("TextBox")
moneyInput.Size = UDim2.new(1, -20, 0, 30)
moneyInput.BackgroundColor3 = Color3.fromRGB(50, 50, 50)
moneyInput.BorderSizePixel = 1
moneyInput.BorderColor3 = Color3.fromRGB(80, 80, 80)
moneyInput.TextColor3 = Color3.fromRGB(255, 255, 255)
moneyInput.TextSize = 14
moneyInput.Font = Enum.Font.Gotham
moneyInput.Text = "0"
moneyInput.PlaceholderText = "Enter money amount"
moneyInput.Parent = scrollingFrame
moneyInput.LayoutOrder = 10

local moneyButton = Instance.new("TextButton")
moneyButton.Size = UDim2.new(1, -20, 0, 30)
moneyButton.BackgroundColor3 = Color3.fromRGB(70, 70, 70)
moneyButton.BorderSizePixel = 1
moneyButton.BorderColor3 = Color3.fromRGB(100, 100, 100)
moneyButton.TextColor3 = Color3.fromRGB(200, 255, 200)
moneyButton.TextSize = 14
moneyButton.Font = Enum.Font.GothamBold
moneyButton.Text = "Apply Money"
moneyButton.Parent = scrollingFrame
moneyButton.LayoutOrder = 11

moneyButton.MouseButton1Click:Connect(function()
    local money = tonumber(moneyInput.Text)
    if money then
        local leaderstats = player:FindFirstChild("leaderstats")
        if leaderstats then
            local cash = leaderstats:FindFirstChild("Money") or leaderstats:FindFirstChild("Cash") or leaderstats:FindFirstChild("Coins")
            if cash then
                cash.Value = money
                moneyLabel.Text = "Money: $" .. money
                moneyButton.BackgroundColor3 = Color3.fromRGB(100, 150, 100)
                task.wait(0.2)
                moneyButton.BackgroundColor3 = Color3.fromRGB(70, 70, 70)
            end
        end
    end
end)

local petLabel = Instance.new("TextLabel")
petLabel.Size = UDim2.new(1, -20, 0, 25)
petLabel.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
petLabel.BorderSizePixel = 0
petLabel.TextColor3 = Color3.fromRGB(255, 200, 100)
petLabel.TextSize = 14
petLabel.Font = Enum.Font.GothamBold
petLabel.Text = "Spawn Pet to Inventory:"
petLabel.TextXAlignment = Enum.TextXAlignment.Left
petLabel.Parent = scrollingFrame
petLabel.LayoutOrder = 12

local pets = {"Raccoon", "Unicorn", "DragonFly", "Ice Serpent"}

local petContainer = Instance.new("Frame")
petContainer.Size = UDim2.new(1, -20, 0, 150)
petContainer.BackgroundTransparency = 1
petContainer.BorderSizePixel = 0
petContainer.Parent = scrollingFrame
petContainer.LayoutOrder = 13

local petGridLayout = Instance.new("UIGridLayout")
petGridLayout.Parent = petContainer
petGridLayout.CellSize = UDim2.new(0.5, -5, 0, 35)
petGridLayout.CellPadding = UDim2.new(0, 5, 0, 5)

for _, petName in ipairs(pets) do
    local petButton = Instance.new("TextButton")
    petButton.BackgroundColor3 = Color3.fromRGB(70, 100, 70)
    petButton.BorderSizePixel = 1
    petButton.BorderColor3 = Color3.fromRGB(100, 150, 100)
    petButton.TextColor3 = Color3.fromRGB(255, 255, 255)
    petButton.TextSize = 12
    petButton.Font = Enum.Font.GothamBold
    petButton.Text = petName
    petButton.Parent = petContainer

    petButton.MouseButton1Click:Connect(function()
        local backpack = player:FindFirstChild("Backpack")
        if backpack then
            local pet = Instance.new("Tool")
            pet.Name = petName
            pet.RequiresHandle = false
            pet.Parent = backpack
            
            petButton.BackgroundColor3 = Color3.fromRGB(100, 150, 100)
            task.wait(0.2)
            petButton.BackgroundColor3 = Color3.fromRGB(70, 100, 70)
        end
    end)
end

local closeButton = Instance.new("TextButton")
closeButton.Size = UDim2.new(1, -20, 0, 30)
closeButton.BackgroundColor3 = Color3.fromRGB(80, 40, 40)
closeButton.BorderSizePixel = 1
closeButton.BorderColor3 = Color3.fromRGB(120, 60, 60)
closeButton.TextColor3 = Color3.fromRGB(255, 150, 150)
closeButton.TextSize = 14
closeButton.Font = Enum.Font.GothamBold
closeButton.Text = "Close Menu"
closeButton.Parent = scrollingFrame
closeButton.LayoutOrder = 14

closeButton.MouseButton1Click:Connect(function()
    screenGui:Destroy()
end)

scrollingFrame.CanvasSize = UDim2.new(0, 0, 0, UIListLayout.AbsoluteContentSize.Y + 10)
UIListLayout:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function()
    scrollingFrame.CanvasSize = UDim2.new(0, 0, 0, UIListLayout.AbsoluteContentSize.Y + 10)
end)
