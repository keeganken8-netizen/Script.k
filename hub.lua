local p=game.Players.LocalPlayer
local c=p.Character or p.CharacterAdded:Wait()
local r=c:WaitForChild("HumanoidRootPart")
local s=Instance.new("ScreenGui",p.PlayerGui)
local f=Instance.new("Frame",s)
f.Size=UDim2.new(0,170,0,260)
f.Position=UDim2.new(0,10,0.5,-130)
f.BackgroundColor3=Color3.fromRGB(20,20,30)
f.Active=true
f.Draggable=true
local l=Instance.new("UIListLayout",f)
l.Padding=UDim.new(0,6)
local function b(t,n)
local x=Instance.new("TextButton",f)
x.Size=UDim2.new(0,150,0,32)
x.Text=t
x.BackgroundColor3=Color3.fromRGB(40,40,70)
x.TextColor3=Color3.new(1,1,1)
x.TextSize=13
x.MouseButton1Click:Connect(n)
end
b("JUMP TINGGI",function()c.Humanoid.JumpPower=300 end)
b("SPEED CEPAT",function()c.Humanoid.WalkSpeed=60 end)
b("SPEED NORMAL",function()c.Humanoid.WalkSpeed=16 end)
b("FLING",function()
for _,pl in ipairs(game.Players:GetPlayers())do
if pl~=p and pl.Character then
local t=pl.Character:FindFirstChild("HumanoidRootPart")
if t and(t.Position-r.Position).Magnitude<30 then
t.Velocity=Vector3.new(0,100,0)break end end end end)
b("NO FALL",function()
local d=Instance.new("Part",workspace)
d.Size=Vector3.new(500,1,500)
d.Position=r.Position-Vector3.new(0,10,0)
d.Anchored=true
d.Transparency=1 end)
print("Hub FTAP aktif!")
