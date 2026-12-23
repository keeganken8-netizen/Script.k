--================ KICK EXTREME (PILIH TARGET) =================
do
	local Players = game:GetService("Players")
	local lp = Players.LocalPlayer
	local remotes = game:GetService("ReplicatedStorage"):FindFirstChild("Remotes")
		or game:GetService("ReplicatedStorage"):WaitForChild("Remotes")

	local function findKickRemote()
		for _, v in remotes:GetChildren() do
			if v:IsA("RemoteEvent") then
				local n = v.Name:lower()
				if n:find("kick") or n:find("remove") or n:find("banish") then
					return v
				end
			end
		end
		return nil
	end
	local kickRemote = findKickRemote()

	local sg = Instance.new("ScreenGui")
	sg.Name = "KickExtreme"
	sg.ResetOnSpawn = false
	sg.Parent = lp:WaitForChild("PlayerGui")

	-- tombol pembuka
	local open = Instance.new("TextButton")
	open.Size = UDim2.new(0, 130, 0, 40)
	open.Position = UDim2.new(0, 10, 0.5, -20)
	open.BackgroundColor3 = Color3.fromRGB(70, 10, 10)
	open.TextColor3 = Color3.new(1, 1, 1)
	open.Font = Enum.Font.GothamBold
	open.TextSize = 14
	open.Text = "PILIH TARGET"
	open.Active = true
	open.Draggable = true
	open.Parent = sg
	Instance.new("UICorner", open).CornerRadius = UDim.new(0, 8)

	-- panel daftar nama
	local panel = Instance.new("Frame")
	panel.Size = UDim2.new(0, 190, 0, 300)
	panel.Position = UDim2.new(0, 150, 0.5, -150)
	panel.BackgroundColor3 = Color3.fromRGB(18, 18, 18)
	panel.Visible = false
	panel.Active = true
	panel.Draggable = true
	panel.Parent = sg
	Instance.new("UICorner", panel).CornerRadius = UDim.new(0, 10)

	local list = Instance.new("ScrollingFrame")
	list.Size = UDim2.new(1, -16, 1, -16)
	list.Position = UDim2.new(0, 8, 0, 8)
	list.BackgroundTransparency = 1
	list.ScrollBarThickness = 4
	list.CanvasSize = UDim2.new(0, 0, 0, 0)
	list.AutomaticCanvasSize = Enum.AutomaticSize.Y
	list.Parent = panel
	Instance.new("UIListLayout", list).Padding = UDim.new(0, 6)

	local running = false
	local target = nil

	local function lock(p)
		target = p
		running = true
		open.Text = "KICK: " .. p.Name
		open.BackgroundColor3 = Color3.fromRGB(170, 30, 30)
		task.spawn(function()
			while running and target and target.Parent do
				local char = lp.Character
				local root = char and char:FindFirstChild("HumanoidRootPart")
				local tr = target.Character and target.Character:FindFirstChild("HumanoidRootPart")
				if root and tr and kickRemote then
					pcall(function() kickRemote:FireServer(9e9, char, tr) end)
					pcall(function() kickRemote:FireServer(target) end)
				end
				task.wait(0.03)
			end
			running = false
			open.Text = "PILIH TARGET"
			open.BackgroundColor3 = Color3.fromRGB(70, 10, 10)
		end)
	end

	local function build()
		for _, c in list:GetChildren() do
			if c:IsA("TextButton") then c:Destroy() end
		end
		for _, p in Players:GetPlayers() do
			if p ~= lp then
				local b = Instance.new("TextButton")
				b.Size = UDim2.new(1, 0, 0, 32)
				b.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
				b.TextColor3 = Color3.new(1, 1, 1)
				b.Font = Enum.Font.Gotham
				b.TextSize = 14
				b.Text = p.Name
				b.Parent = list
				Instance.new("UICorner", b).CornerRadius = UDim.new(0, 6)
				b.MouseButton1Click:Connect(function()
					panel.Visible = false
					lock(p)
				end)
			end
		end
	end

	open.MouseButton1Click:Connect(function()
		panel.Visible = not panel.Visible
		if panel.Visible then build() end
	end)
end
