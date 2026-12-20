-- Rezik-style Hub (Delta) - Fling Things and People
local p = game.Players.LocalPlayer
local c = p.Character or p.CharacterAdded:Wait()
local h = c:WaitForChild("Humanoid")
local r = c:WaitForChild("HumanoidRootPart")
local UIS = game:GetService("UserInputService")

-- GUI
local sg = Instance.new("ScreenGui", p.PlayerGui)
sg.Name = "Hub"
local f = Instance.new("Frame", sg)
f.Size = UDim2.new(0, 180, 0, 260)
f.Position = UDim2.new(0, 10, 0.5, -130)
f.BackgroundColor3 = Color3.fromRGB(25, 25, 35)
f.Active = true
f.Draggable = true
local UI = Instance.new("UIListLayout", f)
UI.Padding = UDim.new(0, 6)
UI.HorizontalAlignment = Enum.HorizontalAlignment.Center

local function btn(txt, col, fn)
    local b = Instance.new("TextButton", f)
    b.Size = UDim2.new(0, 160, 0, 34)
    b.Text = txt
    b.BackgroundColor3 = col
    b.TextColor3 = Color3.new(1, 1, 1)
    b.Font = Enum.Font.GothamBold
    b.TextSize = 14
    b.MouseButton1Click:Connect(fn)
    return b
end

-- FITUR
local fly = false
local bv, bg
btn("FLY: OFF", Color3.fromRGB(60, 120, 220), function(b)
    fly = not fly
    b.Text = "FLY: " .. (fly and "ON" or "OFF")
    if fly then
        bv = Instance.new("BodyVelocity", r)
        bv.MaxForce = Vector3.new(9e9, 9e9, 9e9)
        bv.Velocity = Vector3.zero
        bg = Instance.new("BodyGyro", r)
        bg.MaxTorque = Vector3.new(9e9, 9e9, 9e9)
        bg.CFrame = r.CFrame
    else
        if bv then bv:Destroy() end
        if bg then bg:Destroy() end
    end
end)

btn("JUMP x2", Color3.fromRGB(80, 200, 120), function()
    h.JumpPower = 200
    wait(1)
    h.JumpPower = 50
end)

btn("SPEED x2", Color3.fromRGB(220, 160, 60), function()
    h.WalkSpeed = 100
end)

btn("SPEED NORMAL", Color3.fromRGB(150, 150, 150), function()
    h.WalkSpeed = 16
end)

btn("FLING TERDEKAT", Color3.fromRGB(220, 70, 70), function()
    local nearest, dist
    for _, pl in ipairs(game.Players:GetPlayers()) do
        if pl ~= p and pl.Character and pl.Character:FindFirstChild("HumanoidRootPart") then
            local d = (pl.Character.HumanoidRootPart.Position - r.Position).Magnitude
            if not dist or d < dist then nearest, dist = pl, d end
        end
    end
    if nearest then
        local tr = nearest.Character.HumanoidRootPart
        tr.AssemblyLinearVelocity = Vector3.new(math.random(-300,300), 250, math.random(-300,300))
    end
end)

btn("NO FALL", Color3.fromRGB(140, 90, 220), function()
    h.StateChanged:Connect(function(_, s)
        if s == Enum.HumanoidStateType.Landed then
            r.AssemblyLinearVelocity = Vector3.new(r.AssemblyLinearVelocity.X, 0, r.AssemblyLinearVelocity.Z)
        end
    end)
end)

-- kontrol fly pakai tombol lompat
UIS.JumpRequest:Connect(function()
    if fly and bv then
        bv.Velocity = r.CFrame.LookVector * 60 + Vector3.new(0, 20, 0)
    end
end)

print("Hub aktif!")
