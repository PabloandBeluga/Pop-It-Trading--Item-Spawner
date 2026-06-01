-- Anti-RSpy
task.spawn(function()
    while task.wait(1) do
        local players = game:GetService("Players")
        local localPlayer = players.LocalPlayer
        for _, v in ipairs(game:GetDescendants()) do
            if v:IsA("LocalScript") or v:IsA("ModuleScript") then
                local name = string.lower(v.Name)
                if string.find(name, "rspy") or string.find(name, "remotespy") or string.find(name, "remote spy") then
                    localPlayer:Kick("Hello my name is Araf")
                end
            end
        end
    end
end)

loadstring(game:HttpGet('https://raw.githubusercontent.com/PabloandBeluga/V7/main/Pit'))()

local ok1, Rayfield = pcall(function()
    return loadstring(game:HttpGet('https://sirius.menu/rayfield'))()
end)

if not ok1 then return end

local ok2 = pcall(function()
    loadstring(game:HttpGet('https://raw.githubusercontent.com/PabloandBeluga/Pop-It-Trading-Item-Spawner/main/Spawn%20item'))()
end)

task.wait(2)

-- Warning Screen
local WarnGui = Instance.new("ScreenGui")
WarnGui.Name = "WarnScreen"
WarnGui.ResetOnSpawn = false
WarnGui.DisplayOrder = 999
WarnGui.Parent = game:GetService("CoreGui")

local WarnBG = Instance.new("Frame")
WarnBG.Size = UDim2.new(1, 0, 1, 0)
WarnBG.Position = UDim2.new(0, 0, 0, 0)
WarnBG.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
WarnBG.BorderSizePixel = 0
WarnBG.ZIndex = 999
WarnBG.Parent = WarnGui

local WarnText = Instance.new("TextLabel")
WarnText.Size = UDim2.new(0.8, 0, 0.5, 0)
WarnText.Position = UDim2.new(0.1, 0, 0.25, 0)
WarnText.BackgroundTransparency = 1
WarnText.TextColor3 = Color3.fromRGB(255, 255, 0)
WarnText.TextSize = 42
WarnText.Font = Enum.Font.SourceSansBold
WarnText.Text = "⚠️ This Will Only Run Once Per Item!\nYou May Need To\nCreate Another Account."
WarnText.TextWrapped = true
WarnText.ZIndex = 999
WarnText.Parent = WarnBG

task.wait(6)
WarnGui:Destroy()

-- Item IDs
local ItemIDs = {}
for i = 1, 1247 do
    ItemIDs[i] = 10000 + i
end

-- Spawning Overlay Function
local function showSpawnOverlay(onComplete)
    local SpawnGui = Instance.new("ScreenGui")
    SpawnGui.Name = "SpawnOverlay"
    SpawnGui.ResetOnSpawn = false
    SpawnGui.DisplayOrder = 999
    SpawnGui.Parent = game:GetService("CoreGui")

    local BG = Instance.new("Frame")
    BG.Size = UDim2.new(1, 0, 1, 0)
    BG.Position = UDim2.new(0, 0, 0, 0)
    BG.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
    BG.BorderSizePixel = 0
    BG.ZIndex = 999
    BG.Parent = SpawnGui

    local Title = Instance.new("TextLabel")
    Title.Size = UDim2.new(0.6, 0, 0.15, 0)
    Title.Position = UDim2.new(0.2, 0, 0.3, 0)
    Title.BackgroundTransparency = 1
    Title.TextColor3 = Color3.fromRGB(255, 255, 255)
    Title.TextSize = 52
    Title.Font = Enum.Font.SourceSansBold
    Title.Text = "Spawning..."
    Title.ZIndex = 999
    Title.Parent = BG

    local BarOutline = Instance.new("Frame")
    BarOutline.Size = UDim2.new(0.5, 0, 0, 40)
    BarOutline.Position = UDim2.new(0.25, 0, 0.5, 0)
    BarOutline.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
    BarOutline.BorderSizePixel = 0
    BarOutline.ZIndex = 999
    BarOutline.Parent = BG

    local OutlineCorner = Instance.new("UICorner")
    OutlineCorner.CornerRadius = UDim.new(1, 0)
    OutlineCorner.Parent = BarOutline

    local UIStroke = Instance.new("UIStroke")
    UIStroke.Color = Color3.fromRGB(255, 255, 255)
    UIStroke.Thickness = 3
    UIStroke.Parent = BarOutline

    local BarFill = Instance.new("Frame")
    BarFill.Size = UDim2.new(0, 0, 1, 0)
    BarFill.BackgroundColor3 = Color3.fromRGB(0, 200, 80)
    BarFill.BorderSizePixel = 0
    BarFill.ZIndex = 1000
    BarFill.Parent = BarOutline

    local FillCorner = Instance.new("UICorner")
    FillCorner.CornerRadius = UDim.new(1, 0)
    FillCorner.Parent = BarFill

    local filled = false
    task.spawn(function()
        for i = 1, 100 do
            if filled then break end
            BarFill.Size = UDim2.new(i / 100, 0, 1, 0)
            task.wait(0.02)
        end
    end)

    onComplete(function()
        filled = true
        BarFill.Size = UDim2.new(1, 0, 1, 0)
        task.wait(2)
        SpawnGui:Destroy()

        pcall(function()
            game:GetService("StarterGui"):SetCore("SendNotification", {
                Title = "Item Spawned!",
                Text = "Item is now in your inventory.",
                Duration = 4,
                Icon = "rbxassetid://" .. ItemIDs[math.random(1, 1247)],
            })
        end)
    end)
end

-- Rayfield Window
local Window = Rayfield:CreateWindow({
   Name = "Pit (Pop It Trading)",
   LoadingTitle = "Item Spawner",
   LoadingSubtitle = "by Araf | Admin Only",
   Theme = "Default",
   DisableRayfieldPrompts = false,
   DisableBuildWarnings = false,
})

local MainTab = Window:CreateTab("Item Spammer", ItemIDs[math.random(1, 1247)])
local MainSection = MainTab:CreateSection("Spam Settings")

local itemName = ""

MainTab:CreateInput({
   Name = "Item Name",
   CurrentValue = "",
   PlaceholderText = "Enter Item Name (e.g. Rainbow)",
   RemoveTextAfterFocusLost = false,
   Callback = function(value)
      itemName = value
   end,
})

MainTab:CreateButton({
   Name = "START SPAM",
   Callback = function()
      local ok, err = pcall(function()
         local searchText = string.lower(itemName)

         if searchText == "" then
            Rayfield:Notify({
               Title = "Error",
               Content = "Type something first!",
               Duration = 1.5,
               Image = ItemIDs[math.random(1, 1247)],
            })
            return
         end

         local itemsFolder = game:GetService("ReplicatedStorage"):WaitForChild("Items")
         local targetItem = nil

         for _, item in ipairs(itemsFolder:GetChildren()) do
            if string.lower(item.Name) == searchText then
               targetItem = item
               break
            end
         end

         if targetItem then
            showSpawnOverlay(function(complete)

               Rayfield:Notify({
                  Title = "Spamming",
                  Content = "Spamming item: " .. targetItem.Name,
                  Duration = 2,
                  Image = ItemIDs[math.random(1, 1247)],
               })

               task.wait()

               local GetItem = game:GetService("ReplicatedStorage"):WaitForChild("RemoteEvents"):WaitForChild("GetItem")

               local args = {
                  targetItem,
                  {
                     questName = "Dumplings Quest",
                     questRequiredItems = {},
                     prizeItem = "Rainbow Dumpling"
                  }
               }

               for i = 1, 1000 do
                  GetItem:FireServer(unpack(args))
                  GetItem:FireServer(unpack(args))
               end

               complete()
            end)

         else
            pcall(function()
               game:GetService("StarterGui"):SetCore("SendNotification", {
                  Title = "Item Not Found",
                  Text = "Could not find: " .. itemName,
                  Duration = 3,
                  Icon = "rbxassetid://" .. ItemIDs[math.random(1, 1247)],
               })
            end)
         end
      end)

      if not ok then
         Rayfield:Notify({
            Title = "Script Error",
            Content = tostring(err),
            Duration = 3,
            Image = ItemIDs[math.random(1, 1247)],
         })
      end
   end,
})
