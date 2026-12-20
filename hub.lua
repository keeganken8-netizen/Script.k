local p = game.Players.LocalPlayer
local c = p.Character or p.CharacterAdded:Wait()
local r = c:WaitForChild("HumanoidRootPart")
local sg = Instance.new("ScreenGui", p.PlayerGui)
sg.Name = "HubFTAP"
local f = Instance.new("Frame", sg)
f.Size = UDim2.new(0, 170, 0, 260)
f.Position = UDim2.new(0, 10, 0.5, -130)
f.BackgroundColor3 = Color3.fromRGB(20, 20, 30)
f.Active = true
f.Draggable = true
local lay = Instance.new("UIListLayout", f)
lay.Padding = UDim.new(0, 6)
local function btn(txt, fn)
  local b = Instance.new("TextButton", f)
  b.Size = UDim2.new(0, 150, 0, 32)
  b.Text = txt
  b.BackgroundColor3 = Color3.fromRGB(40, 40, 70)
  b.TextColor3 = Color3.new(1, 1, 1)
  b.TextSize = 13
  b.MouseButton1Click:Connect(fn)
end
local fly = false
btn("FLY: OFF", function()
  fly = not fly
  local bv = Instance.new("BodyVelocity", r)
  bv.MaxForce = Vector3.new(9e9, 9e9, 9e9)
  while fly do
    bv.Velocity = workspace.CurrentCamera.CFrame.LookVector * 50
    workspace.CurrentCamera.CFrame = CFrame.new(r.Position, r.Position + workspace.CurrentCamera.CFrame.LookVector)
    task.wait()
  end
  bv:Destroy()
end)
btn("JUMP TINGGI", function()
  c.Humanoid.JumpPower = 300
end)
btn("SPEED CEPAT", function()
  c.Humanoid.WalkSpeed = 60
end)
btn("SPEED NORMAL", function()
  c.Humanoid.WalkSpeed = 16
end)
btn("FLING TERDEKAT", function()
  for _, pl in ipairs(game.Players:GetPlayers()) do
    if pl ~= p and pl.Character then
      local t = pl.Character:FindFirstChild("HumanoidRootPart")
      if t and (t.Position - r.Position).Magnitude < 30 then
        t.Velocity = Vector3.new(0, 100, 0)
        break
      end
    end
  end
end)
btn("NO FALL", function()
  local pf = Instance.new("Part", workspace)
  pf.Size = Vector3.new(500, 1, 500)
  pf.Position = r.Position - Vector3.new(0, 10, 0)
  pf.Anchored = true
  pf.CanCollide = true
  pf.Transparency = 1
end)
print("Hub FTAP aktif!")
