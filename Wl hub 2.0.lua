-- [[ WL HUB V9: ESP PLAYER & BRAINROT ITEMS ]] --
local player = game.Players.LocalPlayer
local char = player.Character or player.CharacterAdded:Wait()
local hum = char:WaitForChild("Humanoid")
local hrp = char:WaitForChild("HumanoidRootPart")
local UIS = game:GetService("UserInputService")

-- 1. MAIN UI
local ScreenGui = Instance.new("ScreenGui", game.CoreGui)
local Main = Instance.new("Frame", ScreenGui)
Main.Name = "WLHubMain"; Main.Size = UDim2.new(0, 280, 0, 300)
Main.Position = UDim2.new(0.3, 0, 0.3, 0); Main.BackgroundColor3 = Color3.fromRGB(5, 5, 5)
Main.BorderSizePixel = 0; Main.Active = true; Main.Draggable = true

-- 2. FULL NEON BORDER (8PX)
local function CreateBorder(name, pos, size, color)
    local b = Instance.new("Frame", Main)
    b.Name = name; b.Position = pos; b.Size = size
    b.BackgroundColor3 = color; b.BorderSizePixel = 0
end
CreateBorder("L", UDim2.new(0,0,0,0), UDim2.new(0,8,1,0), Color3.fromRGB(255,0,0))
CreateBorder("TL", UDim2.new(0,0,0,0), UDim2.new(0.5,0,0,8), Color3.fromRGB(255,0,0))
CreateBorder("R", UDim2.new(1,-8,0,0), UDim2.new(0,8,1,0), Color3.fromRGB(0,255,0))
CreateBorder("BR", UDim2.new(0.5,0,1,-8), UDim2.new(0.5,0,0,8), Color3.fromRGB(0,255,0))
CreateBorder("TR", UDim2.new(0.5,0,0,0), UDim2.new(0.5,0,0,8), Color3.fromRGB(0,255,0))
CreateBorder("BL", UDim2.new(0,0,1,-8), UDim2.new(0.5,0,0,8), Color3.fromRGB(255,0,0))

-- 3. HEADER & SEPARATED BUTTONS
local Header = Instance.new("TextLabel", Main)
Header.Text = "   WL HUB V9"; Header.Size = UDim2.new(1, 0, 0, 55)
Header.TextColor3 = Color3.fromRGB(255, 255, 255); Header.BackgroundTransparency = 1
Header.Font = Enum.Font.SourceSansBold; Header.TextSize = 25

local LeaveBtn = Instance.new("TextButton", Header)
LeaveBtn.Text = "EXIT"; LeaveBtn.Size = UDim2.new(0, 60, 0, 35)
LeaveBtn.Position = UDim2.new(1, -125, 0, 10); LeaveBtn.BackgroundColor3 = Color3.fromRGB(150, 0, 0)
LeaveBtn.TextColor3 = Color3.fromRGB(255, 255, 255); LeaveBtn.Font = Enum.Font.SourceSansBold; LeaveBtn.TextSize = 16

local MinBtn = Instance.new("TextButton", Header)
MinBtn.Text = "[-]"; MinBtn.Size = UDim2.new(0, 45, 0, 35)
MinBtn.Position = UDim2.new(1, -55, 0, 10); MinBtn.BackgroundTransparency = 1
MinBtn.TextColor3 = Color3.fromRGB(255, 255, 255); MinBtn.TextSize = 20

-- 4. SCROLLING AREA
local Scroll = Instance.new("ScrollingFrame", Main)
Scroll.Size = UDim2.new(1, -20, 1, -70); Scroll.Position = UDim2.new(0, 10, 0, 60)
Scroll.BackgroundTransparency = 1; Scroll.CanvasSize = UDim2.new(0, 0, 2.5, 0); Scroll.ScrollBarThickness = 6

local List = Instance.new("UIListLayout", Scroll)
List.Padding = UDim.new(0, 10); List.HorizontalAlignment = Enum.HorizontalAlignment.Center

-- [[ FITUR ESP PLAYER ]]
local EspPlayerBtn = Instance.new("TextButton", Scroll)
EspPlayerBtn.Text = "ESP PLAYER: OFF"; EspPlayerBtn.Size = UDim2.new(0.85, 0, 0, 55)
EspPlayerBtn.BackgroundColor3 = Color3.fromRGB(20, 20, 20); EspPlayerBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
EspPlayerBtn.Font = Enum.Font.SourceSansBold; EspPlayerBtn.TextSize = 20

local playerEspActive = false
EspPlayerBtn.MouseButton1Click:Connect(function()
    playerEspActive = not playerEspActive
    EspPlayerBtn.Text = playerEspActive and "ESP PLAYER: ON" or "ESP PLAYER: OFF"
    EspPlayerBtn.TextColor3 = playerEspActive and Color3.fromRGB(255, 255, 0) or Color3.fromRGB(255, 255, 255)
end)

-- [[ FITUR ESP ITEMS (BRAINROT) ]]
local EspItemBtn = Instance.new("TextButton", Scroll)
EspItemBtn.Text = "ESP BRAINROT: OFF"; EspItemBtn.Size = UDim2.new(0.85, 0, 0, 55)
EspItemBtn.BackgroundColor3 = Color3.fromRGB(20, 20, 20); EspItemBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
EspItemBtn.Font = Enum.Font.SourceSansBold; EspItemBtn.TextSize = 20

local itemEspActive = false
EspItemBtn.MouseButton1Click:Connect(function()
    itemEspActive = not itemEspActive
    EspItemBtn.Text = itemEspActive and "ESP BRAINROT: ON" or "ESP BRAINROT: OFF"
    EspItemBtn.TextColor3 = itemEspActive and Color3.fromRGB(0, 255, 0) or Color3.fromRGB(255, 255, 255)
end)

-- [[ ESP LOGIC LOOP ]]
task.spawn(function()
    while task.wait(0.5) do
        -- Clear old highlights
        for _, v in pairs(game.CoreGui:GetChildren()) do
            if v.Name == "WL_Highlight" then v:Destroy() end
        end
        
        if playerEspActive then
            for _, p in pairs(game.Players:GetPlayers()) do
                if p ~= player and p.Character and p.Character:FindFirstChild("HumanoidRootPart") then
                    local Highlight = Instance.new("Highlight", game.CoreGui)
                    Highlight.Name = "WL_Highlight"; Highlight.Adornee = p.Character
                    Highlight.FillColor = Color3.fromRGB(255, 0, 0); Highlight.OutlineColor = Color3.fromRGB(255, 255, 255)
                end
            end
        end

        if itemEspActive then
            -- Cari item di workspace (khusus game Steal a Brainrot)
            for _, v in pairs(workspace:GetDescendants()) do
                if v:IsA("TouchTransmitter") and v.Parent and not v.Parent:FindFirstChild("Humanoid") then
                    local Highlight = Instance.new("Highlight", game.CoreGui)
                    Highlight.Name = "WL_Highlight"; Highlight.Adornee = v.Parent
                    Highlight.FillColor = Color3.fromRGB(0, 255, 0); Highlight.OutlineColor = Color3.fromRGB(255, 255, 255)
                end
            end
        end
    end
end)

-- [[ FITUR LAIN (SPEED, JUMP, GRAB) ]]
-- (Kode lama lu tetep ada di sini, Boss)
-- ... [Tambahkan script Speed, Jump, Grab dari V8 lu di sini] ...

MinBtn.MouseButton1Click:Connect(function()
    Scroll.Visible = not Scroll.Visible
    Main.Size = Scroll.Visible and UDim2.new(0, 280, 0, 300) or UDim2.new(0, 280, 0, 55)
    MinBtn.Text = Scroll.Visible and "[-]" or "[+]"
end)
LeaveBtn.MouseButton1Click:Connect(function() game:Shutdown() end)
