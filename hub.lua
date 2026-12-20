-- Hub Fling Things and People (Delta)
local p = game.Players.LocalPlayer
local c = p.Character or p.CharacterAdded:Wait()
local h = c:WaitForChild("Humanoid")
local r = c:WaitForChild("HumanoidRootPart")

-- GUI utama
local sg = Instance.new("ScreenGui", p.PlayerGui)
sg.Name = "HubFTAP"
local f = Instance.new("Frame", sg)
f.Size = UDim2.new(0, 170, 0, 300)
f.Position = UDim2.new(0, 10, 0.5, -150)
f.BackgroundColor3 = Color3.fromRGB(20, 20, 30)
f.BackgroundTransparency = 0.15
f.Active = true
f.Draggable = true
local corner = Instance.new("UICorner", f)
corner.CornerRadius = UDim.new(0, 10)
local lay = Instance.new("UIListLayout", f)
lay.Padding = UDim.new(0, 6)
lay.HorizontalAlignment = Enum.HorizontalAlignment.Center
lay.VerticalAlignment = Enum.VerticalAlignment.Center

-- Tombol
local function btn(txt, col, fn)
	local b = Instance.new("TextButton", f)
	b.Size = UDim2.new(0, 150, 0, 32)
	b.Text = txt
	b.BackgroundColor3 = col
	b.TextColor3 = Color3.new(1, 1, 1)
	b.Font = Enum.Font.GothamBold
	b.TextSize = 13
	local
  
