local Library = loadstring(game:HttpGet("https://raw.githubusercontent.com/xHeptc/Kavo-UI-Library/main/source.lua"))()
local Window = Library.CreateLib("BRITISH RAILWAY | FORCE HUB", "Midnight")

-- وظيفة البحث عن القطر اللي أنت راكبه حالياً (أدق طريقة)
local function GetCurrentTrain()
    local char = game.Players.LocalPlayer.Character
    if char and char:FindFirstChild("HumanoidRootPart") then
        for _, v in pairs(workspace.Vehicles:GetChildren()) do
            -- بيفحص لو أنت قريب جداً من الكرسي بتاع السواق أو القطر
            local dist = (char.HumanoidRootPart.Position - v.PrimaryPart.Position).Magnitude
            if dist < 50 then 
                return v 
            end
        end
    end
    return nil
end

local FarmTab = Window:NewTab("🚉 Smart Auto-Farm")
local FarmSection = FarmTab:NewSection("Station Controls")

FarmSection:NewToggle("Smart-Farm (Force Mode)", "Auto Drive & Stop", function(state)
    _G.SmartFarm = state
    while _G.SmartFarm do
        task.wait(0.5)
        local train = GetCurrentTrain() -- بيمسك القطر اللي أنت راكبه
        
        if train and train:FindFirstChild("DriveValues") then
            local drive = train.DriveValues
            local speed = drive.Speed.Value
            
            -- البحث عن المحطة
            local closestStation = nil
            local minDist = 350
            
            for _, obj in pairs(workspace:GetDescendants()) do
                if obj.Name == "Station" or obj.Name == "Platform" then
                    local dist = (train.PrimaryPart.Position - obj.WorldPosition).Magnitude
                    if dist < minDist then
                        minDist = dist
                        closestStation = obj
                    end
                end
            end

            if closestStation then
                if minDist < 70 then
                    drive.Throttle.Value = -1 -- فرامل
                    if speed < 2 then
                        task.wait(1)
                        -- محاولة فتح الأبواب بأكتر من طريقة
                        if train:FindFirstChild("Buttons") then
                            fireclickdetector(train.Buttons.DoorOpen)
                            task.wait(8)
                            fireclickdetector(train.Buttons.DoorClose)
                        end
                        drive.Throttle.Value = 1
                    end
                elseif minDist < 180 then
                    drive.Throttle.Value = 0 -- تهدئة
                end
            else
                drive.Throttle.Value = 1
                drive.MaxSpeed.Value = 150
            end
        end
    end
end)

local Main = Window:NewTab("Train Mods")
local Section = Main:NewSection("Manual Speed")

Section:NewSlider("Set Speed to 500", "Boost current train", 500, 0, function(s)
    local train = GetCurrentTrain()
    if train and train:FindFirstChild("DriveValues") then
        train.DriveValues.MaxSpeed.Value = s
    end
end)

local Perf = Window:NewTab("⚡ Performance")
Perf:NewSection("Fix Lag"):NewButton("Potato Mode", function()
    for _, v in pairs(game:GetDescendants()) do
        if v:IsA("Texture") or v:IsA("Decal") then v:Destroy() end
    end
end)
