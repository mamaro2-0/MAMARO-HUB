-- MAMARO HUB UI skeleton (window, tabs, sections, toggles, dropdowns, buttons)
-- UI lang ito: walang laman ang mga Callback, ikaw ang maglalagay ng logic.

local Library = loadstring(game:HttpGet("https://raw.githubusercontent.com/farehamhz/RedzLib/main/RedzLib"))()

local Window = Library:MakeWindow({
  Title = "MAMARO HUB",
  SubTitle = "by MAMARO",
  SaveFolder = "MAMARO HUB",
})


-- ===== TAB: Farming =====
local Tab1 = Window:MakeTab({ "Farming" })
Tab1:AddSection({ "Select Melee,Sword,Gun,Fruit" })
Tab1:AddDropdown({
  Name = "Chọn Công Cụ",
  Description = "Chọn công cụ bạn muốn sử dụng",
  Options = {"Melee", "Sword", "Gun", "Blox Fruit"},
  Default = "Melee",
  Callback = function(Value) end,
})
Tab1:AddSection({ "Main Farm" })
Tab1:AddToggle({
  Name = "Auto Farm Level",
  Description = "Only Level 1 -> Level 2650",
  Default = false,
  Callback = function(Value) end,
})
Tab1:AddToggle({
  Name = "Farm Level New",
  Description = "Only Submerged Island",
  Default = false,
  Callback = function(Value) end,
})
Tab1:AddToggle({
  Name = "Auto Kill Near | Mob Aura",
  Description = "Đánh Quái Gần",
  Default = false,
  Callback = function(Value) end,
})
Tab1:AddSection({ "Boss" })
Tab1:AddDropdown({
  Name = "Auto Select Boss",
  Description = "Chọn Boss Cần Farm",
  Options = {},
  Default = nil,
  Callback = function(Value) end,
})
Tab1:AddToggle({
  Name = "Auto Farm Boss",
  Description = "Farm Boss Đã Chọn",
  Default = false,
  Callback = function(Value) end,
})
Tab1:AddSection({ "AutoRaidPirate" })
Tab1:AddToggle({
  Name = "Farm Pirate",
  Description = "Đánh Hải Tặc Trên Pháo Đài Biển",
  Default = false,
  Callback = function(Value) end,
})
Tab1:AddSection({ "TyrantoftheSkies" })
Tab1:AddParagraph({ Title = "Check Eyes Status", Content = "Loading..." })
Tab1:AddToggle({
  Name = "Auto Farm Tyrant",
  Description = "Farm Quái Và Đánh Boss Chim",
  Default = false,
  Callback = function(Value) end,
})
Tab1:AddToggle({
  Name = "Summon Tyrant Of The Skies",
  Description = "Tự Động Phá Bình Để Triệu Hồi Boss",
  Default = false,
  Callback = function(Value) end,
})
Tab1:AddSection({ "Xương" })
Tab1:AddParagraph({ Title = "Check Bone", Content = "Loading..." })
Tab1:AddToggle({
  Name = "Fram Bone",
  Description = "Fram Sương",
  Default = false,
  Callback = function(Value) end,
})
Tab1:AddToggle({
  Name = "Seperator Hallow Scythe",
  Description = "Triệu hồi và tiêu diệt Soul Reaper",
  Default = false,
  Callback = function(Value) end,
})
Tab1:AddToggle({
  Name = "Trade Bone",
  Description = "Tự động đổi xương lấy phần thưởng",
  Default = false,
  Callback = function(Value) end,
})
Tab1:AddToggle({
  Name = "Auto Pray",
  Default = false,
  Callback = function(Value) end,
})
Tab1:AddToggle({
  Name = "Auto Try Luck",
  Default = false,
  Callback = function(Value) end,
})
Tab1:AddSection({ "Katakuri" })
Tab1:AddParagraph({ Title = "Check Cake Prince", Content = "Loading..." })
Tab1:AddToggle({
  Name = "Farm Katakuri",
  Description = "Fram Quái Và Đánh Hoàng Tử Bột V1",
  Default = false,
  Callback = function(Value) end,
})
Tab1:AddToggle({
  Name = "Farm Katakuri V2",
  Description = "Fram Quái Và Đánh Hoàng Tử Bột V2",
  Default = false,
  Callback = function(Value) end,
})
Tab1:AddSection({ "Auto Farm Chest And Berry" })
Tab1:AddToggle({
  Name = "Auto Collect Berry",
  Description = "Tự động Nhặt Berry",
  Default = false,
  Callback = function(Value) end,
})
Tab1:AddToggle({
  Name = "Auto Farm Chest [ Tween ]",
  Description = "Tự động Nhặt rương bằng tween",
  Default = false,
  Callback = function(Value) end,
})
Tab1:AddSection({ "Boss Fram" })
Tab1:AddButton({
  Name = "Cập Nhật Boss",
  Description = "Làm mới danh sách boss",
  Callback = function() end,
})
Tab1:AddParagraph({ Title = "Boss Spawn Status", Content = "Initializing..." })
Tab1:AddDropdown({
  Name = "Auto Select Boss",
  Description = "Chọn Boss Cần Farm",
  Options = {},
  Default = nil,
  Callback = function(Value) end,
})
Tab1:AddToggle({
  Name = "Farm Boss",
  Description = "Farm Boss Đã Chọn",
  Default = false,
  Callback = function(Value) end,
})
Tab1:AddSection({ "Material" })
Tab1:AddDropdown({
  Name = "Select Material",
  Description = "Chọn vật phẩm cần farm",
  Options = {},
  Default = nil,
  Callback = function(Value) end,
})
Tab1:AddToggle({
  Name = "Start Farm",
  Description = "Tự động farm material đã chọn",
  Default = false,
  Callback = function(Value) end,
})

-- ===== TAB: Auto Fishing =====
local Tab2 = Window:MakeTab({ "Auto Fishing" })
Tab2:AddSection({ "Auto Fishing |  Tự Động Câu Cá" })
Tab2:AddToggle({
  Name = "Auto Fishing",
  Description = "Tự Động Câu Cá Xoá Hiệu Ứng Khi Câu",
  Default = false,
  Callback = function(Value) end,
})
Tab2:AddDropdown({
  Name = "Select Fishing Lure",
  Description = "Tự Động Chọn Mồi Khi Câu Cá",
  Options = {"Basic Bait", "Kelp Bait", "Good Bait", "Abyssal Bait", "Frozen Bait", "Epic Bait", "Carnivore Bait"},
  Default = "Basic Bait",
  Callback = function(Value) end,
})
Tab2:AddDropdown({
  Name = "Select Fishing Rod",
  Description = "Tự Động Chọn Cần Câu Khi Câu Cá",
  Options = {"Fishing Rod", "Gold Rod", "Shark Rod", "Shell Rod", "Treasure Rod"},
  Default = "Fishing Rod",
  Callback = function(Value) end,
})

-- ===== TAB: Quest | Items =====
local Tab3 = Window:MakeTab({ "Quest | Items" })
Tab3:AddSection({ "Quest Sea 1" })
Tab3:AddToggle({
  Name = "AutoSecondSea",
  Description = "Tự động Auto Quest Sea 2",
  Default = false,
  Callback = function(Value) end,
})
Tab3:AddSection({ "Boss Greybeard" })
Tab3:AddToggle({
  Name = "Kill Greybeard",
  Description = "Tự động Đánh Greybeard",
  Default = false,
  Callback = function(Value) end,
})
Tab3:AddSection({ "Quest Sword" })
Tab3:AddToggle({
  Name = "Auto Get Saber",
  Description = "Tự động Lấy Kiếm Saber",
  Default = false,
  Callback = function(Value) end,
})
Tab3:AddToggle({
  Name = "Auto Get Sword Pole",
  Description = "Tự động Lấy Kiếm Pole",
  Default = false,
  Callback = function(Value) end,
})
Tab3:AddToggle({
  Name = "Auto Get Sword Saw",
  Description = "Tự động Lấy Kiếm Saw",
  Default = false,
  Callback = function(Value) end,
})
Tab3:AddToggle({
  Name = "Auto Get Sword Wardens",
  Description = "Tự động Lấy Kiếm Wardens",
  Default = false,
  Callback = function(Value) end,
})
Tab3:AddToggle({
  Name = "Auto Get Sword Trident",
  Description = "Tự động Lấy Kiếm Trident",
  Default = false,
  Callback = function(Value) end,
})
Tab3:AddSection({ "Quest Sea 2" })
Tab3:AddToggle({
  Name = "Auto Quest Sea Bartilo",
  Description = "Tự động Làm Nhiệm Vụ Sea Bartilo",
  Default = false,
  Callback = function(Value) end,
})
Tab3:AddToggle({
  Name = "Auto Quest Sea 3",
  Description = "Tự động Làm Nhiệm Vụ Sang Sea 3",
  Default = false,
  Callback = function(Value) end,
})
Tab3:AddSection({ "Factory Sea 2" })
Tab3:AddToggle({
  Name = "Auto Factory",
  Description = "Tự động Đánh Nhà Máy",
  Default = false,
  Callback = function(Value) end,
})
Tab3:AddSection({ "Boss Dark Beard" })
Tab3:AddToggle({
  Name = "Auto Kill Dark Beard",
  Description = "Tự động Đánh Râu Đen",
  Default = false,
  Callback = function(Value) end,
})
Tab3:AddToggle({
  Name = "Auto Kill Cursed Captain",
  Description = "Tự động Đánh Cursed Captain",
  Default = false,
  Callback = function(Value) end,
})
Tab3:AddSection({ "Auto Buy Haki Màu" })
Tab3:AddToggle({
  Name = "Auto Buy Haki Colors",
  Description = "Tự động Mua Haki",
  Default = false,
  Callback = function(Value) end,
})
Tab3:AddToggle({
  Name = "Auto Buy Legendary Sword",
  Default = false,
  Callback = function(Value) end,
})
Tab3:AddSection({ "Quest Sword" })
Tab3:AddToggle({
  Name = "Auto Get Longsword",
  Description = "Tự động Get Longsword",
  Default = false,
  Callback = function(Value) end,
})
Tab3:AddToggle({
  Name = "Auto Get Sword Gravity Blade",
  Description = "Tự động Lấy Gravity Blade",
  Default = false,
  Callback = function(Value) end,
})
Tab3:AddToggle({
  Name = "Auto Get Sword Flail",
  Description = "Tự động Lấy Flail",
  Default = false,
  Callback = function(Value) end,
})
Tab3:AddToggle({
  Name = "Auto Get Sword Rengoku",
  Description = "Tự động Lấy Rengoku",
  Default = false,
  Callback = function(Value) end,
})
Tab3:AddToggle({
  Name = "Auto Get Sword Dragon Trident",
  Description = "Tự động Lấy Dragon Trident",
  Default = false,
  Callback = function(Value) end,
})
Tab3:AddSection({ "Quest Sea 3" })
Tab3:AddSection({ "Boss Rip indra" })
Tab3:AddToggle({
  Name = "Auto kill Rip Indra",
  Description = "Tự động Đánh Rip Indra",
  Default = false,
  Callback = function(Value) end,
})
Tab3:AddToggle({
  Name = "Auto Haki Colors",
  Description = "Tự Động Haki Colors",
  Default = false,
  Callback = function(Value) end,
})
Tab3:AddSection({ "Quest Skull Guitar" })
Tab3:AddToggle({
  Name = "Auto Skull Guitar",
  Description = "Tự Động Lấy Đàn GuiTar",
  Default = false,
  Callback = function(Value) end,
})
Tab3:AddToggle({
  Name = "Kill Elite Hunter",
  Description = "Tự Động Đánh Elite Hunter",
  Default = false,
  Callback = function(Value) end,
})
Tab3:AddSection({ "Auto CDK" })
Tab3:AddToggle({
  Name = "Auto Cdk [Beta]",
  Description = "Tự Động Lấy Xong Kiếm Ô Đen",
  Default = false,
  Callback = function(Value) end,
})
Tab3:AddToggle({
  Name = "Auto Get Yama",
  Description = "Tự Động Lấy Kiếm Yama",
  Default = false,
  Callback = function(Value) end,
})
Tab3:AddToggle({
  Name = "Auto Holy Torch Tushita",
  Description = "Tự Động Torch Tushita",
  Default = false,
  Callback = function(Value) end,
})
Tab3:AddToggle({
  Name = "Auto Get Tushita",
  Description = "Tự Động Lấy Tushita",
  Default = false,
  Callback = function(Value) end,
})
Tab3:AddSection({ "Quest Sword" })
Tab3:AddToggle({
  Name = "Auto Get Sword Twin Hooks",
  Description = "Tự Động Lấy Kiếm Twin Hooks",
  Default = false,
  Callback = function(Value) end,
})
Tab3:AddToggle({
  Name = "Auto Get Sword Canvander",
  Description = "Tự Động Lấy Kiếm Canvander",
  Default = false,
  Callback = function(Value) end,
})
Tab3:AddToggle({
  Name = "Auto Get Sword Buddy",
  Description = "Tự Động Lấy Kiếm Buddy",
  Default = false,
  Callback = function(Value) end,
})

-- ===== TAB: Volcano Dojo =====
local Tab4 = Window:MakeTab({ "Volcano Dojo" })
Tab4:AddButton({
  Name = "Tween Dragon Dojo",
  Callback = function() end,
})
Tab4:AddToggle({
  Name = "Auto Dragon Huntery",
  Description = "Tự Động Farm Blaze",
  Default = false,
  Callback = function(Value) end,
})
Tab4:AddSection({ "Volcanic Island" })
Tab4:AddButton({
  Name = "Craft Volcanic Magnet",
  Callback = function() end,
})
Tab4:AddParagraph({ Title = "Check Prehistoric Island", Content = "Loading..." })
Tab4:AddToggle({
  Name = "Auto Find Prehistoric",
  Description = "Tự Động Tìm Đảo Thời Tiền Sử ( Đảo Núi Lửa )",
  Default = false,
  Callback = function(Value) end,
})
Tab4:AddToggle({
  Name = "Auto Tween Prehistoric Island",
  Description = "Tự Động Bay Vào Đảo Núi Lửa Volcano",
  Default = false,
  Callback = function(Value) end,
})
Tab4:AddToggle({
  Name = "Auto Defend Prehistoric",
  Description = "Xoá Lava",
  Default = false,
  Callback = function(Value) end,
})
Tab4:AddSection({ "Auto Skill" })
Tab4:AddToggle({
  Name = "Auto Use Melee",
  Description = "Dùng Melee Để Phá Lava",
  Default = false,
  Callback = function(Value) end,
})
Tab4:AddToggle({
  Name = "Auto Use Sword",
  Description = "Dùng Sword Để Phá Lava",
  Default = false,
  Callback = function(Value) end,
})
Tab4:AddToggle({
  Name = "Auto Use Gun",
  Description = "Dùng Gun Để Phá Lava",
  Default = false,
  Callback = function(Value) end,
})
Tab4:AddSection({ "Auto Kill Golem" })
Tab4:AddToggle({
  Name = "Auto Kill Golem",
  Description = "Tự Động Kill Golem",
  Default = false,
  Callback = function(Value) end,
})
Tab4:AddToggle({
  Name = "Auto Kill Aura Golem",
  Description = "Tự Động Kill Aura Golem",
  Default = false,
  Callback = function(Value) end,
})
Tab4:AddSection({ "Auto Collect Bone,Egg" })
Tab4:AddToggle({
  Name = "Auto Collect Bone",
  Description = "Tự Động Nhặt Sương",
  Default = false,
  Callback = function(Value) end,
})
Tab4:AddToggle({
  Name = "Auto Collect Egg",
  Description = "Tự Động Nhặt Trứng",
  Default = false,
  Callback = function(Value) end,
})

-- ===== TAB: Sea Event =====
local Tab5 = Window:MakeTab({ "Sea Event" })
Tab5:AddSection({ "Kitsune Island" })
Tab5:AddParagraph({ Title = "Check Kitsune Island", Content = "Loading..." })
Tab5:AddToggle({
  Name = "Auto Tween Kitsune island",
  Description = "Bay Vô Đảo Kitsune",
  Default = false,
  Callback = function(Value) end,
})
Tab5:AddToggle({
  Name = "Esp Kitsune Island",
  Default = false,
  Callback = function(Value) end,
})
Tab5:AddToggle({
  Name = "Auto Azuer Ember",
  Description = "Tự Động Nhặt Linh Hồn Xanh",
  Default = false,
  Callback = function(Value) end,
})
Tab5:AddSection({ "Sea Events" })
Tab5:AddToggle({
  Name = "Auto Drive Boats",
  Description = "Tự Động Lái Thuyền",
  Default = false,
  Callback = function(Value) end,
})
Tab5:AddToggle({
  Name = "Auto Kill Terror Shank",
  Description = "Tự Đánh Terror Shank",
  Default = false,
  Callback = function(Value) end,
})
Tab5:AddToggle({
  Name = "Auto Kill Shark",
  Description = "Tự Động Đánh Shark",
  Default = false,
  Callback = function(Value) end,
})
Tab5:AddToggle({
  Name = "Auto Kill Piranha",
  Description = "Tự Động Đánh Piranha",
  Default = false,
  Callback = function(Value) end,
})
Tab5:AddToggle({
  Name = "Auto Kill Fish Crew Member",
  Description = "Tự Động Thành viên phi hành đoàn Auto Kill Fish",
  Default = false,
  Callback = function(Value) end,
})
Tab5:AddSection({ "Mirage Island" })
Tab5:AddParagraph({ Title = "Check Mirage Island", Content = "Loading..." })
Tab5:AddToggle({
  Name = "Tween Mirage Island",
  Description = "Tự Động Bay Tới Đảo Bí Ẩn",
  Default = false,
  Callback = function(Value) end,
})
Tab5:AddToggle({
  Name = "Esp Mirage Island",
  Description = "Định Vị Đảo Bí Ẩn",
  Default = false,
  Callback = function(Value) end,
})
Tab5:AddToggle({
  Name = "Look Moon + Auto V3",
  Description = "Tự Động Nhìn Trăng Và Bật Tộc V3",
  Default = false,
  Callback = function(Value) end,
})
Tab5:AddToggle({
  Name = "Auto Tween To Gear",
  Description = "Tự Động Bay Đến Gear",
  Default = false,
  Callback = function(Value) end,
})

-- ===== TAB: Race V4 =====
local Tab6 = Window:MakeTab({ "Race V4" })
Tab6:AddSection({ "Teleport V4" })
Tab6:AddButton({
  Name = "Teleport To Top GreatTree",
  Callback = function() end,
})
Tab6:AddButton({
  Name = "Teleport Temple Of Time",
  Callback = function() end,
})
Tab6:AddButton({
  Name = "Teleport Lever Pull",
  Callback = function() end,
})
Tab6:AddButton({
  Name = "Teleport To The Clock",
  Callback = function() end,
})
Tab6:AddSection({ "Trial V4" })
Tab6:AddButton({
  Name = "Auto Race Door",
  Callback = function() end,
})
Tab6:AddButton({
  Name = "Buy Acient One Quest",
  Callback = function() end,
})
Tab6:AddToggle({
  Name = "Auto Trial Human Ghost",
  Description = "Tự Động Trial",
  Default = false,
  Callback = function(Value) end,
})
Tab6:AddToggle({
  Name = "Auto Trailer All Race",
  Description = "Tự Động Trailer All Race",
  Default = false,
  Callback = function(Value) end,
})
Tab6:AddToggle({
  Name = "Auto Kill Player Trailer V4",
  Description = "Đánh Người Chơi Trong Trial",
  Default = false,
  Callback = function(Value) end,
})
Tab6:AddSection({ "Auto Skill" })
Tab6:AddToggle({
  Name = "Auto Skill Z",
  Description = "Tự Động Dùng Skill Z Để Đánh",
  Default = false,
  Callback = function(Value) end,
})
Tab6:AddToggle({
  Name = "Auto Skill X",
  Description = "Tự Động Dùng Skill X Để Đánh",
  Default = false,
  Callback = function(Value) end,
})
Tab6:AddToggle({
  Name = "Auto Skill C",
  Description = "Tự Động Dùng Skill C Để Đánh",
  Default = false,
  Callback = function(Value) end,
})

-- ===== TAB: Raid Fruits =====
local Tab7 = Window:MakeTab({ "Raid Fruits" })
Tab7:AddSection({ "Raid Fruits" })
Tab7:AddDropdown({
  Name = "Select Chip",
  Options = {"Flame", "Ice", "Sand", "Dark", "Light", "Magma", "Quake", "Buddha", "Spider", "Phoenix", "Lightning", "Dough"},
  Default = "Flame",
  Callback = function(Value) end,
})
Tab7:AddToggle({
  Name = "Auto Buy Chip",
  Description = "Tự Động Mua Chip Raid",
  Default = false,
  Callback = function(Value) end,
})
Tab7:AddToggle({
  Name = "Auto Start Raid",
  Description = "Bắt Đầu Raid",
  Default = false,
  Callback = function(Value) end,
})
Tab7:AddToggle({
  Name = "Auto Farm Raid Next Island",
  Description = "Đánh Quái Và Đi Chuyển Đảo",
  Default = false,
  Callback = function(Value) end,
})
Tab7:AddToggle({
  Name = "Auto Get Fruit Low Beli",
  Description = "Tự Động Lấy Trái Ít Beli",
  Default = false,
  Callback = function(Value) end,
})
Tab7:AddSection({ "Raid Law Sea 2" })
Tab7:AddButton({
  Name = "Auto Buy Chip Law",
  Description = "Tự Động Mua Chip Law Raid",
  Callback = function() end,
})
Tab7:AddButton({
  Name = "Auto Start Raid Law",
  Callback = function() end,
})
Tab7:AddToggle({
  Name = "Auto Farm Law Raid",
  Description = "Đánh Boss Law Raid",
  Default = false,
  Callback = function(Value) end,
})

-- ===== TAB: Fruits | Check Stock =====
local Tab8 = Window:MakeTab({ "Fruits | Check Stock" })
Tab8:AddSection({ "Fruits" })
Tab8:AddToggle({
  Name = "Auto Random Fruits",
  Description = "Tự Động Random Trái Ác Quỷ",
  Default = false,
  Callback = function(Value) end,
})
Tab8:AddToggle({
  Name = "Auto Store Fruits",
  Description = "Tự Động Lưu Trái Ác Quỷ Vào Kho Đồ",
  Default = false,
  Callback = function(Value) end,
})
Tab8:AddToggle({
  Name = "Teleport To Fruit Spawn",
  Description = "Tự Động Nhặt Trái Ác Quỷ Nếu Xuất Hiện Trong Sever",
  Default = false,
  Callback = function(Value) end,
})
Tab8:AddToggle({
  Name = "Auto Teleport Fruits",
  Description = "Tự Động Teleport Đến Trái Ác Quỷ",
  Default = false,
  Callback = function(Value) end,
})
Tab8:AddSection({ "Check Stock Fruits" })
Tab8:AddParagraph({ Title = "Stock Trái Cây", Content = "Đang tải dữ liệu..." })

-- ===== TAB: Teleport =====
local Tab9 = Window:MakeTab({ "Teleport" })
Tab9:AddSection({ "Teleport Island | Di Chuyển Đến Đảo" })
Tab9:AddDropdown({
  Name = "Select Island",
  Description = "Chọn đảo để teleport",
  Options = {},
  Default = nil,
  Callback = function(Value) end,
})
Tab9:AddToggle({
  Name = "Auto Tween To Island",
  Description = "Tự động di chuyển tới đảo đã chọn",
  Default = false,
  Callback = function(Value) end,
})
Tab9:AddSection({ "Teleport Sea | Di Chuyển Sea 1,2,3" })
Tab9:AddButton({
  Name = "Sea 1",
  Description = "Biển 1",
  Callback = function() end,
})
Tab9:AddButton({
  Name = "Sea 2",
  Description = "Biển 2",
  Callback = function() end,
})
Tab9:AddButton({
  Name = "Sea 3",
  Description = "Biển 3",
  Callback = function() end,
})

-- ===== TAB: PvP,Player =====
local Tab10 = Window:MakeTab({ "PvP,Player" })
Tab10:AddSection({ "Teleport Player | Di Chuyển Đến Player" })
Tab10:AddButton({
  Name = "Get Quest Elite Players",
  Description = "Nhận Nhiệm Vụ Người Chơi",
  Callback = function() end,
})
Tab10:AddToggle({
  Name = "Auto Kill Player Quest",
  Description = "Bay Đến Người Chơi Được Nhận Nhiệm Vụ",
  Default = false,
  Callback = function(Value) end,
})
Tab10:AddToggle({
  Name = "Auto Safe Mode",
  Description = "Tự Động An Toàn Di Chuyển Lên Trời An Toàn",
  Default = false,
  Callback = function(Value) end,
})
Tab10:AddSection({ "Buff" })
Tab10:AddSlider({
  Name = "Speed Chạy by Dum hub",
  Min = 26,
  Max = 300,
  Default = 26,
  Callback = function(Value) end,
})
Tab10:AddSlider({
  Name = "Nhảy Cao by Dum hub",
  Min = 50,
  Max = 500,
  Default = 50,
  Callback = function(Value) end,
})
Tab10:AddToggle({
  Name = "Delete Lava",
  Description = "Xoá Lava Tránh Bị Mấy Thằng Kid Lỏ Dìm Lava :))",
  Default = false,
  Callback = function(Value) end,
})
Tab10:AddSection({ "Esp | Định Vị..." })
Tab10:AddToggle({
  Name = "Esp Players",
  Default = false,
  Callback = function(Value) end,
})
Tab10:AddToggle({
  Name = "Esp Chest",
  Default = false,
  Callback = function(Value) end,
})
Tab10:AddToggle({
  Name = "Esp Fruits",
  Default = false,
  Callback = function(Value) end,
})
Tab10:AddToggle({
  Name = "Esp Berry",
  Default = false,
  Callback = function(Value) end,
})

-- ===== TAB: Shop =====
local Tab11 = Window:MakeTab({ "Shop" })
Tab11:AddSection({ "Buy Melee V1" })
Tab11:AddButton({
  Name = "Buy Black Leg $150,000",
  Callback = function() end,
})
Tab11:AddButton({
  Name = "Buy Electro $550,000",
  Callback = function() end,
})
Tab11:AddButton({
  Name = "Buy Water Kung Fu $750,000",
  Callback = function() end,
})
Tab11:AddButton({
  Name = "Buy Dragon Claw 1,500F",
  Callback = function() end,
})
Tab11:AddSection({ "Buy Melee V2" })
Tab11:AddButton({
  Name = "Buy Superhuman $3,000,000",
  Callback = function() end,
})
Tab11:AddButton({
  Name = "Buy Death Step $5,000,000 5,000F",
  Callback = function() end,
})
Tab11:AddButton({
  Name = "Buy Sharkman Karate $2,500,000 5,000F",
  Callback = function() end,
})
Tab11:AddButton({
  Name = "Buy Electric Claw $3,000,000 5,000F",
  Callback = function() end,
})
Tab11:AddButton({
  Name = "Buy Dragon Talon $3,000,000 5,000F",
  Callback = function() end,
})
Tab11:AddButton({
  Name = "Buy God Human $5,000,000 5,000F",
  Callback = function() end,
})
Tab11:AddButton({
  Name = "Buy Sanguine Art $5,000,000 5,000F",
  Callback = function() end,
})
Tab11:AddSection({ "Buy Sea Event Crafting" })
Tab11:AddButton({
  Name = "Craft Dragonheart",
  Callback = function() end,
})
Tab11:AddButton({
  Name = "Craft Dragonstorm",
  Callback = function() end,
})
Tab11:AddButton({
  Name = "Craft DinoHood",
  Callback = function() end,
})
Tab11:AddButton({
  Name = "Craft SharkTooth",
  Callback = function() end,
})
Tab11:AddButton({
  Name = "Craft TerrorJaw",
  Callback = function() end,
})
Tab11:AddButton({
  Name = "Craft SharkAnchor",
  Callback = function() end,
})
Tab11:AddButton({
  Name = "Craft LeviathanCrown",
  Callback = function() end,
})
Tab11:AddButton({
  Name = "Craft LeviathanShield",
  Callback = function() end,
})
Tab11:AddButton({
  Name = "Craft LeviathanBoat",
  Callback = function() end,
})
Tab11:AddButton({
  Name = "Craft LegendaryScroll",
  Callback = function() end,
})
Tab11:AddButton({
  Name = "Craft MythicalScroll",
  Callback = function() end,
})
Tab11:AddSection({ "Buy Haki,Soru..." })
Tab11:AddButton({
  Name = "Buy Geppo $10,000",
  Callback = function() end,
})
Tab11:AddButton({
  Name = "Buy Buso Haki $25,000",
  Callback = function() end,
})
Tab11:AddButton({
  Name = "Buy Soru $25,000",
  Callback = function() end,
})
Tab11:AddButton({
  Name = "Buy Observation Haki $750,000",
  Callback = function() end,
})
Tab11:AddSection({ "Buy Sword,Gun" })
Tab11:AddButton({
  Name = "Buy Cutlass $1,000",
  Callback = function() end,
})
Tab11:AddButton({
  Name = "Buy Katana $1,000",
  Callback = function() end,
})
Tab11:AddButton({
  Name = "Buy Iron Mace $25,000",
  Callback = function() end,
})
Tab11:AddButton({
  Name = "Buy Dual Katana $12,000",
  Callback = function() end,
})
Tab11:AddButton({
  Name = "Buy Triple Katana $60,000",
  Callback = function() end,
})
Tab11:AddButton({
  Name = "Buy Pipe $100,000",
  Callback = function() end,
})
Tab11:AddButton({
  Name = "Buy Dual-Headed Blade $400,000",
  Callback = function() end,
})
Tab11:AddButton({
  Name = "Buy Bisento $1,200,000",
  Callback = function() end,
})
Tab11:AddButton({
  Name = "Buy Soul Cane $750,000",
  Callback = function() end,
})
Tab11:AddButton({
  Name = "Buy Pole V2 5,000F",
  Callback = function() end,
})
Tab11:AddButton({
  Name = "Buy Slingshot $5,000",
  Callback = function() end,
})
Tab11:AddButton({
  Name = "Buy Musket $8,000",
  Callback = function() end,
})
Tab11:AddButton({
  Name = "Buy Flintlock $10,500",
  Callback = function() end,
})
Tab11:AddButton({
  Name = "Refined Slingshot $30,000",
  Callback = function() end,
})
Tab11:AddButton({
  Name = "Buy Refined Flintlock $65,000",
  Callback = function() end,
})
Tab11:AddButton({
  Name = "Buy Cannon $100,000",
  Callback = function() end,
})
Tab11:AddButton({
  Name = "Buy Kabucha 1,500F",
  Callback = function() end,
})
Tab11:AddButton({
  Name = "Buy Bizarre Rifle 250 Ectoplasm",
  Callback = function() end,
})
Tab11:AddButton({
  Name = "Buy Black Cape $50,000",
  Callback = function() end,
})
Tab11:AddButton({
  Name = "Swordsman Hat $150,000",
  Callback = function() end,
})
Tab11:AddButton({
  Name = "Buy Tomoe Ring $500,000",
  Callback = function() end,
})
Tab11:AddSection({ "Reset Stats , Random Race" })
Tab11:AddButton({
  Name = "Đổi Tộc Ghoul",
  Callback = function() end,
})
Tab11:AddButton({
  Name = "Đổi Tộc Cyborg",
  Callback = function() end,
})
Tab11:AddButton({
  Name = "Reset Stats 2,500F",
  Callback = function() end,
})
Tab11:AddButton({
  Name = "Random Race 3,000F",
  Callback = function() end,
})

-- ===== TAB: Settings =====
local Tab12 = Window:MakeTab({ "Settings" })
Tab12:AddSection({ "Settings Farming" })
Tab12:AddParagraph({ Title = "Unban Fast Attack - M1 Fruit", Content = "On: ✅" })
Tab12:AddToggle({
  Name = "Bring Mod",
  Description = "Tự Động Gom Quái",
  Default = false,
  Callback = function(Value) end,
})
Tab12:AddToggle({
  Name = "Set Home Point",
  Description = "Lưu Điểm Hồi Sinh",
  Default = false,
  Callback = function(Value) end,
})
Tab12:AddToggle({
  Name = "Infinite Soru",
  Default = false,
  Callback = function(Value) end,
})
Tab12:AddToggle({
  Name = "Auto Active Race V3",
  Description = "Tự Động Bật Tộc V3",
  Default = false,
  Callback = function(Value) end,
})
Tab12:AddToggle({
  Name = "Auto Active Race V4",
  Description = "Tự Động Bật Tộc V4",
  Default = false,
  Callback = function(Value) end,
})
Tab12:AddToggle({
  Name = "Infinite Soru",
  Default = false,
  Callback = function(Value) end,
})
Tab12:AddToggle({
  Name = "Dodge No CD",
  Default = false,
  Callback = function(Value) end,
})
Tab12:AddToggle({
  Name = "Infinite Geppo",
  Default = false,
  Callback = function(Value) end,
})
Tab12:AddToggle({
  Name = "Walk on Water",
  Default = false,
  Callback = function(Value) end,
})
Tab12:AddSection({ "Auto Increase Skill Points" })
Tab12:AddToggle({
  Name = "Melee",
  Description = "Tự Động Nâng Điểm Melee",
  Default = false,
  Callback = function(Value) end,
})
Tab12:AddToggle({
  Name = "Defense",
  Description = "Tự Động Nâng Điểm Năng Lượng",
  Default = false,
  Callback = function(Value) end,
})
Tab12:AddToggle({
  Name = "Sword",
  Description = "Tự Động Nâng Điểm Kiếm",
  Default = false,
  Callback = function(Value) end,
})
Tab12:AddToggle({
  Name = "Gun",
  Description = "Tự Động Nâng Điểm Súng",
  Default = false,
  Callback = function(Value) end,
})
Tab12:AddToggle({
  Name = "Fruis",
  Description = "Tự Động Nâng Điểm Trái",
  Default = false,
  Callback = function(Value) end,
})
Tab12:AddSection({ "Sea 1,2,3" })
Tab12:AddButton({
  Name = "Join Sea 1",
  Callback = function() end,
})
Tab12:AddButton({
  Name = "Join Sea 2",
  Callback = function() end,
})
Tab12:AddButton({
  Name = "Join Sea 3",
  Callback = function() end,
})
Tab12:AddSection({ "Other" })
Tab12:AddButton({
  Name = "Join Pirates Team",
  Callback = function() end,
})
Tab12:AddButton({
  Name = "Join Marines Team",
  Callback = function() end,
})
Tab12:AddButton({
  Name = "Open Title Name",
  Callback = function() end,
})
Tab12:AddButton({
  Name = "FPS Boost",
  Description = "Tăng Fps",
  Callback = function() end,
})
Tab12:AddSection({ "Auto Codes" })
Tab12:AddButton({
  Name = "Codes",
  Description = "Tự Động Nhập Hết Code",
  Callback = function() end,
})
Tab12:AddSection({ "Sever Hop" })
Tab12:AddButton({
  Name = "Rejoin Server",
  Callback = function() end,
})
Tab12:AddButton({
  Name = "Server Hop",
  Callback = function() end,
})
