# APERTURE

Roblox UI library. Monochrome black and gray with white/silver accents: a sidebar with the brand and a "Now playing" card (game, players, executor, session timer), a top bar with breadcrumb, search and status pills, and sections as cards in up to three columns. Animations for opening the menu, switching tabs and showing notifications.

## Load

```lua
local Aperture = loadstring(game:HttpGet("https://raw.githubusercontent.com/voidhub9-dotcom/APA-UI/main/Source.lua"))()
```

A full working menu is in [`Example.lua`](Example.lua).

## Window

```lua
local Window = Aperture:CreateWindow({
    Title = "APERTURE",                     -- shown if no Logo
    Logo = "rbxassetid://127358317472442",   -- default; sidebar brand and mobile button
    Version = "v1.0",
    Credit = "Made by you",
    Badge = "Premium",                       -- subtitle in the user card; false shows @username
    HideName = true,                         -- masks the name in the user card
    GameName = nil,                          -- defaults to the place name
    GameIcon = nil,                          -- defaults to the game's icon
    ToggleKey = Enum.KeyCode.RightShift,
    ConfigFolder = "Aperture",               -- default
    MobileButton = false,                    -- always on for touch devices
})
```

| Method | What it does |
|---|---|
| `Window:Tab(opts)` | Top-level sidebar item. `opts.Name`, `opts.Description`, `opts.Icon` (Lucide name or asset id) |
| `Window:Category(opts)` | Sidebar group that folds open. `opts.Name`, `opts.Icon`, `opts.Open` |
| `Category:Tab(opts)` | Sub-item inside a category, same options as `Window:Tab` |
| `Window:SelectTab(tab)` | Switches tab with the fade and slide animation |
| `Window:Toggle(state?)` | Shows or hides the menu with the open/close animation |
| `Window:AddStatus(opts)` | Status pill under the top bar. See Status pills |
| `Window:Notify(opts)` | See Notifications |
| `Window:SaveConfig(name)` / `Window:LoadConfig(name)` | JSON in `ConfigFolder`. Needs `writefile`, `readfile`, `isfile` |
| `Window:ListConfigs()` | Names of saved configs |
| `Window:SetToggleKey(keyCode)` | Changes the menu key |
| `Window:Destroy()` | Disconnects everything and removes the UI |

## Sections

```lua
local Section = Tab:Section({
    Name = "Aimbot",
    Description = "Assisted aim toward targets in FOV",
    Icon = "crosshair",
    Side = "Left",            -- "Left" | "Center" | "Right"
    Flag = "AimbotEnabled",   -- optional: ON/OFF badge tracking this toggle flag
})
```

Sections are cards in up to three columns. If you leave `Side` out, sections alternate across the three columns. Click the header to fold a section.

## Icons

Any `Icon` option takes a name from the built-in Lucide set, or `"rbxassetid://..."` / a number:
`crosshair, flame, eye, bomb, user, layoutgrid, slidershorizontal, search, x, minus, snowflake, target, info, settings2, chevrondown, check, alertcircle, alerttriangle, xcircle, checkcircle`.

## Elements

Every element with a `Flag` writes its value to `Aperture.Flags[flag]` and is saved in configs. Each returns an object with `:Set(value)` and `:Get()`.

```lua
Section:Toggle({ Name, Description, Default = false, Flag, Callback = function(state) end })

Section:Slider({ Name, Description, Min = 0, Max = 100, Default = 50, Increment = 1, Suffix = " px", Flag, Callback = function(value) end })

Section:Dropdown({ Name, Description, Options = { "A", "B" }, Default = "A", Multi = false, Icon = nil, Color = nil, Flag, Callback = function(value) end })
-- Multi = true: Default is a list, Callback gets a list. :SetOptions(list) replaces the options.

Section:Keybind({ Name, Description, Default = Enum.KeyCode.LeftAlt, Mode = "Hold" or "Toggle", Flag, Callback = function(active) end, ChangedCallback = function(key) end })
-- Click the chip, then press a key. Escape or Backspace clears it. :IsActive() returns the current state.

Section:Button({ Name, Description, ButtonText = "Run", Callback = function() end })

Section:Textbox({ Name, Description, Default = "", Placeholder = "Type...", OnlyEnter = false, Flag, Callback = function(text) end })

Section:Segmented({ Name, Description, Options = { "Linear", "Smooth", "Bezier" }, Default = "Smooth", Flag, Callback = function(value) end })

Section:Label(text, description)   -- returns an object with :Set(text)

Section:Hint(text)                 -- info box

Section:FovPreview({ Flag = "FovRadius", Max = 400 })   -- circle preview that follows a slider flag
```

## Status pills

```lua
Window:AddStatus({ Name = "Aimbot", Flag = "AimbotEnabled", Format = function(v) return v and "Active" or "Off" end })
local Profile = Window:AddStatus({ Name = "Profile", Value = "Legit · Default" })
Profile:Set("Rage · Custom")
```

With `Flag`, the pill follows that flag (through `Format` if given). With `Value`, it shows fixed text you change with `:Set(text)`.

## Notifications

```lua
Window:Notify({ Title = "Config saved", Content = "Written to Aperture/default.json", Type = "success", Duration = 5 })
```

`Type` is `"success"`, `"warning"`, `"error"` or `"info"`. Each one slides in from the right with an icon, the title, the step text and a bar.

Without `Progress`, the bar counts down and the corner shows the seconds left. With `Progress` (0 to 1, or 0 to 100) it shows a percentage, and you update it while the work runs:

```lua
local job = Window:Notify({ Title = "Server hop", Content = "Finding a server", Type = "info", Progress = 0 })
job:Update({ Progress = 0.6, Content = "Teleporting" })
job:Update({ Progress = 1, Content = "Done", Type = "success" })   -- closes itself 1.5 s after 100%
job:Dismiss()
```

`Aperture:Notify(opts)` works without a window.

## Other behaviour

- The search box filters rows in the current tab by name.
- Drag the window by its header. On touch devices a logo button toggles the menu and can be dragged.
- The window scales down to fit small screens.
- Text uses Montserrat, which is built into Roblox.
- Icons are Lucide (ISC licence). See Icons for the built-in names.

## Theme

Colors live in `Aperture.Theme`. Override any of its colors before calling `CreateWindow`, for example `Aperture.Theme[key] = Color3.fromRGB(...)`; check `Source.lua` for the key names.
