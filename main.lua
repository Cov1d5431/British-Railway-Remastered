local Library = loadstring(game:HttpGet("https://raw.githubusercontent.com/xHeptc/Kavo-UI-Library/main/source.lua"))()
local Window = Library.CreateLib("BRITISH RAILWAY | ELITE HUB", "Midnight")

-- [ قسم الفاريم والسواقة ]
local Main = Window:NewTab("Train Mods")
local Section = Main:NewSection("Main Functions")

Section:NewSlider("Max Train Speed", "Boost your train speed up to 500", 500, 0, function(s)
    -- بيبحث عن القطر اللي باسمك في السيرفر
    for _, v in pairs(workspace.Vehicles:GetChildren()) do
        if v:FindFirstChild("Owner") and v.Owner.Value == game.Players.LocalPlayer.Name then
            if v:FindFirstChild("DriveValues") then
                v.DriveValues.MaxSpeed.Value = s
            end
        end
    end
end)

Section:NewToggle("Auto-Throttle (100%)", "Hold full speed automatically", function(state)
    _G.AutoThrottle = state
    while _G.AutoThrottle do
        task.wait(0.5)
        for _, v in pairs(workspace.Vehicles:GetChildren()) do
            if v:FindFirstChild("Owner") and v.Owner.Value == game.Players.LocalPlayer.Name then
                if v:FindFirstChild("DriveValues") then
                    v.DriveValues.Throttle.Value = 1
                end
            end
        end
    end
end)

-- [ قسم الحماية والتخفي ]
local Stealth = Window:NewTab("🛡️ Security")
local SSection = Stealth:NewSection("Anti-Ban Mods")

SSection:NewButton("Ghost Mode (Invisible Name)", function()
    local char = game.Players.LocalPlayer.Character
    if char and char:FindFirstChild("Head") then
        for _, v in pairs(char.Head:GetChildren()) do
            if v:IsA("BillboardGui") or v:IsA("TextLabel") then
                v:Destroy() -- بيمسح اسمك اللي فوق راسك تماماً
            end
        end
    end
end)

SSection:NewToggle("Anti-AFK", "Prevent getting kicked for idling", function(state)
    local vu = game:GetService("VirtualUser")
    game:GetService("Players").LocalPlayer.Idled:connect(function()
        if state then
            vu:Button2Down(Vector2.new(0,0),workspace.CurrentCamera.CFrame)
            wait(1)
            vu:Button2Up(Vector2.new(0,0),workspace.CurrentCamera.CFrame)
        end
    end)
end)

-- [ تحسين الأداء للجهاز ]
local Perf = Window:NewTab("⚡ Performance")
local PSection = Perf:NewSection("PC Boost")

PSection:NewButton("Remove Textures (FPS Boost)", function()
    for _, v in pairs(game:GetDescendants()) do
        if v:IsA("Texture") or v:IsA("Decal") then
            v:Destroy()
        end
    end
end)

PSection:NewButton("Full Shadows Off", function()
    game.Lighting.GlobalShadows = false
    game.Lighting.OutdoorAmbient = Color3.fromRGB(128, 128, 128)
end)
