local Library = loadstring(game:HttpGet("https://raw.githubusercontent.com/xHeptc/Kavo-UI-Library/main/source.lua"))()
local Window = Library.CreateLib("BRITISH RAILWAY | ELITE SMART-HUB", "Midnight")

-- [ قسم الأوتو فارم الحديث ]
local FarmTab = Window:NewTab("🚉 Advanced Farm")
local FarmSection = FarmTab:NewSection("Auto Station Pilot")

FarmSection:NewToggle("Full Smart-Farm (Drive & Stop)", "يفرمل ويفتح الأبواب أوتوماتيك", function(state)
    _G.SmartFarm = state
    while _G.SmartFarm do
        task.wait(0.5)
        for _, v in pairs(workspace.Vehicles:GetChildren()) do
            -- التأكد من أن القطر ملكك
            if v:FindFirstChild("Owner") and v.Owner.Value == game.Players.LocalPlayer.Name then
                local driveValues = v:FindFirstChild("DriveValues")
                local speed = driveValues.Speed.Value
                
                -- البحث عن أقرب محطة (Platform)
                local closestStation = nil
                local minDist = 400
                
                -- طريقة حديثة للبحث في الماب عن المحطات
                for _, obj in pairs(workspace:GetDescendants()) do
                    if obj.Name == "Station" or obj.Name == "Platform Stop" then
                        local dist = (v.PrimaryPart.Position - obj.WorldPosition).Magnitude
                        if dist < minDist then
                            minDist = dist
                            closestStation = obj
                        end
                    end
                end

                if closestStation then
                    if minDist < 60 then -- لو القطر وصل للمحطة
                        driveValues.Throttle.Value = -1 -- فرملة قوية
                        if speed < 1 then -- لما يثبت مكانه
                            task.wait(1)
                            fireclickdetector(v.Buttons.DoorOpen)
                            task.wait(8) -- وقت الركوب
                            fireclickdetector(v.Buttons.DoorClose)
                            task.wait(2)
                            driveValues.Throttle.Value = 1 -- انطلق للمحطة التالية
                        end
                    elseif minDist < 150 then -- قرب يوصل
                        driveValues.Throttle.Value = 0 -- سيب القطر يهدأ
                    end
                else
                    driveValues.Throttle.Value = 1 -- مفيش محطة قريبة؟ دوس بنزين
                    driveValues.MaxSpeed.Value = 180 -- سرعة آمنة للـ Farm
                end
            end
        end
    end
end)

-- [ قسم السرعة والمودز ]
local Main = Window:NewTab("Train Mods")
local Section = Main:NewSection("Manual Controls")

Section:NewSlider("Instant Speed Boost", "تعديل السرعة القصوى", 1000, 0, function(s)
    for _, v in pairs(workspace.Vehicles:GetChildren()) do
        if v:FindFirstChild("Owner") and v.Owner.Value == game.Players.LocalPlayer.Name then
            v.DriveValues.MaxSpeed.Value = s
        end
    end
end)

-- [ قسم الحماية والخصوصية ]
local Stealth = Window:NewTab("🛡️ Protection")
local SSection = Stealth:NewSection("Stealth Mode")

SSection:NewButton("Ghost Identity (No Name)", function()
    local char = game.Players.LocalPlayer.Character
    if char:FindFirstChild("Head") then
        char.Head:ClearAllChildren() -- بيمسح أي بيانات فوق راسك
    end
end)

-- [ تحسين FPS لجهازك ]
local Perf = Window:NewTab("⚡ Performance")
Perf:NewSection("Optimization"):NewButton("Potato PC Mode (Anti-Lag)", function()
    for _, v in pairs(game:GetDescendants()) do
        if v:IsA("Texture") or v:IsA("Decal") then v:Destroy() end
        if v:IsA("BasePart") then v.Material = Enum.Material.Plastic end
    end
end)
