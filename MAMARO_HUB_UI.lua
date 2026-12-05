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
  Name = "Select Tool",
  Description = "Choose the tool you want to use",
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
  Description = "Attack nearby mobs",
  Default = false,
  Callback = function(Value) end,
})
Tab1:AddSection({ "Boss" })
Tab1:AddDropdown({
  Name = "Auto Select Boss",
  Description = "Select the boss to farm",
  Options = {},
  Default = nil,
  Callback = function(Value) end,
})
Tab1:AddToggle({
  Name = "Auto Farm Boss",
  Description = "Farm the selected boss",
  Default = false,
  Callback = function(Value) end,
})
Tab1:AddSection({ "AutoRaidPirate" })
Tab1:AddToggle({
  Name = "Farm Pirate",
  Description = "Attack pirates on the Sea Fortress",
  Default = false,
  Callback = function(Value) end,
})
Tab1:AddSection({ "TyrantoftheSkies" })
Tab1:AddParagraph({ Title = "Check Eyes Status", Content = "Loading..." })
Tab1:AddToggle({
  Name = "Auto Farm Tyrant",
  Description = "Farm mobs and fight the Bird boss",
  Default = false,
  Callback = function(Value) end,
})
Tab1:AddToggle({
  Name = "Summon Tyrant Of The Skies",
  Description = "Automatically break jars to summon the boss",
  Default = false,
  Callback = function(Value) end,
})
Tab1:AddSection({ "Bones" })
Tab1:AddParagraph({ Title = "Check Bone", Content = "Loading..." })
Tab1:AddToggle({
  Name = "Fram Bone",
  Description = "Farm Bones",
  Default = false,
  Callback = function(Value) end,
})
Tab1:AddToggle({
  Name = "Seperator Hallow Scythe",
  Description = "Summon and defeat Soul Reaper",
  Default = false,
  Callback = function(Value) end,
})
Tab1:AddToggle({
  Name = "Trade Bone",
  Description = "Automatically trade bones for rewards",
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
  Description = "Farm mobs and fight Cake Prince V1",
  Default = false,
  Callback = function(Value) end,
})
Tab1:AddToggle({
  Name = "Farm Katakuri V2",
  Description = "Farm mobs and fight Cake Prince V2",
  Default = false,
  Callback = function(Value) end,
})
Tab1:AddSection({ "Auto Farm Chest And Berry" })
Tab1:AddToggle({
  Name = "Auto Collect Berry",
  Description = "Automatically collect Berries",
  Default = false,
  Callback = function(Value) end,
})
Tab1:AddToggle({
  Name = "Auto Farm Chest [ Tween ]",
  Description = "Automatically collect chests using tween",
  Default = false,
  Callback = function(Value) end,
})
Tab1:AddSection({ "Boss Fram" })
Tab1:AddButton({
  Name = "Update Bosses",
  Description = "Refresh the boss list",
  Callback = function() end,
})
Tab1:AddParagraph({ Title = "Boss Spawn Status", Content = "Initializing..." })
Tab1:AddDropdown({
  Name = "Auto Select Boss",
  Description = "Select the boss to farm",
  Options = {},
  Default = nil,
  Callback = function(Value) end,
})
Tab1:AddToggle({
  Name = "Farm Boss",
  Description = "Farm the selected boss",
  Default = false,
  Callback = function(Value) end,
})
Tab1:AddSection({ "Material" })
Tab1:AddDropdown({
  Name = "Select Material",
  Description = "Select the item to farm",
  Options = {},
  Default = nil,
  Callback = function(Value) end,
})
Tab1:AddToggle({
  Name = "Start Farm",
  Description = "Automatically farm the selected material",
  Default = false,
  Callback = function(Value) end,
})

-- ===== TAB: Auto Fishing =====
local Tab2 = Window:MakeTab({ "Auto Fishing" })
Tab2:AddSection({ "Auto Fishing" })
Tab2:AddToggle({
  Name = "Auto Fishing",
  Description = "Auto fish and remove effects while fishing",
  Default = false,
  Callback = function(Value) end,
})
Tab2:AddDropdown({
  Name = "Select Fishing Lure",
  Description = "Automatically select bait when fishing",
  Options = {"Basic Bait", "Kelp Bait", "Good Bait", "Abyssal Bait", "Frozen Bait", "Epic Bait", "Carnivore Bait"},
  Default = "Basic Bait",
  Callback = function(Value) end,
})
Tab2:AddDropdown({
  Name = "Select Fishing Rod",
  Description = "Automatically select rod when fishing",
  Options = {"Fishing Rod", "Gold Rod", "Shark Rod", "Shell Rod", "Treasure Rod"},
  Default = "Fishing Rod",
  Callback = function(Value) end,
})

-- ===== TAB: Quest | Items =====
local Tab3 = Window:MakeTab({ "Quest | Items" })
Tab3:AddSection({ "Quest Sea 1" })
Tab3:AddToggle({
  Name = "AutoSecondSea",
  Description = "Auto Quest Sea 2",
  Default = false,
  Callback = function(Value) end,
})
Tab3:AddSection({ "Boss Greybeard" })
Tab3:AddToggle({
  Name = "Kill Greybeard",
  Description = "Auto fight Greybeard",
  Default = false,
  Callback = function(Value) end,
})
Tab3:AddSection({ "Quest Sword" })
Tab3:AddToggle({
  Name = "Auto Get Saber",
  Description = "Auto get Saber",
  Default = false,
  Callback = function(Value) end,
})
Tab3:AddToggle({
  Name = "Auto Get Sword Pole",
  Description = "Auto get Pole",
  Default = false,
  Callback = function(Value) end,
})
Tab3:AddToggle({
  Name = "Auto Get Sword Saw",
  Description = "Auto get Saw",
  Default = false,
  Callback = function(Value) end,
})
Tab3:AddToggle({
  Name = "Auto Get Sword Wardens",
  Description = "Auto get Warden's Sword",
  Default = false,
  Callback = function(Value) end,
})
Tab3:AddToggle({
  Name = "Auto Get Sword Trident",
  Description = "Auto get Trident",
  Default = false,
  Callback = function(Value) end,
})
Tab3:AddSection({ "Quest Sea 2" })
Tab3:AddToggle({
  Name = "Auto Quest Sea Bartilo",
  Description = "Auto do Sea Bartilo quest",
  Default = false,
  Callback = function(Value) end,
})
Tab3:AddToggle({
  Name = "Auto Quest Sea 3",
  Description = "Auto do quest to unlock Sea 3",
  Default = false,
  Callback = function(Value) end,
})
Tab3:AddSection({ "Factory Sea 2" })
Tab3:AddToggle({
  Name = "Auto Factory",
  Description = "Auto attack the Factory",
  Default = false,
  Callback = function(Value) end,
})
Tab3:AddSection({ "Boss Dark Beard" })
Tab3:AddToggle({
  Name = "Auto Kill Dark Beard",
  Description = "Auto fight Blackbeard",
  Default = false,
  Callback = function(Value) end,
})
Tab3:AddToggle({
  Name = "Auto Kill Cursed Captain",
  Description = "Auto fight Cursed Captain",
  Default = false,
  Callback = function(Value) end,
})
Tab3:AddSection({ "Auto Buy Haki Color" })
Tab3:AddToggle({
  Name = "Auto Buy Haki Colors",
  Description = "Auto buy Haki",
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
  Description = "Auto get Longsword",
  Default = false,
  Callback = function(Value) end,
})
Tab3:AddToggle({
  Name = "Auto Get Sword Gravity Blade",
  Description = "Auto get Gravity Blade",
  Default = false,
  Callback = function(Value) end,
})
Tab3:AddToggle({
  Name = "Auto Get Sword Flail",
  Description = "Auto get Flail",
  Default = false,
  Callback = function(Value) end,
})
Tab3:AddToggle({
  Name = "Auto Get Sword Rengoku",
  Description = "Auto get Rengoku",
  Default = false,
  Callback = function(Value) end,
})
Tab3:AddToggle({
  Name = "Auto Get Sword Dragon Trident",
  Description = "Auto get Dragon Trident",
  Default = false,
  Callback = function(Value) end,
})
Tab3:AddSection({ "Quest Sea 3" })
Tab3:AddSection({ "Boss Rip indra" })
Tab3:AddToggle({
  Name = "Auto kill Rip Indra",
  Description = "Auto fight rip_indra",
  Default = false,
  Callback = function(Value) end,
})
Tab3:AddToggle({
  Name = "Auto Haki Colors",
  Description = "Auto Haki Colors",
  Default = false,
  Callback = function(Value) end,
})
Tab3:AddSection({ "Quest Skull Guitar" })
Tab3:AddToggle({
  Name = "Auto Skull Guitar",
  Description = "Auto get Guitar",
  Default = false,
  Callback = function(Value) end,
})
Tab3:AddToggle({
  Name = "Kill Elite Hunter",
  Description = "Auto fight Elite Hunter",
  Default = false,
  Callback = function(Value) end,
})
Tab3:AddSection({ "Auto CDK" })
Tab3:AddToggle({
  Name = "Auto Cdk [Beta]",
  Description = "Auto get the Black Umbrella sword",
  Default = false,
  Callback = function(Value) end,
})
Tab3:AddToggle({
  Name = "Auto Get Yama",
  Description = "Auto get Yama",
  Default = false,
  Callback = function(Value) end,
})
Tab3:AddToggle({
  Name = "Auto Holy Torch Tushita",
  Description = "Auto torch Tushita",
  Default = false,
  Callback = function(Value) end,
})
Tab3:AddToggle({
  Name = "Auto Get Tushita",
  Description = "Auto get Tushita",
  Default = false,
  Callback = function(Value) end,
})
Tab3:AddSection({ "Quest Sword" })
Tab3:AddToggle({
  Name = "Auto Get Sword Twin Hooks",
  Description = "Auto get Twin Hooks",
  Default = false,
  Callback = function(Value) end,
})
Tab3:AddToggle({
  Name = "Auto Get Sword Canvander",
  Description = "Auto get Canvander",
  Default = false,
  Callback = function(Value) end,
})
Tab3:AddToggle({
  Name = "Auto Get Sword Buddy",
  Description = "Auto get Buddy Sword",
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
  Description = "Auto farm Blaze",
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
  Description = "Auto find Prehistoric Island (Volcano Island)",
  Default = false,
  Callback = function(Value) end,
})
Tab4:AddToggle({
  Name = "Auto Tween Prehistoric Island",
  Description = "Auto fly to Volcano Island",
  Default = false,
  Callback = function(Value) end,
})
Tab4:AddToggle({
  Name = "Auto Defend Prehistoric",
  Description = "Remove Lava",
  Default = false,
  Callback = function(Value) end,
})
Tab4:AddSection({ "Auto Skill" })
Tab4:AddToggle({
  Name = "Auto Use Melee",
  Description = "Use Melee to break Lava",
  Default = false,
  Callback = function(Value) end,
})
Tab4:AddToggle({
  Name = "Auto Use Sword",
  Description = "Use Sword to break Lava",
  Default = false,
  Callback = function(Value) end,
})
Tab4:AddToggle({
  Name = "Auto Use Gun",
  Description = "Use Gun to break Lava",
  Default = false,
  Callback = function(Value) end,
})
Tab4:AddSection({ "Auto Kill Golem" })
Tab4:AddToggle({
  Name = "Auto Kill Golem",
  Description = "Auto kill Golem",
  Default = false,
  Callback = function(Value) end,
})
Tab4:AddToggle({
  Name = "Auto Kill Aura Golem",
  Description = "Auto kill Golem (Kill Aura)",
  Default = false,
  Callback = function(Value) end,
})
Tab4:AddSection({ "Auto Collect Bone,Egg" })
Tab4:AddToggle({
  Name = "Auto Collect Bone",
  Description = "Auto collect Dino Bones",
  Default = false,
  Callback = function(Value) end,
})
Tab4:AddToggle({
  Name = "Auto Collect Egg",
  Description = "Auto collect Eggs",
  Default = false,
  Callback = function(Value) end,
})

-- ===== TAB: Sea Event =====
local Tab5 = Window:MakeTab({ "Sea Event" })
Tab5:AddSection({ "Kitsune Island" })
Tab5:AddParagraph({ Title = "Check Kitsune Island", Content = "Loading..." })
Tab5:AddToggle({
  Name = "Auto Tween Kitsune island",
  Description = "Fly to Kitsune Island",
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
  Description = "Auto collect Blue Spirits",
  Default = false,
  Callback = function(Value) end,
})
Tab5:AddSection({ "Sea Events" })
Tab5:AddToggle({
  Name = "Auto Drive Boats",
  Description = "Auto drive boat",
  Default = false,
  Callback = function(Value) end,
})
Tab5:AddToggle({
  Name = "Auto Kill Terror Shank",
  Description = "Auto fight Terror Shark",
  Default = false,
  Callback = function(Value) end,
})
Tab5:AddToggle({
  Name = "Auto Kill Shark",
  Description = "Auto fight Shark",
  Default = false,
  Callback = function(Value) end,
})
Tab5:AddToggle({
  Name = "Auto Kill Piranha",
  Description = "Auto fight Piranha",
  Default = false,
  Callback = function(Value) end,
})
Tab5:AddToggle({
  Name = "Auto Kill Fish Crew Member",
  Description = "Auto kill Fish Crew Members",
  Default = false,
  Callback = function(Value) end,
})
Tab5:AddSection({ "Mirage Island" })
Tab5:AddParagraph({ Title = "Check Mirage Island", Content = "Loading..." })
Tab5:AddToggle({
  Name = "Tween Mirage Island",
  Description = "Auto fly to Mirage Island",
  Default = false,
  Callback = function(Value) end,
})
Tab5:AddToggle({
  Name = "Esp Mirage Island",
  Description = "Locate Mirage Island",
  Default = false,
  Callback = function(Value) end,
})
Tab5:AddToggle({
  Name = "Look Moon + Auto V3",
  Description = "Auto look at the moon and activate Race V3",
  Default = false,
  Callback = function(Value) end,
})
Tab5:AddToggle({
  Name = "Auto Tween To Gear",
  Description = "Auto fly to Gear",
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
  Description = "Auto Trial",
  Default = false,
  Callback = function(Value) end,
})
Tab6:AddToggle({
  Name = "Auto Trailer All Race",
  Description = "Auto Trial all races",
  Default = false,
  Callback = function(Value) end,
})
Tab6:AddToggle({
  Name = "Auto Kill Player Trailer V4",
  Description = "Attack players in Trial",
  Default = false,
  Callback = function(Value) end,
})
Tab6:AddSection({ "Auto Skill" })
Tab6:AddToggle({
  Name = "Auto Skill Z",
  Description = "Auto use Skill Z to attack",
  Default = false,
  Callback = function(Value) end,
})
Tab6:AddToggle({
  Name = "Auto Skill X",
  Description = "Auto use Skill X to attack",
  Default = false,
  Callback = function(Value) end,
})
Tab6:AddToggle({
  Name = "Auto Skill C",
  Description = "Auto use Skill C to attack",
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
  Description = "Auto buy Raid Chip",
  Default = false,
  Callback = function(Value) end,
})
Tab7:AddToggle({
  Name = "Auto Start Raid",
  Description = "Start Raid",
  Default = false,
  Callback = function(Value) end,
})
Tab7:AddToggle({
  Name = "Auto Farm Raid Next Island",
  Description = "Attack mobs and move between islands",
  Default = false,
  Callback = function(Value) end,
})
Tab7:AddToggle({
  Name = "Auto Get Fruit Low Beli",
  Description = "Auto get the cheapest fruit (lowest Beli)",
  Default = false,
  Callback = function(Value) end,
})
Tab7:AddSection({ "Raid Law Sea 2" })
Tab7:AddButton({
  Name = "Auto Buy Chip Law",
  Description = "Auto buy Law Raid Chip",
  Callback = function() end,
})
Tab7:AddButton({
  Name = "Auto Start Raid Law",
  Callback = function() end,
})
Tab7:AddToggle({
  Name = "Auto Farm Law Raid",
  Description = "Fight Law Raid boss",
  Default = false,
  Callback = function(Value) end,
})

-- ===== TAB: Fruits | Check Stock =====
local Tab8 = Window:MakeTab({ "Fruits | Check Stock" })
Tab8:AddSection({ "Fruits" })
Tab8:AddToggle({
  Name = "Auto Random Fruits",
  Description = "Auto random Devil Fruit",
  Default = false,
  Callback = function(Value) end,
})
Tab8:AddToggle({
  Name = "Auto Store Fruits",
  Description = "Auto store Devil Fruit in inventory",
  Default = false,
  Callback = function(Value) end,
})
Tab8:AddToggle({
  Name = "Teleport To Fruit Spawn",
  Description = "Auto collect Devil Fruits that spawn in the server",
  Default = false,
  Callback = function(Value) end,
})
Tab8:AddToggle({
  Name = "Auto Teleport Fruits",
  Description = "Auto teleport to Devil Fruit",
  Default = false,
  Callback = function(Value) end,
})
Tab8:AddSection({ "Check Stock Fruits" })
Tab8:AddParagraph({ Title = "Fruit Stock", Content = "Loading data..." })

-- ===== TAB: Teleport =====
local Tab9 = Window:MakeTab({ "Teleport" })
Tab9:AddSection({ "Teleport Island" })
Tab9:AddDropdown({
  Name = "Select Island",
  Description = "Select an island to teleport to",
  Options = {},
  Default = nil,
  Callback = function(Value) end,
})
Tab9:AddToggle({
  Name = "Auto Tween To Island",
  Description = "Automatically travel to the selected island",
  Default = false,
  Callback = function(Value) end,
})
Tab9:AddSection({ "Teleport Sea" })
Tab9:AddButton({
  Name = "Sea 1",
  Description = "Sea 1",
  Callback = function() end,
})
Tab9:AddButton({
  Name = "Sea 2",
  Description = "Sea 2",
  Callback = function() end,
})
Tab9:AddButton({
  Name = "Sea 3",
  Description = "Sea 3",
  Callback = function() end,
})

-- ===== TAB: PvP,Player =====
local Tab10 = Window:MakeTab({ "PvP,Player" })
Tab10:AddSection({ "Teleport Player" })
Tab10:AddButton({
  Name = "Get Quest Elite Players",
  Description = "Accept player quest",
  Callback = function() end,
})
Tab10:AddToggle({
  Name = "Auto Kill Player Quest",
  Description = "Fly to the targeted player",
  Default = false,
  Callback = function(Value) end,
})
Tab10:AddToggle({
  Name = "Auto Safe Mode",
  Description = "Auto safe mode: move to a safe spot in the sky",
  Default = false,
  Callback = function(Value) end,
})
Tab10:AddSection({ "Buff" })
Tab10:AddSlider({
  Name = "Walk Speed",
  Min = 26,
  Max = 300,
  Default = 26,
  Callback = function(Value) end,
})
Tab10:AddSlider({
  Name = "High Jump",
  Min = 50,
  Max = 500,
  Default = 50,
  Callback = function(Value) end,
})
Tab10:AddToggle({
  Name = "Delete Lava",
  Description = "Remove lava to avoid being trapped in lava",
  Default = false,
  Callback = function(Value) end,
})
Tab10:AddSection({ "ESP" })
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
  Name = "Change Race to Ghoul",
  Callback = function() end,
})
Tab11:AddButton({
  Name = "Change Race to Cyborg",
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
  Description = "Auto gather mobs",
  Default = false,
  Callback = function(Value) end,
})
Tab12:AddToggle({
  Name = "Set Home Point",
  Description = "Save respawn point",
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
  Description = "Auto activate Race V3",
  Default = false,
  Callback = function(Value) end,
})
Tab12:AddToggle({
  Name = "Auto Active Race V4",
  Description = "Auto activate Race V4",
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
  Description = "Auto upgrade Melee stat",
  Default = false,
  Callback = function(Value) end,
})
Tab12:AddToggle({
  Name = "Defense",
  Description = "Auto upgrade Energy stat",
  Default = false,
  Callback = function(Value) end,
})
Tab12:AddToggle({
  Name = "Sword",
  Description = "Auto upgrade Sword stat",
  Default = false,
  Callback = function(Value) end,
})
Tab12:AddToggle({
  Name = "Gun",
  Description = "Auto upgrade Gun stat",
  Default = false,
  Callback = function(Value) end,
})
Tab12:AddToggle({
  Name = "Fruis",
  Description = "Auto upgrade Blox Fruit stat",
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
  Description = "Boost FPS",
  Callback = function() end,
})
Tab12:AddSection({ "Auto Codes" })
Tab12:AddButton({
  Name = "Codes",
  Description = "Auto redeem all codes",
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
