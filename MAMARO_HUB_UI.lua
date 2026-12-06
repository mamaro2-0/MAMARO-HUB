--[[
	MAMARO HUB - UI only (Roblox Lua)
	Top scrollable tabs, two-column cards, toggles, dropdowns, buttons.
	Walang game logic dito. Ilagay ang logic mo sa OnChange(name, value) sa baba.

	LOGO: hiwalay na file (mamaro_logo.png) sa GitHub. Palitan ang USERNAME at REPO sa LOGO_URL.
	Kailangan ng executor na may writefile at getcustomasset.
	Toggle key: Right Ctrl (o i-tap ang floating logo button sa mobile).
]]

local LOGO_URL = "https://raw.githubusercontent.com/mamaro2-0/MAMARO_HUB/main/mamaro_logo.png"
local LOGO_ID = "rbxassetid://0" -- fallback lang kung hindi ma-download ang logo

local function loadLogo()
	local ok, result = pcall(function()
		assert(writefile and getcustomasset, "no writefile/getcustomasset")
		local name = "mamaro_logo.png"
		writefile(name, game:HttpGet(LOGO_URL))
		return getcustomasset(name)
	end)
	if ok and result then
		return result
	end
	warn("MAMARO HUB: hindi na-load ang logo -", tostring(result))
	return LOGO_ID
end

local LOGO = loadLogo()

local Players = game:GetService("Players")
local UIS = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")
local LocalPlayer = Players.LocalPlayer

local Theme = {
	Window = Color3.fromRGB(23, 23, 26),
	Bar = Color3.fromRGB(30, 30, 34),
	Card = Color3.fromRGB(32, 32, 36),
	Line = Color3.fromRGB(47, 47, 54),
	TabOn = Color3.fromRGB(48, 48, 55),
	Text = Color3.fromRGB(232, 232, 236),
	Muted = Color3.fromRGB(154, 154, 165),
	Accent = Color3.fromRGB(139, 108, 255),
	Off = Color3.fromRGB(60, 60, 68),
	Field = Color3.fromRGB(42, 42, 48),
}

local function create(class, props, parent)
	local inst = Instance.new(class)
	for k, v in pairs(props) do
		inst[k] = v
	end
	inst.Parent = parent
	return inst
end

local function corner(inst, radius)
	create("UICorner", { CornerRadius = UDim.new(0, radius) }, inst)
end

local function parentGui(gui)
	local ok = pcall(function()
		if gethui then
			gui.Parent = gethui()
		else
			gui.Parent = game:GetService("CoreGui")
		end
	end)
	if not ok or not gui.Parent then
		gui.Parent = LocalPlayer:WaitForChild("PlayerGui")
	end
end

-- drag helper; onClick (optional) fires if the pointer barely moved
local function makeDraggable(target, handle, onClick)
	local dragging, dragStart, startPos, moved = false, nil, nil, 0
	handle.InputBegan:Connect(function(input)
		if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
			dragging, dragStart, startPos, moved = true, input.Position, target.Position, 0
			input.Changed:Connect(function()
				if input.UserInputState == Enum.UserInputState.End then
					dragging = false
					if onClick and moved < 6 then
						onClick()
					end
				end
			end)
		end
	end)
	UIS.InputChanged:Connect(function(input)
		if dragging and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
			local d = input.Position - dragStart
			moved = math.max(moved, math.abs(d.X) + math.abs(d.Y))
			target.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + d.X, startPos.Y.Scale, startPos.Y.Offset + d.Y)
		end
	end)
end

local Library = {}

function Library:MakeWindow(cfg)
	cfg = cfg or {}
	local Window = { Tabs = {}, Minimized = false, CloseOpen = nil }

	local gui = create("ScreenGui", {
		Name = "MAMARO_HUB",
		ResetOnSpawn = false,
		IgnoreGuiInset = true,
		ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
		DisplayOrder = 999,
	})
	parentGui(gui)

	local view = workspace.CurrentCamera.ViewportSize
	local width = math.min(660, view.X - 20)
	local height = math.min(400, view.Y - 20)

	local main = create("Frame", {
		Name = "Main",
		Size = UDim2.fromOffset(width, height),
		Position = UDim2.new(0.5, -width / 2, 0.5, -height / 2),
		BackgroundColor3 = Theme.Window,
		BorderSizePixel = 0,
		ClipsDescendants = true,
	}, gui)
	corner(main, 12)
	create("UIStroke", { Color = Color3.fromRGB(52, 52, 59), Thickness = 1 }, main)

	-- top bar
	local top = create("Frame", { Size = UDim2.new(1, 0, 0, 48), BackgroundTransparency = 1 }, main)
	create("ImageLabel", {
		Name = "Logo",
		Image = cfg.Logo or LOGO,
		BackgroundTransparency = 1,
		Size = UDim2.fromOffset(34, 34),
		Position = UDim2.fromOffset(12, 7),
		ScaleType = Enum.ScaleType.Fit,
	}, top)
	local titleHolder = create("Frame", {
		BackgroundTransparency = 1,
		Position = UDim2.fromOffset(54, 0),
		Size = UDim2.new(1, -150, 1, 0),
	}, top)
	create("UIListLayout", {
		FillDirection = Enum.FillDirection.Horizontal,
		VerticalAlignment = Enum.VerticalAlignment.Center,
		Padding = UDim.new(0, 8),
	}, titleHolder)
	create("TextLabel", {
		Text = cfg.Title or "MAMARO HUB",
		Font = Enum.Font.GothamBold,
		TextSize = 16,
		TextColor3 = Theme.Text,
		BackgroundTransparency = 1,
		AutomaticSize = Enum.AutomaticSize.X,
		Size = UDim2.new(0, 0, 1, 0),
	}, titleHolder)
	create("TextLabel", {
		Text = cfg.SubTitle or "by MAMARO",
		Font = Enum.Font.Gotham,
		TextSize = 12,
		TextColor3 = Theme.Muted,
		BackgroundTransparency = 1,
		AutomaticSize = Enum.AutomaticSize.X,
		Size = UDim2.new(0, 0, 1, 0),
	}, titleHolder)

	local function topButton(text, xOffset)
		return create("TextButton", {
			Text = text,
			Font = Enum.Font.GothamBold,
			TextSize = 16,
			TextColor3 = Theme.Muted,
			BackgroundTransparency = 1,
			AutoButtonColor = false,
			Size = UDim2.fromOffset(32, 32),
			AnchorPoint = Vector2.new(1, 0.5),
			Position = UDim2.new(1, xOffset, 0.5, 0),
		}, top)
	end
	local minBtn = topButton("-", -48)
	local closeBtn = topButton("X", -12)

	-- tab bar (scrolls left / right)
	local tabBar = create("Frame", {
		Position = UDim2.fromOffset(10, 48),
		Size = UDim2.new(1, -20, 0, 40),
		BackgroundColor3 = Theme.Bar,
		BorderSizePixel = 0,
	}, main)
	corner(tabBar, 10)
	local tabScroll = create("ScrollingFrame", {
		Size = UDim2.new(1, 0, 1, 0),
		BackgroundTransparency = 1,
		BorderSizePixel = 0,
		ScrollBarThickness = 0,
		ScrollingDirection = Enum.ScrollingDirection.X,
		CanvasSize = UDim2.new(0, 0, 0, 0),
		AutomaticCanvasSize = Enum.AutomaticSize.X,
	}, tabBar)
	create("UIPadding", {
		PaddingLeft = UDim.new(0, 5), PaddingRight = UDim.new(0, 5),
		PaddingTop = UDim.new(0, 5), PaddingBottom = UDim.new(0, 5),
	}, tabScroll)
	create("UIListLayout", {
		FillDirection = Enum.FillDirection.Horizontal,
		Padding = UDim.new(0, 4),
		SortOrder = Enum.SortOrder.LayoutOrder,
	}, tabScroll)

	-- body (holds one page per tab)
	local body = create("Frame", {
		Position = UDim2.fromOffset(10, 96),
		Size = UDim2.new(1, -20, 1, -106),
		BackgroundTransparency = 1,
	}, main)

	local function selectTab(tab)
		if Window.CloseOpen then
			Window.CloseOpen()
		end
		for _, t in ipairs(Window.Tabs) do
			local on = (t == tab)
			t.Page.Visible = on
			t.Button.BackgroundTransparency = on and 0 or 1
			t.Button.TextColor3 = on and Theme.Text or Theme.Muted
		end
	end

	function Window:MakeTab(name)
		local Tab = { Sections = {} }

		Tab.Button = create("TextButton", {
			Text = name,
			Font = Enum.Font.GothamMedium,
			TextSize = 13,
			TextColor3 = Theme.Muted,
			BackgroundColor3 = Theme.TabOn,
			BackgroundTransparency = 1,
			AutoButtonColor = false,
			AutomaticSize = Enum.AutomaticSize.X,
			Size = UDim2.new(0, 0, 1, 0),
			LayoutOrder = #Window.Tabs + 1,
		}, tabScroll)
		corner(Tab.Button, 8)
		create("UIPadding", { PaddingLeft = UDim.new(0, 12), PaddingRight = UDim.new(0, 12) }, Tab.Button)

		Tab.Page = create("ScrollingFrame", {
			Size = UDim2.new(1, 0, 1, 0),
			BackgroundTransparency = 1,
			BorderSizePixel = 0,
			ScrollBarThickness = 3,
			ScrollBarImageColor3 = Theme.Muted,
			CanvasSize = UDim2.new(0, 0, 0, 0),
			AutomaticCanvasSize = Enum.AutomaticSize.Y,
			Visible = false,
		}, body)

		local function column(xScale, xOffset)
			local col = create("Frame", {
				BackgroundTransparency = 1,
				Position = UDim2.new(xScale, xOffset, 0, 0),
				Size = UDim2.new(0.5, -4, 0, 0),
				AutomaticSize = Enum.AutomaticSize.Y,
			}, Tab.Page)
			create("UIListLayout", { Padding = UDim.new(0, 4), SortOrder = Enum.SortOrder.LayoutOrder }, col)
			return col
		end
		local left = column(0, 0)
		local right = column(0.5, 4)

		Tab.Button.MouseButton1Click:Connect(function()
			selectTab(Tab)
		end)
		table.insert(Window.Tabs, Tab)
		if #Window.Tabs == 1 then
			selectTab(Tab)
		end

		function Tab:AddSection(title)
			local Section = { RowCount = 0 }
			table.insert(Tab.Sections, Section)
			local col = (#Tab.Sections % 2 == 1) and left or right

			local holder = create("Frame", {
				BackgroundTransparency = 1,
				Size = UDim2.new(1, 0, 0, 0),
				AutomaticSize = Enum.AutomaticSize.Y,
				LayoutOrder = #Tab.Sections,
			}, col)
			create("UIListLayout", { Padding = UDim.new(0, 4), SortOrder = Enum.SortOrder.LayoutOrder }, holder)
			create("TextLabel", {
				Text = title,
				Font = Enum.Font.Gotham,
				TextSize = 12,
				TextColor3 = Theme.Muted,
				TextXAlignment = Enum.TextXAlignment.Left,
				BackgroundTransparency = 1,
				Size = UDim2.new(1, 0, 0, 24),
				LayoutOrder = 1,
			}, holder)
			Section.Card = create("Frame", {
				Size = UDim2.new(1, 0, 0, 0),
				AutomaticSize = Enum.AutomaticSize.Y,
				BackgroundColor3 = Theme.Card,
				BorderSizePixel = 0,
				LayoutOrder = 2,
			}, holder)
			corner(Section.Card, 10)
			create("UIListLayout", { SortOrder = Enum.SortOrder.LayoutOrder }, Section.Card)

			-- creates a row with a left label and reserves controlWidth on the right
			local function newRow(text, controlWidth)
				Section.RowCount += 1
				local row = create("Frame", {
					Size = UDim2.new(1, 0, 0, 44),
					BackgroundTransparency = 1,
					LayoutOrder = Section.RowCount,
				}, Section.Card)
				if Section.RowCount > 1 then
					create("Frame", {
						Size = UDim2.new(1, -20, 0, 1),
						Position = UDim2.fromOffset(10, 0),
						BackgroundColor3 = Theme.Line,
						BorderSizePixel = 0,
					}, row)
				end
				create("TextLabel", {
					Text = text,
					Font = Enum.Font.Gotham,
					TextSize = 13,
					TextColor3 = Theme.Text,
					TextXAlignment = Enum.TextXAlignment.Left,
					TextWrapped = true,
					BackgroundTransparency = 1,
					Position = UDim2.fromOffset(12, 0),
					Size = UDim2.new(1, -(controlWidth + 24), 1, 0),
				}, row)
				return row
			end

			function Section:AddLabel(text)
				newRow(text, 0)
			end

			function Section:AddToggle(opts)
				local value = opts.Default or false
				local row = newRow(opts.Name, 44)
				local track = create("TextButton", {
					Text = "",
					AutoButtonColor = false,
					Size = UDim2.fromOffset(40, 22),
					AnchorPoint = Vector2.new(1, 0.5),
					Position = UDim2.new(1, -12, 0.5, 0),
					BackgroundColor3 = value and Theme.Accent or Theme.Off,
					BorderSizePixel = 0,
				}, row)
				corner(track, 11)
				local knob = create("Frame", {
					Size = UDim2.fromOffset(16, 16),
					Position = value and UDim2.fromOffset(21, 3) or UDim2.fromOffset(3, 3),
					BackgroundColor3 = Color3.new(1, 1, 1),
					BorderSizePixel = 0,
				}, track)
				corner(knob, 8)
				local function set(v)
					value = v
					local info = TweenInfo.new(0.15)
					TweenService:Create(track, info, { BackgroundColor3 = v and Theme.Accent or Theme.Off }):Play()
					TweenService:Create(knob, info, { Position = v and UDim2.fromOffset(21, 3) or UDim2.fromOffset(3, 3) }):Play()
					if opts.Callback then
						task.spawn(opts.Callback, v)
					end
				end
				track.MouseButton1Click:Connect(function()
					set(not value)
				end)
				return { Set = function(_, v) set(v) end, Get = function() return value end }
			end

			function Section:AddButton(opts)
				local row = newRow(opts.Name, 72)
				local btn = create("TextButton", {
					Text = opts.ButtonText or "Run",
					Font = Enum.Font.GothamMedium,
					TextSize = 12,
					TextColor3 = Theme.Text,
					AutoButtonColor = true,
					BackgroundColor3 = Theme.TabOn,
					BorderSizePixel = 0,
					Size = UDim2.fromOffset(60, 26),
					AnchorPoint = Vector2.new(1, 0.5),
					Position = UDim2.new(1, -12, 0.5, 0),
				}, row)
				corner(btn, 7)
				btn.MouseButton1Click:Connect(function()
					if opts.Callback then
						task.spawn(opts.Callback)
					end
				end)
			end

			function Section:AddDropdown(opts)
				local options = opts.Options or { "None" }
				local value = opts.Default or options[1]
				local row = newRow(opts.Name, 112)
				local btn = create("TextButton", {
					Text = tostring(value) .. "  v",
					Font = Enum.Font.Gotham,
					TextSize = 12,
					TextColor3 = Theme.Muted,
					AutoButtonColor = false,
					BackgroundColor3 = Theme.Field,
					BorderSizePixel = 0,
					Size = UDim2.fromOffset(104, 26),
					AnchorPoint = Vector2.new(1, 0.5),
					Position = UDim2.new(1, -12, 0.5, 0),
				}, row)
				corner(btn, 7)

				local list
				local function close()
					if list then
						list:Destroy()
						list = nil
					end
					if Window.CloseOpen == close then
						Window.CloseOpen = nil
					end
				end

				btn.MouseButton1Click:Connect(function()
					if list then
						close()
						return
					end
					if Window.CloseOpen then
						Window.CloseOpen()
					end
					Window.CloseOpen = close
					local pos, size = btn.AbsolutePosition, btn.AbsoluteSize
					list = create("ScrollingFrame", {
						Position = UDim2.fromOffset(pos.X, pos.Y + size.Y + 4),
						Size = UDim2.fromOffset(size.X, math.min(#options, 5) * 28 + 4),
						BackgroundColor3 = Theme.Bar,
						BorderSizePixel = 0,
						ScrollBarThickness = 2,
						CanvasSize = UDim2.new(0, 0, 0, 0),
						AutomaticCanvasSize = Enum.AutomaticSize.Y,
						ZIndex = 50,
					}, gui)
					corner(list, 7)
					create("UIListLayout", { SortOrder = Enum.SortOrder.LayoutOrder }, list)
					for i, option in ipairs(options) do
						local item = create("TextButton", {
							Text = tostring(option),
							Font = Enum.Font.Gotham,
							TextSize = 12,
							TextColor3 = Theme.Text,
							AutoButtonColor = true,
							BackgroundTransparency = 1,
							Size = UDim2.new(1, 0, 0, 28),
							LayoutOrder = i,
							ZIndex = 51,
						}, list)
						item.MouseButton1Click:Connect(function()
							value = option
							btn.Text = tostring(option) .. "  v"
							close()
							if opts.Callback then
								task.spawn(opts.Callback, option)
							end
						end)
					end
				end)
				return { Get = function() return value end }
			end

			return Section
		end

		return Tab
	end

	-- window controls
	function Window:Toggle()
		main.Visible = not main.Visible
		if Window.CloseOpen then
			Window.CloseOpen()
		end
	end

	function Window:Destroy()
		gui:Destroy()
	end

	minBtn.MouseButton1Click:Connect(function()
		Window.Minimized = not Window.Minimized
		tabBar.Visible = not Window.Minimized
		body.Visible = not Window.Minimized
		main.Size = Window.Minimized and UDim2.fromOffset(width, 48) or UDim2.fromOffset(width, height)
		if Window.CloseOpen then
			Window.CloseOpen()
		end
	end)
	closeBtn.MouseButton1Click:Connect(function()
		Window:Destroy()
	end)

	makeDraggable(main, top)

	-- floating logo button (mobile friendly)
	local floatBtn = create("ImageButton", {
		Image = cfg.Logo or LOGO,
		BackgroundColor3 = Theme.Window,
		Size = UDim2.fromOffset(46, 46),
		Position = UDim2.fromOffset(10, 120),
		AutoButtonColor = false,
	}, gui)
	corner(floatBtn, 12)
	create("UIStroke", { Color = Theme.Accent, Thickness = 1 }, floatBtn)
	makeDraggable(floatBtn, floatBtn, function()
		Window:Toggle()
	end)

	UIS.InputBegan:Connect(function(input, processed)
		if not processed and input.KeyCode == Enum.KeyCode.RightControl then
			Window:Toggle()
		end
	end)

	return Window
end

--------------------------------------------------------------------
-- BUILD THE MENU
--------------------------------------------------------------------
local Flags = {} -- Flags["Auto Farm Level"] = true/false (para sa loops mo)

-- Dito mo ilagay ang logic mo. name = pangalan ng toggle/dropdown/button
local function OnChange(name, value)
	Flags[name] = value
	-- halimbawa:
	-- if name == "Auto Farm Level" then ... end
end

local Window = Library:MakeWindow({ Title = "MAMARO HUB", SubTitle = "by MAMARO", Logo = LOGO })

-- row: {"t", name, default}  |  {"d", name, default, {options}}  |  {"b", name, buttonText}  |  {"x", text}
local TABS = {
	{ "Farming", {
		{ "Select Tool", { { "d", "Select Tool", "Melee", { "Melee", "Sword", "Gun", "Blox Fruit" } } } },
		{ "Main Farm", { { "t", "Auto Farm Level", true }, { "t", "Auto Kill Near | Mob Aura" } } },
		{ "Boss", { { "d", "Auto Select Boss", "None", { "None" } }, { "t", "Auto Farm Boss" } } },
		{ "Bones", { { "t", "Farm Bones" }, { "t", "Summon Soul Reaper" }, { "t", "Auto trade bones" } } },
		{ "Berry", { { "t", "Auto collect Berries" }, { "t", "Auto collect chests" } } },
		{ "Materials", { { "d", "Select item", "None", { "None" } }, { "t", "Auto farm material" } } },
	} },
	{ "Auto Fishing", {
		{ "Auto Fishing", { { "t", "Auto fish" }, { "d", "Select bait", "None", { "None" } }, { "d", "Select rod", "None", { "None" } } } },
	} },
	{ "Quest | Items", {
		{ "Sea 2", { { "t", "Auto Quest Sea 2" }, { "t", "Auto fight Greybeard" }, { "t", "Auto get Saber" }, { "t", "Auto get Pole" }, { "t", "Auto get Saw" } } },
		{ "Sea 3", { { "t", "Auto do quest to unlock Sea 3" }, { "t", "Auto attack the Factory" }, { "t", "Auto fight Blackbeard" } } },
		{ "Haki", { { "t", "Auto buy Haki" }, { "t", "Auto Haki Colors" } } },
		{ "Swords", { { "t", "Auto get Longsword" }, { "t", "Auto get Rengoku" }, { "t", "Auto get Yama" }, { "t", "Auto get Tushita" }, { "t", "Auto get Canvander" }, { "t", "Auto get Buddy Sword" } } },
		{ "Indra Boss", { { "t", "Auto fight rip_indra" }, { "t", "Auto fight Elite Hunter" } } },
	} },
	{ "Volcano Dojo", {
		{ "Prehistoric Island", { { "t", "Auto find Prehistoric Island" }, { "t", "Auto fly to Volcano Island" }, { "t", "Remove Lava" }, { "t", "Use Melee to break Lava" } } },
		{ "Golem", { { "t", "Auto kill Golem" }, { "t", "Auto kill Golem (Kill Aura)" } } },
		{ "Collect", { { "t", "Auto collect Dino Bones" }, { "t", "Auto collect Eggs" } } },
	} },
	{ "Sea Event", {
		{ "Kitsune", { { "t", "Fly to Kitsune Island" }, { "t", "Auto collect Blue Spirits" } } },
		{ "Boat", { { "t", "Auto drive boat" }, { "t", "Auto fight Terror Shark" }, { "t", "Auto fight Shark" }, { "t", "Auto fight Piranha" } } },
		{ "Mirage Island", { { "t", "Auto fly to Mirage Island" }, { "t", "Locate Mirage Island" } } },
	} },
	{ "Race V4", {
		{ "Race", { { "t", "Auto activate Race V3" }, { "t", "Auto fly to Gear" } } },
		{ "Trial", { { "t", "Auto Trial" }, { "t", "Auto Trial all races" }, { "t", "Attack players in Trial" }, { "t", "Auto use Skill Z to attack" } } },
	} },
	{ "Raid Fruits", {
		{ "Raid", { { "t", "Auto buy Raid Chip" }, { "t", "Start Raid" }, { "t", "Attack mobs and move between islands" } } },
		{ "Law Raid", { { "t", "Auto buy Law Raid Chip" }, { "t", "Fight Law Raid boss" } } },
		{ "Devil Fruit", { { "t", "Auto random Devil Fruit" }, { "t", "Auto store Devil Fruit" }, { "t", "Auto collect Devil Fruits" }, { "t", "Auto teleport to Devil Fruit" } } },
	} },
	{ "Fruits Stock", {
		{ "Fruit Stock", { { "x", "Loading data..." } } },
	} },
	{ "Teleport", {
		{ "Teleport Island", { { "d", "Select island", "None", { "None" } }, { "t", "Auto travel to selected island" } } },
		{ "Teleport Sea", { { "b", "Sea 1", "Go" }, { "b", "Sea 2", "Go" }, { "b", "Sea 3", "Go" } } },
	} },
	{ "PvP, Player", {
		{ "Teleport Player", { { "t", "Accept player quest" }, { "t", "Fly to the targeted player" }, { "t", "Auto safe mode" } } },
		{ "Player", { { "t", "Walk Speed" }, { "t", "High Jump" }, { "t", "Remove Lava" } } },
		{ "ESP", { { "t", "ESP Player" } } },
	} },
	{ "Shop", {
		{ "Race", { { "b", "Change Race to Ghoul", "Buy" }, { "b", "Change Race to Cyborg", "Buy" } } },
	} },
	{ "Settings", {
		{ "General", { { "t", "Auto gather mobs" }, { "b", "Save respawn point", "Save" }, { "t", "Auto activate Race V4" }, { "t", "Boost FPS" }, { "b", "Auto redeem all codes", "Run" } } },
		{ "Stats", { { "t", "Auto upgrade Melee stat" }, { "t", "Auto upgrade Sword stat" }, { "t", "Auto upgrade Gun stat" }, { "t", "Auto upgrade Blox Fruit stat" } } },
	} },
}

for _, t in ipairs(TABS) do
	local tab = Window:MakeTab(t[1])
	for _, s in ipairs(t[2]) do
		local section = tab:AddSection(s[1])
		for _, r in ipairs(s[2]) do
			local kind, name = r[1], r[2]
			if kind == "t" then
				section:AddToggle({ Name = name, Default = r[3] or false, Callback = function(v) OnChange(name, v) end })
			elseif kind == "d" then
				section:AddDropdown({ Name = name, Default = r[3], Options = r[4] or { "None" }, Callback = function(v) OnChange(name, v) end })
			elseif kind == "b" then
				section:AddButton({ Name = name, ButtonText = r[3], Callback = function() OnChange(name, true) end })
			else
				section:AddLabel(name)
			end
		end
	end
end
