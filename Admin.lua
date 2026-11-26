local v_u_1 = game:GetService("Players")
local v_u_2 = game:GetService("ReplicatedStorage")
local v_u_3 = require(v_u_2.PTM:WaitForChild("UIStyle"))
local v_u_4 = require(v_u_2.PTM:WaitForChild("Config"))
local v_u_5 = v_u_2.PTM:WaitForChild("Remotes")
local v_u_6 = v_u_1.LocalPlayer
local v_u_7 = workspace.CurrentCamera
local v_u_8 = v_u_3.FONT
local v_u_9 = Color3.fromRGB(14, 14, 18)

local v_u_10 = Instance.new("ScreenGui")
v_u_10.Name = "AdminUI"
v_u_10.ResetOnSpawn = false
v_u_10.DisplayOrder = 20
v_u_10.Enabled = true
v_u_10.Parent = v_u_6:WaitForChild("PlayerGui")

local function v_u_18(p11, p12, p13)
	local v14 = Instance.new("TextLabel")
	v14.BackgroundTransparency = 1
	v14.FontFace = v_u_8
	v14.TextScaled = true
	v14.TextColor3 = Color3.new(1, 1, 1)
	v14.AutoLocalize = false
	for v15, v16 in p12 do
		v14[v15] = v16
	end
	local v17 = Instance.new("UIStroke")
	v17.Thickness = p13 or 2.5
	v17.Color = v_u_9
	v17.Parent = v14
	v14.Parent = p11
	return v14
end

local function v_u_27(p19, p20, p21, p22)
	local v23 = Instance.new("TextButton")
	v23.Text = p20
	v23.FontFace = v_u_8
	v23.TextScaled = true
	v23.TextColor3 = Color3.new(1, 1, 1)
	v23.AutoLocalize = false
	for v24, v25 in p22 do
		v23[v24] = v25
	end
	local v26 = Instance.new("UIStroke")
	v26.Thickness = 3
	v26.Color = v_u_9
	v26.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
	v26.Parent = v23
	v23.Parent = p19
	v_u_3.Skin(v23, p21)
	v_u_3.Hover(v23)
	return v23
end

local v_u_28 = v_u_27(v_u_10, "ADMIN [P]", Color3.fromRGB(220, 40, 40), {
	["Size"] = UDim2.fromOffset(150, 44),
	["Position"] = UDim2.fromOffset(14, 14)
})

local v_u_29 = Instance.new("Frame")
v_u_29.Name = "AdminWindow"
v_u_29.AnchorPoint = Vector2.new(0.5, 0.5)
v_u_29.Position = UDim2.fromScale(0.5, 0.5)
v_u_29.Size = UDim2.fromOffset(1130, 460)
v_u_29.BackgroundColor3 = Color3.fromRGB(40, 40, 48)
v_u_29.Visible = false

local v30 = Instance.new("UIStroke")
v30.Thickness = 5
v30.Color = v_u_9
v30.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
v30.Parent = v_u_29
v_u_29.Parent = v_u_10

local v_u_31 = Instance.new("UIScale")
v_u_31.Parent = v_u_29

local function fitScale()
	local v33 = v_u_7.ViewportSize.Y / 560
	local v34 = v_u_7.ViewportSize.X / 1190
	v_u_31.Scale = math.clamp(math.min(v33, v34), 0.45, 1.2)
end
v_u_7:GetPropertyChangedSignal("ViewportSize"):Connect(fitScale)
fitScale()

local v39 = Instance.new("ImageLabel")
v39.BackgroundTransparency = 1
v39.Image = "rbxassetid://74374082255685"
v39.ScaleType = Enum.ScaleType.Tile
v39.TileSize = UDim2.fromOffset(40, 40)
v39.ImageTransparency = 0.88
v39.Size = UDim2.fromScale(1, 1)
v39.Parent = v_u_29

local v_u_40 = Instance.new("Frame")
v_u_40.Size = UDim2.new(1, 0, 0, 70)
v_u_40.BackgroundColor3 = Color3.fromRGB(210, 45, 45)
local v41 = Instance.new("UIStroke")
v41.Thickness = 4
v41.Color = v_u_9
v41.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
v41.Parent = v_u_40
v_u_40.Parent = v_u_29

local v_u_42 = v_u_18(v_u_40, {
	["Text"] = "Admin Commands",
	["Size"] = UDim2.fromOffset(280, 48),
	["Position"] = UDim2.fromOffset(20, 11),
	["TextXAlignment"] = Enum.TextXAlignment.Left
}, 3)

local v43 = v_u_27(v_u_40, "X", "Back", {
	["Size"] = UDim2.fromOffset(62, 54),
	["Position"] = UDim2.new(1, -74, 0, 8)
})

local v_u_44 = v_u_27(v_u_40, "END MATCH", Color3.fromRGB(255, 150, 30), {
	["Size"] = UDim2.fromOffset(230, 54),
	["Position"] = UDim2.new(1, -316, 0, 8)
})

local v_u_45 = v_u_27(v_u_40, "DIAMOND RUSH", Color3.fromRGB(40, 150, 240), {
	["Size"] = UDim2.fromOffset(190, 54),
	["Position"] = UDim2.new(1, -676, 0, 8)
})

local v_u_46 = v_u_27(v_u_40, "SIZE: RANDOM", Color3.fromRGB(120, 70, 200), {
	["Size"] = UDim2.fromOffset(195, 54),
	["Position"] = UDim2.new(1, -680, 0, 8)
})

local v_u_47 = v_u_27(v_u_40, "SERVERS", Color3.fromRGB(70, 90, 200), {
	["Size"] = UDim2.fromOffset(130, 54),
	["Position"] = UDim2.new(1, -816, 0, 8)
})

local v_u_48 = v_u_27(v_u_40, "RESET MY DATA", Color3.fromRGB(200, 40, 40), {
	["Size"] = UDim2.fromOffset(230, 54),
	["Position"] = UDim2.new(1, -316, 0, 8)
})

-- Tanpa pengecekan IsAdmin, IsTester, atau jumlah pemain
local function v_u_52()
	local isPlaying = workspace:GetAttribute("MatchState") == "Playing"
	local notMatch = workspace:GetAttribute("Mode") ~= "Match"
	v_u_44.Visible = isPlaying
	v_u_45.Visible = isPlaying
	v_u_48.Visible = notMatch
	v_u_46.Visible = notMatch
end
workspace:GetAttributeChangedSignal("Mode"):Connect(v_u_52)
workspace:GetAttributeChangedSignal("MatchState"):Connect(v_u_52)
v_u_52()

local v_u_53 = false
v_u_48.Activated:Connect(function()
	if v_u_53 then
		v_u_53 = false
		v_u_48.Text = "RESETTING..."
		task.spawn(function()
			local v55, v56 = v_u_5:WaitForChild("Admin"):InvokeServer("ResetSelf")
			v_u_48.Text = v55 and "DONE - REJOINING" or "RESET MY DATA"
			if not v55 then
				warn("[Admin] reset:", v56)
			end
		end)
	else
		v_u_53 = true
		v_u_48.Text = "CLICK AGAIN: ERASE ALL"
		task.delay(4, function()
			if v_u_53 then
				v_u_53 = false
				v_u_48.Text = "RESET MY DATA"
			end
		end)
	end
end)

local v_u_57 = v_u_27(v_u_40, "GIFT LOG", Color3.fromRGB(190, 60, 230), {
	["Size"] = UDim2.fromOffset(150, 54),
	["Position"] = UDim2.new(1, -476, 0, 8)
})

local v_u_58 = Instance.new("Frame")
v_u_58.Position = UDim2.fromOffset(0, 70)
v_u_58.Size = UDim2.new(1, 0, 1, -70)
v_u_58.BackgroundColor3 = Color3.fromRGB(40, 40, 48)
v_u_58.Visible = false
v_u_58.ZIndex = 30
v_u_58.Parent = v_u_29

local v_u_59 = Instance.new("TextBox")
v_u_59.Size = UDim2.fromOffset(620, 46)
v_u_59.Position = UDim2.fromOffset(16, 10)
v_u_59.BackgroundColor3 = Color3.fromRGB(26, 26, 32)
v_u_59.TextColor3 = Color3.new(1, 1, 1)
v_u_59.PlaceholderText = "Username or ID (empty = today and yesterday)"
v_u_59.Text = ""
v_u_59.FontFace = v_u_8
v_u_59.TextSize = 24
v_u_59.ClearTextOnFocus = false
v_u_59.AutoLocalize = false
v_u_59.ZIndex = 31
local v60 = Instance.new("UICorner")
v60.CornerRadius = UDim.new(0, 8)
v60.Parent = v_u_59
v_u_59.Parent = v_u_58

local v61 = v_u_27(v_u_58, "SEARCH", Color3.fromRGB(40, 200, 80), {
	["ZIndex"] = 31,
	["Size"] = UDim2.fromOffset(150, 46),
	["Position"] = UDim2.fromOffset(646, 10)
})

local v62 = v_u_27(v_u_58, "BACK", "Back", {
	["ZIndex"] = 31,
	["Size"] = UDim2.fromOffset(120, 46),
	["Position"] = UDim2.new(1, -136, 0, 10)
})

local v_u_63 = v_u_18(v_u_58, {
	["Text"] = "",
	["ZIndex"] = 31,
	["Size"] = UDim2.fromOffset(180, 30),
	["Position"] = UDim2.fromOffset(806, 18)
})

local v_u_64 = Instance.new("ScrollingFrame")
v_u_64.Position = UDim2.fromOffset(16, 66)
v_u_64.Size = UDim2.new(1, -32, 1, -78)
v_u_64.BackgroundColor3 = Color3.fromRGB(26, 26, 32)
v_u_64.BorderSizePixel = 0
v_u_64.ScrollBarThickness = 8
v_u_64.AutomaticCanvasSize = Enum.AutomaticSize.Y
v_u_64.CanvasSize = UDim2.new()
v_u_64.ZIndex = 31
v_u_64.Parent = v_u_58

local v65 = Instance.new("UIListLayout")
v65.Padding = UDim.new(0, 4)
v65.SortOrder = Enum.SortOrder.LayoutOrder
v65.Parent = v_u_64

local v_u_66 = {
	["Delivered"] = Color3.fromRGB(120, 255, 120),
	["InInbox"] = Color3.fromRGB(255, 226, 90)
}
local v_u_68 = "GiftLog"

local function v_u_79()
	v_u_63.Text = "..."
	task.spawn(function()
		local v69, v70 = v_u_5:WaitForChild("Admin"):InvokeServer(v_u_68, v_u_59.Text)
		for _, v71 in v_u_64:GetChildren() do
			if v71:IsA("Frame") then
				v71:Destroy()
			end
		end
		if v69 and type(v70) == "table" then
			v_u_63.Text = #v70 .. (v_u_68 == "AdminLog" and " actions" or " gifts")
			for v72, v73 in v70 do
				local v74 = Instance.new("Frame")
				v74.BackgroundColor3 = Color3.fromRGB(56, 56, 66)
				v74.Size = UDim2.new(1, -12, 0, 56)
				v74.LayoutOrder = v72
				v74.ZIndex = 32
				v74.Parent = v_u_64
				if v_u_68 == "AdminLog" then
					v_u_18(v74, {
						["ZIndex"] = 33,
						["Text"] = ("%s   @%s (%d)  →  @%s (%d)"):format(os.date("%d/%m %H:%M", v73.at), v73.adminName, v73.adminId, v73.targetName, v73.targetId),
						["Size"] = UDim2.new(1, -16, 0, 26),
						["Position"] = UDim2.fromOffset(8, 3),
						["TextXAlignment"] = Enum.TextXAlignment.Left
					}, 1.5)
					v_u_18(v74, {
						["ZIndex"] = 33,
						["Text"] = v73.what,
						["Size"] = UDim2.new(1, -16, 0, 22),
						["Position"] = UDim2.fromOffset(8, 30),
						["TextXAlignment"] = Enum.TextXAlignment.Left,
						["TextColor3"] = v_u_66.Delivered
					}, 1.5)
				else
					v_u_18(v74, {
						["ZIndex"] = 33,
						["Text"] = ("%s   @%s (%d)  →  @%s (%d)"):format(os.date("%d/%m %H:%M", v73.at), v73.buyerName, v73.buyerId, v73.targetName, v73.targetId),
						["Size"] = UDim2.new(1, -16, 0, 26),
						["Position"] = UDim2.fromOffset(8, 3),
						["TextXAlignment"] = Enum.TextXAlignment.Left
					}, 1.5)
					v_u_18(v74, {
						["ZIndex"] = 33,
						["Text"] = ("%s   ·   %s R$   ·   %s   ·   %s"):format(v73.item, tostring(v73.robux), v73.status, v73.id),
						["Size"] = UDim2.new(1, -16, 0, 22),
						["Position"] = UDim2.fromOffset(8, 30),
						["TextXAlignment"] = Enum.TextXAlignment.Left,
						["TextColor3"] = v_u_66[v73.status] or Color3.fromRGB(255, 110, 110)
					}, 1.5)
				end
			end
		else
			v_u_63.Text = tostring(v70 or "Failed")
		end
	end)
end

v61.Activated:Connect(v_u_79)
v62.Activated:Connect(function()
	v_u_58.Visible = false
end)
v_u_57.Activated:Connect(function()
	v_u_68 = "GiftLog"
	v_u_58.Visible = true
	v_u_79()
end)

local v_u_80 = Instance.new("Frame")
v_u_80.Position = UDim2.fromOffset(0, 70)
v_u_80.Size = UDim2.new(1, 0, 1, -70)
v_u_80.BackgroundColor3 = Color3.fromRGB(40, 40, 48)
v_u_80.Visible = false
v_u_80.ZIndex = 30
v_u_80.Parent = v_u_29

v_u_18(v_u_80, {
	["Text"] = "Message to players",
	["ZIndex"] = 31,
	["Size"] = UDim2.fromOffset(500, 34),
	["Position"] = UDim2.fromOffset(20, 14),
	["TextXAlignment"] = Enum.TextXAlignment.Left
})

local v81 = v_u_27(v_u_80, "BACK", "Back", {
	["ZIndex"] = 31,
	["Size"] = UDim2.fromOffset(120, 46),
	["Position"] = UDim2.new(1, -136, 0, 10)
})

local v_u_82 = Instance.new("TextBox")
v_u_82.Size = UDim2.new(1, -40, 0, 56)
v_u_82.Position = UDim2.fromOffset(20, 62)
v_u_82.BackgroundColor3 = Color3.fromRGB(26, 26, 32)
v_u_82.TextColor3 = Color3.new(1, 1, 1)
v_u_82.PlaceholderText = "Type the message (150 characters at most)"
v_u_82.Text = ""
v_u_82.FontFace = v_u_8
v_u_82.TextSize = 26
v_u_82.ClearTextOnFocus = false
v_u_82.AutoLocalize = false
v_u_82.ZIndex = 31
local v83 = Instance.new("UICorner")
v83.CornerRadius = UDim.new(0, 8)
v83.Parent = v_u_82
v_u_82.Parent = v_u_80

local v84 = v_u_27(v_u_80, "SEND TO THIS SERVER", Color3.fromRGB(40, 200, 80), {
	["ZIndex"] = 31,
	["Size"] = UDim2.fromOffset(400, 54),
	["Position"] = UDim2.fromOffset(20, 128)
})

local v85 = v_u_27(v_u_80, "SEND TO ALL SERVERS", Color3.fromRGB(40, 150, 240), {
	["ZIndex"] = 31,
	["Size"] = UDim2.fromOffset(400, 54),
	["Position"] = UDim2.fromOffset(436, 128)
})

v_u_18(v_u_80, {
	["Text"] = "This server: saves and disconnects. All: everyone rejoins on the newest version",
	["ZIndex"] = 31,
	["Size"] = UDim2.fromOffset(620, 32),
	["Position"] = UDim2.fromOffset(20, 200),
	["TextXAlignment"] = Enum.TextXAlignment.Left
})

local v_u_86 = v_u_27(v_u_80, "SHUTDOWN THIS SERVER", Color3.fromRGB(235, 130, 30), {
	["ZIndex"] = 31,
	["Size"] = UDim2.fromOffset(400, 54),
	["Position"] = UDim2.fromOffset(20, 238)
})

local v_u_87 = v_u_27(v_u_80, "UPDATE ALL SERVERS", Color3.fromRGB(220, 50, 50), {
	["ZIndex"] = 31,
	["Size"] = UDim2.fromOffset(400, 54),
	["Position"] = UDim2.fromOffset(436, 238)
})

local v_u_88 = v_u_27(v_u_80, "HIDE ADMIN BUTTON", Color3.fromRGB(120, 130, 150), {
	["ZIndex"] = 31,
	["Size"] = UDim2.fromOffset(400, 44),
	["Position"] = UDim2.fromOffset(20, 318)
})

local v_u_89 = v_u_18(v_u_80, {
	["Text"] = "",
	["ZIndex"] = 31,
	["Size"] = UDim2.fromOffset(400, 30),
	["Position"] = UDim2.fromOffset(436, 325)
})

local function v_u_95(...)
	local args = { ... }
	v_u_89.Text = "..."
	task.spawn(function()
		local v91, v92 = v_u_5:WaitForChild("Admin"):InvokeServer(table.unpack(args))
		v_u_89.Text = tostring(v92 or (v91 and "Done" or "Failed"))
		v_u_89.TextColor3 = v91 and Color3.fromRGB(120, 255, 120) or Color3.fromRGB(255, 110, 110)
		if v91 and args[1] == "Broadcast" then
			v_u_82.Text = ""
		end
	end)
end

v84.Activated:Connect(function()
	v_u_95("Broadcast", v_u_82.Text, "server")
end)
v85.Activated:Connect(function()
	v_u_95("Broadcast", v_u_82.Text, "all")
end)

local v_u_96 = false
v_u_86.Activated:Connect(function()
	if v_u_96 then
		v_u_96 = false
		v_u_86.Text = "SHUTDOWN THIS SERVER"
		v_u_95("Shutdown", "server")
	else
		v_u_96 = true
		v_u_86.Text = "CLICK AGAIN TO CONFIRM"
		task.delay(4, function()
			if v_u_96 then
				v_u_96 = false
				v_u_86.Text = "SHUTDOWN THIS SERVER"
			end
		end)
	end
end)

local v_u_99 = false
v_u_87.Activated:Connect(function()
	if v_u_99 then
		v_u_99 = false
		v_u_87.Text = "UPDATE ALL SERVERS"
		v_u_95("Shutdown", "all")
	else
		v_u_99 = true
		v_u_87.Text = "CLICK AGAIN TO CONFIRM"
		task.delay(4, function()
			if v_u_99 then
				v_u_99 = false
				v_u_87.Text = "UPDATE ALL SERVERS"
			end
		end)
	end
end)

v_u_18(v_u_80, {
	["Text"] = "ADMIN ABUSE (all servers)",
	["ZIndex"] = 31,
	["Size"] = UDim2.fromOffset(258, 28),
	["Position"] = UDim2.fromOffset(852, 196)
})

local v102 = v_u_27(v_u_80, "💎 DIAMOND RAIN", Color3.fromRGB(40, 170, 230), {
	["ZIndex"] = 31,
	["Size"] = UDim2.fromOffset(258, 30),
	["Position"] = UDim2.fromOffset(852, 226)
})
local v103 = v_u_27(v_u_80, "🍗 DRUMSTICK RAIN", Color3.fromRGB(230, 130, 40), {
	["ZIndex"] = 31,
	["Size"] = UDim2.fromOffset(258, 30),
	["Position"] = UDim2.fromOffset(852, 259)
})
local v104 = v_u_27(v_u_80, "🍀 2X LUCK +10 MIN", Color3.fromRGB(50, 190, 80), {
	["ZIndex"] = 31,
	["Size"] = UDim2.fromOffset(258, 30),
	["Position"] = UDim2.fromOffset(852, 292)
})
local v105 = v_u_27(v_u_80, "     RAGDOLL FIGHT", Color3.fromRGB(220, 60, 70), {
	["ZIndex"] = 31,
	["Size"] = UDim2.fromOffset(160, 30),
	["Position"] = UDim2.fromOffset(852, 325)
})
local v106 = v_u_27(v_u_80, "STOP ABUSE", Color3.fromRGB(120, 130, 150), {
	["ZIndex"] = 31,
	["Size"] = UDim2.fromOffset(92, 30),
	["Position"] = UDim2.fromOffset(1018, 325)
})
local v107 = v_u_27(v_u_80, "      FISH MODE", Color3.fromRGB(40, 150, 200), {
	["ZIndex"] = 31,
	["Size"] = UDim2.fromOffset(258, 30),
	["Position"] = UDim2.fromOffset(852, 358)
})

for _, v109 in {
	{ v105, "rbxassetid://72394687488914" },
	{ v107, "rbxassetid://90247036302083" }
} do
	local v110 = Instance.new("ImageLabel")
	v110.Name = "Icon"
	v110.BackgroundTransparency = 1
	v110.Image = v109[2]
	v110.ScaleType = Enum.ScaleType.Fit
	v110.AnchorPoint = Vector2.new(0, 0.5)
	v110.Position = UDim2.new(0, 6, 0.5, 0)
	v110.Size = UDim2.fromOffset(26, 26)
	v110.ZIndex = v109[1].ZIndex + 1
	v110.Parent = v109[1]
end

v107.Activated:Connect(function() v_u_95("Abuse", "Fish") end)
v105.Activated:Connect(function() v_u_95("Abuse", "Fight") end)
v103.Activated:Connect(function() v_u_95("Abuse", "Drums") end)
v102.Activated:Connect(function() v_u_95("Abuse", "Rain") end)
v104.Activated:Connect(function() v_u_95("Abuse", "Luck") end)
v106.Activated:Connect(function() v_u_95("Abuse", "Stop") end)

v81.Activated:Connect(function() v_u_80.Visible = false end)
v_u_47.Activated:Connect(function() v_u_80.Visible = true end)

local v_u_111 = Instance.new("Frame")
v_u_111.Position = UDim2.fromOffset(0, 70)
v_u_111.Size = UDim2.new(1, 0, 1, -70)
v_u_111.BackgroundColor3 = Color3.fromRGB(40, 40, 48)
v_u_111.Visible = false
v_u_111.ZIndex = 30
v_u_111.Parent = v_u_29

local v_u_112 = v_u_59:Clone()
v_u_112.PlaceholderText = "Username or ID"
v_u_112.Text = ""
v_u_112.Parent = v_u_111

local v113 = v_u_27(v_u_111, "SEARCH", Color3.fromRGB(40, 200, 80), {
	["ZIndex"] = 31,
	["Size"] = UDim2.fromOffset(150, 46),
	["Position"] = UDim2.fromOffset(646, 10)
})
local v114 = v_u_27(v_u_111, "BACK", "Back", {
	["ZIndex"] = 31,
	["Size"] = UDim2.fromOffset(120, 46),
	["Position"] = UDim2.new(1, -136, 0, 10)
})
local v_u_115 = v_u_18(v_u_111, {
	["Text"] = "",
	["ZIndex"] = 31,
	["Size"] = UDim2.fromOffset(170, 30),
	["Position"] = UDim2.fromOffset(806, 18)
})
local v_u_116 = v_u_18(v_u_111, {
	["Text"] = "",
	["ZIndex"] = 31,
	["Size"] = UDim2.new(1, -32, 0, 28),
	["Position"] = UDim2.fromOffset(16, 62),
	["TextXAlignment"] = Enum.TextXAlignment.Left,
	["TextColor3"] = Color3.fromRGB(255, 226, 90)
})
local v_u_117 = v_u_64:Clone()
v_u_117.Position = UDim2.fromOffset(16, 96)
v_u_117.Size = UDim2.new(1, -32, 1, -108)
v_u_117.Parent = v_u_111

local function v_u_129()
	v_u_115.Text = "..."
	task.spawn(function()
		local v119, v_u_120 = v_u_5:WaitForChild("Admin"):InvokeServer("OwnedLookup", v_u_112.Text)
		for _, v121 in v_u_117:GetChildren() do
			if v121:IsA("Frame") then
				v121:Destroy()
			end
		end
		v_u_116.Text = ""
		if v119 and type(v_u_120) == "table" then
			v_u_115.Text = #v_u_120.rows .. " items"
			v_u_116.Text = ("@%s (%d)  ·  %s"):format(v_u_120.name, v_u_120.userId, v_u_120.online and "in this server" or "not in this server")
			for v122, v_u_123 in v_u_120.rows do
				local v124 = Instance.new("Frame")
				v124.BackgroundColor3 = Color3.fromRGB(56, 56, 66)
				v124.Size = UDim2.new(1, -12, 0, 50)
				v124.LayoutOrder = v122
				v124.ZIndex = 32
				v124.Parent = v_u_117
				v_u_18(v124, {
					["ZIndex"] = 33,
					["Text"] = v_u_123.label,
					["Size"] = UDim2.new(1, -220, 0, 30),
					["Position"] = UDim2.fromOffset(10, 10),
					["TextXAlignment"] = Enum.TextXAlignment.Left
				}, 1.5)
				local v_u_125 = v_u_27(v124, "REMOVE", Color3.fromRGB(220, 50, 50), {
					["ZIndex"] = 33,
					["Size"] = UDim2.fromOffset(190, 40),
					["Position"] = UDim2.new(1, -198, 0, 5)
				})
				local v_u_126 = false
				v_u_125.Activated:Connect(function()
					if v_u_126 then
						v_u_126 = false
						task.spawn(function()
							local v127, v128 = v_u_5:WaitForChild("Admin"):InvokeServer("RevokeOwned", v_u_120.userId, v_u_123.kind, v_u_123.id)
							if v127 then
								v_u_129()
							end
							v_u_115.Text = tostring(v128 or (v127 and "Done" or "Failed"))
						end)
					else
						v_u_126 = true
						v_u_125.Text = "CONFIRM?"
						task.delay(4, function()
							if v_u_126 and v_u_125.Parent then
								v_u_126 = false
								v_u_125.Text = "REMOVE"
							end
						end)
					end
				end)
			end
		else
			v_u_115.Text = tostring(v_u_120 or "Failed")
		end
	end)
end
v113.Activated:Connect(v_u_129)
v114.Activated:Connect(function() v_u_111.Visible = false end)

v_u_18(v_u_29, {
	["Text"] = "Players",
	["Size"] = UDim2.fromOffset(300, 32),
	["Position"] = UDim2.fromOffset(20, 82),
	["TextXAlignment"] = Enum.TextXAlignment.Left
})

local v_u_130 = Instance.new("ScrollingFrame")
v_u_130.Position = UDim2.fromOffset(20, 120)
v_u_130.Size = UDim2.fromOffset(320, 320)
v_u_130.BackgroundColor3 = Color3.fromRGB(26, 26, 32)
v_u_130.BackgroundTransparency = 0.2
v_u_130.BorderSizePixel = 0
v_u_130.ScrollBarThickness = 8
v_u_130.AutomaticCanvasSize = Enum.AutomaticSize.Y
v_u_130.CanvasSize = UDim2.new()
local v131 = Instance.new("UICorner")
v131.CornerRadius = UDim.new(0, 10)
v131.Parent = v_u_130
v_u_130.Parent = v_u_29

local v132 = Instance.new("UIListLayout")
v132.Padding = UDim.new(0, 6)
v132.SortOrder = Enum.SortOrder.Name
v132.Parent = v_u_130

local v133 = Instance.new("UIPadding")
v133.PaddingTop = UDim.new(0, 6)
v133.PaddingLeft = UDim.new(0, 6)
v133.PaddingRight = UDim.new(0, 14)
v133.Parent = v_u_130

local v137 = Instance.new("Frame")
v137.BackgroundTransparency = 1
v137.Position = UDim2.fromOffset(360, 82)
v137.Size = UDim2.fromOffset(380, 360)
v137.Parent = v_u_29

v_u_18(v137, {
	["Text"] = "Gems",
	["Size"] = UDim2.fromOffset(380, 36),
	["TextXAlignment"] = Enum.TextXAlignment.Left,
	["TextColor3"] = Color3.fromRGB(90, 200, 255)
}, 3)

local v_u_138 = v_u_18(v137, {
	["Text"] = "Select a player",
	["Size"] = UDim2.fromOffset(380, 30),
	["Position"] = UDim2.fromOffset(0, 46),
	["TextXAlignment"] = Enum.TextXAlignment.Left,
	["TextColor3"] = Color3.fromRGB(255, 226, 90)
})

local v_u_139 = Instance.new("TextBox")
v_u_139.Size = UDim2.fromOffset(380, 56)
v_u_139.Position = UDim2.fromOffset(0, 90)
v_u_139.BackgroundColor3 = Color3.fromRGB(26, 26, 32)
v_u_139.TextColor3 = Color3.new(1, 1, 1)
v_u_139.PlaceholderText = "Amount"
v_u_139.PlaceholderColor3 = Color3.fromRGB(140, 140, 150)
v_u_139.Text = ""
v_u_139.FontFace = v_u_8
v_u_139.TextScaled = true
v_u_139.ClearTextOnFocus = false
v_u_139.AutoLocalize = false
local v140 = Instance.new("UICorner")
v140.CornerRadius = UDim.new(0, 10)
v140.Parent = v_u_139
local v141 = Instance.new("UIStroke")
v141.Thickness = 3
v141.Color = v_u_9
v141.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
v141.Parent = v_u_139
v_u_139.Parent = v137

local v142 = Instance.new("UIPadding")
v142.PaddingLeft = UDim.new(0, 12)
v142.PaddingRight = UDim.new(0, 12)
v142.PaddingTop = UDim.new(0, 8)
v142.PaddingBottom = UDim.new(0, 8)
v142.Parent = v_u_139

v_u_139:GetPropertyChangedSignal("Text"):Connect(function()
	local v147 = v_u_139.Text:gsub("%D", "")
	if v147 ~= v_u_139.Text then
		v_u_139.Text = v147
	end
end)

for v148, v149 in {
	{ 100, "+100" },
	{ 1000, "+1K" },
	{ 10000, "+10K" },
	{ 100000, "+100K" }
} do
	local v_u_150 = v149[1]
	v_u_27(v137, v149[2], Color3.fromRGB(70, 90, 200), {
		["Size"] = UDim2.fromOffset(88, 44),
		["Position"] = UDim2.fromOffset((v148 - 1) * 97, 158)
	}).Activated:Connect(function()
		local v153 = (tonumber(v_u_139.Text) or 0) + v_u_150
		v_u_139.Text = tostring(v153)
	end)
end

local v154 = v_u_27(v137, "GIVE", Color3.fromRGB(40, 200, 80), {
	["Size"] = UDim2.fromOffset(185, 66),
	["Position"] = UDim2.fromOffset(0, 218)
})
local v155 = v_u_27(v137, "REMOVE", Color3.fromRGB(220, 50, 50), {
	["Size"] = UDim2.fromOffset(185, 66),
	["Position"] = UDim2.fromOffset(195, 218)
})
local v_u_156 = v_u_27(v137, "ADMIN LOG", Color3.fromRGB(190, 60, 230), {
	["Size"] = UDim2.fromOffset(120, 40),
	["Position"] = UDim2.fromOffset(0, 318)
})
local v_u_157 = v_u_27(v137, "REMOVE OWNED", Color3.fromRGB(220, 50, 50), {
	["Size"] = UDim2.fromOffset(130, 40),
	["Position"] = UDim2.fromOffset(125, 318)
})
local v_u_158 = v_u_27(v137, "JOIN PLAYER", Color3.fromRGB(40, 170, 120), {
	["Size"] = UDim2.fromOffset(120, 40),
	["Position"] = UDim2.fromOffset(260, 318)
})

local v_u_159 = Instance.new("Frame")
v_u_159.Position = UDim2.fromOffset(0, 70)
v_u_159.Size = UDim2.new(1, 0, 1, -70)
v_u_159.BackgroundColor3 = Color3.fromRGB(40, 40, 48)
v_u_159.Visible = false
v_u_159.ZIndex = 30
v_u_159.Parent = v_u_29

local v_u_160 = v_u_59:Clone()
v_u_160.PlaceholderText = "Username or ID of the player to join"
v_u_160.Text = ""
v_u_160.Parent = v_u_159

local v161 = v_u_27(v_u_159, "FIND", Color3.fromRGB(40, 200, 80), {
	["ZIndex"] = 31,
	["Size"] = UDim2.fromOffset(150, 46),
	["Position"] = UDim2.fromOffset(646, 10)
})
local v162 = v_u_27(v_u_159, "BACK", "Back", {
	["ZIndex"] = 31,
	["Size"] = UDim2.fromOffset(120, 46),
	["Position"] = UDim2.new(1, -136, 0, 10)
})
local v_u_163 = v_u_18(v_u_159, {
	["Text"] = "Type a username and press FIND",
	["ZIndex"] = 31,
	["Size"] = UDim2.new(1, -40, 0, 34),
	["Position"] = UDim2.fromOffset(20, 90),
	["TextXAlignment"] = Enum.TextXAlignment.Left
})
local v_u_164 = v_u_18(v_u_159, {
	["Text"] = "",
	["ZIndex"] = 31,
	["Size"] = UDim2.new(1, -40, 0, 28),
	["Position"] = UDim2.fromOffset(20, 132),
	["TextXAlignment"] = Enum.TextXAlignment.Left,
	["TextColor3"] = Color3.fromRGB(190, 200, 215)
}, 2)
local v_u_165 = v_u_27(v_u_159, "JOIN THIS SERVER", Color3.fromRGB(40, 170, 120), {
	["ZIndex"] = 31,
	["Visible"] = false,
	["Size"] = UDim2.fromOffset(400, 64),
	["Position"] = UDim2.fromOffset(20, 186)
})
local v_u_166 = v_u_18(v_u_159, {
	["Text"] = "",
	["ZIndex"] = 31,
	["Size"] = UDim2.new(1, -40, 0, 30),
	["Position"] = UDim2.fromOffset(20, 266),
	["TextXAlignment"] = Enum.TextXAlignment.Left
}, 2)

local function v_u_174(p168)
	local v169
	if p168.mode == "Match" then
		v169 = ("MATCH  ·  World %d  ·  %s  ·  %s"):format(p168.world, tostring(p168.difficulty or "?"), tostring(p168.state or "?"))
	else
		v169 = ("LOBBY  ·  World %d"):format(p168.world)
	end
	return v169, ("%d players in the server%s%s"):format(p168.players or 0, p168.here and "  ·  same server as you" or "", p168.private and "  ·  private (VIP) server" or "")
end

v161.Activated:Connect(function()
	v_u_165.Visible = false
	v_u_163.Text = "Searching all servers..."
	v_u_164.Text = ""
	v_u_166.Text = ""
	task.spawn(function()
		local v175, v176 = v_u_5:WaitForChild("Admin"):InvokeServer("LocatePlayer", v_u_160.Text)
		if v175 and type(v176) == "table" then
			local v177, v178 = v_u_174(v176)
			v_u_163.Text = ("@%s  →  %s"):format(v176.name, v177)
			v_u_163.TextColor3 = Color3.fromRGB(255, 226, 90)
			v_u_164.Text = v178
			v_u_165.Text = v176.here and "GO TO PLAYER" or "JOIN THIS SERVER"
			v_u_165.Visible = true
		else
			v_u_163.Text = tostring(v176 or "Not found")
			v_u_163.TextColor3 = Color3.fromRGB(255, 110, 110)
		end
	end)
end)

v_u_165.Activated:Connect(function()
	v_u_166.Text = "..."
	task.spawn(function()
		local v181, v182 = v_u_5:WaitForChild("Admin"):InvokeServer("JoinPlayer", v_u_160.Text)
		v_u_166.Text = tostring(v182 or (v181 and "Done" or "Failed"))
		v_u_166.TextColor3 = v181 and Color3.fromRGB(120, 255, 120) or Color3.fromRGB(255, 110, 110)
	end)
end)

v162.Activated:Connect(function() v_u_159.Visible = false end)
v_u_158.Activated:Connect(function() v_u_159.Visible = true end)
v_u_157.Activated:Connect(function() v_u_111.Visible = true end)
v_u_156.Activated:Connect(function()
	v_u_68 = "AdminLog"
	v_u_58.Visible = true
	v_u_79()
end)

local v185 = Instance.new("UIPadding")
v185.PaddingLeft = UDim.new(0, 70)
v185.PaddingRight = UDim.new(0, 16)
v185.PaddingTop = UDim.new(0, 8)
v185.PaddingBottom = UDim.new(0, 8)
v185.Parent = v154

local v190 = Instance.new("ImageLabel")
v190.BackgroundTransparency = 1
v190.Image = v_u_3.GEM_ICON
v190.Size = UDim2.fromOffset(52, 52)
v190.Position = UDim2.new(0, -60, 0.5, -26)
v190.ZIndex = 5
v190.Parent = v154

local v_u_191 = v_u_18(v137, {
	["Text"] = "",
	["Size"] = UDim2.fromOffset(380, 26),
	["Position"] = UDim2.fromOffset(0, 288)
})

local v_u_217 = nil
local v_u_193 = {}
local v_u_194 = nil
local v_u_195 = nil

local function v_u_202(p196)
	v_u_217 = p196
	local v197 = p196 and v_u_1:GetPlayerByUserId(p196) or nil
	if v_u_195 then
		v_u_195:Disconnect()
		v_u_195 = nil
	end
	if v197 then
		v_u_195 = v197.AttributeChanged:Connect(function(p198)
			if v_u_194 and (p198 == "Gloves" or p198 == "Classes" or p198 == "Class2") then
				v_u_194()
			end
		end)
	end
	if v_u_194 then
		v_u_194()
	end
	v_u_138.Text = not v197 and "Select a player" or ("→ %s (@%s)"):format(v197.DisplayName, v197.Name)
	for v199, v200 in v_u_193 do
		v200.BackgroundColor3 = (v199 == p196) and Color3.fromRGB(60, 150, 90) or Color3.fromRGB(56, 56, 66)
	end
end

-- Bebas klik pemain mana pun tanpa pengecekan IsAdmin / IsTester
local function v215(p_u_203)
	if not v_u_193[p_u_203.UserId] then
		local v204 = Instance.new("TextButton")
		v204.Name = p_u_203.Name:lower()
		v204.Text = ""
		v204.AutoLocalize = false
		v204.Size = UDim2.new(1, 0, 0, 58)
		v204.BackgroundColor3 = Color3.fromRGB(56, 56, 66)
		local v205 = Instance.new("UICorner")
		v205.CornerRadius = UDim.new(0, 8)
		v205.Parent = v204
		v204.Parent = v_u_130

		local v_u_206 = Instance.new("ImageLabel")
		v_u_206.BackgroundTransparency = 1
		v_u_206.Size = UDim2.fromOffset(48, 48)
		v_u_206.Position = UDim2.fromOffset(5, 5)
		v_u_206.Parent = v204

		task.spawn(function()
			local v212, v213 = pcall(v_u_1.GetUserThumbnailAsync, v_u_1, p_u_203.UserId, Enum.ThumbnailType.HeadShot, Enum.ThumbnailSize.Size48x48)
			if v212 then
				v_u_206.Image = v213
			end
		end)

		v_u_18(v204, {
			["Text"] = p_u_203.DisplayName,
			["Size"] = UDim2.new(1, -66, 0, 26),
			["Position"] = UDim2.fromOffset(60, 5),
			["TextXAlignment"] = Enum.TextXAlignment.Left
		}, 2)
		v_u_18(v204, {
			["Text"] = "@" .. p_u_203.Name,
			["Size"] = UDim2.new(1, -66, 0, 18),
			["Position"] = UDim2.fromOffset(60, 33),
			["TextXAlignment"] = Enum.TextXAlignment.Left,
			["TextColor3"] = Color3.fromRGB(180, 180, 190)
		}, 1.5)

		v204.Activated:Connect(function()
			v_u_202(p_u_203.UserId)
		end)
		v_u_193[p_u_203.UserId] = v204
	end
end

v_u_1.PlayerAdded:Connect(v215)
v_u_1.PlayerRemoving:Connect(function(p216)
	if v_u_193[p216.UserId] then
		v_u_193[p216.UserId]:Destroy()
		v_u_193[p216.UserId] = nil
	end
	if v_u_217 == p216.UserId then
		v_u_202(nil)
	end
end)

for _, v218 in v_u_1:GetPlayers() do
	v215(v218)
end
v_u_202(v_u_6.UserId)

local v_u_219 = 0
local function v_u_225(p220, p221)
	v_u_219 = v_u_219 + 1
	local v_u_222 = v_u_219
	v_u_191.Text = tostring(p220)
	v_u_191.TextColor3 = p221 and Color3.fromRGB(120, 255, 120) or Color3.fromRGB(255, 110, 110)
	task.delay(3, function()
		if v_u_219 == v_u_222 then
			v_u_191.Text = ""
		end
	end)
end

-- Kirim langsung ke server tanpa menunggu debounce
local function v_u_232(p227)
	local v229 = tonumber(v_u_139.Text) or 0
	local targetId = v_u_217 or v_u_6.UserId
	v_u_225("Sending...", true)
	task.spawn(function()
		local v230, v231 = v_u_5:WaitForChild("Admin"):InvokeServer(p227, targetId, v229)
		v_u_225(v231 or (v230 and "Done" or "Failed"), v230)
		if v230 then
			v_u_139.Text = ""
		end
	end)
end

v154.Activated:Connect(function() v_u_232("GiveGems") end)
v155.Activated:Connect(function() v_u_232("RemoveGems") end)

local function v236()
	local v233 = v_u_6:GetAttribute("NextSize") or 0
	local v234 = v_u_46:FindFirstChild("Label", true)
	local v235 = v233 < 1 and "SIZE: RANDOM" or ("SIZE: %dx"):format(v233)
	if v234 and v234:IsA("TextLabel") then
		v234.Text = v235
	else
		v_u_46.Text = v235
	end
end
v236()
v_u_6:GetAttributeChangedSignal("NextSize"):Connect(v236)

v_u_46.Activated:Connect(function()
	local v237 = ((v_u_6:GetAttribute("NextSize") or 0) + 1) % 11
	task.spawn(function()
		local v238, v239 = v_u_5:WaitForChild("Admin"):InvokeServer("NextSize", v237)
		v_u_225(v239 or (v238 and "Done" or "Failed"), v238)
	end)
end)

v_u_45.Activated:Connect(function()
	task.spawn(function()
		local v240, v241 = v_u_5:WaitForChild("Admin"):InvokeServer("DiamondRush")
		v_u_225(v241 or (v240 and "Done" or "Failed"), v240)
	end)
end)

v_u_44.Activated:Connect(function()
	task.spawn(function()
		local v242, v243 = v_u_5:WaitForChild("Admin"):InvokeServer("EndMatch")
		v_u_225(v243 or (v242 and "Done" or "Failed"), v242)
		if v242 then
			v_u_29.Visible = false
		end
	end)
end)

local v_u_244 = Instance.new("Frame")
v_u_244.BackgroundTransparency = 1
v_u_244.Position = UDim2.fromOffset(760, 82)
v_u_244.Size = UDim2.fromOffset(350, 360)
v_u_244.Parent = v_u_29

local function v252()
	local v245 = Instance.new("ScrollingFrame")
	v245.Position = UDim2.fromOffset(0, 46)
	v245.Size = UDim2.fromOffset(350, 312)
	v245.BackgroundColor3 = Color3.fromRGB(26, 26, 32)
	v245.BackgroundTransparency = 0.2
	v245.BorderSizePixel = 0
	v245.ScrollBarThickness = 8
	v245.AutomaticCanvasSize = Enum.AutomaticSize.Y
	v245.CanvasSize = UDim2.new()
	local v246 = Instance.new("UICorner")
	v246.CornerRadius = UDim.new(0, 10)
	v246.Parent = v245
	v245.Parent = v_u_244
	local v247 = Instance.new("UIListLayout")
	v247.Padding = UDim.new(0, 6)
	v247.SortOrder = Enum.SortOrder.LayoutOrder
	v247.Parent = v245
	local v248 = Instance.new("UIPadding")
	v248.PaddingTop = UDim.new(0, 6)
	v248.PaddingLeft = UDim.new(0, 6)
	v248.PaddingRight = UDim.new(0, 14)
	v248.Parent = v245
	return v245
end

local v_u_253 = v252()
local v_u_254 = v252(); v_u_254.Visible = false
local v_u_255 = v252(); v_u_255.Visible = false
local v_u_258 = v252(); v_u_258.Visible = false
local v_u_259 = v252(); v_u_259.Visible = false

local v_u_256 = Color3.fromRGB(230, 160, 40)
local v_u_257 = Color3.fromRGB(120, 130, 150)

local v_u_260 = v_u_27(v_u_244, "Passes", v_u_256, { ["Size"] = UDim2.fromOffset(66, 40) })
local v_u_261 = v_u_27(v_u_244, "Gloves", v_u_257, { ["Size"] = UDim2.fromOffset(66, 40), ["Position"] = UDim2.fromOffset(71, 0) })
local v_u_262 = v_u_27(v_u_244, "Classes", v_u_257, { ["Size"] = UDim2.fromOffset(66, 40), ["Position"] = UDim2.fromOffset(142, 0) })
local v_u_263 = v_u_27(v_u_244, "Spirits", v_u_257, { ["Size"] = UDim2.fromOffset(66, 40), ["Position"] = UDim2.fromOffset(213, 0) })
local v_u_264 = v_u_27(v_u_244, "Badges", v_u_257, { ["Size"] = UDim2.fromOffset(66, 40), ["Position"] = UDim2.fromOffset(284, 0) })

local function v_u_278(p266)
	v_u_253.Visible = (p266 == v_u_260)
	v_u_254.Visible = (p266 == v_u_261)
	v_u_255.Visible = (p266 == v_u_262)
	v_u_258.Visible = (p266 == v_u_263)
	v_u_259.Visible = (p266 == v_u_264)
	for _, v275 in { v_u_260, v_u_261, v_u_262, v_u_263, v_u_264 } do
		v_u_3.Skin(v275, (v275 == p266) and v_u_256 or v_u_257)
	end
end

for _, v_u_280 in { v_u_260, v_u_261, v_u_262, v_u_263, v_u_264 } do
	v_u_280.Activated:Connect(function() v_u_278(v_u_280) end)
end

local v_u_281 = {}
local function v_u_289(p_u_282, p_u_283)
	local targetId = v_u_217 or v_u_6.UserId
	v_u_225("Sending...", true)
	task.spawn(function()
		local v286, v287, v288 = pcall(function()
			return v_u_5:WaitForChild("Admin"):InvokeServer(p_u_282, targetId, p_u_283)
		end)
		if not v286 then
			return v_u_225("Failed, try again", false)
		end
		v_u_225(v288 or (v287 and "Done" or "Failed"), v287)
	end)
end

for v290, v_u_291 in v_u_4.AdminItems do
	local v292 = Instance.new("Frame")
	v292.BackgroundColor3 = Color3.fromRGB(56, 56, 66)
	v292.Size = UDim2.new(1, 0, 0, 46)
	v292.LayoutOrder = v290
	local v293 = Instance.new("UICorner")
	v293.CornerRadius = UDim.new(0, 8)
	v293.Parent = v292
	v292.Parent = (v_u_291.kind == "Glove") and v_u_254 or v_u_253
	if v_u_291.kind == "Glove" then
		v_u_281[v_u_291.id] = v292
	end
	v_u_18(v292, {
		["Text"] = v_u_291.label,
		["Size"] = UDim2.new(1, -146, 0, 26),
		["Position"] = UDim2.fromOffset(8, 10),
		["TextXAlignment"] = Enum.TextXAlignment.Left
	}, 2)
	local v295 = v_u_27(v292, "+", Color3.fromRGB(40, 200, 80), {
		["Size"] = UDim2.fromOffset(62, 36),
		["Position"] = UDim2.new(1, -134, 0, 5)
	})
	local v296 = v_u_27(v292, "-", Color3.fromRGB(220, 50, 50), {
		["Size"] = UDim2.fromOffset(62, 36),
		["Position"] = UDim2.new(1, -67, 0, 5)
	})
	v295.Activated:Connect(function() v_u_289("GiveItem", v_u_291.key) end)
	v296.Activated:Connect(function() v_u_289("RemoveItem", v_u_291.key) end)
end

local v_u_297 = {}
for v298, v_u_299 in require(v_u_2.PTM:WaitForChild("BadgeCatalog")).List do
	local v300 = Instance.new("Frame")
	v300.BackgroundColor3 = Color3.fromRGB(56, 56, 66)
	v300.Size = UDim2.new(1, 0, 0, 46)
	v300.LayoutOrder = v298
	local v301 = Instance.new("UICorner")
	v301.CornerRadius = UDim.new(0, 8)
	v301.Parent = v300
	v300.Parent = v_u_259
	v_u_297[v_u_299.id] = v_u_18(v300, {
		["Text"] = v_u_299.name,
		["Size"] = UDim2.new(1, -146, 0, 26),
		["Position"] = UDim2.fromOffset(8, 10),
		["TextXAlignment"] = Enum.TextXAlignment.Left
	}, 2)
	local v302 = v_u_27(v300, "+", Color3.fromRGB(40, 200, 80), {
		["Size"] = UDim2.fromOffset(62, 36),
		["Position"] = UDim2.new(1, -134, 0, 5)
	})
	local v303 = v_u_27(v300, "-", Color3.fromRGB(220, 50, 50), {
		["Size"] = UDim2.fromOffset(62, 36),
		["Position"] = UDim2.new(1, -67, 0, 5)
	})
	v302.Activated:Connect(function() v_u_289("GiveBadge", v_u_299.id) end)
	v303.Activated:Connect(function() v_u_289("RemoveBadge", v_u_299.id) end)
end

task.spawn(function()
	while true do
		repeat task.wait(0.5) until v_u_10.Enabled and v_u_259.Visible
		local v304 = v_u_217 and v_u_1:GetPlayerByUserId(v_u_217) or nil
		local v305 = {}
		if v304 then
			for v306 in string.gmatch(v304:GetAttribute("BadgesOwned") or "", "[^,]+") do
				v305[v306] = true
			end
		end
		for v307, v308 in v_u_297 do
			v308.TextColor3 = v305[v307] and Color3.fromRGB(110, 235, 120) or Color3.new(1, 1, 1)
		end
	end
end)

local v_u_310 = {}
local v_u_324 = "N"
local v_u_323 = 1
local v_u_313 = { "N", "G", "R", "V" }
local v_u_314 = {
	["N"] = { "Normal", Color3.fromRGB(120, 130, 150) },
	["G"] = { "Gold", Color3.fromRGB(230, 170, 30) },
	["R"] = { "Rainbow", Color3.fromRGB(220, 90, 200) },
	["V"] = { "Void", Color3.fromRGB(110, 40, 190) }
}

local v315 = Instance.new("Frame")
v315.BackgroundColor3 = Color3.fromRGB(40, 40, 50)
v315.Size = UDim2.new(1, 0, 0, 46)
v315.LayoutOrder = 0
local v316 = Instance.new("UICorner")
v316.CornerRadius = UDim.new(0, 8)
v316.Parent = v315
v315.Parent = v_u_258

local v_u_317 = v_u_27(v315, "Normal", v_u_314.N[2], {
	["Size"] = UDim2.fromOffset(110, 36),
	["Position"] = UDim2.fromOffset(5, 5)
})
local v318 = v_u_27(v315, "<", Color3.fromRGB(90, 100, 120), {
	["Size"] = UDim2.fromOffset(40, 36),
	["Position"] = UDim2.fromOffset(150, 5)
})
local v_u_319 = v_u_18(v315, {
	["Text"] = "1x",
	["Size"] = UDim2.fromOffset(60, 26),
	["Position"] = UDim2.fromOffset(194, 10),
	["TextColor3"] = Color3.fromRGB(255, 226, 150)
}, 2)
local v320 = v_u_27(v315, ">", Color3.fromRGB(90, 100, 120), {
	["Size"] = UDim2.fromOffset(40, 36),
	["Position"] = UDim2.fromOffset(258, 5)
})

v_u_317.Activated:Connect(function()
	v_u_324 = v_u_313[table.find(v_u_313, v_u_324) % #v_u_313 + 1]
	v_u_317.Text = v_u_314[v_u_324][1]
	v_u_3.Skin(v_u_317, v_u_314[v_u_324][2])
end)
v318.Activated:Connect(function()
	v_u_323 = math.clamp(v_u_323 - 1, 1, 10)
	v_u_319.Text = v_u_323 .. "x"
end)
v320.Activated:Connect(function()
	v_u_323 = math.clamp(v_u_323 + 1, 1, 10)
	v_u_319.Text = v_u_323 .. "x"
end)

for v325, v_u_326 in v_u_4.Spirits do
	local v327 = Instance.new("Frame")
	v327.BackgroundColor3 = Color3.fromRGB(56, 56, 66)
	v327.Size = UDim2.new(1, 0, 0, 46)
	v327.LayoutOrder = v325
	local v328 = Instance.new("UICorner")
	v328.CornerRadius = UDim.new(0, 8)
	v328.Parent = v327
	v327.Parent = v_u_258

	v_u_18(v327, {
		["Text"] = v_u_326.name,
		["Size"] = UDim2.new(1, -210, 0, 26),
		["Position"] = UDim2.fromOffset(8, 10),
		["TextXAlignment"] = Enum.TextXAlignment.Left
	}, 2)
	v_u_310[v_u_326.id] = v_u_18(v327, {
		["Text"] = "0/0",
		["Size"] = UDim2.fromOffset(56, 26),
		["Position"] = UDim2.new(1, -194, 0, 10),
		["TextColor3"] = Color3.fromRGB(255, 226, 90)
	}, 2)
	local v329 = v_u_27(v327, "+", Color3.fromRGB(40, 200, 80), {
		["Size"] = UDim2.fromOffset(62, 36),
		["Position"] = UDim2.new(1, -134, 0, 5)
	})
	local v330 = v_u_27(v327, "-", Color3.fromRGB(220, 50, 50), {
		["Size"] = UDim2.fromOffset(62, 36),
		["Position"] = UDim2.new(1, -67, 0, 5)
	})
	v329.Activated:Connect(function()
		v_u_289("GiveSpirit", v_u_4.spiritVariantKey(v_u_326.id, v_u_324, v_u_323))
	end)
	v330.Activated:Connect(function()
		v_u_289("RemoveSpirit", v_u_4.spiritVariantKey(v_u_326.id, v_u_324, v_u_323))
	end)
end

local function v_u_336()
	local v331 = v_u_217 and v_u_1:GetPlayerByUserId(v_u_217) or nil
	local v332 = not v331 and {} or v_u_4.spiritCounts(v331)
	local v333 = not v331 and {} or v_u_4.spiritVariants(v331)
	for v334, v335 in v_u_310 do
		v335.Text = (v333[v_u_4.spiritVariantKey(v334, v_u_324, v_u_323)] or 0) .. "/" .. (v332[v334] or 0)
	end
end

task.spawn(function()
	while true do
		if v_u_29.Visible and v_u_258.Visible then
			v_u_336()
		end
		task.wait(0.4)
	end
end)

local v337 = {}
local v_u_338 = {}
for v339 in v_u_4.Classes do
	table.insert(v337, v339)
end
table.sort(v337, function(p340, p341)
	return v_u_4.Classes[p340].chance > v_u_4.Classes[p341].chance
end)

for v342, v_u_343 in v337 do
	local v344 = Instance.new("Frame")
	v344.BackgroundColor3 = Color3.fromRGB(56, 56, 66)
	v344.Size = UDim2.new(1, 0, 0, 46)
	v344.LayoutOrder = v342
	local v345 = Instance.new("UICorner")
	v345.CornerRadius = UDim.new(0, 8)
	v345.Parent = v344
	v344.Parent = v_u_255

	v_u_18(v344, {
		["Text"] = v_u_4.Classes[v_u_343].label,
		["Size"] = UDim2.new(1, -146, 0, 26),
		["Position"] = UDim2.fromOffset(8, 10),
		["TextXAlignment"] = Enum.TextXAlignment.Left
	}, 2)
	v_u_338[v_u_343] = {}
	for v_u_346 = 1, 2 do
		local v347 = v_u_27(v344, "S" .. v_u_346, Color3.fromRGB(70, 90, 200), {
			["Size"] = UDim2.fromOffset(62, 36),
			["Position"] = UDim2.new(1, -134 + (v_u_346 - 1) * 67, 0, 5)
		})
		v_u_338[v_u_343][v_u_346] = v347
		v347.Activated:Connect(function()
			local targetId = v_u_217 or v_u_6.UserId
			v_u_225("Sending...", true)
			task.spawn(function()
				local v348, v349 = v_u_5:WaitForChild("Admin"):InvokeServer("GiveClass", targetId, v_u_343, v_u_346)
				v_u_225(v349 or (v348 and "Done" or "Failed"), v348)
			end)
		end)
	end
end

v_u_194 = function()
	local v350 = v_u_217 and v_u_1:GetPlayerByUserId(v_u_217) or nil
	local v351 = not v350 and {} or v_u_4.ownedGloves(v350)
	for v352, v353 in v_u_281 do
		v353.BackgroundColor3 = v351[v352] and Color3.fromRGB(50, 130, 80) or Color3.fromRGB(56, 56, 66)
	end
	for v355, v356 in v_u_338 do
		for v357, v358 in v356 do
			v_u_3.Skin(v358, (v350 and v_u_4.slotClass(v350, v357) == v355) and Color3.fromRGB(40, 200, 80) or Color3.fromRGB(70, 90, 200))
		end
	end
end
v_u_194()

local v_u_361 = Instance.new("TextButton")
v_u_361.Text = ""
v_u_361.BackgroundTransparency = 1
v_u_361.Size = UDim2.fromOffset(1, 1)
v_u_361.Modal = true
v_u_361.Visible = false
v_u_361.Parent = v_u_10

v_u_29:GetPropertyChangedSignal("Visible"):Connect(function()
	v_u_361.Visible = v_u_29.Visible
end)

v_u_28.Activated:Connect(function()
	v_u_29.Visible = not v_u_29.Visible
	fitScale()
end)

game:GetService("UserInputService").InputBegan:Connect(function(p366, p367)
	if not p367 and p366.KeyCode == Enum.KeyCode.P then
		v_u_10.Enabled = true
		v_u_29.Visible = not v_u_29.Visible
		fitScale()
	end
end)

v43.Activated:Connect(function()
	v_u_29.Visible = false
end)

local v_u_372 = game:GetService("UserInputService").KeyboardEnabled
v_u_6:GetAttributeChangedSignal("AdminHideButton"):Connect(function()
	local v373 = v_u_372 and (v_u_6:GetAttribute("AdminHideButton") == true)
	v_u_28.Visible = not v373
	v_u_88.Text = v373 and "SHOW ADMIN BUTTON" or (v_u_372 and "HIDE ADMIN BUTTON" or "NEEDS A KEYBOARD")
end)
v_u_88.Activated:Connect(function()
	if v_u_372 then
		v_u_95("HideButton", v_u_6:GetAttribute("AdminHideButton") ~= true)
	end
end)

-- Paksa seluruh tampilan & sub-panel terbuka penuh tanpa memeriksa IsAdmin / IsTester
local function v_u_387()
	v_u_10.Enabled = true
	v_u_28.Text = "ADMIN [P]"
	v_u_3.Skin(v_u_28, Color3.fromRGB(220, 40, 40))
	v_u_40.BackgroundColor3 = Color3.fromRGB(210, 45, 45)
	v_u_42.Text = "Admin Commands"
	for _, v381 in { v_u_47, v_u_57, v_u_156, v_u_157, v_u_158 } do
		v381.Visible = true
	end
	for _, v386 in v_u_193 do
		v386.Visible = true
	end
	v_u_52()
end

v_u_1.PlayerAdded:Connect(function() task.defer(v_u_387) end)
v_u_1.PlayerRemoving:Connect(function() task.defer(v_u_387) end)
v_u_387()

task.spawn(function()
	v_u_2:WaitForChild("PTM_OpenUI").Event:Connect(function(p388, p389)
		if p388 == "ConsoleBack" and p389 == "AdminUI" then
			v_u_29.Visible = false
		end
	end)
end)
