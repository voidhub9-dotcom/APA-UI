-- APERTURE example: the Rivals-style menu from the approved design.
-- Callbacks are UI demo only: they print or notify. Hook your own feature code into them.

local Aperture = loadstring(game:HttpGet("https://raw.githubusercontent.com/voidhub9-dotcom/APA-UI/main/Source.lua"))()

local Window = Aperture:CreateWindow({
    Title = "APERTURE",
    Logo = "rbxassetid://127358317472442",
    Version = "v1.0",
    Credit = "Rivals",
    ToggleKey = Enum.KeyCode.RightShift,
    ConfigFolder = "Aperture",
})

local function onOff(v) return v and "Active" or "Off" end

-- Status pills under the top bar ----------------------------------------------
Window:AddStatus({ Name = "Aimbot", Flag = "AimbotEnabled", Format = onOff })
Window:AddStatus({ Name = "Silent aim", Flag = "SilentEnabled", Format = onOff })
Window:AddStatus({ Name = "Target", Flag = "AimPart", Format = function(v) return tostring(v or "Auto") end })
local Profile = Window:AddStatus({ Name = "Profile", Value = "Legit · Default" })

-- Combat ------------------------------------------------------------------------
local Combat = Window:Tab({ Name = "Combat", Icon = "crosshair", Description = "Aim assistance and targeting" })

local Aimbot = Combat:Section({
    Name = "Aimbot", Side = "Left", Icon = "crosshair",
    Description = "Assisted aim toward targets in FOV", Flag = "AimbotEnabled",
})
Aimbot:Toggle({ Name = "Enable", Default = true, Flag = "AimbotEnabled",
    Callback = function(v) print("aimbot:", v) end })
Aimbot:Keybind({ Name = "Aim key", Default = Enum.KeyCode.LeftAlt, Mode = "Hold", Flag = "AimKey",
    Callback = function(held) print("aim key held:", held) end })
Aimbot:Toggle({ Name = "Always active", Description = "Ignore the aim key", Default = false, Flag = "AlwaysActive",
    Callback = function(v) print("always active:", v) end })
Aimbot:Slider({ Name = "FOV radius", Min = 0, Max = 400, Default = 120, Increment = 1, Suffix = " px", Flag = "FovRadius",
    Callback = function(v) print("fov radius:", v) end })
Aimbot:Toggle({ Name = "Draw FOV circle", Default = false, Flag = "DrawFov",
    Callback = function(v) print("draw fov:", v) end })

local Smoothing = Combat:Section({
    Name = "Smoothing", Side = "Center", Icon = "slidershorizontal",
    Description = "Lower = snappier, higher = more human",
})
Smoothing:Slider({ Name = "Horizontal", Min = 0, Max = 50, Default = 20, Flag = "SmoothX",
    Callback = function(v) print("smooth x:", v) end })
Smoothing:Slider({ Name = "Vertical", Min = 0, Max = 50, Default = 12, Flag = "SmoothY",
    Callback = function(v) print("smooth y:", v) end })
Smoothing:Segmented({ Name = "Curve", Options = { "Linear", "Smooth", "Bezier" }, Default = "Smooth", Flag = "Curve",
    Callback = function(v) print("curve:", v) end })

local Preview = Combat:Section({ Name = "FOV preview", Side = "Center", Icon = "eye" })
Preview:FovPreview({ Flag = "FovRadius", Max = 400 })

local Silent = Combat:Section({
    Name = "Silent aim", Side = "Right", Icon = "target",
    Description = "Shots bend, camera stays", Flag = "SilentEnabled",
})
Silent:Toggle({ Name = "Enable", Default = false, Flag = "SilentEnabled",
    Callback = function(v) print("silent aim:", v) end })
Silent:Slider({ Name = "Hit chance", Min = 0, Max = 100, Default = 100, Suffix = "%", Flag = "HitChance",
    Callback = function(v) print("hit chance:", v) end })
Silent:Segmented({ Name = "Aim part", Options = { "Head", "Torso", "Auto" }, Default = "Head", Flag = "AimPart",
    Callback = function(v) print("aim part:", v) end })
Silent:Toggle({ Name = "Sticky", Description = "Keep the target until it is gone", Default = true, Flag = "Sticky",
    Callback = function(v) print("sticky:", v) end })
Silent:Hint("Silent aim and Aimbot can run together — Silent aim takes priority when both have a target.")

-- Rage --------------------------------------------------------------------------
local Rage = Window:Tab({ Name = "Rage", Icon = "flame", Description = "Aggressive presets" })
local Trigger = Rage:Section({ Name = "Triggerbot", Icon = "target", Description = "Fires when the crosshair is on a target", Flag = "Triggerbot" })
Trigger:Toggle({ Name = "Enable", Flag = "Triggerbot", Callback = function(v) print("triggerbot:", v) end })
Trigger:Slider({ Name = "Delay", Min = 0, Max = 500, Default = 40, Increment = 10, Suffix = " ms", Flag = "TrigDelay" })
local RageMode = Rage:Section({ Name = "Mode", Icon = "flame" })
RageMode:Segmented({ Name = "Preset", Options = { "Legit", "Semi", "Rage" }, Default = "Legit", Flag = "Preset",
    Callback = function(v) Profile:Set(v .. " · Default") end })

-- Visuals -----------------------------------------------------------------------
local Visuals = Window:Tab({ Name = "Visuals", Icon = "eye", Description = "Player overlays" })
local Esp = Visuals:Section({ Name = "ESP", Side = "Left", Icon = "eye", Flag = "ESP" })
Esp:Toggle({ Name = "Enable", Flag = "ESP", Callback = function(v) print("esp:", v) end })
Esp:Dropdown({ Name = "Show", Options = { "Box", "Name", "Distance", "Health", "Tracer" }, Multi = true,
    Default = { "Box", "Name" }, Flag = "ESPParts",
    Callback = function(list) print("esp parts:", table.concat(list, ", ")) end })
local Filters = Visuals:Section({ Name = "Filters", Side = "Center", Icon = "search" })
Filters:Toggle({ Name = "Exclude friends", Default = true, Flag = "ESPFriends" })
Filters:Slider({ Name = "Max distance", Min = 50, Max = 2000, Default = 1000, Increment = 50, Suffix = " m", Flag = "ESPDist" })

-- Throw -------------------------------------------------------------------------
local Throw = Window:Tab({ Name = "Throw", Icon = "bomb", Description = "Throwables" })
local Arc = Throw:Section({ Name = "Trajectory", Icon = "bomb", Description = "Preview where throwables land" })
Arc:Toggle({ Name = "Show arc", Flag = "ShowArc", Callback = function(v) print("show arc:", v) end })
Arc:Slider({ Name = "Arc segments", Min = 8, Max = 64, Default = 24, Flag = "ArcSegments" })

-- Player ------------------------------------------------------------------------
local Player = Window:Tab({ Name = "Player", Icon = "user", Description = "Local player" })
local Move = Player:Section({ Name = "Movement", Icon = "user" })
Move:Slider({ Name = "Walk speed", Min = 16, Max = 30, Default = 16, Flag = "WalkSpeed",
    Callback = function(v) print("walk speed:", v) end })
Move:Keybind({ Name = "Sprint key", Default = Enum.KeyCode.LeftShift, Mode = "Toggle", Flag = "SprintKey" })

-- Misc --------------------------------------------------------------------------
local Misc = Window:Tab({ Name = "Misc", Icon = "layoutgrid", Description = "Interface and utilities" })
local Ui = Misc:Section({ Name = "Interface", Side = "Left", Icon = "settings2" })
Ui:Keybind({ Name = "Menu key", Default = Enum.KeyCode.RightShift, Mode = "Toggle",
    ChangedCallback = function(key) if key then Window:SetToggleKey(key) end end })
Ui:Button({ Name = "Test notification", ButtonText = "Test", Callback = function()
    Window:Notify({ Title = "Hello", Content = "This is an info notification", Type = "info", Duration = 4 })
end })
Ui:Button({ Name = "Unload", Description = "Removes the menu completely", ButtonText = "Unload",
    Callback = function() Window:Destroy() end })
local About = Misc:Section({ Name = "About", Side = "Center", Icon = "info" })
About:Label("APERTURE", "Press RightShift to hide or show the menu")

-- Config ------------------------------------------------------------------------
local Config = Window:Tab({ Name = "Config", Icon = "slidershorizontal", Description = "Save and load settings" })
local Cfg = Config:Section({ Name = "Configs", Icon = "settings2" })
local nameBox = Cfg:Textbox({ Name = "Config name", Default = "default", Placeholder = "default" })
Cfg:Button({ Name = "Save config", ButtonText = "Save", Callback = function()
    local ok, err = Window:SaveConfig(nameBox:Get())
    Window:Notify({
        Title = ok and "Config saved" or "Save failed",
        Content = ok and ("Written to Aperture/" .. nameBox:Get() .. ".json") or tostring(err),
        Type = ok and "success" or "error",
    })
end })
Cfg:Button({ Name = "Load config", ButtonText = "Load", Callback = function()
    local ok, err = Window:LoadConfig(nameBox:Get())
    if ok then Profile:Set("Custom · " .. nameBox:Get()) end
    Window:Notify({
        Title = ok and "Config loaded" or "Load failed",
        Content = ok and nameBox:Get() or tostring(err),
        Type = ok and "success" or "error",
    })
end })

Window:Notify({ Title = "APERTURE loaded", Content = "Press RightShift to toggle the menu", Type = "success", Duration = 5 })
