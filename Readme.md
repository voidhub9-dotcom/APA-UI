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
    Logo = "rbxassetid://127358317472442",   -- asset id, number, or https URL (downloaded, loaded with getcustomasset)
    Version = "v1.0",
    Credit = "Made by you",
    Badge = "Premium",                       -- subtitle in the user card; false shows @username
    HideName = true,                         -- masks the name in the user card
    GameName = nil,                          -- defaults to the place name
    GameIcon = nil,                          -- defaults to the game's icon
    ToggleKey = Enum.KeyCode.RightShift,
    ConfigFolder = "Aperture",               -- default
    MobileButton = false,                    -- always on for touch devices; false hides it everywhere
    KeyboardNav = true,                      -- arrow / Enter / Ctrl+Tab navigation (default true)
    Mobile = nil,                            -- nil = auto (touch and no keyboard); true / false forces it
    Theme = "Mono",                          -- default (black / gray); "Frostbite" for the icy blue look
    Snow = true,                             -- ambient snowfall behind the cards (default true on Frostbite)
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
| `Window:SetSnow(bool)` | Turns the snowfall layer on or off (also a "Snowfall" toggle in the Keybinds tab) |
| `Window:KeybindsTab(opts)` | Tab that lists every bind with a rebind chip. See Keybinds |
| `Window:SetKeybindListVisible(bool)` | Shows the floating keybind list |
| `Window:SetMobileButtonsVisible(bool)` | Shows the on-screen bind buttons |
| `Window:ResetKeybinds()` | Restores every bind and the menu key to their defaults |
| `Window:SetSidebarExpanded(bool)` | Expands the icon-only sidebar on narrow screens |
| `Window:Destroy()` | Disconnects everything (input, hotkeys, timers, flag listeners) and removes the UI and overlays |

Running the script again unloads the previous window first (stored in `getgenv().__APERTURE_WINDOW`) and removes leftover `Aperture_*` ScreenGuis.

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
`crosshair, flame, eye, bomb, user, layoutgrid, slidershorizontal, search, x, minus, snowflake, target, info, settings2, chevrondown, check, alertcircle, alerttriangle, xcircle, checkcircle, keyboard`.

## Elements

Every element with a `Flag` writes its value to `Aperture.Flags[flag]` and is saved in configs. Each returns an object with `:Set(value)` and `:Get()`.

```lua
Section:Toggle({ Name, Description, Default = false, Flag, Keybind = nil, MobileButton = true, Callback = function(state) end })
-- Keybind = Enum.KeyCode.Q adds a hotkey chip; the key flips the toggle even while the menu is hidden.
-- The key is saved in configs as Flag .. "_Key". :SetKey(key) / :GetKey() change or read it.

Section:Slider({ Name, Description, Min = 0, Max = 100, Default = 50, Increment = 1, Suffix = " px", Flag, Callback = function(value) end })

Section:Dropdown({ Name, Description, Options = { "A", "B" }, Default = "A", Multi = false, Icon = nil, Color = nil, Flag, Callback = function(value) end })
-- Multi = true: Default is a list, Callback gets a list. :SetOptions(list) replaces the options.

Section:Keybind({ Name, Description, Default = Enum.KeyCode.LeftAlt, Mode = "Hold" or "Toggle", Flag, Callback = function(active) end, ChangedCallback = function(key) end })
-- Click the chip, then press a key. Escape or Backspace clears it. :IsActive() returns the current state
-- (also true while its mobile button is held). :Press(down) triggers it from code. MobileButton = false hides its on-screen button.

Section:ColorPicker({ Name, Description, Default = Color3.fromRGB(255, 255, 255), Flag, Callback = function(color) end })
-- Click the swatch to open a panel with a saturation/value square, a hue bar and a #RRGGBB box.
-- :Set(Color3 or "#RRGGBB"), :Get() -> Color3, :SetOpen(bool). Saved in configs as hex.

Section:Divider(text)              -- small labeled separator; text is optional

Section:Button({ Name, Description, ButtonText = "Run", Callback = function() end })

Section:Textbox({ Name, Description, Default = "", Placeholder = "Type...", OnlyEnter = false, Flag, Callback = function(text) end })

Section:Segmented({ Name, Description, Options = { "Linear", "Smooth", "Bezier" }, Default = "Smooth", Flag, Callback = function(value) end })

Section:Label(text, description)   -- returns an object with :Set(text)

Section:Hint(text)                 -- info box

Section:FovPreview({ Flag = "FovRadius", Max = 400 })   -- circle preview that follows a slider flag
```

## Keybinds

```lua
Window:KeybindsTab({ Name = "Keybinds", Icon = "keyboard" })
```

The tab lists, grouped by tab and section, every `Keybind` element and every `Toggle` with a `Keybind`, each with a rebind chip (click or Enter, then press a key; Escape or Backspace clears). Binds created after the call show up the next time the tab opens. Its General section holds the menu key, "Show keybind list", "Show mobile buttons" and "Reset all to defaults".

The keybind list is a small draggable panel (top left by default) with each bind's name, key and state: ON in white, OFF in gray; hold binds show ON while held. It stays on screen when the menu is hidden.

## Keyboard shortcuts

Active only while the menu is visible and no text box is focused. Hotkeys and the menu key work while the menu is hidden. Set `KeyboardNav = false` to turn the navigation off.

| Keys | Action |
|---|---|
| Ctrl+Tab / Ctrl+Shift+Tab | Next / previous tab, in sidebar order (including category tabs) |
| Up / Down | Move the focus ring through rows (Left, Center, Right column, top to bottom; folded sections and rows hidden by search are skipped) |
| Enter / Space | Toggle, press a button, rebind a keybind, open or close a dropdown, focus a textbox, open a color picker |
| Left / Right | Slider - / + one increment (Shift = x10); previous / next option for segmented and single dropdowns |
| Escape | Close the open dropdown or color picker, else clear the search, else clear the focus |
| Ctrl+K / Cmd+K | Focus the search box |

While a row is focused, Space, Enter and the arrow keys are held back from the game so the character does not jump or move.

## Mobile

Mobile mode is on when the device has touch and no keyboard, or when `Mobile = true`.

- The window scales to fit the screen (0.55 to 1) and updates when the screen size changes. When it is narrower than about 820 px, the columns stack into one and the sidebar shrinks to icons. Tap the logo to expand or collapse it.
- Window, keybind list, sliders and the color picker can all be dragged with touch.
- Rows are at least 44 px tall, and toggles and sliders have bigger hit areas.
- The logo button that opens and closes the menu can be dragged. It keeps its position for the session.
- Mobile buttons: a draggable panel with one button per toggle hotkey and keybind. Tap to toggle; hold-mode keybinds stay active while your finger is down. It is shown by default on touch devices and can be turned off from the Keybinds tab.
- The Ctrl K hint is hidden.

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

`Type` is `"success"`, `"warning"`, `"error"` or `"info"`. Cards use a frost-glass look: they stack bottom-right (newest at the bottom), slide up and fade in, show a type icon (snowflake, check, alert, x), the title and content, and a thin accent line that drains over `Duration`. Click or tap a card to dismiss it.

Without `Progress`, the line counts down and the corner shows the seconds left. With `Progress` (0 to 1, or 0 to 100) it shows a percentage, and you update it while the work runs:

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
- The window scales down to fit small screens. See Mobile.
- Text uses Montserrat, which is built into Roblox.
- Icons are Lucide (ISC licence). See Icons for the built-in names.

## Theme

Two palettes ship in `Aperture.Themes`: `Frostbite` (default) and `Mono`. Pick one with the `Theme` window option. Colors live in `Aperture.Theme`; override any of its colors before calling `CreateWindow`, for example `Aperture.Theme[key] = Color3.fromRGB(...)`; check `Source.lua` for the key names.
