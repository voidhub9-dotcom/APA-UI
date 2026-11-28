-- Aperture UI
-- local Aperture = loadstring(game:HttpGet("https://raw.githubusercontent.com/voidhub9-dotcom/APA-UI/main/Source.lua"))()

local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")
local HttpService = game:GetService("HttpService")
local RunService = game:GetService("RunService")
local ContextActionService = game:GetService("ContextActionService")

local LocalPlayer = Players.LocalPlayer

local Library = {
    Version = "2.5.0",
    Flags = {},
    Options = {},
    Windows = {},
}

local WHITE = Color3.new(1, 1, 1)

local function RGB(hex)
    return Color3.fromRGB(tonumber(hex:sub(1, 2), 16), tonumber(hex:sub(3, 4), 16), tonumber(hex:sub(5, 6), 16))
end

local Frostbite = {
    Background   = RGB("070b12"),
    Sidebar      = RGB("0a111b"),
    Card         = RGB("0e1622"),
    CardHeader   = RGB("0e1622"),
    Row          = RGB("131d2b"),
    Field        = RGB("131d2b"),
    Stage        = RGB("080d15"),
    Stroke                  = Color3.fromRGB(190, 225, 255),
    StrokeTransparency      = 0.90,
    InputStrokeTransparency = 0.88,
    SidebarLineTransparency = 0.92,
    Line         = RGB("162130"),
    Line2        = RGB("1e2c3e"),
    Text         = RGB("e9f3ff"),
    SubText      = RGB("b4c6d8"),
    Muted        = RGB("8ea3b8"),
    Dim          = RGB("4f6276"),
    Accent       = RGB("bfe3ff"),
    Accent2      = RGB("6fb8ff"),
    AccentEnd    = RGB("6fb8ff"),
    Knob         = RGB("06101c"),
    KnobOff      = RGB("7d90a4"),
    ToggleOffTransparency = 0.92,
    ToggleOff    = RGB("162130"),
    Track        = RGB("1a2636"),
    SliderStart  = RGB("6fb8ff"),
    SliderEnd    = RGB("bfe3ff"),
    Selected     = RGB("182434"),
    SelectedLine = RGB("223246"),
    Yellow       = RGB("f2c46d"),
    BadgeBg      = RGB("182434"),
    BadgeLine    = RGB("243448"),
    Success      = RGB("bfe3ff"),
    Warning      = RGB("f2c46d"),
    Error        = RGB("ff6b7a"),
    Info         = RGB("bfe3ff"),
    Festive      = RGB("d7263d"),
}

local Mono = {
    Background   = Color3.fromRGB(9, 9, 9),
    Sidebar      = Color3.fromRGB(15, 15, 16),
    Card         = Color3.fromRGB(19, 19, 20),
    CardHeader   = Color3.fromRGB(19, 19, 20),
    Row          = Color3.fromRGB(25, 25, 27),
    Field        = Color3.fromRGB(25, 25, 27),
    Stage        = Color3.fromRGB(10, 10, 10),
    Stroke                  = WHITE,
    StrokeTransparency      = 0.93,
    InputStrokeTransparency = 0.90,
    SidebarLineTransparency = 0.94,
    Line         = Color3.fromRGB(30, 30, 32),
    Line2        = Color3.fromRGB(38, 38, 41),
    Text         = Color3.fromRGB(232, 232, 234),
    SubText      = Color3.fromRGB(176, 176, 181),
    Muted        = Color3.fromRGB(138, 138, 143),
    Dim          = Color3.fromRGB(78, 78, 84),
    Accent       = WHITE,
    AccentEnd    = Color3.fromRGB(189, 189, 189),
    Knob         = Color3.fromRGB(10, 10, 10),
    KnobOff      = Color3.fromRGB(154, 154, 154),
    ToggleOffTransparency = 0.92,
    ToggleOff    = Color3.fromRGB(33, 33, 35),
    Track        = Color3.fromRGB(35, 35, 37),
    SliderStart  = Color3.fromRGB(154, 154, 154),
    SliderEnd    = WHITE,
    Selected     = Color3.fromRGB(34, 34, 36),
    SelectedLine = Color3.fromRGB(44, 44, 47),
    Yellow       = Color3.fromRGB(214, 200, 160),
    BadgeBg      = Color3.fromRGB(34, 34, 36),
    BadgeLine    = Color3.fromRGB(48, 48, 51),
    Success      = Color3.fromRGB(150, 200, 170),
    Warning      = Color3.fromRGB(214, 192, 140),
    Error        = Color3.fromRGB(214, 140, 140),
    Info         = WHITE,
    Accent2      = Color3.fromRGB(189, 189, 189),
}

local Theme = {}
for k, v in pairs(Frostbite) do Theme[k] = v end
Library.Theme = Theme
Library.Themes = { Frostbite = Frostbite, Mono = Mono }
Library.ThemeName = "Frostbite"

local function ApplyTheme(name)
    local target = Library.Themes[name]
    local current = Library.Themes[Library.ThemeName] or {}
    if not target or name == Library.ThemeName then return end
    for k in pairs(current) do
        if Theme[k] == current[k] then Theme[k] = target[k] end
    end
    for k, v in pairs(target) do
        if Theme[k] == nil then Theme[k] = v end
    end
    Library.ThemeName = name
end

local FONT_FAMILY = "rbxasset://fonts/families/GothamSSm.json"
local MONO_FAMILY = "rbxasset://fonts/families/RobotoMono.json"

local function F(weight)
    return Font.new(FONT_FAMILY, weight or Enum.FontWeight.Medium, Enum.FontStyle.Normal)
end
local W_MED = Enum.FontWeight.Medium
local W_SEMI = Enum.FontWeight.SemiBold
local W_BOLD = Enum.FontWeight.Bold
local W_XBOLD = Enum.FontWeight.ExtraBold

-- table entry = sprite { assetId, offsetX, offsetY } (48px cell); number = standalone asset id
local Icons = {
    ["home"] = { 16898613509, 820, 147 },
    ["swords"] = { 16898613777, 967, 759 },
    ["wind"] = { 16898613869, 820, 857 },
    ["bell"] = { 16898612819, 820, 257 },
    ["settings"] = { 16898613777, 771, 257 },
    ["sliders-horizontal"] = { 16898613777, 820, 355 },
    ["zap"] = { 16898613869, 918, 906 },
    ["scan-eye"] = { 16898613699, 869, 759 },
    ["shield"] = { 16898613777, 869, 0 },
    ["chevron-down"] = { 16898612819, 196, 918 },
    ["chevron-right"] = { 16898612819, 869, 759 },
    ["circle-check"] = { 16898612819, 869, 955 },
    ["circle-x"] = { 16898613044, 820, 306 },
    ["triangle-alert"] = { 16898613869, 967, 0 },
    ["save"] = { 16898613699, 918, 453 },
    ["folder"] = { 16898613353, 404, 967 },
    ["palette"] = { 16898613613, 453, 918 },
    ["gauge"] = { 16898613353, 771, 955 },
    ["activity"] = { 16898612629, 514, 771 },
    ["mouse-pointer-2"] = { 16898613613, 820, 661 },
    ["users"] = { 16898613869, 967, 98 },
    ["crown"] = { 16898613044, 404, 918 },
    ["gamepad-2"] = { 16898613353, 710, 967 },
    ["copy"] = { 16898613044, 918, 612 },
    ["log-out"] = { 16898613509, 820, 955 },
    ["list"] = { 16898613509, 869, 808 },
    ["crosshair"] = 10709818534,
    ["flame"] = 10723376114,
    ["eye"] = 10723346959,
    ["bomb"] = 10709781460,
    ["user"] = 10747373176,
    ["layoutgrid"] = 10723424838,
    ["layout-grid"] = 10723424838,
    ["slidershorizontal"] = 10734963191,
    ["search"] = 10734943674,
    ["x"] = 10747384394,
    ["minus"] = 10734896206,
    ["snowflake"] = 10734964600,
    ["target"] = 10734977012,
    ["info"] = 10723415903,
    ["settings2"] = 10734950020,
    ["settings-2"] = 10734950020,
    ["chevrondown"] = 10709790948,
    ["check"] = 10709790644,
    ["alertcircle"] = 10709752996,
    ["alerttriangle"] = 10709753149,
    ["xcircle"] = 10747383819,
    ["checkcircle"] = 10709790387,
    ["keyboard"] = 10723416765,
}
Library.Icons = Icons

local WINDOW_W, WINDOW_H = 1180, 720
local TOPBAR_H, STATUS_H, SIDEBAR_W = 88, 46, 248

local function New(class, props, children)
    local obj = Instance.new(class)
    if props then
        for k, v in pairs(props) do
            if k ~= "Parent" then
                obj[k] = v
            end
        end
    end
    if children then
        for _, child in ipairs(children) do
            child.Parent = obj
        end
    end
    if props and props.Parent then
        obj.Parent = props.Parent
    end
    return obj
end

local function Corner(radius)
    return New("UICorner", { CornerRadius = UDim.new(0, radius) })
end

local function Stroke(color, thickness, transparency)
    return New("UIStroke", {
        Color = color,
        Thickness = thickness or 1,
        Transparency = transparency or 0,
        ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
    })
end

local function CardStroke()
    return Stroke(Theme.Stroke, 1, Theme.StrokeTransparency)
end

local function InputStroke()
    return Stroke(Theme.Stroke, 1, Theme.InputStrokeTransparency)
end

local function Padding(top, bottom, left, right)
    return New("UIPadding", {
        PaddingTop = UDim.new(0, top or 0),
        PaddingBottom = UDim.new(0, bottom or 0),
        PaddingLeft = UDim.new(0, left or 0),
        PaddingRight = UDim.new(0, right or 0),
    })
end

local function List(direction, spacing, hAlign, vAlign)
    return New("UIListLayout", {
        FillDirection = direction or Enum.FillDirection.Vertical,
        Padding = UDim.new(0, spacing or 0),
        SortOrder = Enum.SortOrder.LayoutOrder,
        HorizontalAlignment = hAlign or Enum.HorizontalAlignment.Left,
        VerticalAlignment = vAlign or Enum.VerticalAlignment.Top,
    })
end

local function Label(props, children)
    local base = {
        BackgroundTransparency = 1,
        FontFace = F(W_MED),
        TextColor3 = Theme.Text,
        TextSize = 13,
        TextXAlignment = Enum.TextXAlignment.Left,
        TextYAlignment = Enum.TextYAlignment.Center,
        Text = "",
    }
    for k, v in pairs(props) do
        base[k] = v
    end
    return New("TextLabel", base, children)
end

local function Tween(obj, time, props, style, direction)
    local tween = TweenService:Create(
        obj,
        TweenInfo.new(time, style or Enum.EasingStyle.Quint, direction or Enum.EasingDirection.Out),
        props
    )
    tween:Play()
    return tween
end

local function Clamp(v, a, b)
    if v < a then return a end
    if v > b then return b end
    return v
end

local function Round(v, step)
    if not step or step <= 0 then
        return v
    end
    return math.floor(v / step + 0.5) * step
end

local function Decimals(step)
    if not step or step >= 1 then
        return 0
    end
    local s = tostring(step)
    local dot = string.find(s, "%.")
    if not dot then
        return 0
    end
    return #s - dot
end

local function FormatNumber(v, step)
    local d = Decimals(step)
    if d == 0 then
        return tostring(math.floor(v + 0.5))
    end
    return string.format("%." .. d .. "f", v)
end

local function KeyName(key)
    if key == nil then
        return "None"
    end
    if typeof(key) == "EnumItem" then
        return key.Name
    end
    return tostring(key)
end

local function PrettyKey(key)
    local name = KeyName(key)
    local map = {
        LeftAlt = "LeftAlt", RightAlt = "RightAlt",
        LeftShift = "LeftShift", RightShift = "RIGHT SHIFT",
        LeftControl = "LeftCtrl", RightControl = "RIGHT CTRL",
        MouseButton1 = "MB1", MouseButton2 = "MB2", MouseButton3 = "MB3",
    }
    return map[name] or name
end

local function ApplyIcon(img, image)
    local data = Icons[image]
    if data == nil and type(image) == "string" then
        data = Icons[string.lower(image)]
    end
    img.ImageRectOffset = Vector2.zero
    img.ImageRectSize = Vector2.zero
    if type(data) == "table" then
        img.Image = "rbxassetid://" .. tostring(data[1])
        img.ImageRectOffset = Vector2.new(data[2], data[3])
        img.ImageRectSize = Vector2.new(48, 48)
    elseif type(data) == "number" then
        img.Image = "rbxassetid://" .. tostring(data)
    elseif type(image) == "number" or (type(image) == "string" and string.match(image, "^%d+$")) then
        img.Image = "rbxassetid://" .. tostring(image)
    else
        img.Image = tostring(image or "")
    end
end

local function Icon(parent, image, size, color)
    local img = New("ImageLabel", {
        Name = "Icon",
        BackgroundTransparency = 1,
        ImageColor3 = color or Theme.SubText,
        Size = UDim2.fromOffset(size, size),
        ScaleType = Enum.ScaleType.Fit,
    })
    ApplyIcon(img, image)
    img.Parent = parent
    return img
end

local function Chevron(parent, size, color)
    local c = Icon(parent, "chevrondown", size + 2, color)
    c.Name = "Chevron"
    return c
end

local function Cross(parent, size, color)
    local c = Icon(parent, "x", math.floor(size * 1.6 + 0.5), color)
    c.Name = "Cross"
    return c
end

local function Check(parent, size, color)
    local c = Icon(parent, "check", math.floor(size * 1.4 + 0.5), color)
    c.Name = "Check"
    return c
end

local function GuiParent()
    local ok, hui = pcall(function()
        return gethui()
    end)
    if ok and typeof(hui) == "Instance" then
        return hui
    end
    local okCore, core = pcall(function()
        return game:GetService("CoreGui")
    end)
    if okCore and core then
        return core
    end
    return LocalPlayer:WaitForChild("PlayerGui")
end

local function SafeParent(gui)
    local target = GuiParent()
    local ok = pcall(function()
        gui.Parent = target
    end)
    if not ok or gui.Parent == nil then
        gui.Parent = LocalPlayer:WaitForChild("PlayerGui")
    end
end

local function IsPointerDown(input)
    return input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch
end

-- touch InputObjects persist for the whole touch, so moves are matched by identity
local function IsDragMove(input, startObj)
    if startObj == nil then return false end
    if input.UserInputType == Enum.UserInputType.MouseMovement then
        return startObj.UserInputType == Enum.UserInputType.MouseButton1
    end
    return input.UserInputType == Enum.UserInputType.Touch and input == startObj
end

local function Draggable(handle, target, onDrag)
    local dragging, startPos, startInput, startObj = false, nil, nil, nil
    local conns = {}
    table.insert(conns, handle.InputBegan:Connect(function(input)
        if IsPointerDown(input) then
            dragging = true
            startObj = input
            startInput = input.Position
            startPos = target.Position
            local endConn
            endConn = input.Changed:Connect(function()
                if input.UserInputState == Enum.UserInputState.End then
                    dragging = false
                    startObj = nil
                    endConn:Disconnect()
                end
            end)
        end
    end))
    table.insert(conns, UserInputService.InputChanged:Connect(function(input)
        if not dragging or not IsDragMove(input, startObj) then
            return
        end
        local delta = input.Position - startInput
        target.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y)
        if onDrag then
            onDrag(delta)
        end
    end))
    return conns
end

local function ParseKey(v)
    if typeof(v) == "EnumItem" then
        return v
    end
    if type(v) ~= "string" or v == "" or v == "None" then
        return nil
    end
    local ok, key = pcall(function() return Enum.KeyCode[v] end)
    if ok and key then
        return key
    end
    local ok2, uit = pcall(function() return Enum.UserInputType[v] end)
    return (ok2 and uit) or nil
end

local function KeyMatches(key, input)
    if key == nil then return false end
    if key.EnumType == Enum.KeyCode then
        return input.KeyCode == key
    end
    return input.UserInputType == key
end

local function ToHex(c)
    return string.format("#%02X%02X%02X", math.floor(c.R * 255 + 0.5), math.floor(c.G * 255 + 0.5), math.floor(c.B * 255 + 0.5))
end

local function ParseColor(v)
    if typeof(v) == "Color3" then return v end
    if type(v) == "string" then
        local r, g, b = string.match(v, "^#?(%x%x)(%x%x)(%x%x)$")
        if r then return Color3.fromRGB(tonumber(r, 16), tonumber(g, 16), tonumber(b, 16)) end
    elseif type(v) == "table" and v.R then
        return Color3.new(tonumber(v.R) or 0, tonumber(v.G) or 0, tonumber(v.B) or 0)
    end
    return nil
end

local function SessionStore()
    local ok, env = pcall(function() return getgenv() end)
    if ok and type(env) == "table" then return env end
    if type(shared) == "table" then return shared end
    return _G
end

local function SavedPos(key)
    local store = SessionStore().__APERTURE_POS
    local p = store and store[key]
    if p then return UDim2.new(p[1], p[2], p[3], p[4]) end
    return nil
end

local function SavePos(key, pos)
    local env = SessionStore()
    env.__APERTURE_POS = env.__APERTURE_POS or {}
    env.__APERTURE_POS[key] = { pos.X.Scale, pos.X.Offset, pos.Y.Scale, pos.Y.Offset }
end

local function CtrlDown()
    return UserInputService:IsKeyDown(Enum.KeyCode.LeftControl) or UserInputService:IsKeyDown(Enum.KeyCode.RightControl)
        or UserInputService:IsKeyDown(Enum.KeyCode.LeftMeta) or UserInputService:IsKeyDown(Enum.KeyCode.RightMeta)
end

local function ShiftDown()
    return UserInputService:IsKeyDown(Enum.KeyCode.LeftShift) or UserInputService:IsKeyDown(Enum.KeyCode.RightShift)
end

local function RemoveLeftovers()
    local roots = {}
    pcall(function() table.insert(roots, gethui()) end)
    pcall(function() table.insert(roots, game:GetService("CoreGui")) end)
    pcall(function() table.insert(roots, LocalPlayer:FindFirstChildOfClass("PlayerGui")) end)
    for _, root in ipairs(roots) do
        pcall(function()
            for _, child in ipairs(root:GetChildren()) do
                if child:IsA("ScreenGui") and string.sub(child.Name, 1, 9) == "Aperture_" then
                    pcall(function() child:Destroy() end)
                end
            end
        end)
    end
end

local FlagListeners = {}

local function SetFlag(flag, value)
    Library.Flags[flag] = value
    local list = FlagListeners[flag]
    if list then
        for _, fn in ipairs(list) do
            task.spawn(pcall, fn, value)
        end
    end
end

local function ListenFlag(flag, fn)
    FlagListeners[flag] = FlagListeners[flag] or {}
    table.insert(FlagListeners[flag], fn)
    return function()
        local list = FlagListeners[flag]
        if not list then return end
        local i = table.find(list, fn)
        if i then table.remove(list, i) end
    end
end

local function Truthy(v)
    return v ~= nil and v ~= false and v ~= 0 and v ~= "" and v ~= "None"
end

local function FormatClock(seconds)
    seconds = math.max(0, math.floor(seconds))
    return string.format("%02d:%02d:%02d", math.floor(seconds / 3600), math.floor(seconds / 60) % 60, seconds % 60)
end

function Library:CreateWindow(opts)
    opts = opts or {}
    if type(opts.Theme) == "string" then ApplyTheme(opts.Theme) end
    local env = SessionStore()
    local previous = env.__APERTURE_WINDOW
    if type(previous) == "table" and previous.Destroy then
        pcall(function() previous:Destroy() end)
    end
    env.__APERTURE_WINDOW = nil
    RemoveLeftovers()

    local IsMobile = opts.Mobile
    if IsMobile == nil then
        IsMobile = UserInputService.TouchEnabled and not UserInputService.KeyboardEnabled
    end
    IsMobile = IsMobile == true

    local Window = {
        Tabs = {},
        Categories = {},
        Elements = {},
        Connections = {},
        Cleanups = {},
        Statuses = {},
        Alive = true,
        Visible = true,
        ToggleKey = opts.ToggleKey or Enum.KeyCode.RightShift,
        ConfigFolder = opts.ConfigFolder or "Aperture",
        ActiveTab = nil,
        IsMobile = IsMobile,
        Narrow = false,
        SidebarExpanded = false,
        KeyboardNav = opts.KeyboardNav ~= false,
        Binds = {},
        DefaultToggleKey = opts.ToggleKey or Enum.KeyCode.RightShift,
    }
    table.insert(Library.Windows, Window)
    env.__APERTURE_WINDOW = Window

    local function Connect(signal, fn)
        local c = signal:Connect(fn)
        table.insert(Window.Connections, c)
        return c
    end

    local function OnFlag(flag, fn)
        table.insert(Window.Cleanups, ListenFlag(flag, fn))
    end

    local Gui = New("ScreenGui", {
        Name = "Aperture_" .. HttpService:GenerateGUID(false):sub(1, 8),
        ResetOnSpawn = false,
        IgnoreGuiInset = true,
        ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
        DisplayOrder = 999,
    })
    pcall(function()
        if syn and syn.protect_gui then
            syn.protect_gui(Gui)
        end
    end)
    SafeParent(Gui)
    Window.Gui = Gui

    local Main = New("Frame", {
        Name = "Main",
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.fromScale(0.5, 0.5),
        Size = UDim2.fromOffset(WINDOW_W, WINDOW_H),
        BackgroundColor3 = Theme.Background,
        BorderSizePixel = 0,
        Parent = Gui,
    }, { Corner(18), CardStroke() })
    Window.Main = Main

    local Backdrop = New("Frame", {
        Name = "Backdrop",
        BackgroundTransparency = 1,
        ClipsDescendants = true,
        Active = false,
        Position = UDim2.fromOffset(4, 4),
        Size = UDim2.new(1, -8, 1, -8),
        ZIndex = 1,
        Parent = Main,
    })
    New("Frame", {
        Name = "Glow",
        BackgroundColor3 = Theme.Accent2 or Theme.Accent,
        BackgroundTransparency = 0.92,
        BorderSizePixel = 0,
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.new(1, -60, 0, 40),
        Size = UDim2.fromOffset(620, 620),
        Parent = Backdrop,
    }, {
        Corner(310),
        New("UIGradient", {
            Rotation = 135,
            Transparency = NumberSequence.new({
                NumberSequenceKeypoint.new(0, 0.2),
                NumberSequenceKeypoint.new(0.45, 0.75),
                NumberSequenceKeypoint.new(0.7, 1),
                NumberSequenceKeypoint.new(1, 1),
            }),
        }),
    })

    local snowOn = opts.Snow
    if snowOn == nil then snowOn = Library.ThemeName == "Frostbite" end
    Window.Snow = snowOn == true
    local SnowLayer = New("Frame", {
        Name = "Snow",
        BackgroundTransparency = 1,
        Active = false,
        Size = UDim2.fromScale(1, 1),
        Visible = Window.Snow,
        Parent = Backdrop,
    })
    local flakes = {}
    for i = 1, 40 do
        local size = math.random(2, 4)
        local f = {
            X = math.random(),
            Y = math.random() * WINDOW_H,
            Speed = 10 + math.random() * 18,
            Sway = 3 + math.random() * 9,
            Freq = 0.4 + math.random() * 0.8,
            Phase = math.random() * math.pi * 2,
        }
        f.Frame = New("Frame", {
            BackgroundColor3 = WHITE,
            BackgroundTransparency = 0.3 + math.random() * 0.3,
            BorderSizePixel = 0,
            Active = false,
            Size = UDim2.fromOffset(size, size),
            Parent = SnowLayer,
        }, { Corner(size) })
        flakes[i] = f
    end
    local snowClock = 0
    local SnowConn
    local function StepSnow(dt)
        if not Window.Visible then return end
        snowClock = snowClock + dt
        local ui = Main:FindFirstChildOfClass("UIScale")
        local h = SnowLayer.AbsoluteSize.Y / math.max(ui and ui.Scale or 1, 0.01)
        if h <= 0 then h = WINDOW_H end
        for _, f in ipairs(flakes) do
            f.Y = f.Y + f.Speed * dt
            if f.Y > h + 6 then
                f.Y = -6
                f.X = math.random()
            end
            f.Frame.Position = UDim2.new(f.X, math.sin(snowClock * f.Freq + f.Phase) * f.Sway, 0, f.Y)
        end
    end
    function Window:SetSnow(on)
        Window.Snow = on == true
        SnowLayer.Visible = Window.Snow
        if Window.Snow and not SnowConn then
            SnowConn = RunService.Heartbeat:Connect(StepSnow)
            table.insert(Window.Connections, SnowConn)
        elseif not Window.Snow and SnowConn then
            SnowConn:Disconnect()
            SnowConn = nil
        end
    end

    local Scale = New("UIScale", { Scale = 1, Parent = Main })
    local function ComputeLayout()
        local cam = workspace.CurrentCamera
        local vp = cam and cam.ViewportSize or Vector2.new(1920, 1080)
        local s = Clamp(math.min(1, (vp.X - 24) / WINDOW_W, (vp.Y - 24) / WINDOW_H), 0.55, 1)
        local w = math.min(WINDOW_W, (vp.X - 24) / s)
        local h = math.min(WINDOW_H, (vp.Y - 24) / s)
        return s, w, h, w < 820
    end
    local function TargetScale()
        return (ComputeLayout())
    end
    Scale.Scale = TargetScale()
    Window:SetSnow(Window.Snow)

    local logoImage = opts.Logo or "rbxassetid://127358317472442"
    if type(logoImage) == "string" and logoImage:match("^https?://") then
        local url = logoImage
        logoImage = "rbxassetid://127358317472442"
        pcall(function()
            local folder = opts.ConfigFolder or "Aperture"
            if isfolder and not isfolder(folder) and makefolder then makefolder(folder) end
            local path = folder .. "/logo_" .. (url:match("([%w_%-]+)%.%w+$") or "custom") .. ".png"
            if not (isfile and isfile(path)) then
                writefile(path, game:HttpGet(url))
            end
            local asset = (getcustomasset or getsynasset)(path)
            if asset then logoImage = asset end
        end)
    elseif type(logoImage) == "number" then
        logoImage = "rbxassetid://" .. logoImage
    end
    local logoCrop = opts.LogoCrop
    if logoCrop == nil and not opts.Logo then
        logoCrop = { X = 0.505, Y = 0.383, Zoom = 2.33, Aspect = 420 / 235 }
    end

    local function LogoMark(parent, radius)
        local group = New("CanvasGroup", {
            Name = "LogoMark",
            BackgroundColor3 = Color3.fromRGB(6, 6, 7),
            BorderSizePixel = 0,
            Size = UDim2.fromScale(1, 1),
            ZIndex = 2,
            Parent = parent,
        }, { Corner(radius) })
        if logoCrop then
            local zoom = logoCrop.Zoom or 1
            New("ImageLabel", {
                BackgroundTransparency = 1,
                Image = logoImage,
                ScaleType = Enum.ScaleType.Stretch,
                AnchorPoint = Vector2.new(logoCrop.X or 0.5, logoCrop.Y or 0.5),
                Position = UDim2.fromScale(0.5, 0.5),
                Size = UDim2.fromScale(zoom, zoom / (logoCrop.Aspect or 1)),
                ZIndex = 2,
                Parent = group,
            })
        else
            New("ImageLabel", {
                BackgroundTransparency = 1,
                Image = logoImage,
                ScaleType = Enum.ScaleType.Crop,
                Size = UDim2.fromScale(1, 1),
                ZIndex = 2,
                Parent = group,
            })
        end
        New("UIGradient", {
            Rotation = 90,
            Transparency = NumberSequence.new({
                NumberSequenceKeypoint.new(0, 0),
                NumberSequenceKeypoint.new(0.7, 0),
                NumberSequenceKeypoint.new(1, 0.15),
            }),
            Parent = group,
        })
        return group
    end

    local Sidebar = New("Frame", {
        Name = "Sidebar",
        BackgroundColor3 = Theme.Sidebar,
        BorderSizePixel = 0,
        Size = UDim2.new(0, SIDEBAR_W, 1, 0),
        Parent = Main,
    }, { Corner(18) })
    New("Frame", {
        BackgroundColor3 = Theme.Sidebar,
        BorderSizePixel = 0,
        Position = UDim2.new(1, -18, 0, 0),
        Size = UDim2.new(0, 18, 1, 0),
        Parent = Sidebar,
    })
    New("Frame", {
        Name = "Border",
        BackgroundColor3 = WHITE,
        BackgroundTransparency = Theme.SidebarLineTransparency,
        BorderSizePixel = 0,
        Position = UDim2.new(1, -1, 0, 0),
        Size = UDim2.new(0, 1, 1, 0),
        ZIndex = 2,
        Parent = Sidebar,
    })

    local Brand = New("Frame", {
        Name = "Brand",
        BackgroundTransparency = 1,
        Position = UDim2.fromOffset(18, 20),
        Size = UDim2.new(1, -36, 0, 40),
        Parent = Sidebar,
    })
    local SidebarFull = {}
    local LogoButton = New("ImageButton", {
        Name = "Logo",
        AutoButtonColor = false,
        BackgroundTransparency = 1,
        Image = "",
        Size = UDim2.fromOffset(40, 40),
        Parent = Brand,
    })
    LogoMark(LogoButton, 10)
    New("Frame", { BackgroundTransparency = 1, Size = UDim2.fromScale(1, 1), ZIndex = 3, Parent = LogoButton }, { Corner(10), CardStroke() })
    if Theme.Festive then
        New("Frame", {
            BackgroundColor3 = Theme.Festive,
            AnchorPoint = Vector2.new(0.5, 0.5),
            Position = UDim2.new(1, -3, 0, 3),
            Size = UDim2.fromOffset(7, 7),
            ZIndex = 4,
            Parent = LogoButton,
        }, { Corner(4), Stroke(Theme.Sidebar, 2, 0) })
    end
    SidebarFull[#SidebarFull + 1] = Label({
        Text = string.upper(opts.Title or "APERTURE"),
        FontFace = F(W_XBOLD),
        TextSize = 16,
        Position = UDim2.fromOffset(52, 2),
        Size = UDim2.new(1, -52, 0, 20),
        TextTruncate = Enum.TextTruncate.AtEnd,
        Parent = Brand,
    })
    local versionText = opts.Version or "v2.4 · build"
    if opts.Credit then
        versionText = versionText .. "  ·  " .. opts.Credit
    end
    SidebarFull[#SidebarFull + 1] = Label({
        Text = versionText,
        TextSize = 11,
        FontFace = F(W_MED),
        TextColor3 = Theme.Muted,
        Position = UDim2.fromOffset(52, 22),
        Size = UDim2.new(1, -52, 0, 16),
        TextTruncate = Enum.TextTruncate.AtEnd,
        Parent = Brand,
    })

    local gameName = opts.GameName
    if not gameName then
        local ok, info = pcall(function()
            return game:GetService("MarketplaceService"):GetProductInfo(game.PlaceId)
        end)
        gameName = (ok and info and info.Name) or "Roblox"
    end
    local executorName = opts.Executor
    if not executorName then
        local ok, name = pcall(function()
            if type(identifyexecutor) == "function" then
                return identifyexecutor()
            elseif type(getexecutorname) == "function" then
                return getexecutorname()
            end
            return nil
        end)
        executorName = (ok and type(name) == "string" and name ~= "") and name or "Unknown"
    end

    local NowPlaying = New("Frame", {
        Name = "NowPlaying",
        BackgroundColor3 = Theme.Card,
        Position = UDim2.fromOffset(16, 78),
        Size = UDim2.new(1, -32, 0, 96),
        Parent = Sidebar,
    }, { Corner(12), CardStroke() })
    table.insert(SidebarFull, NowPlaying)
    New("ImageLabel", {
        BackgroundColor3 = Theme.Row,
        Image = opts.GameIcon or ("rbxthumb://type=GameIcon&id=" .. tostring(game.GameId) .. "&w=150&h=150"),
        Position = UDim2.fromOffset(12, 12),
        Size = UDim2.fromOffset(36, 36),
        Parent = NowPlaying,
    }, { Corner(9) })
    Label({
        Text = "NOW PLAYING",
        FontFace = F(W_BOLD),
        TextSize = 9,
        TextColor3 = Theme.Dim,
        Position = UDim2.fromOffset(58, 13),
        Size = UDim2.new(1, -66, 0, 12),
        Parent = NowPlaying,
    })
    Label({
        Text = gameName,
        FontFace = F(W_BOLD),
        TextSize = 13,
        Position = UDim2.fromOffset(58, 27),
        Size = UDim2.new(1, -66, 0, 18),
        TextTruncate = Enum.TextTruncate.AtEnd,
        Parent = NowPlaying,
    })
    local ChipRow = New("Frame", {
        BackgroundTransparency = 1,
        Position = UDim2.fromOffset(12, 60),
        Size = UDim2.new(1, -24, 0, 22),
        ClipsDescendants = true,
        Parent = NowPlaying,
    }, { List(Enum.FillDirection.Horizontal, 5, nil, Enum.VerticalAlignment.Center) })
    local function InfoChip(order, text, withDot)
        local chip = New("Frame", {
            BackgroundColor3 = WHITE,
            BackgroundTransparency = 0.94,
            Size = UDim2.fromOffset(0, 22),
            AutomaticSize = Enum.AutomaticSize.X,
            LayoutOrder = order,
            Parent = ChipRow,
        }, { Corner(6), Padding(0, 0, 7, 7), List(Enum.FillDirection.Horizontal, 5, nil, Enum.VerticalAlignment.Center) })
        local dot
        if withDot then
            dot = New("Frame", {
                BackgroundColor3 = WHITE,
                Size = UDim2.fromOffset(5, 5),
                LayoutOrder = 1,
                Parent = chip,
            }, { Corner(3) })
        end
        local t = Label({
            Text = text,
            FontFace = F(W_SEMI),
            TextSize = 10,
            TextColor3 = Theme.SubText,
            Size = UDim2.fromOffset(0, 22),
            AutomaticSize = Enum.AutomaticSize.X,
            LayoutOrder = 2,
            Parent = chip,
        })
        return t, dot
    end
    local function PlayerCountText()
        return tostring(#Players:GetPlayers()) .. "/" .. tostring(Players.MaxPlayers)
    end
    local PlayersChip = InfoChip(1, PlayerCountText(), false)
    InfoChip(2, executorName, false)
    local TimerChip, TimerDot = InfoChip(3, "00:00:00", true)
    local function RefreshPlayers()
        task.defer(function()
            if Window.Alive then PlayersChip.Text = PlayerCountText() end
        end)
    end
    Connect(Players.PlayerAdded, RefreshPlayers)
    Connect(Players.PlayerRemoving, RefreshPlayers)

    local sessionStart = os.clock()
    task.spawn(function()
        local blink = false
        while Window.Alive do
            TimerChip.Text = FormatClock(os.clock() - sessionStart)
            blink = not blink
            if TimerDot then
                TimerDot.BackgroundTransparency = blink and 0 or 0.5
            end
            task.wait(1)
        end
    end)

    SidebarFull[#SidebarFull + 1] = Label({
        Text = "FEATURES",
        FontFace = F(W_BOLD),
        TextSize = 10,
        TextColor3 = Theme.Dim,
        Position = UDim2.fromOffset(22, 190),
        Size = UDim2.new(1, -44, 0, 14),
        Parent = Sidebar,
    })
    local Nav = New("ScrollingFrame", {
        Name = "Nav",
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        Position = UDim2.fromOffset(12, 210),
        Size = UDim2.new(1, -20, 1, -296),
        CanvasSize = UDim2.new(),
        AutomaticCanvasSize = Enum.AutomaticSize.Y,
        ScrollBarThickness = 2,
        ScrollBarImageColor3 = Theme.Line2,
        ScrollingDirection = Enum.ScrollingDirection.Y,
        Parent = Sidebar,
    }, { List(Enum.FillDirection.Vertical, 2), Padding(0, 6, 0, 4) })

    local UserCard = New("Frame", {
        Name = "User",
        BackgroundColor3 = Theme.Card,
        Position = UDim2.new(0, 16, 1, -76),
        Size = UDim2.new(1, -32, 0, 60),
        Parent = Sidebar,
    }, { Corner(12), CardStroke() })
    table.insert(SidebarFull, UserCard)
    local Avatar = New("ImageLabel", {
        BackgroundColor3 = Theme.Row,
        Image = "rbxthumb://type=AvatarHeadShot&id=" .. tostring(LocalPlayer.UserId) .. "&w=150&h=150",
        Position = UDim2.fromOffset(12, 12),
        Size = UDim2.fromOffset(36, 36),
        Parent = UserCard,
    }, { Corner(18) })
    task.spawn(function()
        local ok, img = pcall(function()
            return Players:GetUserThumbnailAsync(LocalPlayer.UserId, Enum.ThumbnailType.HeadShot, Enum.ThumbnailSize.Size150x150)
        end)
        if ok and type(img) == "string" and Avatar.Parent then
            Avatar.Image = img
        end
    end)
    local displayName = LocalPlayer.DisplayName
    if opts.HideName ~= false then
        displayName = string.sub(displayName, 1, 1) .. string.rep("*", math.min(14, math.max(6, #displayName - 1)))
    end
    Label({
        Text = displayName,
        FontFace = F(W_BOLD),
        TextSize = 13,
        Position = UDim2.fromOffset(58, 12),
        Size = UDim2.new(1, -100, 0, 18),
        TextTruncate = Enum.TextTruncate.AtEnd,
        Parent = UserCard,
    })
    local badgeText = opts.Badge
    if badgeText == nil then badgeText = "Premium" end
    if badgeText == false then badgeText = "@" .. LocalPlayer.Name end
    if opts.HideName ~= false and opts.Badge == false then badgeText = "Member" end
    Label({
        Text = tostring(badgeText),
        FontFace = F(W_MED),
        TextSize = 11,
        TextColor3 = Theme.Muted,
        Position = UDim2.fromOffset(58, 30),
        Size = UDim2.new(1, -100, 0, 16),
        TextTruncate = Enum.TextTruncate.AtEnd,
        Parent = UserCard,
    })
    local SettingsBtn = New("TextButton", {
        AutoButtonColor = false,
        Text = "",
        AnchorPoint = Vector2.new(1, 0.5),
        Position = UDim2.new(1, -12, 0.5, 0),
        Size = UDim2.fromOffset(30, 30),
        BackgroundColor3 = Theme.Row,
        Parent = UserCard,
    }, { Corner(8), InputStroke() })
    local gear = Icon(SettingsBtn, "settings2", 15, Theme.Muted)
    gear.AnchorPoint = Vector2.new(0.5, 0.5)
    gear.Position = UDim2.fromScale(0.5, 0.5)
    Connect(SettingsBtn.MouseEnter, function() Tween(gear, 0.15, { ImageColor3 = Theme.Text }) end)
    Connect(SettingsBtn.MouseLeave, function() Tween(gear, 0.15, { ImageColor3 = Theme.Muted }) end)

    local Area = New("Frame", {
        Name = "Area",
        BackgroundTransparency = 1,
        Position = UDim2.fromOffset(SIDEBAR_W, 0),
        Size = UDim2.new(1, -SIDEBAR_W, 1, 0),
        Parent = Main,
    })
    local TopBar = New("Frame", {
        Name = "TopBar",
        BackgroundTransparency = 1,
        Size = UDim2.new(1, 0, 0, TOPBAR_H),
        Parent = Area,
    })
    local Breadcrumb = Label({
        Text = "Features",
        FontFace = F(W_MED),
        TextSize = 12,
        TextColor3 = Theme.Muted,
        Position = UDim2.fromOffset(28, 20),
        Size = UDim2.new(1, -440, 0, 16),
        TextTruncate = Enum.TextTruncate.AtEnd,
        Parent = TopBar,
    })
    local PageTitle = Label({
        Text = "",
        FontFace = F(W_BOLD),
        TextSize = 26,
        Position = UDim2.fromOffset(28, 38),
        Size = UDim2.new(1, -440, 0, 32),
        TextTruncate = Enum.TextTruncate.AtEnd,
        Parent = TopBar,
    })

    local function SquareButton(xOffset, iconName)
        local b = New("TextButton", {
            AutoButtonColor = false,
            Text = "",
            AnchorPoint = Vector2.new(1, 0.5),
            Position = UDim2.new(1, xOffset, 0.5, 0),
            Size = UDim2.fromOffset(38, 38),
            BackgroundColor3 = Theme.Row,
            Parent = TopBar,
        }, { Corner(10), InputStroke() })
        local img = Icon(b, iconName, 16, Theme.Muted)
        img.AnchorPoint = Vector2.new(0.5, 0.5)
        img.Position = UDim2.fromScale(0.5, 0.5)
        Connect(b.MouseEnter, function()
            Tween(b, 0.15, { BackgroundColor3 = Theme.Selected })
            Tween(img, 0.15, { ImageColor3 = Theme.Text })
        end)
        Connect(b.MouseLeave, function()
            Tween(b, 0.15, { BackgroundColor3 = Theme.Row })
            Tween(img, 0.15, { ImageColor3 = Theme.Muted })
        end)
        return b
    end
    local CloseBtn = SquareButton(-24, "x")
    local MinBtn = SquareButton(-70, "minus")

    local SearchBox = New("Frame", {
        Name = "Search",
        AnchorPoint = Vector2.new(1, 0.5),
        Position = UDim2.new(1, -118, 0.5, 0),
        Size = UDim2.fromOffset(250, 38),
        BackgroundColor3 = Theme.Row,
        Parent = TopBar,
    }, { Corner(10), InputStroke() })
    local lens = Icon(SearchBox, "search", 15, Theme.Muted)
    lens.AnchorPoint = Vector2.new(0, 0.5)
    lens.Position = UDim2.new(0, 13, 0.5, 0)
    local SearchInput = New("TextBox", {
        BackgroundTransparency = 1,
        ClearTextOnFocus = false,
        PlaceholderText = "Search features…",
        PlaceholderColor3 = Theme.Dim,
        Text = "",
        TextColor3 = Theme.Text,
        FontFace = F(W_MED),
        TextSize = 13,
        TextXAlignment = Enum.TextXAlignment.Left,
        TextTruncate = Enum.TextTruncate.AtEnd,
        Position = UDim2.fromOffset(36, 0),
        Size = UDim2.new(1, -96, 1, 0),
        Parent = SearchBox,
    })
    local HintChip = New("Frame", {
        Visible = not IsMobile,
        BackgroundColor3 = WHITE,
        BackgroundTransparency = 0.94,
        AnchorPoint = Vector2.new(1, 0.5),
        Position = UDim2.new(1, -9, 0.5, 0),
        Size = UDim2.fromOffset(0, 20),
        AutomaticSize = Enum.AutomaticSize.X,
        Parent = SearchBox,
    }, { Corner(5), Padding(0, 0, 6, 6) })
    Label({
        Text = "Ctrl K",
        FontFace = F(W_BOLD),
        TextSize = 10,
        TextColor3 = Theme.Muted,
        Size = UDim2.fromOffset(0, 20),
        AutomaticSize = Enum.AutomaticSize.X,
        Parent = HintChip,
    })

    local StatusStrip = New("Frame", {
        Name = "Status",
        BackgroundTransparency = 1,
        Position = UDim2.fromOffset(28, TOPBAR_H),
        Size = UDim2.new(1, -56, 0, 32),
        Visible = false,
        Parent = Area,
    }, { List(Enum.FillDirection.Horizontal, 8, nil, Enum.VerticalAlignment.Center) })

    local Body = New("CanvasGroup", {
        Name = "Body",
        BackgroundTransparency = 1,
        Position = UDim2.fromOffset(0, TOPBAR_H),
        Size = UDim2.new(1, 0, 1, -TOPBAR_H),
        Parent = Area,
    })
    local PAGES_X = 24
    local Pages = New("Frame", {
        Name = "Pages",
        BackgroundTransparency = 1,
        Position = UDim2.fromOffset(PAGES_X, 0),
        Size = UDim2.new(1, -PAGES_X * 2 + 4, 1, -8),
        Parent = Body,
    })
    local function BodyTop()
        return StatusStrip.Visible and (TOPBAR_H + STATUS_H) or TOPBAR_H
    end
    local function LayoutBody()
        local top = BodyTop()
        Body.Position = UDim2.fromOffset(0, top)
        Body.Size = UDim2.new(1, 0, 1, -top)
    end

    local COLLAPSED_W = 64
    local function ApplySidebar()
        local collapsed = Window.Narrow and not Window.SidebarExpanded
        local areaX = Window.Narrow and COLLAPSED_W or SIDEBAR_W
        Sidebar.Size = UDim2.new(0, collapsed and COLLAPSED_W or SIDEBAR_W, 1, 0)
        Sidebar.ZIndex = (Window.Narrow and not collapsed) and 10 or 1
        Area.Position = UDim2.fromOffset(areaX, 0)
        Area.Size = UDim2.new(1, -areaX, 1, 0)
        for _, inst in ipairs(SidebarFull) do
            inst.Visible = not collapsed
        end
        Nav.Position = collapsed and UDim2.fromOffset(10, 78) or UDim2.fromOffset(12, 210)
        Nav.Size = collapsed and UDim2.new(1, -16, 1, -88) or UDim2.new(1, -20, 1, -296)
        for _, tab in ipairs(Window.Tabs) do
            tab.Text.Visible = not collapsed or tab.IconImage == nil
            tab.CountChip.Visible = tab.CountShown == true and not collapsed
        end
        for _, cat in ipairs(Window.Categories) do
            cat.TextLabel.Visible = not collapsed or cat.IconImage == nil
            cat.Chev.Visible = not collapsed
            cat.Line.Visible = not collapsed
            cat.SubList.Position = UDim2.fromOffset(collapsed and 0 or 32, 0)
            cat.SubList.Size = UDim2.new(1, collapsed and 0 or -32, 0, 0)
        end
    end

    local function ApplyLayout()
        local s, w, h, narrow = ComputeLayout()
        Main.Size = UDim2.fromOffset(w, h)
        local changed = narrow ~= Window.Narrow
        Window.Narrow = narrow
        if not narrow then Window.SidebarExpanded = false end
        local searchW = narrow and 150 or 250
        SearchBox.Size = UDim2.fromOffset(searchW, 38)
        Breadcrumb.Size = UDim2.new(1, -(searchW + 190), 0, 16)
        PageTitle.Size = UDim2.new(1, -(searchW + 190), 0, 32)
        ApplySidebar()
        if changed or w ~= Window.LastLayoutW then
            Window.LastLayoutW = w
            for _, tab in ipairs(Window.Tabs) do
                if tab.Relayout then tab.Relayout() end
            end
        end
        if Window.Visible then
            Scale.Scale = s
        end
        if IsMobile then NotifyScale.Scale = math.max(0.8, s) end
    end

    function Window:SetSidebarExpanded(open)
        Window.SidebarExpanded = open == true
        ApplySidebar()
    end

    local Overlay = New("Frame", {
        Name = "Overlay",
        BackgroundTransparency = 1,
        Size = UDim2.fromScale(1, 1),
        Visible = false,
        Parent = Gui,
    })
    local OverlayCatcher = New("TextButton", {
        Text = "",
        BackgroundTransparency = 1,
        Size = UDim2.fromScale(1, 1),
        Parent = Overlay,
    })
    local NotifyHolder = New("Frame", {
        Name = "Notifications",
        BackgroundTransparency = 1,
        AnchorPoint = Vector2.new(1, 1),
        Position = UDim2.new(1, -16, 1, -16),
        Size = UDim2.new(0, 300, 1, -32),
        Parent = Gui,
    }, { List(Enum.FillDirection.Vertical, 10, Enum.HorizontalAlignment.Right, Enum.VerticalAlignment.Bottom) })
    local NotifyScale = New("UIScale", { Scale = IsMobile and math.max(0.8, TargetScale()) or 1, Parent = NotifyHolder })

    local FadeCover = New("Frame", {
        Name = "Fade",
        BackgroundColor3 = Theme.Background,
        BackgroundTransparency = 0,
        Size = UDim2.fromScale(1, 1),
        ZIndex = 50,
        Parent = Main,
    }, { Corner(18) })

    Window.ActiveCount = 0
    function Window:UpdateActive()
        local n = 0
        for _, el in ipairs(Window.Elements) do
            if el.Type == "Toggle" and el.Value == true then
                n = n + 1
            end
        end
        Window.ActiveCount = n
        return n
    end

    local statusOrder = 0
    function Window:AddStatus(o)
        o = o or {}
        statusOrder = statusOrder + 1
        local pill = New("Frame", {
            Name = o.Name or "Status",
            BackgroundColor3 = Theme.Card,
            Size = UDim2.fromOffset(0, 30),
            AutomaticSize = Enum.AutomaticSize.X,
            LayoutOrder = statusOrder,
            Parent = StatusStrip,
        }, { Corner(8), CardStroke(), Padding(0, 0, 11, 12), List(Enum.FillDirection.Horizontal, 7, nil, Enum.VerticalAlignment.Center) })
        local dot = New("Frame", {
            BackgroundColor3 = Theme.Dim,
            Size = UDim2.fromOffset(6, 6),
            LayoutOrder = 1,
            Parent = pill,
        }, { Corner(3) })
        Label({
            Text = o.Name or "Status",
            FontFace = F(W_MED),
            TextSize = 12,
            TextColor3 = Theme.Muted,
            Size = UDim2.fromOffset(0, 30),
            AutomaticSize = Enum.AutomaticSize.X,
            LayoutOrder = 2,
            Parent = pill,
        })
        local value = Label({
            Text = "",
            FontFace = F(W_BOLD),
            TextSize = 12,
            Size = UDim2.fromOffset(0, 30),
            AutomaticSize = Enum.AutomaticSize.X,
            LayoutOrder = 3,
            Parent = pill,
        })
        local status = { Name = o.Name, Flag = o.Flag, Frame = pill }
        function status:Set(text, active)
            if active == nil then active = Truthy(text) end
            value.Text = tostring(text == nil and "" or text)
            Tween(dot, 0.2, { BackgroundColor3 = active and Theme.Accent or Theme.Dim })
        end
        local function FromFlag(v)
            local text
            if o.Format then
                local ok, res = pcall(o.Format, v)
                text = ok and res or tostring(v)
            elseif type(v) == "boolean" then
                text = v and "On" or "Off"
            elseif type(v) == "table" then
                text = tostring(#v)
            else
                text = tostring(v == nil and "-" or v)
            end
            status:Set(text, Truthy(v))
        end
        if o.Flag then
            OnFlag(o.Flag, FromFlag)
            FromFlag(Library.Flags[o.Flag])
        else
            status:Set(o.Value or "", o.Active)
        end
        function status:Destroy()
            pill:Destroy()
        end
        table.insert(Window.Statuses, status)
        StatusStrip.Visible = true
        LayoutBody()
        return status
    end

    local MobileButton
    local ClearFocus

    local Capture = { Fn = nil, Stop = nil, Owner = nil, Ignore = nil, Last = -math.huge }
    local function CaptureBusy()
        return Capture.Fn ~= nil or os.clock() - Capture.Last < 0.15
    end
    local function StopCapture()
        local stop = Capture.Stop
        Capture.Fn, Capture.Stop, Capture.Owner, Capture.Ignore = nil, nil, nil, nil
        Capture.Last = os.clock()
        if stop then pcall(stop) end
    end
    local function StartCapture(owner, onKey, onStop, ignoreInput)
        local same = Capture.Owner == owner and Capture.Fn ~= nil
        if Capture.Fn then StopCapture() end
        if same then return false end
        Capture.Fn, Capture.Stop, Capture.Owner, Capture.Ignore = onKey, onStop, owner, ignoreInput
        return true
    end

    local function Show()
        Window.Visible = true
        Main.Visible = true
        local target = TargetScale()
        Scale.Scale = target * 0.94
        FadeCover.BackgroundTransparency = 0
        FadeCover.Visible = true
        Tween(Scale, 0.45, { Scale = target }, Enum.EasingStyle.Back)
        local t = Tween(FadeCover, 0.35, { BackgroundTransparency = 1 })
        t.Completed:Connect(function()
            if Window.Visible then
                FadeCover.Visible = false
            end
        end)
    end

    local function Hide()
        Window.Visible = false
        if ClearFocus then ClearFocus() end
        Overlay.Visible = false
        FadeCover.Visible = true
        local target = TargetScale()
        Tween(FadeCover, 0.2, { BackgroundTransparency = 0 })
        local t = Tween(Scale, 0.22, { Scale = target * 0.94 }, Enum.EasingStyle.Quad, Enum.EasingDirection.In)
        t.Completed:Connect(function()
            if not Window.Visible then
                Main.Visible = false
            end
        end)
    end

    function Window:Toggle(state)
        if state == nil then
            state = not Window.Visible
        end
        if state then
            Show()
        else
            Hide()
        end
    end

    Connect(CloseBtn.MouseButton1Click, function()
        Window:Toggle(false)
        if MobileButton == nil then
            Window:Notify({
                Title = "Hidden",
                Content = "Press " .. PrettyKey(Window.ToggleKey) .. " to open the menu again",
                Type = "info",
                Duration = 4,
            })
        end
    end)
    Connect(MinBtn.MouseButton1Click, function()
        Window:Toggle(false)
    end)

    Connect(UserInputService.InputBegan, function(input, gpe)
        if CaptureBusy() then
            return
        end
        if input.KeyCode == Enum.KeyCode.K and Window.Visible and not UserInputService:GetFocusedTextBox() and CtrlDown() then
            SearchInput:CaptureFocus()
            return
        end
        if gpe then
            return
        end
        if Window.ToggleKey and KeyMatches(Window.ToggleKey, input) then
            Window:Toggle()
        end
    end)

    for _, handle in ipairs({ TopBar, Brand }) do
        for _, c in ipairs(Draggable(handle, Main)) do
            table.insert(Window.Connections, c)
        end
    end

    if opts.MobileButton ~= false and (UserInputService.TouchEnabled or opts.MobileButton or IsMobile) then
        MobileButton = New("ImageButton", {
            Name = "MobileToggle",
            AutoButtonColor = false,
            BackgroundColor3 = Theme.Background,
            Image = "",
            ClipsDescendants = true,
            Position = SavedPos("MobileToggle") or UDim2.new(0, 16, 0.5, -28),
            Size = UDim2.fromOffset(56, 56),
            Parent = Gui,
        }, { Corner(14), CardStroke() })
        local mobileMark = New("Frame", {
            BackgroundTransparency = 1,
            AnchorPoint = Vector2.new(0.5, 0.5),
            Position = UDim2.fromScale(0.5, 0.5),
            Size = UDim2.fromOffset(44, 44),
            Parent = MobileButton,
        })
        LogoMark(mobileMark, 10)
        local moved = false
        local conns = Draggable(MobileButton, MobileButton, function(delta)
            if delta.Magnitude > 6 then moved = true end
            SavePos("MobileToggle", MobileButton.Position)
        end)
        for _, c in ipairs(conns) do
            table.insert(Window.Connections, c)
        end
        Connect(MobileButton.MouseButton1Down, function() moved = false end)
        Connect(MobileButton.MouseButton1Click, function()
            if not moved then
                Window:Toggle()
            end
        end)
    end

    Connect(UserInputService.InputBegan, function(input)
        if not Capture.Fn or input == Capture.Ignore then return end
        local got, key = false, nil
        if input.UserInputType == Enum.UserInputType.Keyboard then
            if input.KeyCode == Enum.KeyCode.Escape or input.KeyCode == Enum.KeyCode.Backspace then
                got = true
            elseif input.KeyCode ~= Enum.KeyCode.Unknown then
                got, key = true, input.KeyCode
            end
        elseif input.UserInputType == Enum.UserInputType.MouseButton2 or input.UserInputType == Enum.UserInputType.MouseButton3 then
            got, key = true, input.UserInputType
        end
        if got then
            local fn = Capture.Fn
            StopCapture()
            fn(key)
        end
    end)

    local BindViews = { Rebuild = nil, Paint = nil }
    local KeybindsDirty

    local function NotifyBind(bind)
        if not bind then return end
        for fn in pairs(bind.Views) do
            pcall(fn)
        end
        if BindViews.Paint then BindViews.Paint(bind) end
    end
    Window.NotifyBind = NotifyBind

    local rebuildQueued = false
    local function QueueRebuild()
        if rebuildQueued then return end
        rebuildQueued = true
        task.defer(function()
            rebuildQueued = false
            if Window.Alive and BindViews.Rebuild then BindViews.Rebuild() end
            if Window.Alive and KeybindsDirty then KeybindsDirty() end
        end)
    end

    local function AddBind(bind)
        bind.Views = bind.Views or {}
        table.insert(Window.Binds, bind)
        QueueRebuild()
        return bind
    end

    local function MakeKeyChip(bind, small)
        local h = small and 20 or 30
        local chip = New("TextButton", {
            AutoButtonColor = false,
            Text = "",
            BackgroundColor3 = Theme.Field,
            Size = UDim2.fromOffset(0, h),
            AutomaticSize = Enum.AutomaticSize.X,
        }, { Corner(small and 6 or 9), InputStroke(), Padding(0, 0, small and 6 or 10, small and 6 or 11), New("UISizeConstraint", { MinSize = Vector2.new(small and 22 or 44, h) }) })
        local text = Label({
            Text = PrettyKey(bind.GetKey()),
            FontFace = F(W_BOLD),
            TextSize = small and 10.5 or 13.5,
            TextColor3 = small and Theme.Muted or Theme.Text,
            TextXAlignment = Enum.TextXAlignment.Center,
            Size = UDim2.new(0, 0, 1, 0),
            AutomaticSize = Enum.AutomaticSize.X,
            Parent = chip,
        })
        local function Refresh()
            text.Text = PrettyKey(bind.GetKey())
        end
        local function Begin(input)
            local started = StartCapture(chip, function(key)
                bind.SetKey(key)
            end, function()
                Tween(chip, 0.15, { BackgroundColor3 = Theme.Field })
                Refresh()
            end, input)
            if started then
                text.Text = "..."
                Tween(chip, 0.15, { BackgroundColor3 = Theme.Selected })
            end
        end
        Connect(chip.MouseButton1Click, function() Begin(nil) end)
        return chip, Refresh, Begin
    end

    local KeyList = New("Frame", {
        Name = "KeybindList",
        BackgroundColor3 = Theme.Card,
        Position = SavedPos("KeybindList") or UDim2.fromOffset(16, 64),
        Size = UDim2.fromOffset(220, 0),
        AutomaticSize = Enum.AutomaticSize.Y,
        Visible = false,
        Parent = Gui,
    }, { Corner(10), CardStroke(), List(Enum.FillDirection.Vertical, 0) })
    local KeyListHead = New("Frame", {
        BackgroundTransparency = 1,
        Active = true,
        Size = UDim2.new(1, 0, 0, 32),
        LayoutOrder = 1,
        Parent = KeyList,
    })
    local klIcon = Icon(KeyListHead, "keyboard", 14, Theme.SubText)
    klIcon.AnchorPoint = Vector2.new(0, 0.5)
    klIcon.Position = UDim2.new(0, 12, 0.5, 0)
    Label({
        Text = "Keybinds",
        FontFace = F(W_BOLD),
        TextSize = 12.5,
        Position = UDim2.fromOffset(34, 0),
        Size = UDim2.new(1, -46, 1, 0),
        Parent = KeyListHead,
    })
    local KeyListRows = New("Frame", {
        BackgroundTransparency = 1,
        Size = UDim2.new(1, 0, 0, 0),
        AutomaticSize = Enum.AutomaticSize.Y,
        LayoutOrder = 2,
        Parent = KeyList,
    }, { List(Enum.FillDirection.Vertical, 2), Padding(0, 8, 12, 12) })
    for _, c in ipairs(Draggable(KeyListHead, KeyList, function() SavePos("KeybindList", KeyList.Position) end)) do
        table.insert(Window.Connections, c)
    end

    local MobilePanel = New("Frame", {
        Name = "MobileBinds",
        BackgroundColor3 = Theme.Card,
        BackgroundTransparency = 0.08,
        AnchorPoint = Vector2.new(1, 0.5),
        Position = SavedPos("MobileBinds") or UDim2.new(1, -16, 0.5, 0),
        Size = UDim2.fromOffset(136, 0),
        AutomaticSize = Enum.AutomaticSize.Y,
        Visible = false,
        Parent = Gui,
    }, { Corner(12), CardStroke(), List(Enum.FillDirection.Vertical, 6), Padding(4, 8, 8, 8) })
    local MobileGrip = New("Frame", {
        BackgroundTransparency = 1,
        Active = true,
        Size = UDim2.new(1, 0, 0, 22),
        LayoutOrder = 0,
        Parent = MobilePanel,
    })
    Label({
        Text = "BINDS",
        FontFace = F(W_BOLD),
        TextSize = 9.5,
        TextColor3 = Theme.Dim,
        TextXAlignment = Enum.TextXAlignment.Center,
        Size = UDim2.fromScale(1, 1),
        Parent = MobileGrip,
    })
    for _, c in ipairs(Draggable(MobileGrip, MobilePanel, function() SavePos("MobileBinds", MobilePanel.Position) end)) do
        table.insert(Window.Connections, c)
    end

    Window.KeybindListVisible = false
    Window.MobileButtonsVisible = IsMobile
    local listRows, mobileRows = {}, {}
    local mobileConns = {}

    local function PaintBind(bind)
        local on = bind.IsOn() == true
        local r = listRows[bind]
        if r then
            r.Name.TextColor3 = on and WHITE or Theme.Muted
            r.Key.Text = PrettyKey(bind.GetKey())
            r.State.Text = on and "ON" or "OFF"
            r.State.TextColor3 = on and WHITE or Theme.Dim
        end
        local b = mobileRows[bind]
        if b then
            Tween(b, 0.15, { BackgroundColor3 = on and WHITE or Theme.Row, TextColor3 = on and Theme.Knob or Theme.Text })
        end
    end
    BindViews.Paint = PaintBind

    local function RefreshOverlayVisibility()
        local nList, nMobile = 0, 0
        for _ in pairs(listRows) do nList = nList + 1 end
        for _ in pairs(mobileRows) do nMobile = nMobile + 1 end
        KeyList.Visible = Window.KeybindListVisible and nList > 0
        MobilePanel.Visible = Window.MobileButtonsVisible and nMobile > 0
    end

    BindViews.Rebuild = function()
        for _, r in pairs(listRows) do r.Frame:Destroy() end
        for _, b in pairs(mobileRows) do b:Destroy() end
        for _, c in ipairs(mobileConns) do c:Disconnect() end
        listRows, mobileRows, mobileConns = {}, {}, {}
        for i, bind in ipairs(Window.Binds) do
            local row = New("Frame", {
                BackgroundTransparency = 1,
                Size = UDim2.new(1, 0, 0, 20),
                LayoutOrder = i,
                Parent = KeyListRows,
            })
            local name = Label({
                Text = bind.Name,
                TextSize = 12,
                TextColor3 = Theme.Muted,
                Size = UDim2.new(1, -96, 1, 0),
                TextTruncate = Enum.TextTruncate.AtEnd,
                Parent = row,
            })
            local key = Label({
                Text = "",
                FontFace = Font.new(MONO_FAMILY, W_MED),
                TextSize = 10.5,
                TextColor3 = Theme.Dim,
                TextXAlignment = Enum.TextXAlignment.Right,
                AnchorPoint = Vector2.new(1, 0),
                Position = UDim2.new(1, -36, 0, 0),
                Size = UDim2.new(0, 58, 1, 0),
                TextTruncate = Enum.TextTruncate.AtEnd,
                Parent = row,
            })
            local state = Label({
                Text = "",
                FontFace = F(W_BOLD),
                TextSize = 10,
                TextXAlignment = Enum.TextXAlignment.Right,
                AnchorPoint = Vector2.new(1, 0),
                Position = UDim2.new(1, 0, 0, 0),
                Size = UDim2.new(0, 30, 1, 0),
                Parent = row,
            })
            listRows[bind] = { Frame = row, Name = name, Key = key, State = state }

            if bind.MobileButton ~= false then
                local b = New("TextButton", {
                    AutoButtonColor = false,
                    BackgroundColor3 = Theme.Row,
                    Size = UDim2.new(1, 0, 0, 40),
                    FontFace = F(W_SEMI),
                    TextSize = 12,
                    TextColor3 = Theme.Text,
                    TextTruncate = Enum.TextTruncate.AtEnd,
                    Text = bind.Name,
                    LayoutOrder = i,
                    Parent = MobilePanel,
                }, { Corner(9), InputStroke(), Padding(0, 0, 8, 8) })
                mobileRows[bind] = b
                table.insert(mobileConns, b.InputBegan:Connect(function(input)
                    if not IsPointerDown(input) then return end
                    bind.Press(true)
                    if bind.Mode == "Hold" then
                        local endConn
                        endConn = input.Changed:Connect(function()
                            if input.UserInputState == Enum.UserInputState.End then
                                endConn:Disconnect()
                                bind.Press(false)
                            end
                        end)
                        table.insert(mobileConns, endConn)
                    end
                end))
            end
            PaintBind(bind)
        end
        RefreshOverlayVisibility()
    end

    function Window:SetKeybindListVisible(v)
        Window.KeybindListVisible = v == true
        RefreshOverlayVisibility()
    end

    function Window:SetMobileButtonsVisible(v)
        Window.MobileButtonsVisible = v == true
        RefreshOverlayVisibility()
    end

    local MenuBind = {
        Name = "Menu toggle key",
        Views = {},
        GetKey = function() return Window.ToggleKey end,
        SetKey = function(k) Window:SetToggleKey(k or Window.DefaultToggleKey) end,
        IsOn = function() return Window.Visible end,
    }

    function Window:ResetKeybinds()
        for _, bind in ipairs(Window.Binds) do
            bind.SetKey(bind.DefaultKey)
        end
        Window:SetToggleKey(Window.DefaultToggleKey)
    end

    Connect(UserInputService.InputBegan, function(input)
        if CaptureBusy() or UserInputService:GetFocusedTextBox() then return end
        if input.UserInputType == Enum.UserInputType.Keyboard and Window.ToggleKey and KeyMatches(Window.ToggleKey, input) then return end
        for _, bind in ipairs(Window.Binds) do
            if bind.Kind == "Toggle" and KeyMatches(bind.GetKey(), input) then
                bind.Press(true)
            end
        end
    end)

    local navOrder = 0
    local function NextOrder()
        navOrder = navOrder + 1
        return navOrder
    end

    local function StyleNav(tab, active)
        Tween(tab.Button, 0.2, { BackgroundTransparency = active and 0 or 1 })
        Tween(tab.Stroke, 0.2, { Transparency = active and Theme.StrokeTransparency or 1 })
        Tween(tab.Text, 0.2, { TextColor3 = active and WHITE or Theme.Muted })
        tab.Text.FontFace = F(active and W_BOLD or W_MED)
        if tab.IconImage then
            Tween(tab.IconImage, 0.2, { ImageColor3 = active and Theme.Accent or Theme.Muted })
        end
    end

    local function Crumb(tab)
        local parts = "Features / "
        if tab.Category then
            parts = parts .. tab.Category.Name .. " / "
        end
        return parts .. tab.Name
    end

    local switching = false
    function Window:SelectTab(tab)
        if Window.ActiveTab == tab or switching then
            return
        end
        local previous = Window.ActiveTab
        Window.ActiveTab = tab
        Overlay.Visible = false
        if ClearFocus then ClearFocus() end
        if Window.Narrow and Window.SidebarExpanded then
            Window:SetSidebarExpanded(false)
        end
        if tab.OnSelect then
            pcall(tab.OnSelect)
        end
        if previous then
            StyleNav(previous, false)
        end
        StyleNav(tab, true)
        if tab.Category and not tab.Category.Open then
            tab.Category:SetOpen(true)
        end
        if SearchInput.Text ~= "" then
            SearchInput.Text = ""
        end
        PageTitle.Text = tab.Name
        Breadcrumb.Text = Crumb(tab)

        if previous == nil then
            tab.Page.Visible = true
            return
        end

        switching = true
        local out = Tween(Body, 0.12, { GroupTransparency = 1 }, Enum.EasingStyle.Quad)
        out.Completed:Connect(function()
            previous.Page.Visible = false
            tab.Page.Visible = true
            tab.Page.CanvasPosition = Vector2.new(0, 0)
            Pages.Position = UDim2.fromOffset(PAGES_X, 10)
            Tween(Pages, 0.35, { Position = UDim2.fromOffset(PAGES_X, 0) })
            Tween(Body, 0.28, { GroupTransparency = 0 })
            switching = false
        end)
    end

    Connect(SettingsBtn.MouseButton1Click, function()
        for _, tab in ipairs(Window.Tabs) do
            local n = string.lower(tab.Name)
            if n == "config" or n == "settings" or n == "configs" then
                Window:SelectTab(tab)
                return
            end
        end
    end)

    local function BuildTab(tabOpts, category)
        tabOpts = tabOpts or {}
        local Tab = {
            Name = tabOpts.Name or "Tab",
            Description = tabOpts.Description,
            Nested = category ~= nil,
            Category = category,
            Sections = {},
            Rows = {},
        }

        local parent = category and category.SubList or Nav
        local btn = New("TextButton", {
            Name = Tab.Name,
            AutoButtonColor = false,
            Text = "",
            BackgroundColor3 = Theme.Accent,
            BackgroundTransparency = 1,
            Size = category and UDim2.new(1, 0, 0, 34) or UDim2.new(1, 0, 0, 38),
            LayoutOrder = NextOrder(),
            Parent = parent,
        }, {
            Corner(10),
            New("UIGradient", { Transparency = NumberSequence.new(0.82, 0.97) }),
        })
        local stroke = Stroke(Theme.Accent, 1, 1)
        stroke.Parent = btn
        local textX = 12
        if tabOpts.Icon then
            local img = Icon(btn, tabOpts.Icon, category and 14 or 16, Theme.Muted)
            img.AnchorPoint = Vector2.new(0, 0.5)
            img.Position = UDim2.new(0, 12, 0.5, 0)
            Tab.IconImage = img
            textX = category and 34 or 38
        end
        Tab.Text = Label({
            Text = Tab.Name,
            FontFace = F(W_MED),
            TextSize = category and 12.5 or 13,
            TextColor3 = Theme.Muted,
            Position = UDim2.fromOffset(textX, 0),
            Size = UDim2.new(1, -textX - 44, 1, 0),
            TextTruncate = Enum.TextTruncate.AtEnd,
            Parent = btn,
        })
        Tab.Button = btn
        Tab.Stroke = stroke
        Tab.SortKey = category and (category.Order * 100000 + btn.LayoutOrder) or btn.LayoutOrder * 100000

        local countChip = New("Frame", {
            BackgroundColor3 = WHITE,
            BackgroundTransparency = 0.93,
            AnchorPoint = Vector2.new(1, 0.5),
            Position = UDim2.new(1, -10, 0.5, 0),
            Size = UDim2.fromOffset(0, 18),
            AutomaticSize = Enum.AutomaticSize.X,
            Visible = false,
            Parent = btn,
        }, { Corner(5), Padding(0, 0, 6, 6) })
        local countText = Label({
            Text = "",
            FontFace = F(W_BOLD),
            TextSize = 10,
            TextColor3 = Theme.SubText,
            Size = UDim2.fromOffset(0, 18),
            AutomaticSize = Enum.AutomaticSize.X,
            Parent = countChip,
        })
        Tab.CountChip = countChip
        function Tab:SetCount(n)
            Tab.CountShown = n ~= nil and n ~= ""
            countChip.Visible = Tab.CountShown and not (Window.Narrow and not Window.SidebarExpanded)
            countText.Text = tostring(n or "")
        end
        if tabOpts.Count ~= nil then
            Tab:SetCount(tabOpts.Count)
        end

        Connect(btn.MouseEnter, function()
            if Window.ActiveTab ~= Tab then
                Tween(Tab.Text, 0.15, { TextColor3 = Theme.Text })
            end
        end)
        Connect(btn.MouseLeave, function()
            if Window.ActiveTab ~= Tab then
                Tween(Tab.Text, 0.15, { TextColor3 = Theme.Muted })
            end
        end)
        Connect(btn.MouseButton1Click, function()
            Window:SelectTab(Tab)
        end)

        local page = New("ScrollingFrame", {
            Name = Tab.Name,
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            Size = UDim2.fromScale(1, 1),
            CanvasSize = UDim2.new(),
            AutomaticCanvasSize = Enum.AutomaticSize.Y,
            ScrollBarThickness = 2,
            ScrollBarImageColor3 = Theme.Line2,
            ScrollingDirection = Enum.ScrollingDirection.Y,
            Visible = false,
            Parent = Pages,
        }, { Padding(0, 16, 0, 6) })
        local GAP = 14
        local function Column(name)
            return New("Frame", {
                Name = name,
                BackgroundTransparency = 1,
                Size = UDim2.new(1, 0, 0, 0),
                AutomaticSize = Enum.AutomaticSize.Y,
                Parent = page,
            }, { List(Enum.FillDirection.Vertical, GAP) })
        end
        local LeftCol = Column("Left")
        local CenterCol = Column("Center")
        local RightCol = Column("Right")
        LeftCol.LayoutOrder, CenterCol.LayoutOrder, RightCol.LayoutOrder = 1, 2, 3
        local stack = List(Enum.FillDirection.Vertical, GAP)
        Tab.Page = page
        Tab.Left = LeftCol
        Tab.Center = CenterCol
        Tab.Right = RightCol

        local COL_MIN = 280
        local function Relayout()
            local centers = {}
            for _, sec in ipairs(Tab.Sections or {}) do
                if sec.Column == "center" and sec.Card and sec.Card.Parent then
                    table.insert(centers, sec)
                end
            end
            table.sort(centers, function(a, b) return a.Order < b.Order end)
            local function HasCards(col)
                for _, child in ipairs(col:GetChildren()) do
                    if child:IsA("GuiObject") then return true end
                end
                return false
            end
            local fold = false
            if not Window.Narrow and #centers > 0 then
                local areaW = Main.Size.X.Offset - SIDEBAR_W - PAGES_X * 2 - 2
                local sides = 0
                for _, sec in ipairs(Tab.Sections) do
                    if sec.Column ~= "center" and sec.Card.Parent then sides = sides + 1 break end
                end
                if sides > 0 and (areaW - GAP * 2) / 3 < COL_MIN then fold = true end
            end
            for i, sec in ipairs(centers) do
                local target = CenterCol
                if fold then
                    target = (i % 2 == 1) and LeftCol or RightCol
                end
                if sec.Card.Parent ~= target then sec.Card.Parent = target end
            end
            local used = {}
            for _, col in ipairs({ LeftCol, CenterCol, RightCol }) do
                local has = HasCards(col)
                col.Visible = has
                if has then table.insert(used, col) end
            end
            if Window.Narrow then
                stack.Parent = page
                for _, col in ipairs(used) do
                    col.Size = UDim2.new(1, 0, 0, 0)
                    col.Position = UDim2.new()
                end
                return
            end
            stack.Parent = nil
            local n = math.max(#used, 1)
            for i, col in ipairs(used) do
                local w = -GAP * (n - 1) / n
                col.Size = UDim2.new(1 / n, w, 0, 0)
                col.Position = UDim2.new((i - 1) / n, (i - 1) * (GAP + w), 0, 0)
            end
        end
        Relayout()
        Tab.Relayout = Relayout

        local sectionCount = 0

        function Tab:_RemoveSection(sec)
            local i = table.find(Tab.Sections, sec)
            if i then table.remove(Tab.Sections, i) end
            for j = #Tab.Rows, 1, -1 do
                if Tab.Rows[j].Section == sec then table.remove(Tab.Rows, j) end
            end
            for _, v in ipairs(sec.Views) do
                v[1].Views[v[2]] = nil
            end
            sec.Card:Destroy()
            task.defer(Relayout)
        end

        function Tab:Section(secOpts)
            secOpts = secOpts or {}
            sectionCount = sectionCount + 1
            local side = secOpts.Side
            if side == nil then
                local r = sectionCount % 3
                side = (r == 1 and "Left") or (r == 2 and "Center") or "Right"
            end
            side = string.lower(tostring(side))
            local column = (side == "right" and RightCol) or ((side == "center" or side == "middle") and CenterCol) or LeftCol
            task.defer(Relayout)

            local Section = { Name = secOpts.Name or "Section", Rows = {}, Open = true, Views = {}, Order = sectionCount }
            Section.Column = (column == RightCol and "right") or (column == CenterCol and "center") or "left"
            local card = New("Frame", {
                Name = Section.Name,
                BackgroundColor3 = Theme.Card,
                Size = UDim2.new(1, 0, 0, 0),
                AutomaticSize = Enum.AutomaticSize.Y,
                LayoutOrder = sectionCount,
                Parent = column,
            }, { Corner(14), CardStroke(), List(Enum.FillDirection.Vertical, 0) })

            local hasDesc = secOpts.Description ~= nil and secOpts.Description ~= ""
            local head = New("TextButton", {
                Name = "Header",
                AutoButtonColor = false,
                Text = "",
                BackgroundTransparency = 1,
                Size = UDim2.new(1, 0, 0, 0),
                AutomaticSize = Enum.AutomaticSize.Y,
                LayoutOrder = 1,
                Parent = card,
            }, { New("UISizeConstraint", { MinSize = Vector2.new(0, (secOpts.Icon or hasDesc) and 62 or 48) }) })
            local titleX = 16
            if secOpts.Icon then
                local box = New("Frame", {
                    BackgroundColor3 = Theme.Accent,
                    BackgroundTransparency = 0.86,
                    AnchorPoint = Vector2.new(0, 0.5),
                    Position = UDim2.new(0, 16, 0.5, 0),
                    Size = UDim2.fromOffset(32, 32),
                    Parent = head,
                }, { Corner(9) })
                local img = Icon(box, secOpts.Icon, 16, Theme.Accent)
                img.AnchorPoint = Vector2.new(0.5, 0.5)
                img.Position = UDim2.fromScale(0.5, 0.5)
                titleX = 60
            end
            local titleWrap = New("Frame", {
                BackgroundTransparency = 1,
                AnchorPoint = Vector2.new(0, 0.5),
                Position = UDim2.new(0, titleX, 0.5, 0),
                Size = UDim2.new(1, -titleX - 36, 0, 0),
                AutomaticSize = Enum.AutomaticSize.Y,
                Parent = head,
            }, { List(Enum.FillDirection.Vertical, 2), Padding(12, 12, 0, 0) })
            Label({
                Text = Section.Name,
                FontFace = F(W_SEMI),
                TextSize = 14,
                Size = UDim2.new(1, 0, 0, 18),
                TextTruncate = Enum.TextTruncate.AtEnd,
                LayoutOrder = 1,
                Parent = titleWrap,
            })
            if hasDesc then
                Label({
                    Text = secOpts.Description,
                    FontFace = F(W_MED),
                    TextSize = 11,
                    TextColor3 = Theme.Muted,
                    TextWrapped = true,
                    Size = UDim2.new(1, 0, 0, 0),
                    AutomaticSize = Enum.AutomaticSize.Y,
                    TextTruncate = Enum.TextTruncate.AtEnd,
                    LayoutOrder = 2,
                    Parent = titleWrap,
                }, { New("UISizeConstraint", { MaxSize = Vector2.new(math.huge, 28) }) })
            end
            local chev = Chevron(head, 12, Theme.Dim)
            chev.AnchorPoint = Vector2.new(1, 0.5)
            chev.Position = UDim2.new(1, -14, 0.5, 0)

            if secOpts.Flag then
                local badge = New("Frame", {
                    BackgroundColor3 = Theme.Accent,
                    BackgroundTransparency = 0.92,
                    AnchorPoint = Vector2.new(1, 0.5),
                    Position = UDim2.new(1, -42, 0.5, 0),
                    Size = UDim2.fromOffset(0, 20),
                    AutomaticSize = Enum.AutomaticSize.X,
                    Parent = head,
                }, { Corner(6), Padding(0, 0, 8, 8) })
                local function FitTitle()
                    local hw = head.AbsoluteSize.X
                    local frac = hw > 0 and badge.AbsoluteSize.X / hw or 0
                    titleWrap.Size = UDim2.new(1 - frac, -titleX - 50, 0, 0)
                end
                Connect(badge:GetPropertyChangedSignal("AbsoluteSize"), FitTitle)
                Connect(head:GetPropertyChangedSignal("AbsoluteSize"), FitTitle)
                titleWrap.Size = UDim2.new(1, -titleX - 86, 0, 0)
                local badgeText = Label({
                    Text = "OFF",
                    FontFace = F(W_BOLD),
                    TextSize = 10,
                    TextColor3 = Theme.Muted,
                    Size = UDim2.fromOffset(0, 20),
                    AutomaticSize = Enum.AutomaticSize.X,
                    Parent = badge,
                })
                local function Paint(v)
                    local on = Truthy(v)
                    badgeText.Text = on and "ON" or "OFF"
                    Tween(badge, 0.2, { BackgroundTransparency = on and 0.82 or 0.92 })
                    Tween(badgeText, 0.2, { TextColor3 = on and Theme.Accent or Theme.Muted })
                end
                OnFlag(secOpts.Flag, Paint)
                Paint(Library.Flags[secOpts.Flag])
            end

            local body = New("Frame", {
                Name = "Body",
                BackgroundTransparency = 1,
                Size = UDim2.new(1, 0, 0, 0),
                AutomaticSize = Enum.AutomaticSize.Y,
                LayoutOrder = 2,
                Parent = card,
            }, { List(Enum.FillDirection.Vertical, 0), Padding(0, 2, 0, 0) })
            Section.Card = card
            Section.Body = body

            local function SetOpen(open)
                Section.Open = open
                body.Visible = open
                Tween(chev, 0.25, { Rotation = open and 0 or -90 })
            end
            Section.SetOpen = function(_, open) SetOpen(open) end
            Connect(head.MouseButton1Click, function()
                SetOpen(not Section.Open)
            end)

            local rowOrder = 0
            local ROW_PAD_X, ROW_PAD_Y = 16, 12

            local function BareRow(name)
                rowOrder = rowOrder + 1
                local row = New("Frame", {
                    Name = name,
                    BackgroundTransparency = 1,
                    Size = UDim2.new(1, 0, 0, 0),
                    AutomaticSize = Enum.AutomaticSize.Y,
                    LayoutOrder = rowOrder,
                    Parent = body,
                }, { Padding(ROW_PAD_Y, ROW_PAD_Y, ROW_PAD_X, ROW_PAD_X) })
                if IsMobile then
                    New("UISizeConstraint", { MinSize = Vector2.new(0, 44), Parent = row })
                end
                New("Frame", {
                    Name = "Divider",
                    BackgroundColor3 = WHITE,
                    BackgroundTransparency = 0.95,
                    BorderSizePixel = 0,
                    Position = UDim2.new(0, -ROW_PAD_X, 0, -ROW_PAD_Y),
                    Size = UDim2.new(1, ROW_PAD_X * 2, 0, 1),
                    Parent = row,
                })
                local entry = { Name = string.lower(name), Frame = row, Section = Section }
                table.insert(Section.Rows, entry)
                table.insert(Tab.Rows, entry)
                return row, entry
            end

            local RowParts = setmetatable({}, { __mode = "k" })
            local function MakeRow(name, desc)
                local row, entry = BareRow(name)
                local textHolder = New("Frame", {
                    Name = "Text",
                    BackgroundTransparency = 1,
                    Size = UDim2.new(1, 0, 0, 0),
                    AutomaticSize = Enum.AutomaticSize.Y,
                    Parent = row,
                }, { List(Enum.FillDirection.Vertical, 3) })
                local line = New("Frame", {
                    Name = "Line",
                    BackgroundTransparency = 1,
                    Size = UDim2.new(1, 0, 0, 18),
                    LayoutOrder = 1,
                    Parent = textHolder,
                })
                local title = Label({
                    Text = name,
                    FontFace = F(W_MED),
                    TextSize = 13,
                    TextColor3 = Theme.Text,
                    AnchorPoint = Vector2.new(0, 0.5),
                    Position = UDim2.fromScale(0, 0.5),
                    Size = UDim2.new(1, 0, 0, 18),
                    TextTruncate = Enum.TextTruncate.AtEnd,
                    Parent = line,
                })
                if desc and desc ~= "" then
                    Label({
                        Text = desc,
                        FontFace = F(W_MED),
                        TextSize = 11,
                        TextColor3 = Theme.Muted,
                        TextWrapped = true,
                        TextTruncate = Enum.TextTruncate.AtEnd,
                        Size = UDim2.new(1, 0, 0, 0),
                        AutomaticSize = Enum.AutomaticSize.Y,
                        LineHeight = 1.1,
                        LayoutOrder = 2,
                        Parent = textHolder,
                    }, { New("UISizeConstraint", { MaxSize = Vector2.new(math.huge, 38) }) })
                end
                RowParts[row] = { Line = line, Title = title }
                return row, title, textHolder, entry
            end

            local function Register(el, flag)
                el.Window = Window
                table.insert(Window.Elements, el)
                if flag then
                    el.Flag = flag
                    Library.Options[flag] = el
                    SetFlag(flag, el.Value)
                end
            end

            local function Fire(el, ...)
                if el.Callback then
                    local args = { ... }
                    task.spawn(function()
                        local ok, err = pcall(el.Callback, table.unpack(args))
                        if not ok then
                            warn("[Aperture] " .. tostring(el.Name) .. " callback error: " .. tostring(err))
                        end
                    end)
                end
            end

            local function ControlAnchor(row, inst)
                local parts = RowParts[row]
                local h = math.max(18, inst.Size.Y.Offset)
                inst.AnchorPoint = Vector2.new(1, 0.5)
                inst.Position = UDim2.new(1, 0, 0, h / 2)
                inst.Parent = row
                if not parts then return end
                parts.Line.Size = UDim2.new(1, 0, 0, h)
                local function Fit()
                    local lw = parts.Line.AbsoluteSize.X
                    local frac = lw > 0 and inst.AbsoluteSize.X / lw or 0
                    parts.Title.Size = UDim2.new(math.max(0, 1 - frac), -10, 0, 18)
                end
                Connect(inst:GetPropertyChangedSignal("AbsoluteSize"), Fit)
                Connect(parts.Line:GetPropertyChangedSignal("AbsoluteSize"), Fit)
                parts.Title.Size = UDim2.new(1, -(inst.Size.X.Offset + 10), 0, 18)
                task.defer(Fit)
            end

            function Section:Toggle(o)
                o = o or {}
                local el = { Type = "Toggle", Name = o.Name or "Toggle", Value = o.Default == true, Callback = o.Callback }
                local row, _, _, entry = MakeRow(el.Name, o.Description)
                local SW_W, SW_H, KNOB = 38, 22, 16
                if IsMobile then SW_W, SW_H, KNOB = 46, 26, 20 end
                local ON_X = SW_W - KNOB - 3
                local holder = New("Frame", {
                    BackgroundTransparency = 1,
                    Size = UDim2.fromOffset(0, SW_H),
                    AutomaticSize = Enum.AutomaticSize.X,
                }, { List(Enum.FillDirection.Horizontal, 6, nil, Enum.VerticalAlignment.Center) })
                ControlAnchor(row, holder)
                local sw = New("TextButton", {
                    AutoButtonColor = false,
                    Text = "",
                    Size = UDim2.fromOffset(SW_W, SW_H),
                    BackgroundColor3 = WHITE,
                    BackgroundTransparency = el.Value and 0 or Theme.ToggleOffTransparency,
                    LayoutOrder = 2,
                    Parent = holder,
                }, {
                    Corner(SW_H / 2),
                    New("UIGradient", { Color = ColorSequence.new(Theme.Accent2 or Theme.AccentEnd, Theme.Accent) }),
                })
                local knob = New("Frame", {
                    BackgroundColor3 = el.Value and Theme.Knob or Theme.KnobOff,
                    AnchorPoint = Vector2.new(0, 0.5),
                    Position = UDim2.new(0, el.Value and ON_X or 3, 0.5, 0),
                    Size = UDim2.fromOffset(KNOB, KNOB),
                    Parent = sw,
                }, { Corner(KNOB / 2) })
                local hit
                if IsMobile then
                    hit = New("TextButton", {
                        Text = "",
                        BackgroundTransparency = 1,
                        AnchorPoint = Vector2.new(0.5, 0.5),
                        Position = UDim2.fromScale(0.5, 0.5),
                        Size = UDim2.new(1, 20, 1, 18),
                        Parent = sw,
                    })
                end

                function el:Set(v, silent)
                    v = v == true
                    el.Value = v
                    Tween(sw, 0.22, { BackgroundTransparency = v and 0 or Theme.ToggleOffTransparency })
                    Tween(knob, 0.25, { Position = UDim2.new(0, v and ON_X or 3, 0.5, 0), BackgroundColor3 = v and Theme.Knob or Theme.KnobOff })
                    if el.Flag then SetFlag(el.Flag, v) end
                    Window:UpdateActive()
                    NotifyBind(el.Bind)
                    if not silent then Fire(el, v) end
                end
                function el:Get() return el.Value end

                Connect(sw.MouseButton1Click, function() el:Set(not el.Value) end)
                if hit then Connect(hit.MouseButton1Click, function() el:Set(not el.Value) end) end
                entry.Activate = function() el:Set(not el.Value) end
                Register(el, o.Flag)

                if o.Keybind ~= nil then
                    el.Key = ParseKey(o.Keybind)
                    local bind = AddBind({
                        Kind = "Toggle",
                        Name = el.Name,
                        Element = el,
                        TabName = Tab.Name,
                        SectionName = Section.Name,
                        DefaultKey = el.Key,
                        Mode = "Toggle",
                        MobileButton = o.MobileButton,
                        GetKey = function() return el.Key end,
                        SetKey = function(k) el:SetKey(k) end,
                        IsOn = function() return el.Value end,
                        Press = function(down) if down then el:Set(not el.Value) end end,
                    })
                    el.Bind = bind
                    local chip, refresh = MakeKeyChip(bind, true)
                    chip.LayoutOrder = 1
                    chip.Parent = holder
                    bind.Views[refresh] = true
                    function el:SetKey(k)
                        el.Key = ParseKey(k)
                        if el.Flag then SetFlag(el.Flag .. "_Key", KeyName(el.Key)) end
                        NotifyBind(bind)
                    end
                    function el:GetKey() return el.Key end
                    if o.Flag then
                        Library.Options[o.Flag .. "_Key"] = {
                            Type = "ToggleKey",
                            Name = el.Name,
                            Window = Window,
                            Set = function(_, k) el:SetKey(k) end,
                            Get = function() return el.Key end,
                        }
                        SetFlag(o.Flag .. "_Key", KeyName(el.Key))
                    end
                end

                Window:UpdateActive()
                if el.Value and o.FireOnStart then Fire(el, true) end
                return el
            end

            function Section:Slider(o)
                o = o or {}
                local min, max = o.Min or 0, o.Max or 100
                local step = o.Increment or 1
                local suffix = o.Suffix or ""
                local el = { Type = "Slider", Name = o.Name or "Slider", Callback = o.Callback, Min = min, Max = max }
                el.Value = Clamp(Round(o.Default or min, step), min, max)

                local row, _, textHolder, entry = MakeRow(el.Name, o.Description)
                local THUMB = IsMobile and 18 or 14

                local vbox = New("TextBox", {
                    ClearTextOnFocus = false,
                    BackgroundColor3 = Theme.Field,
                    Size = UDim2.fromOffset(0, 26),
                    AutomaticSize = Enum.AutomaticSize.X,
                    FontFace = Font.new(MONO_FAMILY, W_SEMI),
                    TextSize = 12,
                    TextColor3 = Theme.Text,
                    Text = "",
                }, { Corner(8), InputStroke(), Padding(0, 0, 9, 9), New("UISizeConstraint", { MinSize = Vector2.new(44, 26) }) })
                ControlAnchor(row, vbox)

                local trackWrap = New("Frame", {
                    BackgroundTransparency = 1,
                    Size = UDim2.new(1, 0, 0, IsMobile and 26 or 18),
                    LayoutOrder = 10,
                    Parent = textHolder,
                })
                local track = New("TextButton", {
                    AutoButtonColor = false,
                    Text = "",
                    BackgroundColor3 = WHITE,
                    BackgroundTransparency = 0.92,
                    AnchorPoint = Vector2.new(0, 1),
                    Position = UDim2.new(0, 0, 1, -2),
                    Size = UDim2.new(1, 0, 0, 4),
                    Parent = trackWrap,
                }, { Corner(2) })
                local hit = New("TextButton", {
                    Text = "",
                    BackgroundTransparency = 1,
                    AnchorPoint = Vector2.new(0, 0.5),
                    Position = UDim2.new(0, 0, 0.5, 0),
                    Size = UDim2.new(1, 0, 0, IsMobile and 40 or 22),
                    Parent = track,
                })
                local fill = New("Frame", {
                    BackgroundColor3 = WHITE,
                    BorderSizePixel = 0,
                    Size = UDim2.fromScale(0, 1),
                    Parent = track,
                }, { Corner(2), New("UIGradient", { Color = ColorSequence.new(Theme.SliderStart, Theme.SliderEnd) }) })
                local thumb = New("Frame", {
                    BackgroundColor3 = Color3.new(1, 1, 1),
                    AnchorPoint = Vector2.new(0.5, 0.5),
                    Position = UDim2.fromScale(0, 0.5),
                    Size = UDim2.fromOffset(THUMB, THUMB),
                    ZIndex = 2,
                    Parent = track,
                }, { Corner(7), Stroke(Theme.Accent, 4, 0.8) })

                local function Render(animate)
                    local pct = (max == min) and 0 or (el.Value - min) / (max - min)
                    vbox.Text = FormatNumber(el.Value, step) .. suffix
                    if animate then
                        Tween(fill, 0.12, { Size = UDim2.fromScale(pct, 1) })
                        Tween(thumb, 0.12, { Position = UDim2.fromScale(pct, 0.5) })
                    else
                        fill.Size = UDim2.fromScale(pct, 1)
                        thumb.Position = UDim2.fromScale(pct, 0.5)
                    end
                end

                function el:Set(v, silent)
                    v = tonumber(v)
                    if not v then
                        Render(false)
                        return
                    end
                    v = Clamp(Round(v, step), min, max)
                    local changed = v ~= el.Value
                    el.Value = v
                    Render(true)
                    if el.Flag then SetFlag(el.Flag, v) end
                    if changed and not silent then Fire(el, v) end
                end
                function el:Get() return el.Value end

                local dragging, dragObj = false, nil
                local function FromX(px)
                    local pct = Clamp((px - track.AbsolutePosition.X) / math.max(track.AbsoluteSize.X, 1), 0, 1)
                    el:Set(min + (max - min) * pct)
                end
                local function Begin(input)
                    if IsPointerDown(input) then
                        dragging, dragObj = true, input
                        page.ScrollingEnabled = false
                        FromX(input.Position.X)
                        Tween(thumb, 0.15, { Size = UDim2.fromOffset(THUMB + 3, THUMB + 3) })
                    end
                end
                Connect(track.InputBegan, Begin)
                Connect(hit.InputBegan, Begin)
                Connect(UserInputService.InputChanged, function(input)
                    if dragging and IsDragMove(input, dragObj) then
                        FromX(input.Position.X)
                    end
                end)
                Connect(UserInputService.InputEnded, function(input)
                    if dragging and IsPointerDown(input) and (input == dragObj or input.UserInputType == Enum.UserInputType.MouseButton1) then
                        dragging, dragObj = false, nil
                        page.ScrollingEnabled = true
                        Tween(thumb, 0.15, { Size = UDim2.fromOffset(THUMB, THUMB) })
                    end
                end)
                entry.Adjust = function(dir, big)
                    el:Set(el.Value + dir * step * (big and 10 or 1))
                end
                Connect(vbox.FocusLost, function()
                    local n = tonumber((string.gsub(vbox.Text, "[^%d%.%-]", "")))
                    if n then el:Set(n) else Render(false) end
                end)

                Render(false)
                Register(el, o.Flag)
                return el
            end

            function Section:Dropdown(o)
                o = o or {}
                local el = {
                    Type = "Dropdown",
                    Name = o.Name or "Dropdown",
                    Callback = o.Callback,
                    Options = o.Options or {},
                    Multi = o.Multi == true,
                }
                if el.Multi then
                    el.Value = {}
                    if type(o.Default) == "table" then
                        for _, v in ipairs(o.Default) do el.Value[v] = true end
                    end
                else
                    el.Value = o.Default
                    if el.Value == nil then el.Value = el.Options[1] end
                end

                local row, _, _, entry = MakeRow(el.Name, o.Description)
                local holder = New("Frame", {
                    BackgroundTransparency = 1,
                    Size = UDim2.fromOffset(0, 30),
                    AutomaticSize = Enum.AutomaticSize.X,
                }, { List(Enum.FillDirection.Horizontal, 8, nil, Enum.VerticalAlignment.Center) })
                ControlAnchor(row, holder)
                local valueColor = o.Color or Theme.Text
                local chip = New("TextButton", {
                    AutoButtonColor = false,
                    Text = "",
                    BackgroundColor3 = Theme.Field,
                    Size = UDim2.fromOffset(0, 30),
                    AutomaticSize = Enum.AutomaticSize.X,
                    LayoutOrder = 1,
                    Parent = holder,
                }, { Corner(9), InputStroke(), Padding(0, 0, 10, 11), List(Enum.FillDirection.Horizontal, 7, nil, Enum.VerticalAlignment.Center) })
                if o.Icon then
                    Icon(chip, o.Icon, 15, o.Color or Theme.Accent)
                end
                local chipText = Label({
                    Text = "",
                    FontFace = F(W_SEMI),
                    TextSize = 13.5,
                    TextColor3 = valueColor,
                    Size = UDim2.fromOffset(0, 30),
                    AutomaticSize = Enum.AutomaticSize.X,
                    TextTruncate = Enum.TextTruncate.AtEnd,
                    Parent = chip,
                })
                New("UISizeConstraint", { MaxSize = Vector2.new(84, 30), Parent = chipText })
                local chev = Chevron(holder, 13, Theme.SubText)
                chev.LayoutOrder = 2

                local function Display()
                    if el.Multi then
                        local picked = {}
                        for _, opt in ipairs(el.Options) do
                            if el.Value[opt] then table.insert(picked, tostring(opt)) end
                        end
                        if #picked == 0 then return "None" end
                        if #picked == 1 then return picked[1] end
                        return picked[1] .. " +" .. tostring(#picked - 1)
                    end
                    return el.Value ~= nil and tostring(el.Value) or "None"
                end

                local function Output()
                    if el.Multi then
                        local list = {}
                        for _, opt in ipairs(el.Options) do
                            if el.Value[opt] then table.insert(list, opt) end
                        end
                        return list
                    end
                    return el.Value
                end

                local listFrame
                local function CloseList()
                    if Window.CloseDropdown == CloseList then Window.CloseDropdown = nil end
                    if listFrame then
                        local f = listFrame
                        listFrame = nil
                        Tween(chev, 0.2, { Rotation = 0 })
                        local t = Tween(f, 0.12, { Size = UDim2.fromOffset(f.Size.X.Offset, 0) })
                        t.Completed:Connect(function() f:Destroy() end)
                        Overlay.Visible = false
                    end
                end

                local function OpenList()
                    if listFrame then CloseList() return end
                    for _, child in ipairs(Overlay:GetChildren()) do
                        if child ~= OverlayCatcher then child:Destroy() end
                    end
                    Overlay.Visible = true
                    Tween(chev, 0.2, { Rotation = 180 })
                    local s = Scale.Scale
                    local width = math.max(170, chip.AbsoluteSize.X / s + 26)
                    local height = math.min(#el.Options * 32 + 10, 230)
                    local frame = New("Frame", {
                        BackgroundColor3 = Theme.Card,
                        ClipsDescendants = true,
                        Position = UDim2.fromOffset(chip.AbsolutePosition.X, chip.AbsolutePosition.Y + chip.AbsoluteSize.Y + 6 * s),
                        Size = UDim2.fromOffset(width, 0),
                        Parent = Overlay,
                    }, { Corner(10), InputStroke(), New("UIScale", { Scale = s }) })
                    local scroller = New("ScrollingFrame", {
                        BackgroundTransparency = 1,
                        BorderSizePixel = 0,
                        Size = UDim2.fromScale(1, 1),
                        CanvasSize = UDim2.new(),
                        AutomaticCanvasSize = Enum.AutomaticSize.Y,
                        ScrollBarThickness = 3,
                        ScrollBarImageColor3 = Theme.Line2,
                        Parent = frame,
                    }, { List(Enum.FillDirection.Vertical, 2), Padding(5, 5, 5, 5) })
                    for i, opt in ipairs(el.Options) do
                        local selected
                        if el.Multi then selected = el.Value[opt] == true else selected = el.Value == opt end
                        local b = New("TextButton", {
                            AutoButtonColor = false,
                            Text = "",
                            BackgroundColor3 = Theme.Selected,
                            BackgroundTransparency = selected and 0 or 1,
                            Size = UDim2.new(1, 0, 0, 30),
                            LayoutOrder = i,
                            Parent = scroller,
                        }, { Corner(7) })
                        local t = Label({
                            Text = tostring(opt),
                            FontFace = F(selected and W_BOLD or W_SEMI),
                            TextSize = 13.5,
                            TextColor3 = selected and Theme.Accent or Theme.SubText,
                            Position = UDim2.fromOffset(10, 0),
                            Size = UDim2.new(1, -34, 1, 0),
                            TextTruncate = Enum.TextTruncate.AtEnd,
                            Parent = b,
                        })
                        if selected then
                            local c = Check(b, 12, Theme.Accent)
                            c.AnchorPoint = Vector2.new(1, 0.5)
                            c.Position = UDim2.new(1, -10, 0.5, 0)
                        end
                        Connect(b.MouseEnter, function() if t.TextColor3 ~= Theme.Accent then Tween(t, 0.12, { TextColor3 = Theme.Text }) end end)
                        Connect(b.MouseLeave, function() if t.TextColor3 ~= Theme.Accent then Tween(t, 0.12, { TextColor3 = Theme.SubText }) end end)
                        Connect(b.MouseButton1Click, function()
                            if el.Multi then
                                el.Value[opt] = not el.Value[opt]
                                el:Set(el.Value)
                                CloseList()
                                OpenList()
                            else
                                el:Set(opt)
                                CloseList()
                            end
                        end)
                    end
                    listFrame = frame
                    Window.CloseDropdown = CloseList
                    Tween(frame, 0.22, { Size = UDim2.fromOffset(width, height) })
                end

                function el:Set(v, silent)
                    if el.Multi then
                        local set = {}
                        if type(v) == "table" then
                            for k, val in pairs(v) do
                                if type(k) == "number" then set[val] = true elseif val then set[k] = true end
                            end
                        end
                        el.Value = set
                    else
                        el.Value = v
                    end
                    chipText.Text = Display()
                    if el.Flag then SetFlag(el.Flag, Output()) end
                    if not silent then Fire(el, Output()) end
                end
                function el:Get() return Output() end
                function el:SetOptions(list)
                    el.Options = list or {}
                    if not el.Multi and el.Value ~= nil and not table.find(el.Options, el.Value) then
                        el.Value = el.Options[1]
                    end
                    chipText.Text = Display()
                end

                Connect(chip.MouseButton1Click, OpenList)
                Connect(OverlayCatcher.MouseButton1Click, CloseList)
                entry.Activate = OpenList
                if not el.Multi then
                    entry.Adjust = function(dir)
                        local n = #el.Options
                        if n == 0 then return end
                        local i = table.find(el.Options, el.Value) or 0
                        el:Set(el.Options[((i - 1 + dir) % n) + 1])
                    end
                end
                chipText.Text = Display()
                Register(el, o.Flag)
                if el.Flag then SetFlag(el.Flag, Output()) end
                return el
            end

            function Section:Keybind(o)
                o = o or {}
                local el = {
                    Type = "Keybind",
                    Name = o.Name or "Keybind",
                    Callback = o.Callback,
                    Changed = o.ChangedCallback,
                    Value = o.Default,
                    Mode = o.Mode or "Toggle",
                    Active = false,
                }
                local row, _, _, entry = MakeRow(el.Name, o.Description)
                local holder = New("Frame", {
                    BackgroundTransparency = 1,
                    Size = UDim2.fromOffset(0, 30),
                    AutomaticSize = Enum.AutomaticSize.X,
                }, { List(Enum.FillDirection.Horizontal, 8, nil, Enum.VerticalAlignment.Center) })
                ControlAnchor(row, holder)
                local chip = New("TextButton", {
                    AutoButtonColor = false,
                    Text = "",
                    BackgroundColor3 = Theme.Field,
                    Size = UDim2.fromOffset(0, 30),
                    AutomaticSize = Enum.AutomaticSize.X,
                    Parent = holder,
                }, { Corner(9), InputStroke(), Padding(0, 0, 10, 11), List(Enum.FillDirection.Horizontal, 7, nil, Enum.VerticalAlignment.Center) })
                Label({
                    Text = string.upper(el.Mode),
                    FontFace = F(W_BOLD),
                    TextSize = 9.5,
                    TextColor3 = Theme.Muted,
                    Size = UDim2.fromOffset(0, 30),
                    AutomaticSize = Enum.AutomaticSize.X,
                    LayoutOrder = 1,
                    Parent = chip,
                })
                local keyText = Label({
                    Text = PrettyKey(el.Value),
                    FontFace = F(W_BOLD),
                    TextSize = 13.5,
                    TextColor3 = Theme.Text,
                    Size = UDim2.fromOffset(0, 30),
                    AutomaticSize = Enum.AutomaticSize.X,
                    LayoutOrder = 2,
                    Parent = chip,
                })

                function el:Set(v, silent)
                    v = ParseKey(v)
                    el.Value = v
                    keyText.Text = PrettyKey(v)
                    if el.Flag then SetFlag(el.Flag, KeyName(v)) end
                    NotifyBind(el.Bind)
                    if el.Changed and not silent then
                        task.spawn(pcall, el.Changed, v)
                    end
                end
                function el:Get() return el.Value end
                function el:IsActive() return el.Active end
                function el:Press(down)
                    if el.Mode == "Hold" then
                        if down then
                            el.Active = true
                            Fire(el, true)
                        elseif el.Active then
                            el.Active = false
                            Fire(el, false)
                        end
                    elseif down then
                        el.Active = not el.Active
                        Fire(el, el.Active)
                    end
                    NotifyBind(el.Bind)
                end

                el.Bind = AddBind({
                    Kind = "Keybind",
                    Name = el.Name,
                    Element = el,
                    TabName = Tab.Name,
                    SectionName = Section.Name,
                    DefaultKey = ParseKey(o.Default),
                    Mode = el.Mode,
                    MobileButton = o.MobileButton,
                    GetKey = function() return el.Value end,
                    SetKey = function(k) el:Set(k) end,
                    IsOn = function() return el.Active end,
                    Press = function(down) el:Press(down) end,
                })
                local function BeginRebind(input)
                    local started = StartCapture(chip, function(key)
                        el:Set(key)
                    end, function()
                        Tween(chip, 0.15, { BackgroundColor3 = Theme.Field })
                        keyText.Text = PrettyKey(el.Value)
                    end, input)
                    if started then
                        keyText.Text = "..."
                        Tween(chip, 0.15, { BackgroundColor3 = Theme.Selected })
                    end
                end
                el.Bind.Views[function() keyText.Text = PrettyKey(el.Value) end] = true
                Connect(chip.MouseButton1Click, function() BeginRebind(nil) end)
                entry.Activate = BeginRebind
                Connect(UserInputService.InputBegan, function(input, gpe)
                    if CaptureBusy() then return end
                    if gpe and input.UserInputType == Enum.UserInputType.Keyboard then return end
                    if KeyMatches(el.Value, input) then
                        el:Press(true)
                    end
                end)
                Connect(UserInputService.InputEnded, function(input)
                    if el.Mode == "Hold" and el.Active and KeyMatches(el.Value, input) then
                        el:Press(false)
                    end
                end)

                Register(el, o.Flag)
                if el.Flag then SetFlag(el.Flag, KeyName(el.Value)) end
                return el
            end

            function Section:Button(o)
                o = o or {}
                local el = { Type = "Button", Name = o.Name or "Button", Callback = o.Callback }
                local row, _, _, entry = MakeRow(el.Name, o.Description)
                local b = New("TextButton", {
                    AutoButtonColor = false,
                    BackgroundColor3 = Theme.Field,
                    Size = UDim2.fromOffset(0, 30),
                    AutomaticSize = Enum.AutomaticSize.X,
                    FontFace = F(W_BOLD),
                    TextSize = 13.5,
                    TextColor3 = Theme.Text,
                    Text = o.ButtonText or "Run",
                }, { Corner(9), InputStroke(), Padding(0, 0, 14, 14) })
                ControlAnchor(row, b)
                Connect(b.MouseEnter, function() Tween(b, 0.15, { BackgroundColor3 = Theme.Selected }) end)
                Connect(b.MouseLeave, function() Tween(b, 0.15, { BackgroundColor3 = Theme.Field }) end)
                local function Press()
                    Tween(b, 0.08, { BackgroundColor3 = Theme.SelectedLine }).Completed:Connect(function()
                        Tween(b, 0.2, { BackgroundColor3 = Theme.Field })
                    end)
                    Fire(el)
                end
                Connect(b.MouseButton1Click, Press)
                entry.Activate = Press
                Register(el, nil)
                return el
            end

            function Section:Textbox(o)
                o = o or {}
                local el = { Type = "Textbox", Name = o.Name or "Textbox", Callback = o.Callback, Value = o.Default or "" }
                local row, _, _, entry = MakeRow(el.Name, o.Description)
                local box = New("TextBox", {
                    ClearTextOnFocus = false,
                    BackgroundColor3 = Theme.Field,
                    Size = UDim2.fromOffset(120, 30),
                    FontFace = F(W_SEMI),
                    TextSize = 13.5,
                    TextColor3 = Theme.Text,
                    PlaceholderText = o.Placeholder or "Type...",
                    PlaceholderColor3 = Theme.Muted,
                    Text = el.Value,
                    TextTruncate = Enum.TextTruncate.AtEnd,
                }, { Corner(9), InputStroke(), Padding(0, 0, 10, 10) })
                ControlAnchor(row, box)
                function el:Set(v, silent)
                    el.Value = tostring(v or "")
                    box.Text = el.Value
                    if el.Flag then SetFlag(el.Flag, el.Value) end
                    if not silent then Fire(el, el.Value) end
                end
                function el:Get() return el.Value end
                entry.Activate = function()
                    task.delay(0.05, function() box:CaptureFocus() end)
                end
                Connect(box.FocusLost, function(enter)
                    if o.OnlyEnter and not enter then
                        box.Text = el.Value
                        return
                    end
                    el:Set(box.Text)
                end)
                Register(el, o.Flag)
                return el
            end

            function Section:Label(text, desc)
                local el = { Type = "Label", Name = tostring(text) }
                local _, title = MakeRow(el.Name, desc)
                function el:Set(newText)
                    el.Name = tostring(newText)
                    title.Text = el.Name
                end
                return el
            end

            function Section:Segmented(o)
                o = o or {}
                local el = { Type = "Segmented", Name = o.Name or "Segmented", Callback = o.Callback, Options = o.Options or {} }
                el.Value = o.Default
                if el.Value == nil then el.Value = el.Options[1] end

                local _, _, textHolder, entry = MakeRow(el.Name, o.Description)
                entry.Adjust = function(dir)
                    local n = #el.Options
                    if n == 0 then return end
                    local i = table.find(el.Options, el.Value) or 0
                    el:Set(el.Options[((i - 1 + dir) % n) + 1])
                end
                local bar = New("Frame", {
                    BackgroundColor3 = Theme.Row,
                    Size = UDim2.new(1, 0, 0, 32),
                    LayoutOrder = 10,
                    Parent = textHolder,
                }, { Corner(9), InputStroke(), Padding(3, 3, 3, 3) })
                local inner = New("Frame", {
                    BackgroundTransparency = 1,
                    Size = UDim2.fromScale(1, 1),
                    Parent = bar,
                })
                local buttons = {}

                local function Paint()
                    for opt, b in pairs(buttons) do
                        local sel = opt == el.Value
                        Tween(b, 0.18, { BackgroundTransparency = sel and 0.9 or 1, TextColor3 = sel and WHITE or Theme.Muted })
                        b.FontFace = F(sel and W_SEMI or W_MED)
                    end
                end

                local function Build()
                    for _, b in pairs(buttons) do b:Destroy() end
                    buttons = {}
                    local n = math.max(#el.Options, 1)
                    for i, opt in ipairs(el.Options) do
                        local b = New("TextButton", {
                            AutoButtonColor = false,
                            BackgroundColor3 = WHITE,
                            BackgroundTransparency = 1,
                            Position = UDim2.new((i - 1) / n, 0, 0, 0),
                            Size = UDim2.new(1 / n, 0, 1, 0),
                            Text = tostring(opt),
                            FontFace = F(W_MED),
                            TextSize = 12,
                            TextColor3 = Theme.Muted,
                            TextTruncate = Enum.TextTruncate.AtEnd,
                            Parent = inner,
                        }, { Corner(7) })
                        buttons[opt] = b
                        Connect(b.MouseButton1Click, function() el:Set(opt) end)
                    end
                    Paint()
                end

                function el:Set(v, silent)
                    if v == nil or not table.find(el.Options, v) then
                        return
                    end
                    local changed = v ~= el.Value
                    el.Value = v
                    Paint()
                    if el.Flag then SetFlag(el.Flag, v) end
                    if changed and not silent then Fire(el, v) end
                end
                function el:Get() return el.Value end
                function el:SetOptions(list)
                    el.Options = list or {}
                    if not table.find(el.Options, el.Value) then el.Value = el.Options[1] end
                    Build()
                    if el.Flag then SetFlag(el.Flag, el.Value) end
                end

                Build()
                Register(el, o.Flag)
                return el
            end

            function Section:Hint(text)
                text = tostring(text or "")
                local el = { Type = "Hint", Name = text }
                local row = BareRow(text)
                local box = New("Frame", {
                    BackgroundColor3 = WHITE,
                    BackgroundTransparency = 0.96,
                    Size = UDim2.new(1, 0, 0, 0),
                    AutomaticSize = Enum.AutomaticSize.Y,
                    Parent = row,
                }, { Corner(10), CardStroke(), Padding(10, 10, 34, 12) })
                local ic = Icon(box, "info", 14, Theme.SubText)
                ic.Position = UDim2.fromOffset(-24, 1)
                local label = Label({
                    Text = text,
                    FontFace = F(W_MED),
                    TextSize = 12,
                    TextColor3 = Theme.SubText,
                    TextWrapped = true,
                    TextYAlignment = Enum.TextYAlignment.Top,
                    LineHeight = 1.15,
                    Size = UDim2.new(1, 0, 0, 0),
                    AutomaticSize = Enum.AutomaticSize.Y,
                    Parent = box,
                })
                function el:Set(newText)
                    el.Name = tostring(newText)
                    label.Text = el.Name
                end
                return el
            end

            function Section:ColorPicker(o)
                o = o or {}
                local el = { Type = "ColorPicker", Name = o.Name or "Color", Callback = o.Callback, Open = false }
                el.Value = ParseColor(o.Default) or WHITE
                local H, S, V = el.Value:ToHSV()

                local row, _, textHolder, entry = MakeRow(el.Name, o.Description)
                local holder = New("TextButton", {
                    AutoButtonColor = false,
                    Text = "",
                    BackgroundColor3 = Theme.Field,
                    Size = UDim2.fromOffset(0, 30),
                    AutomaticSize = Enum.AutomaticSize.X,
                }, { Corner(9), InputStroke(), Padding(0, 0, 10, 5), List(Enum.FillDirection.Horizontal, 8, nil, Enum.VerticalAlignment.Center) })
                ControlAnchor(row, holder)
                local hexText = Label({
                    Text = ToHex(el.Value),
                    FontFace = Font.new(MONO_FAMILY, W_SEMI),
                    TextSize = 11.5,
                    TextColor3 = Theme.SubText,
                    Size = UDim2.fromOffset(0, 30),
                    AutomaticSize = Enum.AutomaticSize.X,
                    LayoutOrder = 1,
                    Parent = holder,
                })
                local swatch = New("Frame", {
                    BackgroundColor3 = el.Value,
                    Size = UDim2.fromOffset(30, 20),
                    LayoutOrder = 2,
                    Parent = holder,
                }, { Corner(6), Stroke(WHITE, 1, 0.8) })

                local PANEL_H = 168
                local panel = New("Frame", {
                    BackgroundTransparency = 1,
                    Size = UDim2.new(1, 0, 0, PANEL_H),
                    Visible = false,
                    LayoutOrder = 10,
                    Parent = textHolder,
                })
                local sv = New("TextButton", {
                    AutoButtonColor = false,
                    Text = "",
                    BackgroundColor3 = Color3.fromHSV(H, 1, 1),
                    Position = UDim2.fromOffset(0, 10),
                    Size = UDim2.new(1, -28, 0, 116),
                    Parent = panel,
                }, { Corner(8) })
                New("Frame", {
                    BackgroundColor3 = WHITE,
                    BorderSizePixel = 0,
                    Size = UDim2.fromScale(1, 1),
                    Parent = sv,
                }, { Corner(8), New("UIGradient", { Transparency = NumberSequence.new(0, 1) }) })
                New("Frame", {
                    BackgroundColor3 = Color3.new(0, 0, 0),
                    BorderSizePixel = 0,
                    Size = UDim2.fromScale(1, 1),
                    Parent = sv,
                }, { Corner(8), New("UIGradient", { Rotation = 90, Transparency = NumberSequence.new(1, 0) }) })
                local svCursor = New("Frame", {
                    BackgroundTransparency = 1,
                    AnchorPoint = Vector2.new(0.5, 0.5),
                    Size = UDim2.fromOffset(12, 12),
                    ZIndex = 3,
                    Parent = sv,
                }, { New("UICorner", { CornerRadius = UDim.new(1, 0) }), Stroke(WHITE, 2, 0) })
                local keys = {}
                for i = 0, 6 do
                    table.insert(keys, ColorSequenceKeypoint.new(i / 6, Color3.fromHSV((i / 6) % 1, 1, 1)))
                end
                keys[7] = ColorSequenceKeypoint.new(1, Color3.fromHSV(0.999, 1, 1))
                local hue = New("TextButton", {
                    AutoButtonColor = false,
                    Text = "",
                    BackgroundColor3 = WHITE,
                    AnchorPoint = Vector2.new(1, 0),
                    Position = UDim2.new(1, 0, 0, 10),
                    Size = UDim2.fromOffset(16, 116),
                    Parent = panel,
                }, { Corner(6), New("UIGradient", { Rotation = 90, Color = ColorSequence.new(keys) }) })
                local hueCursor = New("Frame", {
                    BackgroundColor3 = WHITE,
                    AnchorPoint = Vector2.new(0.5, 0.5),
                    Size = UDim2.new(1, 6, 0, 4),
                    Position = UDim2.fromScale(0.5, 0),
                    ZIndex = 3,
                    Parent = hue,
                }, { Corner(2), Stroke(Theme.Knob, 1, 0.3) })
                local hexBox = New("TextBox", {
                    ClearTextOnFocus = false,
                    BackgroundColor3 = Theme.Field,
                    Position = UDim2.fromOffset(0, 136),
                    Size = UDim2.fromOffset(110, 28),
                    FontFace = Font.new(MONO_FAMILY, W_SEMI),
                    TextSize = 12,
                    TextColor3 = Theme.Text,
                    PlaceholderText = "#RRGGBB",
                    PlaceholderColor3 = Theme.Dim,
                    Text = ToHex(el.Value),
                    Parent = panel,
                }, { Corner(8), InputStroke() })

                local function Render()
                    sv.BackgroundColor3 = Color3.fromHSV(H, 1, 1)
                    svCursor.Position = UDim2.fromScale(S, 1 - V)
                    hueCursor.Position = UDim2.fromScale(0.5, H)
                    swatch.BackgroundColor3 = el.Value
                    hexText.Text = ToHex(el.Value)
                    if not hexBox:IsFocused() then hexBox.Text = ToHex(el.Value) end
                end

                local function Commit(silent)
                    el.Value = Color3.fromHSV(H, S, V)
                    Render()
                    if el.Flag then SetFlag(el.Flag, el.Value) end
                    if not silent then Fire(el, el.Value) end
                end

                function el:Set(v, silent)
                    local c = ParseColor(v)
                    if not c then Render() return end
                    H, S, V = c:ToHSV()
                    el.Value = c
                    Render()
                    if el.Flag then SetFlag(el.Flag, c) end
                    if not silent then Fire(el, c) end
                end
                function el:Get() return el.Value end
                function el:SetOpen(open)
                    open = open == true
                    if open and Window.OpenPicker and Window.OpenPicker ~= el then
                        Window.OpenPicker:SetOpen(false)
                    end
                    el.Open = open
                    panel.Visible = open
                    if open then
                        Window.OpenPicker = el
                    elseif Window.OpenPicker == el then
                        Window.OpenPicker = nil
                    end
                end

                local mode, dragObj = nil, nil
                local function Update(pos)
                    if mode == "sv" then
                        S = Clamp((pos.X - sv.AbsolutePosition.X) / math.max(sv.AbsoluteSize.X, 1), 0, 1)
                        V = 1 - Clamp((pos.Y - sv.AbsolutePosition.Y) / math.max(sv.AbsoluteSize.Y, 1), 0, 1)
                    elseif mode == "hue" then
                        H = Clamp((pos.Y - hue.AbsolutePosition.Y) / math.max(hue.AbsoluteSize.Y, 1), 0, 0.999)
                    end
                    Commit()
                end
                local function Begin(which)
                    return function(input)
                        if not IsPointerDown(input) then return end
                        mode, dragObj = which, input
                        page.ScrollingEnabled = false
                        Update(input.Position)
                    end
                end
                Connect(sv.InputBegan, Begin("sv"))
                Connect(hue.InputBegan, Begin("hue"))
                Connect(UserInputService.InputChanged, function(input)
                    if mode and IsDragMove(input, dragObj) then Update(input.Position) end
                end)
                Connect(UserInputService.InputEnded, function(input)
                    if mode and IsPointerDown(input) and (input == dragObj or input.UserInputType == Enum.UserInputType.MouseButton1) then
                        mode, dragObj = nil, nil
                        page.ScrollingEnabled = true
                    end
                end)
                Connect(hexBox.FocusLost, function()
                    el:Set(hexBox.Text)
                end)
                Connect(holder.MouseButton1Click, function() el:SetOpen(not el.Open) end)
                entry.Activate = function() el:SetOpen(not el.Open) end

                Render()
                Register(el, o.Flag)
                return el
            end

            function Section:Divider(text)
                local el = { Type = "Divider", Name = tostring(text or "") }
                local row = BareRow(el.Name ~= "" and el.Name or "divider")
                local pad = row:FindFirstChildOfClass("UIPadding")
                pad.PaddingTop = UDim.new(0, 8)
                pad.PaddingBottom = UDim.new(0, 4)
                row.Divider.Visible = false
                local min = row:FindFirstChildOfClass("UISizeConstraint")
                if min then min:Destroy() end
                local line = New("Frame", {
                    BackgroundColor3 = WHITE,
                    BackgroundTransparency = 0.92,
                    BorderSizePixel = 0,
                    AnchorPoint = Vector2.new(0, 0.5),
                    Position = UDim2.new(0, 0, 0.5, 0),
                    Size = UDim2.new(1, 0, 0, 1),
                    Parent = row,
                })
                New("Frame", { BackgroundTransparency = 1, Size = UDim2.new(1, 0, 0, 14), Parent = row })
                local label = Label({
                    Text = string.upper(el.Name),
                    FontFace = F(W_BOLD),
                    TextSize = 9.5,
                    TextColor3 = Theme.Dim,
                    BackgroundTransparency = 0,
                    BackgroundColor3 = Theme.Card,
                    BorderSizePixel = 0,
                    Size = UDim2.fromOffset(0, 14),
                    AutomaticSize = Enum.AutomaticSize.X,
                    Visible = el.Name ~= "",
                    ZIndex = 2,
                    Parent = row,
                }, nil)
                New("UIPadding", { PaddingRight = UDim.new(0, 8), Parent = label })
                local _ = line
                function el:Set(newText)
                    el.Name = tostring(newText or "")
                    label.Text = string.upper(el.Name)
                    label.Visible = el.Name ~= ""
                end
                return el
            end

            function Section:_BindRow(bind, desc)
                local row, _, _, entry = MakeRow(bind.Name, desc)
                local chip, refresh, begin = MakeKeyChip(bind, false)
                ControlAnchor(row, chip)
                bind.Views[refresh] = true
                table.insert(Section.Views, { bind, refresh })
                entry.Activate = begin
                return row
            end

            function Section:FovPreview(o)
                o = o or {}
                local maxV = o.Max or 400
                local el = { Type = "FovPreview", Name = o.Name or "FOV Preview" }
                local row = BareRow(el.Name)
                local stageH = o.Height or 150
                local stage = New("Frame", {
                    BackgroundColor3 = Theme.Stage,
                    ClipsDescendants = true,
                    Size = UDim2.new(1, 0, 0, stageH),
                    Parent = row,
                }, { Corner(10), CardStroke() })
                for i = 1, 9 do
                    New("Frame", {
                        BackgroundColor3 = WHITE,
                        BackgroundTransparency = 0.96,
                        BorderSizePixel = 0,
                        Position = UDim2.new(i / 10, 0, 0, 0),
                        Size = UDim2.new(0, 1, 1, 0),
                        Parent = stage,
                    })
                end
                local circle = New("Frame", {
                    BackgroundColor3 = WHITE,
                    BackgroundTransparency = 0.97,
                    AnchorPoint = Vector2.new(0.5, 0.5),
                    Position = UDim2.fromScale(0.5, 0.5),
                    Size = UDim2.fromOffset(60, 60),
                    Parent = stage,
                }, { New("UICorner", { CornerRadius = UDim.new(1, 0) }), Stroke(WHITE, 1, 0.55) })
                New("Frame", {
                    BackgroundColor3 = WHITE,
                    BorderSizePixel = 0,
                    AnchorPoint = Vector2.new(0.5, 0.5),
                    Position = UDim2.fromScale(0.5, 0.5),
                    Size = UDim2.fromOffset(11, 1),
                    Parent = stage,
                })
                New("Frame", {
                    BackgroundColor3 = WHITE,
                    BorderSizePixel = 0,
                    AnchorPoint = Vector2.new(0.5, 0.5),
                    Position = UDim2.fromScale(0.5, 0.5),
                    Size = UDim2.fromOffset(1, 11),
                    Parent = stage,
                })
                local readout = Label({
                    Text = "",
                    FontFace = Font.new(MONO_FAMILY, W_MED),
                    TextSize = 10,
                    TextColor3 = Theme.Dim,
                    Position = UDim2.fromOffset(10, stageH - 22),
                    Size = UDim2.new(1, -20, 0, 14),
                    Parent = stage,
                })
                function el:Set(v)
                    v = tonumber(v) or 0
                    local d = math.max(4, Clamp(v / math.max(maxV, 1), 0, 1) * (stageH - 16))
                    Tween(circle, 0.15, { Size = UDim2.fromOffset(d, d) })
                    readout.Text = "FOV " .. FormatNumber(v, 1) .. " / " .. tostring(maxV)
                end
                if o.Flag then
                    OnFlag(o.Flag, function(v) el:Set(v) end)
                    el:Set(Library.Flags[o.Flag] or o.Default or maxV / 2)
                else
                    el:Set(o.Default or maxV / 2)
                end
                return el
            end

            table.insert(Tab.Sections, Section)
            return Section
        end

        if category then
            table.insert(category.Tabs, Tab)
        end
        table.insert(Window.Tabs, Tab)
        ApplySidebar()
        if Window.ActiveTab == nil then
            Window:SelectTab(Tab)
        end
        return Tab
    end

    function Window:Tab(tabOpts)
        return BuildTab(tabOpts, nil)
    end

    function Window:Category(catOpts)
        catOpts = catOpts or {}
        local Category = { Name = catOpts.Name or "Category", Tabs = {}, Open = false }
        local btn = New("TextButton", {
            Name = Category.Name,
            AutoButtonColor = false,
            Text = "",
            BackgroundTransparency = 1,
            Size = UDim2.new(1, 0, 0, 43),
            LayoutOrder = NextOrder(),
            Parent = Nav,
        }, { Corner(10) })
        Category.Order = btn.LayoutOrder
        local textX = 12
        local img
        if catOpts.Icon then
            img = Icon(btn, catOpts.Icon, 18, Theme.SubText)
            img.AnchorPoint = Vector2.new(0, 0.5)
            img.Position = UDim2.new(0, 12, 0.5, 0)
            textX = 43
        end
        local text = Label({
            Text = Category.Name,
            FontFace = F(W_SEMI),
            TextSize = 15.5,
            TextColor3 = Theme.SubText,
            Position = UDim2.fromOffset(textX, 0),
            Size = UDim2.new(1, -textX - 34, 1, 0),
            Parent = btn,
        })
        local chev = Chevron(btn, 14, Theme.SubText)
        chev.AnchorPoint = Vector2.new(1, 0.5)
        chev.Position = UDim2.new(1, -12, 0.5, 0)
        chev.Rotation = -90

        local subWrap = New("Frame", {
            Name = Category.Name .. "_Subs",
            BackgroundTransparency = 1,
            ClipsDescendants = true,
            Size = UDim2.new(1, 0, 0, 0),
            LayoutOrder = NextOrder(),
            Parent = Nav,
        })
        Category.Line = New("Frame", {
            BackgroundColor3 = Theme.Line2,
            BorderSizePixel = 0,
            Position = UDim2.fromOffset(24, 0),
            Size = UDim2.new(0, 1, 1, -4),
            Parent = subWrap,
        })
        local subList = New("Frame", {
            BackgroundTransparency = 1,
            Position = UDim2.fromOffset(32, 0),
            Size = UDim2.new(1, -32, 0, 0),
            AutomaticSize = Enum.AutomaticSize.Y,
            Parent = subWrap,
        }, { List(Enum.FillDirection.Vertical, 2) })
        Category.SubList = subList
        Category.TextLabel = text
        Category.Chev = chev
        Category.IconImage = img

        local function Height()
            return #Category.Tabs * 36 + 4
        end

        function Category:SetOpen(open)
            Category.Open = open
            Tween(chev, 0.25, { Rotation = open and 0 or -90 })
            Tween(subWrap, 0.3, { Size = UDim2.new(1, 0, 0, open and Height() or 0) })
            Tween(text, 0.2, { TextColor3 = open and Theme.Text or Theme.SubText })
            text.FontFace = F(open and W_BOLD or W_SEMI)
            if img then
                Tween(img, 0.2, { ImageColor3 = open and Theme.Accent or Theme.SubText })
            end
        end

        function Category:Tab(tabOpts)
            local t = BuildTab(tabOpts, Category)
            if Category.Open then
                subWrap.Size = UDim2.new(1, 0, 0, Height())
            end
            return t
        end

        Connect(btn.MouseButton1Click, function()
            Category:SetOpen(not Category.Open)
        end)

        table.insert(Window.Categories, Category)
        ApplySidebar()
        if catOpts.Open then
            Category:SetOpen(true)
        end
        return Category
    end

    Connect(SearchInput:GetPropertyChangedSignal("Text"), function()
        local tab = Window.ActiveTab
        if not tab then return end
        local q = string.lower(SearchInput.Text)
        for _, section in ipairs(tab.Sections) do
            local any = false
            for _, entry in ipairs(section.Rows) do
                local show = q == "" or string.find(entry.Name, q, 1, true) ~= nil
                entry.Frame.Visible = show
                if show then any = true end
            end
            section.Card.Visible = any or q == ""
        end
    end)

    local Focus = { Entry = nil, Ring = nil, Corner = nil }
    local NavAction = "ApertureNav_" .. string.sub(Gui.Name, 10)
    local navBound = false
    local function SetNavSink(on)
        if on == navBound then return end
        navBound = on
        pcall(function()
            if on then
                ContextActionService:BindActionAtPriority(NavAction, function()
                    return Enum.ContextActionResult.Sink
                end, false, Enum.ContextActionPriority.High.Value, Enum.KeyCode.Space, Enum.KeyCode.Return,
                    Enum.KeyCode.Up, Enum.KeyCode.Down, Enum.KeyCode.Left, Enum.KeyCode.Right)
            else
                ContextActionService:UnbindAction(NavAction)
            end
        end)
    end

    ClearFocus = function(keepSink)
        if Focus.Ring then pcall(function() Focus.Ring:Destroy() end) end
        if Focus.Corner then pcall(function() Focus.Corner:Destroy() end) end
        Focus.Entry, Focus.Ring, Focus.Corner = nil, nil, nil
        if not keepSink then SetNavSink(false) end
    end

    local function ScrollTo(entry)
        local tab = Window.ActiveTab
        if not tab then return end
        local page = tab.Page
        local s = math.max(Scale.Scale, 0.01)
        local top = (entry.Frame.AbsolutePosition.Y - page.AbsolutePosition.Y) / s + page.CanvasPosition.Y
        local h = entry.Frame.AbsoluteSize.Y / s
        local viewH = page.AbsoluteSize.Y / s
        local y = page.CanvasPosition.Y
        if top < y then
            y = top - 8
        elseif top + h > y + viewH then
            y = top + h - viewH + 8
        end
        Tween(page, 0.2, { CanvasPosition = Vector2.new(0, math.max(0, y)) })
    end

    local function SetFocus(entry)
        ClearFocus(entry ~= nil)
        if not entry then return end
        Focus.Entry = entry
        Focus.Ring = Stroke(WHITE, 1.5, 0)
        Focus.Ring.Parent = entry.Frame
        Focus.Corner = Corner(10)
        Focus.Corner.Parent = entry.Frame
        SetNavSink(true)
        ScrollTo(entry)
    end

    local function VisibleRows(tab)
        local out = {}
        for _, colName in ipairs({ "left", "center", "right" }) do
            local secs = {}
            for _, sec in ipairs(tab.Sections) do
                if sec.Column == colName then table.insert(secs, sec) end
            end
            table.sort(secs, function(a, b) return a.Order < b.Order end)
            for _, sec in ipairs(secs) do
                if sec.Open and sec.Card.Visible and sec.Card.Parent then
                    for _, entry in ipairs(sec.Rows) do
                        if entry.Frame.Parent and entry.Frame.Visible and (entry.Activate or entry.Adjust) then
                            table.insert(out, entry)
                        end
                    end
                end
            end
        end
        return out
    end

    local function TabsInOrder()
        local list = {}
        for _, t in ipairs(Window.Tabs) do table.insert(list, t) end
        table.sort(list, function(a, b) return a.SortKey < b.SortKey end)
        return list
    end

    Connect(UserInputService.InputBegan, function(input)
        if not Window.KeyboardNav or not Window.Visible or not Window.Alive then return end
        if input.UserInputType ~= Enum.UserInputType.Keyboard then return end
        if CaptureBusy() or UserInputService:GetFocusedTextBox() then return end
        local k = input.KeyCode
        if Focus.Entry and not Focus.Entry.Frame.Parent then ClearFocus() end

        if k == Enum.KeyCode.Tab and CtrlDown() then
            local tabs = TabsInOrder()
            if #tabs == 0 then return end
            local i = table.find(tabs, Window.ActiveTab) or 0
            local dir = ShiftDown() and -1 or 1
            Window:SelectTab(tabs[((i - 1 + dir) % #tabs) + 1])
        elseif k == Enum.KeyCode.Up or k == Enum.KeyCode.Down then
            local tab = Window.ActiveTab
            if not tab then return end
            local rows = VisibleRows(tab)
            if #rows == 0 then return end
            local dir = (k == Enum.KeyCode.Down) and 1 or -1
            local i = Focus.Entry and table.find(rows, Focus.Entry)
            if not i then
                i = dir > 0 and 1 or #rows
            else
                i = Clamp(i + dir, 1, #rows)
            end
            SetFocus(rows[i])
        elseif k == Enum.KeyCode.Return or k == Enum.KeyCode.KeypadEnter or k == Enum.KeyCode.Space then
            if Focus.Entry and Focus.Entry.Activate then Focus.Entry.Activate(input) end
        elseif k == Enum.KeyCode.Left or k == Enum.KeyCode.Right then
            if Focus.Entry and Focus.Entry.Adjust then
                Focus.Entry.Adjust(k == Enum.KeyCode.Right and 1 or -1, ShiftDown())
            end
        elseif k == Enum.KeyCode.Escape then
            if Window.CloseDropdown then
                Window.CloseDropdown()
            elseif Window.OpenPicker then
                Window.OpenPicker:SetOpen(false)
            elseif SearchInput.Text ~= "" then
                SearchInput.Text = ""
            else
                ClearFocus()
            end
        end
    end)

    function Window:KeybindsTab(o)
        o = o or {}
        local tab = Window:Tab({ Name = o.Name or "Keybinds", Icon = o.Icon or "keyboard", Description = o.Description })
        local menu = tab:Section({ Name = "General", Side = "Left", Icon = o.Icon or "keyboard", Description = "Menu key and overlays" })
        menu:_BindRow(MenuBind, "Opens and closes the menu")
        menu:Toggle({ Name = "Show keybind list", Description = "Floating list of binds and their state",
            Default = Window.KeybindListVisible, Flag = o.ListFlag,
            Callback = function(v) Window:SetKeybindListVisible(v) end })
        menu:Toggle({ Name = "Show mobile buttons", Description = "On-screen buttons for every bind",
            Default = Window.MobileButtonsVisible, Flag = o.MobileFlag,
            Callback = function(v) Window:SetMobileButtonsVisible(v) end })
        menu:Toggle({ Name = "Snowfall", Description = "Ambient snow behind the menu",
            Default = Window.Snow, Flag = o.SnowFlag,
            Callback = function(v) Window:SetSnow(v) end })
        menu:Button({ Name = "Reset all to defaults", ButtonText = "Reset", Callback = function()
            Window:ResetKeybinds()
        end })

        local generated = {}
        local dirty = true
        local function Refresh()
            dirty = false
            for _, sec in ipairs(generated) do tab:_RemoveSection(sec) end
            generated = {}
            local groups, order = {}, {}
            for _, bind in ipairs(Window.Binds) do
                local key = tostring(bind.TabName) .. " / " .. tostring(bind.SectionName)
                if not groups[key] then
                    groups[key] = {}
                    table.insert(order, key)
                end
                table.insert(groups[key], bind)
            end
            if #order == 0 then
                local sec = tab:Section({ Name = "Binds", Side = "Center" })
                sec:Label("No keybinds yet", "Keybind elements and toggles with a Keybind option appear here")
                table.insert(generated, sec)
                return
            end
            for i, key in ipairs(order) do
                local sec = tab:Section({ Name = key, Side = (i % 2 == 1) and "Center" or "Right" })
                for _, bind in ipairs(groups[key]) do
                    local desc = (bind.Kind == "Toggle") and "Toggle hotkey" or (bind.Mode .. " keybind")
                    sec:_BindRow(bind, desc)
                end
                table.insert(generated, sec)
            end
        end
        tab.OnSelect = function()
            if dirty then Refresh() end
        end
        KeybindsDirty = function()
            dirty = true
            if Window.ActiveTab == tab then Refresh() end
        end
        Refresh()
        return tab
    end

    function Window:Notify(n)
        return Library:Notify(n, NotifyHolder)
    end

    local function CanFiles()
        return type(writefile) == "function" and type(readfile) == "function" and type(isfile) == "function"
    end

    function Window:SaveConfig(name)
        name = name or "default"
        if not CanFiles() then
            return false, "executor has no file functions"
        end
        local data = {}
        for flag, el in pairs(Library.Options) do
            if el.Window == Window then
                local v = Library.Flags[flag]
                if el.Type == "Keybind" then v = KeyName(el.Value) end
                if el.Type == "ToggleKey" then v = KeyName(el:Get()) end
                if el.Type == "ColorPicker" then v = ToHex(el.Value) end
                data[flag] = v
            end
        end
        local ok, err = pcall(function()
            if type(isfolder) == "function" and not isfolder(Window.ConfigFolder) and type(makefolder) == "function" then
                makefolder(Window.ConfigFolder)
            end
            writefile(Window.ConfigFolder .. "/" .. name .. ".json", HttpService:JSONEncode(data))
        end)
        return ok, err
    end

    function Window:LoadConfig(name)
        name = name or "default"
        if not CanFiles() then
            return false, "executor has no file functions"
        end
        local path = Window.ConfigFolder .. "/" .. name .. ".json"
        if not isfile(path) then
            return false, "no config named " .. name
        end
        local ok, data = pcall(function()
            return HttpService:JSONDecode(readfile(path))
        end)
        if not ok or type(data) ~= "table" then
            return false, "config file is not valid JSON"
        end
        for flag, v in pairs(data) do
            local el = Library.Options[flag]
            if el and el.Set and el.Window == Window then
                pcall(el.Set, el, v)
            end
        end
        return true
    end

    function Window:ListConfigs()
        local out = {}
        if type(listfiles) ~= "function" or type(isfolder) ~= "function" or not isfolder(Window.ConfigFolder) then
            return out
        end
        for _, path in ipairs(listfiles(Window.ConfigFolder)) do
            local file = string.match(path, "([^/\\]+)%.json$")
            if file then table.insert(out, file) end
        end
        return out
    end

    function Window:SetToggleKey(key)
        Window.ToggleKey = ParseKey(key)
        NotifyBind(MenuBind)
    end

    function Window:Destroy()
        if not Window.Alive then return end
        Window.Alive = false
        if ClearFocus then pcall(ClearFocus) end
        Capture.Fn, Capture.Stop = nil, nil
        for _, c in ipairs(mobileConns) do pcall(function() c:Disconnect() end) end
        mobileConns = {}
        pcall(function() KeyList:Destroy() end)
        pcall(function() MobilePanel:Destroy() end)
        Window.Binds = {}
        local i = table.find(Library.Windows, Window)
        if i then table.remove(Library.Windows, i) end
        local store = SessionStore()
        if store.__APERTURE_WINDOW == Window then store.__APERTURE_WINDOW = nil end
        for _, undo in ipairs(Window.Cleanups) do
            pcall(undo)
        end
        Window.Cleanups = {}
        for _, c in ipairs(Window.Connections) do
            pcall(function() c:Disconnect() end)
        end
        Window.Connections = {}
        for flag, el in pairs(Library.Options) do
            if el.Window == Window then
                Library.Options[flag] = nil
                Library.Flags[flag] = nil
            end
        end
        Gui:Destroy()
    end

    Connect(LogoButton.Activated, function()
        if Window.Narrow then
            Window:SetSidebarExpanded(not Window.SidebarExpanded)
        end
    end)
    if workspace.CurrentCamera then
        Connect(workspace.CurrentCamera:GetPropertyChangedSignal("ViewportSize"), ApplyLayout)
    end
    ApplyLayout()

    Show()
    return Window
end

local SharedNotifyHolder
local function GetNotifyHolder()
    if SharedNotifyHolder and SharedNotifyHolder.Parent then
        return SharedNotifyHolder
    end
    local gui = New("ScreenGui", {
        Name = "Aperture_Notify",
        ResetOnSpawn = false,
        IgnoreGuiInset = true,
        ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
        DisplayOrder = 1000,
    })
    SafeParent(gui)
    SharedNotifyHolder = New("Frame", {
        BackgroundTransparency = 1,
        AnchorPoint = Vector2.new(1, 1),
        Position = UDim2.new(1, -16, 1, -16),
        Size = UDim2.new(0, 300, 1, -32),
        Parent = gui,
    }, { List(Enum.FillDirection.Vertical, 10, Enum.HorizontalAlignment.Right, Enum.VerticalAlignment.Bottom) })
    return SharedNotifyHolder
end

local function TypeStyle(kind)
    kind = string.lower(kind or "info")
    if kind == "success" then return Theme.Success, "checkcircle" end
    if kind == "warning" or kind == "warn" then return Theme.Warning, "alerttriangle" end
    if kind == "error" then return Theme.Error, "xcircle" end
    return Theme.Info, "snowflake"
end

function Library:Notify(n, holder)
    n = n or {}
    holder = holder or GetNotifyHolder()
    local color, iconName = TypeStyle(n.Type)

    local function NormProgress(v)
        if v == nil then return nil end
        v = tonumber(v) or 0
        if v > 1 then v = v / 100 end
        return Clamp(v, 0, 1)
    end
    local progress = NormProgress(n.Progress)
    local duration = n.Duration
    if duration == nil and progress == nil then duration = 5 end

    local slot = New("Frame", {
        BackgroundTransparency = 1,
        ClipsDescendants = false,
        Size = UDim2.new(1, 0, 0, 0),
        Parent = holder,
    })
    local card = New("Frame", {
        BackgroundColor3 = Theme.Card,
        BackgroundTransparency = 1,
        Position = UDim2.fromOffset(0, 26),
        Size = UDim2.fromScale(1, 1),
        Parent = slot,
    }, { Corner(16) })
    local content = New("Frame", {
        BackgroundTransparency = 1,
        Size = UDim2.new(1, 0, 0, 0),
        AutomaticSize = Enum.AutomaticSize.Y,
        Parent = card,
    }, { Padding(13, 17, 14, 14) })
    local stroke = Stroke(Theme.Accent, 1, 1)
    stroke.Parent = card

    local fades = {
        { card, "BackgroundTransparency", 0.15 },
        { stroke, "Transparency", 0.7 },
    }
    local function Fadeable(obj, prop, target)
        obj[prop] = 1
        table.insert(fades, { obj, prop, target })
        return obj
    end

    local deco = New("Frame", {
        BackgroundTransparency = 1,
        Size = UDim2.fromScale(1, 1),
        Parent = card,
    })
    Fadeable(New("Frame", {
        BackgroundColor3 = WHITE,
        BorderSizePixel = 0,
        Position = UDim2.fromOffset(16, 0),
        Size = UDim2.new(1, -32, 0, 1),
        Parent = deco,
    }), "BackgroundTransparency", 0.85)
    Fadeable(New("Frame", {
        BackgroundColor3 = WHITE,
        BorderSizePixel = 0,
        AnchorPoint = Vector2.new(1, 0),
        Position = UDim2.new(1, -18, 0, 5),
        Size = UDim2.fromOffset(64, 16),
        Parent = deco,
    }, {
        Corner(8),
        New("UIGradient", { Transparency = NumberSequence.new({
            NumberSequenceKeypoint.new(0, 1),
            NumberSequenceKeypoint.new(0.6, 0.2),
            NumberSequenceKeypoint.new(1, 1),
        }) }),
    }), "BackgroundTransparency", 0.75)
    local track = New("Frame", {
        BackgroundTransparency = 1,
        AnchorPoint = Vector2.new(0, 1),
        Position = UDim2.new(0, 16, 1, -4),
        Size = UDim2.new(1, -32, 0, 2),
        Parent = deco,
    })
    local fill = Fadeable(New("Frame", {
        BackgroundColor3 = Theme.Accent,
        BorderSizePixel = 0,
        Size = UDim2.fromScale(progress or 1, 1),
        Parent = track,
    }, { Corner(1) }), "BackgroundTransparency", 0)

    local icon = Icon(content, iconName, 18, color)
    icon.Position = UDim2.fromOffset(0, 1)
    Fadeable(icon, "ImageTransparency", 0)

    local col = New("Frame", {
        BackgroundTransparency = 1,
        Position = UDim2.fromOffset(30, 0),
        Size = UDim2.new(1, -30, 0, 0),
        AutomaticSize = Enum.AutomaticSize.Y,
        Parent = content,
    }, { List(Enum.FillDirection.Vertical, 3) })
    local top = New("Frame", {
        BackgroundTransparency = 1,
        Size = UDim2.new(1, 0, 0, 18),
        LayoutOrder = 1,
        Parent = col,
    })
    local title = Fadeable(Label({
        Text = n.Title or "Aperture",
        FontFace = F(W_SEMI),
        TextSize = 13,
        TextColor3 = Theme.Text,
        Size = UDim2.new(1, -44, 1, 0),
        TextTruncate = Enum.TextTruncate.AtEnd,
        Parent = top,
    }), "TextTransparency", 0)
    local right = Fadeable(Label({
        Text = "",
        FontFace = F(W_MED),
        TextSize = 11,
        TextColor3 = Theme.Dim,
        TextXAlignment = Enum.TextXAlignment.Right,
        AnchorPoint = Vector2.new(1, 0),
        Position = UDim2.new(1, 0, 0, 0),
        Size = UDim2.new(0, 40, 1, 0),
        Parent = top,
    }), "TextTransparency", 0)
    local step = Fadeable(Label({
        Text = n.Content or "",
        FontFace = F(W_MED),
        TextSize = 11.5,
        TextColor3 = Theme.Muted,
        TextWrapped = true,
        Size = UDim2.new(1, 0, 0, 0),
        AutomaticSize = Enum.AutomaticSize.Y,
        Visible = (n.Content or "") ~= "",
        LayoutOrder = 2,
        Parent = col,
    }), "TextTransparency", 0)

    local hit = New("TextButton", {
        Text = "",
        AutoButtonColor = false,
        BackgroundTransparency = 1,
        Size = UDim2.fromScale(1, 1),
        ZIndex = 5,
        Parent = card,
    })

    local function FitSlot()
        local ui = holder:FindFirstChildOfClass("UIScale")
        local h = content.AbsoluteSize.Y / math.max(ui and ui.Scale or 1, 0.01)
        slot.Size = UDim2.new(1, 0, 0, h)
    end
    local fitConn = content:GetPropertyChangedSignal("AbsoluteSize"):Connect(FitSlot)
    FitSlot()

    local closed = false
    local token = 0
    local function Dismiss()
        if closed then return end
        closed = true
        fitConn:Disconnect()
        for _, f in ipairs(fades) do
            Tween(f[1], 0.25, { [f[2]] = 1 })
        end
        Tween(card, 0.3, { Position = UDim2.fromOffset(40, 0) }, Enum.EasingStyle.Quint, Enum.EasingDirection.In)
        task.delay(0.22, function()
            local t = Tween(slot, 0.22, { Size = UDim2.new(1, 0, 0, 0) }, Enum.EasingStyle.Quint)
            t.Completed:Connect(function()
                slot:Destroy()
            end)
        end)
    end
    hit.MouseButton1Click:Connect(Dismiss)

    local function StartCountdown(seconds)
        token = token + 1
        local my = token
        if progress == nil then
            fill.Size = UDim2.fromScale(1, 1)
            Tween(fill, seconds, { Size = UDim2.fromScale(0, 1) }, Enum.EasingStyle.Linear)
            task.spawn(function()
                local remaining = seconds
                while remaining > 0 and not closed and my == token do
                    right.Text = tostring(math.ceil(remaining)) .. "s"
                    task.wait(math.min(1, remaining))
                    remaining = remaining - 1
                end
            end)
        end
        task.delay(seconds, function()
            if my == token then Dismiss() end
        end)
    end

    local function ShowProgress()
        right.Text = tostring(math.floor(progress * 100 + 0.5)) .. "%"
        Tween(fill, 0.35, { Size = UDim2.fromScale(progress, 1) })
        if progress >= 1 and not duration then
            token = token + 1
            local my = token
            task.delay(1.5, function()
                if my == token then Dismiss() end
            end)
        end
    end

    local api = { Dismiss = Dismiss }
    function api:Update(u)
        if closed or type(u) ~= "table" then return end
        if u.Title then title.Text = u.Title end
        if u.Content then
            step.Text = u.Content
            step.Visible = u.Content ~= ""
        end
        if u.Type then
            color, iconName = TypeStyle(u.Type)
            ApplyIcon(icon, iconName)
            Tween(icon, 0.25, { ImageColor3 = color })
        end
        if u.Progress ~= nil then
            progress = NormProgress(u.Progress)
            ShowProgress()
        end
        if u.Duration then
            duration = u.Duration
            StartCountdown(u.Duration)
        end
    end

    Tween(card, 0.45, { Position = UDim2.fromOffset(0, 0) }, Enum.EasingStyle.Quint, Enum.EasingDirection.Out)
    for _, f in ipairs(fades) do
        Tween(f[1], 0.45, { [f[2]] = f[3] }, Enum.EasingStyle.Quint, Enum.EasingDirection.Out)
    end
    if progress ~= nil then
        fill.Size = UDim2.fromScale(0, 1)
        ShowProgress()
    end
    if duration then
        StartCountdown(duration)
    end
    return api
end

return Library
