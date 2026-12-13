--[[ CactusLib | v9.1 (Fully Fixed & Player Pill Integrated) ]]

local UserInputService = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")
local RunService = game:GetService("RunService")
local Players = game:GetService("Players")
local HttpService = game:GetService("HttpService")
local Stats = game:GetService("Stats")
local MarketplaceService = game:GetService("MarketplaceService")
local TextService = game:GetService("TextService")
local TeleportService = game:GetService("TeleportService")
local LocalizationService = game:GetService("LocalizationService")
local Lighting = game:GetService("Lighting")

local CactusBlur = Instance.new("BlurEffect")
CactusBlur.Name = "CactusLibBlur"
CactusBlur.Size = 0
CactusBlur.Parent = Lighting

local LocalPlayer = Players.LocalPlayer
local env = (getgenv and getgenv()) or _G
if type(env.CactusLibInstance) == "table" and type(env.CactusLibInstance.Destroy) == "function" then
    pcall(env.CactusLibInstance.Destroy, env.CactusLibInstance)
end

local Cactus = {
    Version = "9.1.0", Flags = {}, Windows = {}, Folder = "CactusLib", Profile = "default",
    SaveConfig = false, Autosave = false, AutosaveDelay = 1.5,
    IsMobile = UserInputService.TouchEnabled and not UserInputService.KeyboardEnabled,
    ShowLauncher = true, ShowResize = true, ShowSearch = true, ShowMinimize = true, ShowClose = true,
    AutoShow = true, _keyCfg = nil, _keyVerified = false,
    KeyFile = false, KeyFileName = "key", AutoVerify = true,
    AdInterval = 600,
}
env.CactusLibInstance = Cactus

local conns = {}
local function keep(c) conns[#conns + 1] = c return c end

local Themes = {
    Midnight = {Bg=Color3.fromRGB(12,12,14), Surface=Color3.fromRGB(24,24,27), Elevated=Color3.fromRGB(36,36,40), Stroke=Color3.fromRGB(54,54,60), Text=Color3.fromRGB(240,240,245), Sub=Color3.fromRGB(140,140,150), Accent=Color3.fromRGB(110,140,255), Accent2=Color3.fromRGB(176,120,255), Header=Color3.fromRGB(18,18,20), Divider=Color3.fromRGB(40,40,45), WindowBg=Color3.fromRGB(12,12,14), ContentBg=Color3.fromRGB(18,18,20), Sidebar=Color3.fromRGB(20,20,22)},
    MacOS = {Bg=Color3.fromRGB(242,243,248), Surface=Color3.fromRGB(255,255,255), Elevated=Color3.fromRGB(245,246,250), Stroke=Color3.fromRGB(210,214,222), Text=Color3.fromRGB(24,26,34), Sub=Color3.fromRGB(120,124,138), Accent=Color3.fromRGB(94,132,245), Accent2=Color3.fromRGB(140,170,255), Header=Color3.fromRGB(250,250,253), Divider=Color3.fromRGB(226,229,236), WindowBg=Color3.fromRGB(247,248,252), ContentBg=Color3.fromRGB(232,236,248), Sidebar=Color3.fromRGB(247,248,252)},
    MacOSDark = {Bg=Color3.fromRGB(28,28,30), Surface=Color3.fromRGB(42,42,45), Elevated=Color3.fromRGB(58,58,61), Stroke=Color3.fromRGB(72,72,76), Text=Color3.fromRGB(242,242,247), Sub=Color3.fromRGB(152,152,160), Accent=Color3.fromRGB(10,132,255), Accent2=Color3.fromRGB(94,168,255), Header=Color3.fromRGB(38,38,41), Divider=Color3.fromRGB(50,50,54), WindowBg=Color3.fromRGB(32,32,35), ContentBg=Color3.fromRGB(22,22,25), Sidebar=Color3.fromRGB(28,28,30)},
    Cactus = {Bg=Color3.fromRGB(20,26,22), Surface=Color3.fromRGB(30,40,32), Elevated=Color3.fromRGB(42,56,44), Stroke=Color3.fromRGB(58,78,60), Text=Color3.fromRGB(243,248,241), Sub=Color3.fromRGB(151,173,153), Accent=Color3.fromRGB(88,200,120), Accent2=Color3.fromRGB(180,220,90), Header=Color3.fromRGB(26,34,28), Divider=Color3.fromRGB(44,60,46), WindowBg=Color3.fromRGB(22,30,24), ContentBg=Color3.fromRGB(14,20,16), Sidebar=Color3.fromRGB(20,26,22)},
    Sakura = {Bg=Color3.fromRGB(30,20,26), Surface=Color3.fromRGB(44,30,40), Elevated=Color3.fromRGB(58,40,52), Stroke=Color3.fromRGB(88,60,78), Text=Color3.fromRGB(253,241,247), Sub=Color3.fromRGB(183,150,172), Accent=Color3.fromRGB(255,133,178), Accent2=Color3.fromRGB(255,186,206), Header=Color3.fromRGB(36,24,32), Divider=Color3.fromRGB(64,44,56), WindowBg=Color3.fromRGB(28,18,24), ContentBg=Color3.fromRGB(20,12,16), Sidebar=Color3.fromRGB(30,20,26)},
    Ocean = {Bg=Color3.fromRGB(12,22,36), Surface=Color3.fromRGB(22,36,56), Elevated=Color3.fromRGB(32,50,76), Stroke=Color3.fromRGB(48,74,108), Text=Color3.fromRGB(228,241,252), Sub=Color3.fromRGB(133,161,190), Accent=Color3.fromRGB(56,200,232), Accent2=Color3.fromRGB(72,128,255), Header=Color3.fromRGB(16,28,46), Divider=Color3.fromRGB(30,48,72), WindowBg=Color3.fromRGB(12,22,36), ContentBg=Color3.fromRGB(8,14,24), Sidebar=Color3.fromRGB(12,22,36)},
    Forest = {Bg=Color3.fromRGB(14,24,18), Surface=Color3.fromRGB(22,38,28), Elevated=Color3.fromRGB(32,54,42), Stroke=Color3.fromRGB(50,82,62), Text=Color3.fromRGB(235,247,239), Sub=Color3.fromRGB(138,167,149), Accent=Color3.fromRGB(88,220,140), Accent2=Color3.fromRGB(176,232,92), Header=Color3.fromRGB(18,30,22), Divider=Color3.fromRGB(30,50,38), WindowBg=Color3.fromRGB(14,24,18), ContentBg=Color3.fromRGB(8,16,12), Sidebar=Color3.fromRGB(14,24,18)},
    Sunset = {Bg=Color3.fromRGB(26,16,18), Surface=Color3.fromRGB(42,26,30), Elevated=Color3.fromRGB(58,36,40), Stroke=Color3.fromRGB(88,56,58), Text=Color3.fromRGB(252,242,238), Sub=Color3.fromRGB(180,152,148), Accent=Color3.fromRGB(255,128,78), Accent2=Color3.fromRGB(255,202,84), Header=Color3.fromRGB(32,20,22), Divider=Color3.fromRGB(54,34,38), WindowBg=Color3.fromRGB(26,16,18), ContentBg=Color3.fromRGB(18,10,12), Sidebar=Color3.fromRGB(26,16,18)},
    Amoled = {Bg=Color3.fromRGB(0,0,0), Surface=Color3.fromRGB(12,12,14), Elevated=Color3.fromRGB(22,22,26), Stroke=Color3.fromRGB(38,38,46), Text=Color3.fromRGB(245,245,248), Sub=Color3.fromRGB(140,140,152), Accent=Color3.fromRGB(110,200,255), Accent2=Color3.fromRGB(170,140,255), Header=Color3.fromRGB(0,0,0), Divider=Color3.fromRGB(20,20,24), WindowBg=Color3.fromRGB(0,0,0), ContentBg=Color3.fromRGB(8,8,10), Sidebar=Color3.fromRGB(0,0,0)},
    Dracula = {Bg=Color3.fromRGB(30,30,46), Surface=Color3.fromRGB(40,40,58), Elevated=Color3.fromRGB(54,54,76), Stroke=Color3.fromRGB(68,68,96), Text=Color3.fromRGB(248,248,242), Sub=Color3.fromRGB(168,168,190), Accent=Color3.fromRGB(189,147,249), Accent2=Color3.fromRGB(255,121,198), Header=Color3.fromRGB(34,34,52), Divider=Color3.fromRGB(50,50,70), WindowBg=Color3.fromRGB(26,26,40), ContentBg=Color3.fromRGB(20,20,32), Sidebar=Color3.fromRGB(30,30,46)},
}
local ThemeOrder = {"Midnight", "MacOS", "MacOSDark", "Cactus", "Sakura", "Ocean", "Forest", "Sunset", "Amoled", "Dracula"}
local Pal, themeName = {}, "Midnight"

local function loadPalette(name)
    local base = Themes.Midnight
    local src = Themes[name] or base
    for k in pairs(Pal) do Pal[k] = nil end
    for k, v in pairs(base) do Pal[k] = v end
    for k, v in pairs(src) do Pal[k] = v end
end
loadPalette("Midnight")

local Status = {Info=Color3.fromRGB(150,150,150), Success=Color3.fromRGB(78,214,140), Warning=Color3.fromRGB(255,192,72), Error=Color3.fromRGB(255,90,102)}
local StatusIcons = {Info={"bell"}, Success={"check-circle","check"}, Warning={"alert-triangle","alert-circle"}, Error={"x-circle","x"}}

local function colorLuma(c)
    local function channel(v)
        return v <= 0.04045 and v / 12.92 or ((v + 0.055) / 1.055) ^ 2.4
    end
    return 0.2126 * channel(c.R) + 0.7152 * channel(c.G) + 0.0722 * channel(c.B)
end

local function readableOn(bg)
    return colorLuma(bg) > 0.42 and Color3.fromRGB(25, 28, 34) or Color3.fromRGB(248, 250, 255)
end

local function accentOn(bg)
    local accent = Pal.Accent
    local contrast = math.abs(colorLuma(accent) - colorLuma(bg))
    return contrast < 0.22 and Pal.Text or accent
end

local Glyphs = {["bell"]="B",["check-circle"]="+",["check"]="+",["alert-triangle"]="!",["alert-circle"]="!",["x-circle"]="x",["x"]="x",["minus"]="-",["plus"]="+",["chevron-down"]="v",["chevron-up"]="^",["chevron-right"]=">",["chevron-left"]="<",["search"]="o",["menu"]="=",["activity"]="~",["lock"]="#",["key"]="K",["discord"]="D",["sprout"]="*",["shield"]="S",["zap"]="Z",["settings"]="*",["save"]="S",["download"]="v",["trash-2"]="X",["refresh-cw"]="R",["external-link"]=">"}

local Fonts = {Modern={Enum.Font.Gotham,Enum.Font.GothamMedium,Enum.Font.GothamBold}, Rounded={Enum.Font.Nunito,Enum.Font.Nunito,Enum.Font.FredokaOne}, Mono={Enum.Font.RobotoMono,Enum.Font.RobotoMono,Enum.Font.RobotoMono}, Classic={Enum.Font.SourceSans,Enum.Font.SourceSansSemibold,Enum.Font.SourceSansBold}, Clean={Enum.Font.Ubuntu,Enum.Font.Ubuntu,Enum.Font.Ubuntu}}
local FontOrder = {"Modern","Rounded","Mono","Classic","Clean"}
local currentFont, animSpeed, currentScale = "Modern", 1, 1

local Root = Instance.new("ScreenGui")
Root.Name = "CactusLib"
Root.ResetOnSpawn = false
Root.IgnoreGuiInset = true
Root.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
Root.DisplayOrder = 9999
do
    local mounted = false
    if syn and syn.protect_gui then pcall(syn.protect_gui, Root) end
    if gethui then mounted = pcall(function() Root.Parent = gethui() end) and Root.Parent ~= nil end
    if not mounted then mounted = pcall(function() Root.Parent = game:GetService("CoreGui") end) and Root.Parent ~= nil end
    if not mounted then Root.Parent = LocalPlayer:WaitForChild("PlayerGui") end
end

local function viewport()
    -- Camera.ViewportSize tracks the actual device screen, including mobile
    -- orientation changes. Root.AbsoluteSize can briefly be stale during GUI
    -- parenting, safe-area updates, or a touch-driven resize/toggle.
    local cam = workspace.CurrentCamera
    if cam then
        local v = cam.ViewportSize
        if v.X >= 50 and v.Y >= 50 then return v end
    end
    local v = Root.AbsoluteSize
    if v.X >= 50 and v.Y >= 50 then return v end
    return Vector2.new(1280, 720)
end

local binds = {}
local activeBindCapture = nil
local fontObjs = setmetatable({}, {__mode = "k"})
local themeHooks, tweens = {}, setmetatable({}, {__mode = "k"})

local function play(obj, dur, props, style, dir)
    if not obj or not obj.Parent then return end
    local names = {}
    for k in pairs(props) do names[#names + 1] = k end
    table.sort(names)
    local key = table.concat(names, ",")
    local slot = tweens[obj] or {}
    tweens[obj] = slot
    if slot[key] then slot[key]:Cancel() end
    local info = TweenInfo.new(math.max(dur / animSpeed, 0.001), style or Enum.EasingStyle.Quint, dir or Enum.EasingDirection.Out)
    local tw = TweenService:Create(obj, info, props)
    slot[key] = tw
    tw:Play()
    return tw
end

local function after(tw, fn)
    if not tw then return end
    local c
    c = tw.Completed:Connect(function(state)
        c:Disconnect()
        if state == Enum.PlaybackState.Completed then fn() end
    end)
end

local function fadeGroup(container, dur, target, style, dir)
    if not container or not container.Parent then return end
    local tw
    if container:IsA("CanvasGroup") then tw = play(container, dur, {GroupTransparency = target}, style, dir) end
    for _, d in ipairs(container:GetDescendants()) do
        if d:IsA("UIStroke") then
            if d:GetAttribute("_baseTrans") == nil then d:SetAttribute("_baseTrans", d.Transparency) end
            local base = d:GetAttribute("_baseTrans")
            local newT = base + (1 - base) * target
            play(d, dur, {Transparency = newT}, style, dir)
        end
    end
    return tw
end

local function restoreGroup(container)
    if not container then return end
    if container:IsA("CanvasGroup") then container.GroupTransparency = 0 end
    for _, d in ipairs(container:GetDescendants()) do
        if d:IsA("UIStroke") then
            local base = d:GetAttribute("_baseTrans")
            if base then d.Transparency = base end
        end
    end
end

local function mk(class, props, kids)
    local inst = Instance.new(class)
    if inst:IsA("GuiObject") then inst.BorderSizePixel = 0 end
    if class == "TextButton" then inst.Text = "" inst.AutoButtonColor = false
    elseif class == "TextLabel" then inst.Text = "" end
    local parent
    if props then
        for k, v in pairs(props) do
            if k == "Parent" then parent = v else inst[k] = v end
        end
    end
    if kids then for _, c in ipairs(kids) do c.Parent = inst end end
    if parent then inst.Parent = parent end
    return inst
end

local function bind(obj, prop, key, fn)
    local list = binds[obj]
    if not list then list = {} binds[obj] = list end
    list[#list + 1] = {prop = prop, key = key, fn = fn}
    local v = Pal[key]
    if fn then v = fn(v, Pal) end
    if v ~= nil then pcall(function() obj[prop] = v end) end
    return obj
end

local function refreshTheme(animated, accentOnly)
    for _, hook in ipairs(themeHooks) do pcall(hook, animated) end
    local toRemove = {}
    for obj, list in pairs(binds) do
        if not obj.Parent then
            toRemove[#toRemove + 1] = obj
        else
            for _, rec in ipairs(list) do
                if not accentOnly or rec.key == "Accent" or rec.key == "Accent2" then
                    local v = Pal[rec.key]
                    if rec.fn then v = rec.fn(v, Pal) end
                    if v ~= nil then
                        if animated and typeof(v) == "Color3" then
                            play(obj, 0.35, {[rec.prop] = v})
                        else
                            pcall(function() obj[rec.prop] = v end)
                        end
                    end
                end
            end
        end
    end
    for _, obj in ipairs(toRemove) do binds[obj] = nil end
end

local function onTheme(fn) themeHooks[#themeHooks + 1] = fn end
local function round(parent, r) return mk("UICorner", {CornerRadius = UDim.new(0, r), Parent = parent}) end
local function outline(parent, key, thick, trans)
    local s = mk("UIStroke", {Thickness = thick or 1, Transparency = trans or 0, ApplyStrokeMode = Enum.ApplyStrokeMode.Border, Parent = parent})
    bind(s, "Color", key or "Stroke")
    s:SetAttribute("_baseTrans", trans or 0)
    return s
end
local function inset(parent, t, r, b, l)
    return mk("UIPadding", {PaddingTop=UDim.new(0,t or 0), PaddingRight=UDim.new(0,r or 0), PaddingBottom=UDim.new(0,b or 0), PaddingLeft=UDim.new(0,l or 0), Parent=parent})
end
local function stack(parent, gap, dir)
    return mk("UIListLayout", {SortOrder=Enum.SortOrder.LayoutOrder, Padding=UDim.new(0,gap or 0), FillDirection=dir or Enum.FillDirection.Vertical, Parent=parent})
end
local function accentGradient(parent, rot)
    local g = mk("UIGradient", {Rotation = rot or 0, Parent = parent})
    bind(g, "Color", "Accent", function(_, p) return ColorSequence.new(p.Accent, p.Accent2) end)
    return g
end
local function tx(class, props, weight, tone)
    local o = Instance.new(class)
    o.BackgroundTransparency = 1
    o.BorderSizePixel = 0
    o.Font = Fonts[currentFont][weight or 2]
    o.TextSize = 13
    o.TextXAlignment = Enum.TextXAlignment.Left
    o.Text = ""
    if class == "TextButton" then o.AutoButtonColor = false
    elseif class == "TextBox" then
        o.ClearTextOnFocus = false
        bind(o, "PlaceholderColor3", "Sub")
    end
    local parent
    if props then
        for k, v in pairs(props) do
            if k == "Parent" then parent = v else o[k] = v end
        end
    end
    bind(o, "TextColor3", tone or "Text")
    fontObjs[o] = weight or 2
    if parent then o.Parent = parent end
    return o
end

local function setFont(name)
    if not Fonts[name] then return end
    currentFont = name
    for obj, w in pairs(fontObjs) do obj.Font = Fonts[name][w] end
end

-- =========================================================
-- ICON SYSTEM
-- =========================================================
local SpecialIcons = {
    searchicon = "112780490255100", ["search-icon"] = "112780490255100", search = "112780490255100",
    home = "13060262529", combat = "100240689224561", players = "117259180607823", settings = "7059346373",
    cactus = "72356031828033", always = "72356031828033",
}
local IconMap = {}
pcall(function()
    local raw = game:HttpGet("https://raw.githubusercontent.com/evoincorp/lucideblox/master/src/modules/util/icons.json")
    local decoded = HttpService:JSONDecode(raw)
    local icons = decoded.icons or decoded
    if type(icons) == "table" then
        for name, val in pairs(icons) do
            if type(val) == "string" then IconMap[name] = { url = val }
            elseif type(val) == "number" then IconMap[name] = { url = "rbxassetid://" .. val }
            elseif type(val) == "table" then
                if val.url then IconMap[name] = { url = tostring(val.url) }
                elseif val[1] and type(val[1]) == "number" then
                    local sz = val[2] or {48, 48}
                    local off = val[3] or {0, 0}
                    IconMap[name] = { sprite = { id = val[1], w = sz[1] or 48, h = sz[2] or 48, x = off[1] or 0, y = off[2] or 0 } }
                end
            end
        end
    end
end)
pcall(function()
    local raw = game:HttpGet("https://raw.githubusercontent.com/SiriusSoftwareLtd/Rayfield/refs/heads/main/icons.lua")
    local data
    local ok, fn = pcall(loadstring, raw)
    if ok and type(fn) == "function" then
        local ok2, result = pcall(fn)
        if ok2 then data = result end
    end
    if type(data) ~= "table" then
        data = {}
        for name, id, w, h, x, y in raw:gmatch('%[?"?([%w_%-%.]+)"?%]?%s*=%s*{(%d+),%s*{(%d+),(%d+)},%s*{(%d+),(%d+)}}') do
            data[name] = { tonumber(id), { tonumber(w), tonumber(h) }, { tonumber(x), tonumber(y) } }
        end
    end
    if type(data) == "table" then
        local sheet = data["48px"] or data["24px"] or data["32px"]
        if not sheet then for _, v in pairs(data) do if type(v) == "table" then sheet = v break end end end
        if type(sheet) == "table" then
            for name, entry in pairs(sheet) do
                if type(entry) == "table" and type(entry[1]) == "number" then
                    local sz = entry[2] or {48, 48}
                    local off = entry[3] or {0, 0}
                    IconMap[name] = { sprite = { id = entry[1], w = sz[1] or 48, h = sz[2] or 48, x = off[1] or 0, y = off[2] or 0 } }
                end
            end
        end
    end
end)
local function resolveIcon(name)
    if name == nil then return nil end
    local s = tostring(name)
    if s == "" then return nil end
    local special = SpecialIcons[s:lower()]
    if special then return { url = "rbxassetid://" .. special } end
    if s:find("^rbxassetid://") or s:find("^rbxasset://") or s:find("^rbxthumb://") then return { url = s } end
    if tonumber(s) then return { url = "rbxassetid://" .. s } end
    return IconMap[s]
end
local function firstIcon(list) for _, n in ipairs(list) do if IconMap[n] then return n end end return list[1] end

local function makeIcon(parent, name, size, tone, props)
    local holder = mk("Frame", {BackgroundTransparency = 1, Size = UDim2.fromOffset(size, size)})
    if props then for k, v in pairs(props) do holder[k] = v end end
    holder.Parent = parent
    local img = mk("ImageLabel", {BackgroundTransparency = 1, Size = UDim2.fromScale(1, 1), ScaleType = Enum.ScaleType.Fit, Parent = holder})
    local glyph = tx("TextLabel", {Size = UDim2.fromScale(1, 1), TextSize = math.floor(size * 0.95), TextXAlignment = Enum.TextXAlignment.Center, Visible = false, Parent = holder}, 3, (tone or "Text"))
    if tone ~= false then bind(img, "ImageColor3", tone or "Text") end
    local api = {Holder = holder, Image = img, Glyph = glyph}
    function api.Set(n)
        local resolved = resolveIcon(n)
        if resolved and resolved.sprite then
            img.Image = "rbxassetid://" .. resolved.sprite.id
            img.ImageRectSize = Vector2.new(resolved.sprite.w, resolved.sprite.h)
            img.ImageRectOffset = Vector2.new(resolved.sprite.x, resolved.sprite.y)
            img.Visible = true glyph.Visible = false
        elseif resolved and resolved.url then
            img.Image = resolved.url
            img.ImageRectSize = Vector2.new(0, 0) img.ImageRectOffset = Vector2.new(0, 0)
            img.Visible = true glyph.Visible = false
        else
            img.Visible = false glyph.Visible = true
            local key = tostring(n or "")
            glyph.Text = Glyphs[key] or key:sub(1, 1):upper()
        end
    end
    function api.Color(c, animated)
        if animated then play(img, 0.2, {ImageColor3 = c}) play(glyph, 0.2, {TextColor3 = c})
        else img.ImageColor3 = c glyph.TextColor3 = c end
    end
    api.Set(name)
    return api
end

local function isPointer(i) return i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch end
local function v2(input) return Vector2.new(input.Position.X, input.Position.Y) end

local function makeDraggable(handles, target, opts)
    opts = opts or {}
    local state = { dragging = false, moved = false, startInput = Vector2.new(), startPos = Vector2.new(), lastInput = Vector2.new(), lastTime = 0, velocity = Vector2.new(), currentPos = Vector2.new(), targetPos = Vector2.new(), lastHit = {x = 0, y = 0}, runConn = nil }
    local smoothing = opts.smoothing or 26
    local function hit(axis, dir, strength)
        if not opts.onBump then return end
        local now = os.clock()
        if now - state.lastHit[axis] < 0.22 then return end
        state.lastHit[axis] = now
        opts.onBump(axis, dir, strength or 1)
    end
    local function screenToPosition(screenPos)
        local parent = target.Parent
        if not parent then return screenPos end
        local parentPos = parent.AbsolutePosition
        local size = target.AbsoluteSize
        local anchor = target.AnchorPoint
        return screenPos - parentPos + Vector2.new(size.X * anchor.X, size.Y * anchor.Y)
    end
    local function step(dt)
        if not target.Parent then
            if state.runConn then state.runConn:Disconnect() state.runConn = nil end
            return
        end
        if not state.dragging then
            state.targetPos = state.targetPos + state.velocity * dt
            state.velocity = state.velocity * math.exp(-dt * 7)
            if state.velocity.Magnitude < 2 then state.velocity = Vector2.new() end
            if opts.clamp then
                local want = state.targetPos
                local clamped = opts.clamp(want)
                local dx, dy = want.X - clamped.X, want.Y - clamped.Y
                if math.abs(dx) > 0.5 then hit("x", dx > 0 and 1 or -1, math.min(1, math.abs(dx) / 80)) state.velocity = Vector2.new(-state.velocity.X * 0.32, state.velocity.Y) end
                if math.abs(dy) > 0.5 then hit("y", dy > 0 and 1 or -1, math.min(1, math.abs(dy) / 80)) state.velocity = Vector2.new(state.velocity.X, -state.velocity.Y * 0.32) end
                state.targetPos = clamped
            end
        end
        local alpha = 1 - math.exp(-dt * smoothing)
        state.currentPos = state.currentPos:Lerp(state.targetPos, alpha)
        local p = screenToPosition(state.currentPos)
        target.Position = UDim2.fromOffset(math.floor(p.X + 0.5), math.floor(p.Y + 0.5))
        if not state.dragging and state.velocity.Magnitude < 0.6 and (state.currentPos - state.targetPos).Magnitude < 0.6 then
            state.currentPos = state.targetPos
            if state.runConn then state.runConn:Disconnect() state.runConn = nil end
        end
    end
    local function ensureRun() if state.runConn then return end state.runConn = RunService.RenderStepped:Connect(step) end
    for _, h in ipairs(handles) do
        if h:IsA("GuiObject") then h.Active = true if h:IsA("TextButton") then h.AutoButtonColor = false end end
        keep(h.InputBegan:Connect(function(input)
            if not isPointer(input) then return end
            if opts.canDrag and not opts.canDrag() then return end
            state.dragging = true state.moved = false
            local p = target.AbsolutePosition
            state.startInput = v2(input) state.startPos = p
            state.currentPos = p state.targetPos = p
            state.lastInput = v2(input) state.lastTime = os.clock()
            state.velocity = Vector2.new()
            ensureRun()
            if opts.onBegin then opts.onBegin() end
        end))
        keep(UserInputService.InputChanged:Connect(function(input)
            if not state.dragging then return end
            local isMouse = input.UserInputType == Enum.UserInputType.MouseMovement and UserInputService:IsMouseButtonPressed(Enum.UserInputType.MouseButton1)
            local isTouch = input.UserInputType == Enum.UserInputType.Touch
            if not isMouse and not isTouch then return end
            local now = os.clock()
            local newPos = v2(input)
            local dt = now - state.lastTime
            if dt > 0.001 and dt < 0.25 then
                local inst = (newPos - state.lastInput) / dt
                state.velocity = state.velocity:Lerp(inst, 0.4)
            end
            state.lastInput = newPos state.lastTime = now
            local delta = newPos - state.startInput
            if not state.moved and delta.Magnitude < 3 then return end
            state.moved = true
            local want = state.startPos + delta
            if opts.clamp then
                local clamped = opts.clamp(want)
                local dx, dy = want.X - clamped.X, want.Y - clamped.Y
                if math.abs(dx) > 0.5 then hit("x", dx > 0 and 1 or -1, math.min(1, math.abs(dx) / 80)) end
                if math.abs(dy) > 0.5 then hit("y", dy > 0 and 1 or -1, math.min(1, math.abs(dy) / 80)) end
                want = clamped
            end
            state.targetPos = want
            if opts.onMove then opts.onMove(want) end
        end))
        keep(UserInputService.InputEnded:Connect(function(input)
            if not state.dragging then return end
            if input.UserInputType ~= Enum.UserInputType.MouseButton1 and input.UserInputType ~= Enum.UserInputType.Touch then return end
            state.dragging = false
            local maxV = opts.maxVelocity or 2400
            if state.velocity.Magnitude > maxV then state.velocity = state.velocity.Unit * maxV end
            if opts.onEnd then opts.onEnd(state.moved) end
            if not state.moved and opts.onClick then opts.onClick() end
        end))
    end
end

local function makeFirer(getValue, run)
    local last = {} local busy = false local api = {}
    function api.Fire()
        if busy then return end
        busy = true
        task.spawn(function()
            while true do
                local v = getValue()
                if v == last then break end
                last = v
                pcall(run, v)
            end
            busy = false
        end)
    end
    function api.Sync(v) last = v end
    return api
end

local function onAccent()
    local c = Pal.Accent
    if (c.R * 0.299 + c.G * 0.587 + c.B * 0.114) > 0.62 then return Color3.fromRGB(16, 16, 22) end
    return Color3.new(1, 1, 1)
end

local Metrics = {fps = 60, ping = 0, mem = 0}
do
    local frames, clock, sample = 0, 0, 0
    keep(RunService.RenderStepped:Connect(function(dt)
        frames = frames + 1 clock = clock + dt sample = sample + dt
        if clock >= 0.5 then Metrics.fps = math.floor(frames / clock + 0.5) frames, clock = 0, 0 end
        if sample >= 1 then
            sample = 0
            local ok, v = pcall(function() return Stats.Network.ServerStatsItem["Data Ping"]:GetValue() end)
            if ok and v then Metrics.ping = math.floor(v + 0.5) end
            local okm, m = pcall(function() return Stats:GetTotalMemoryUsageMb() end)
            if okm and m then Metrics.mem = math.floor(m + 0.5) end
        end
    end))
end

local Detect = {}
local EXECUTOR_SIGNS = {
    {"Synapse", function() return syn and syn.protect_gui end}, {"Script-Ware", function() return ScriptWare end},
    {"Krnl", function() return KRNL_LOADED end}, {"Fluxus", function() return Fluxus end}, {"Wave", function() return Wave end},
    {"Electron", function() return electron end}, {"Sirhurt", function() return is_sirhurt_closure end},
    {"Solara", function() return solara end}, {"Delta", function() return delta end}, {"Codex", function() return codex end},
    {"AWP", function() return AWP end}, {"Swift", function() return swift end}, {"Trigon", function() return trigon end},
    {"Cactus", function() return env and env.CactusLibInstance end},
}
function Detect.executor()
    if type(identifyexecutor) == "function" then
        local ok, name, ver = pcall(identifyexecutor)
        if ok and name and name ~= "" and tostring(name):lower() ~= "unknown" then return tostring(name), ver and tostring(ver) or nil end
    end
    for _, entry in ipairs(EXECUTOR_SIGNS) do local ok, res = pcall(entry[2]) if ok and res then return entry[1], nil end end
    return nil, nil
end
function Detect.supportsScript()
    local caps = 0
    if type(game.HttpGet) == "function" or type(game.http_get) == "function" then caps = caps + 1 end
    if type(writefile) == "function" then caps = caps + 1 end
    if type(hookfunction) == "function" or type(hookfunc) == "function" then caps = caps + 1 end
    if type(getgenv) == "function" then caps = caps + 1 end
    return caps >= 3
end
local friendsCache = nil
local function fetchFriends()
    if friendsCache then return friendsCache end
    local list = {}
    local ok, pages = pcall(function() return Players:GetFriendsAsync(LocalPlayer.UserId) end)
    if ok and pages then
        local guard = 0
        while guard < 25 do
            guard = guard + 1
            local pageOk, page = pcall(function() return pages:GetCurrentPage() end)
            if not pageOk or type(page) ~= "table" then break end
            for _, f in ipairs(page) do list[#list + 1] = {Id=f.Id, Username=f.Username, DisplayName=f.DisplayName, IsOnline=f.IsOnline} end
            if pages.IsFinished then break end
            local advOk = pcall(function() pages:AdvanceToNextPageAsync() end)
            if not advOk then break end
        end
    end
    friendsCache = list
    return list
end
function Detect.friendStats()
    local list = fetchFriends()
    local inServer, online, offline = {}, 0, 0
    local inGame = {}
    for _, p in ipairs(Players:GetPlayers()) do inGame[p.UserId] = true end
    for _, f in ipairs(list) do
        if inGame[f.Id] then inServer[#inServer + 1] = f end
        if f.IsOnline then online = online + 1 else offline = offline + 1 end
    end
    return { total=#list, online=online, offline=offline, inServer=inServer }
end
Cactus.Detect = Detect
Cactus._fetchFriends = fetchFriends

local Popup = {}
local catcher = mk("TextButton", {Name = "PopupCatcher", Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, Visible = false, ZIndex = 60, Parent = Root})
catcher.Activated:Connect(function() Popup.close() end)
function Popup.close(instant)
    local cur = Popup.current
    if not cur then return end
    Popup.current = nil
    catcher.Visible = false
    if cur.follow then cur.follow:Disconnect() end
    if cur.onClose then task.spawn(cur.onClose) end
    if instant then cur.frame:Destroy() return end
    play(cur.frame, 0.2, {Size = UDim2.fromOffset(cur.w, 0)}, Enum.EasingStyle.Quart, Enum.EasingDirection.In)
    for _, d in ipairs(cur.frame:GetDescendants()) do
        if d:IsA("UIStroke") then play(d, 0.2, {Transparency = 1}, Enum.EasingStyle.Quart, Enum.EasingDirection.In) end
    end
    task.delay(0.32, function() if cur.frame.Parent then cur.frame:Destroy() end end)
end
function Popup.open(anchor, o)
    Popup.close(true)
    local sc = currentScale
    local w = o.width or math.max(120, anchor.AbsoluteSize.X / sc)
    local view = viewport()
    local a, s = anchor.AbsolutePosition, anchor.AbsoluteSize
    local gap = 4
    local below = view.Y - (a.Y + s.Y) - gap - 8
    local above = a.Y - gap - 8
    local h = o.height
    local up = false
    if h * sc > below then
        if below >= 130 or below >= above then h = math.max(70, below / sc)
        else up = true h = math.min(h, math.max(70, above / sc)) end
    end
    local frame = mk("Frame", {Name = "Popup", AnchorPoint = Vector2.new(0, up and 1 or 0), Size = UDim2.fromOffset(w, 0), ClipsDescendants = true, ZIndex = 61, Parent = Root})
    bind(frame, "BackgroundColor3", "Surface")
    round(frame, 12)
    outline(frame, "Stroke", 1.2, 0.1)
    mk("UIScale", {Scale = sc, Parent = frame})
    local function place()
        local v = viewport()
        local pa, ps = anchor.AbsolutePosition, anchor.AbsoluteSize
        local x = pa.X
        if o.align == "right" then x = pa.X + ps.X - w * sc end
        x = math.clamp(x, 6, math.max(6, v.X - w * sc - 6))
        local y = up and (pa.Y - gap) or (pa.Y + ps.Y + gap)
        frame.Position = UDim2.fromOffset(x, y)
    end
    place()
    o.build(frame, w, h)
    catcher.Visible = true
    local cur = {frame = frame, w = w, owner = o.owner, onClose = o.onClose}
    cur.follow = RunService.RenderStepped:Connect(function()
        if not anchor.Parent then Popup.close(true) return end
        place()
    end)
    Popup.current = cur
    play(frame, 0.28, {Size = UDim2.fromOffset(w, h)}, Enum.EasingStyle.Back)
    return frame
end

local themeListeners, customAccent, rainbowConn = {}, nil, nil
local function setTheme(name, animated)
    if not Themes[name] then return end
    themeName = name customAccent = nil loadPalette(name) refreshTheme(animated)
    task.defer(function() refreshTheme(false) end) task.delay(0.05, function() refreshTheme(false) end)
    for _, fn in ipairs(themeListeners) do pcall(fn, name) end
end
local function setAccent(c1, c2)
    customAccent = {c1, c2 or c1:Lerp(Color3.new(1, 1, 1), 0.25)}
    Pal.Accent = customAccent[1] Pal.Accent2 = customAccent[2]
    refreshTheme(true, true) task.defer(function() refreshTheme(false, true) end)
end
local function setRainbow(on)
    if on and not rainbowConn then
        local acc = 0
        rainbowConn = RunService.Heartbeat:Connect(function(dt)
            acc = acc + dt if acc < 0.066 then return end acc = 0
            local h = (os.clock() * 0.12) % 1
            Pal.Accent = Color3.fromHSV(h, 0.62, 1) Pal.Accent2 = Color3.fromHSV((h + 0.1) % 1, 0.55, 1)
            refreshTheme(false, true)
        end)
    elseif not on and rainbowConn then
        rainbowConn:Disconnect() rainbowConn = nil loadPalette(themeName)
        if customAccent then Pal.Accent, Pal.Accent2 = customAccent[1], customAccent[2] end
        refreshTheme(true)
    end
end
function Cactus:SetTheme(name) setTheme(name, true) end
function Cactus:SetAccent(c1, c2) setAccent(c1, c2) end
function Cactus:SetRainbow(on) setRainbow(on and true or false) end
function Cactus:SetFont(name) setFont(name) end
function Cactus:GetThemes() local o = {} for _, n in ipairs(ThemeOrder) do o[#o + 1] = n end return o end
function Cactus:AddTheme(name, data) if not Themes[name] then ThemeOrder[#ThemeOrder + 1] = name end Themes[name] = data end
function Cactus:SetAnimationSpeed(s) animSpeed = math.clamp(tonumber(s) or 1, 0.1, 60) end
function Cactus:RefreshTheme() refreshTheme(false) end
function Cactus:SetAutosave(on, delay) Cactus.Autosave = on and true or false if delay then Cactus.AutosaveDelay = math.clamp(tonumber(delay) or 1.5, 0.2, 20) end end

-- =========================================================
-- NOTIFICATIONS
-- =========================================================
local Notes = {active = {}, queue = {}, byKey = {}, queuedKey = {}, max = 4, duration = 4, position = "TopRight", expanded = false}
local noteLayer = mk("Frame", {Name = "Notifications", BackgroundTransparency = 1, Size = UDim2.fromScale(1, 1), ZIndex = 100, Parent = Root})
local CORNERS = {
    TopRight     = {ax = 1,   ay = 0, dy =  1}, TopLeft      = {ax = 0,   ay = 0, dy =  1},
    TopCenter    = {ax = 0.5, ay = 0, dy =  1}, BottomRight  = {ax = 1,   ay = 1, dy = -1},
    BottomLeft   = {ax = 0,   ay = 1, dy = -1}, BottomCenter = {ax = 0.5, ay = 1, dy = -1},
}
local PEEK = 12 local EDGE = 16 local GAP = 8 local noteLoop local collapseToken = 0

local function cornerOf() return CORNERS[Notes.position] or CORNERS.TopRight end
local function stackWidth() local v = viewport() return math.clamp(math.floor(v.X - 32), 260, 360) end
local function spawnOffset(c) if c.ax == 1 then return 120, 0 end if c.ax == 0 then return -120, 0 end return 0, -120 * c.dy end
local function edgeOffset(c) local xOff = (c.ax == 0.5) and 0 or (c.ax == 1 and -EDGE or EDGE) local yOff = (c.ay == 0) and EDGE or -EDGE return xOff, yOff end
local function anyHovered() for _, n in ipairs(Notes.active) do if n.hover then return true end end return false end

local function layoutAll(animated)
    local c = cornerOf()
    local w = stackWidth()
    local cum = 0
    for i, n in ipairs(Notes.active) do
        if n.frame and n.frame.Parent and not n.dying and not n.dragging then
            local depth = i - 1
            n.depth = depth
            local h = n.height or 70
            local xOff, yOff = edgeOffset(c)
            local sc, pos
            if Notes.expanded then
                pos = UDim2.new(c.ax, xOff, c.ay, yOff + cum * c.dy)
                sc = 1
                cum = cum + h + GAP
            else
                sc  = math.max(0.72, 1 - depth * 0.045)
                pos = UDim2.new(c.ax, xOff, c.ay, yOff + depth * PEEK * c.dy)
            end
            n.frame.ZIndex = 300 - i
            if animated then
                play(n.frame, 0.46, {Position = pos, Size = UDim2.fromOffset(w, h)}, Enum.EasingStyle.Quart, Enum.EasingDirection.Out)
                play(n.scaleObj, 0.46, {Scale = sc}, Enum.EasingStyle.Quart, Enum.EasingDirection.Out)
            else
                n.frame.Position = pos n.frame.Size = UDim2.fromOffset(w, h) n.scaleObj.Scale = sc
            end
        end
    end
end

local function restyleNotifications()
    for _, n in ipairs(Notes.active) do
        if n and not n.dying and n.frame and n.frame.Parent then
            local bg = Pal.Surface
            n.frame.BackgroundColor3 = bg
            if n.stroke then n.stroke.Color = Pal.Stroke end
            if n.title then n.title.TextColor3 = Pal.Text end
            if n.body then n.body.TextColor3 = Pal.Sub end
            if n.close then
                n.close.TextColor3 = Pal.Sub
                n.close.BackgroundColor3 = Pal.Elevated
            end
            if n.icon and n.icon.Color then n.icon.Color(accentOn(bg), true) end
            for _, btn in pairs(n.actionButtons or {}) do
                if btn and btn.Parent then
                    local idx = tonumber(string.match(btn.Name, "%d+"))
                    local action = n.actions and n.actions[idx]
                    if action and action.Primary then
                        btn.BackgroundColor3 = Pal.Accent
                        btn.TextColor3 = readableOn(Pal.Accent)
                    else
                        btn.BackgroundColor3 = Pal.Elevated
                        btn.TextColor3 = accentOn(bg)
                    end
                end
            end
        end
    end
end
onTheme(restyleNotifications)

local function tryExpand() collapseToken = collapseToken + 1 if not Notes.expanded then Notes.expanded = true layoutAll(true) end end
local function tryCollapse()
    collapseToken = collapseToken + 1 local mine = collapseToken
    task.delay(0.22, function() if mine == collapseToken and not anyHovered() and Notes.expanded then Notes.expanded = false layoutAll(true) end end)
end

local spawnNote, dismissNote, promoteQueue
local function ensureNoteLoop()
    if noteLoop then return end
    noteLoop = RunService.Heartbeat:Connect(function(dt)
        local now = os.clock()
        for i = #Notes.active, 1, -1 do
            local n = Notes.active[i]
            if n and not n.dying and not n.sticky then
                if n.hover or n.dragging then n.expires = (n.expires or now) + dt end
                local left = (n.expires or now) - now
                if not n.custom and n.bar and n.bar.Parent and n.time and n.time > 0 then
                    local ratio = math.clamp(left / n.time, 0, 1)
                    n.bar.Size = UDim2.new(ratio, 0, 1, 0)
                end
                if left <= 0 then dismissNote(n) end
            end
        end
        if #Notes.active == 0 and noteLoop then noteLoop:Disconnect() noteLoop = nil end
    end)
end

spawnNote = function(entry)
    local cfg, handle = entry.cfg, entry.handle
    local w = math.clamp(stackWidth() + 30, 290, 390)
    local c = cornerOf()
    local xOff, yOff = edgeOffset(c)
    local spawnX, spawnY = spawnOffset(c)
    local actions = cfg.Actions or cfg.Buttons or {}
    local hasActions = type(actions) == "table" and #actions > 0
    local bodyText = tostring(cfg.Content or "")
    local titleText = tostring(cfg.Name or cfg.Title or "Notification")
    local n = {
        key = entry.key, count = entry.count, handle = handle, height = 88, depth = 0,
        time = math.max(1, tonumber(cfg.Time) or Notes.duration),
        sticky = cfg.Sticky == true or hasActions,
        spawned = false, dragging = false, hover = false, dying = false,
        custom = hasActions,
        actions = actions,
    }
    n.expires = os.clock() + n.time

    local frame = mk("CanvasGroup", {
        Name = hasActions and "PromptNotification" or "Notification",
        AnchorPoint = Vector2.new(c.ax, c.ay),
        Position = UDim2.new(c.ax, xOff + spawnX, c.ay, yOff + spawnY),
        Size = UDim2.fromOffset(w, n.height),
        BackgroundColor3 = Pal.Surface,
        BackgroundTransparency = 0.03, GroupTransparency = 1,
        ZIndex = 300, Parent = noteLayer,
    })
    round(frame, 10)
    local frameStroke = mk("UIStroke", {
        Thickness = 1, Transparency = 0.58,
        ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
        Color = Pal.Stroke, Parent = frame,
    })
    n.scaleObj = mk("UIScale", {Scale = 0.92, Parent = frame})

    local iconWrap = mk("Frame", {
        Position = UDim2.fromOffset(14, 16), Size = UDim2.fromOffset(24, 24),
        BackgroundTransparency = 1, ZIndex = 302, Parent = frame,
    })
    local icon = makeIcon(iconWrap, cfg.Icon or firstIcon(StatusIcons[entry.kind]) or "zap",
        20, false, {AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), ZIndex = 303})
    icon.Color(accentOn(Pal.Surface))

    local title = tx("TextLabel", {
        Name = "Title", Text = titleText, TextSize = 14, Font = Fonts[currentFont][3],
        Position = UDim2.fromOffset(56, 14), Size = UDim2.new(1, -94, 0, 22),
        TextXAlignment = Enum.TextXAlignment.Left, TextTruncate = Enum.TextTruncate.AtEnd,
        ZIndex = 303, Parent = frame,
    }, 3)
    title.TextColor3 = Pal.Text

    local close = tx("TextButton", {
        Name = "Dismiss", Text = "×", TextSize = 19,
        Position = UDim2.new(1, -38, 0, 8), Size = UDim2.fromOffset(28, 28),
        BackgroundTransparency = 1, ZIndex = 304, Parent = frame,
    }, 3)
    close.TextColor3 = Pal.Sub
    close.Activated:Connect(function() dismissNote(n) end)
    close.MouseEnter:Connect(function() play(close, 0.12, {BackgroundTransparency = 0.72, BackgroundColor3 = Pal.Elevated}) end)
    close.MouseLeave:Connect(function() play(close, 0.15, {BackgroundTransparency = 1}) end)

    local body = tx("TextLabel", {
        Name = "Content", Text = bodyText, TextSize = 12,
        Position = UDim2.fromOffset(56, 42), Size = UDim2.new(1, -78, 0, 0),
        AutomaticSize = Enum.AutomaticSize.Y, TextWrapped = true,
        TextXAlignment = Enum.TextXAlignment.Left, TextYAlignment = Enum.TextYAlignment.Top,
        Visible = bodyText ~= "", ZIndex = 303, Parent = frame,
    }, 1)
    body.TextColor3 = Pal.Sub

    if hasActions then
        local actionRow = mk("Frame", {
            Name = "Actions", AnchorPoint = Vector2.new(0, 1),
            Position = UDim2.new(0, 56, 1, -12), Size = UDim2.new(1, -72, 0, 36),
            BackgroundTransparency = 1, ZIndex = 304, Parent = frame,
        })
        mk("UIListLayout", {
            FillDirection = Enum.FillDirection.Horizontal,
            HorizontalAlignment = Enum.HorizontalAlignment.Left,
            VerticalAlignment = Enum.VerticalAlignment.Center,
            Padding = UDim.new(0, 10), SortOrder = Enum.SortOrder.LayoutOrder,
            Parent = actionRow,
        })
        for i, action in ipairs(actions) do
            local label = tostring(action.Name or action.Label or (i == 1 and "Proceed" or "Undo"))
            local textSize = TextService:GetTextSize(label, 12, Fonts[currentFont][1], Vector2.new(180, 30))
            local btn = tx("TextButton", {
                Name = "Action_" .. i, Text = label, TextSize = 12,
                Size = UDim2.fromOffset(math.clamp(textSize.X + 30, 72, 120), 36),
                BackgroundTransparency = action.Primary and 0 or 1,
                LayoutOrder = i, ZIndex = 305, Parent = actionRow,
            }, action.Primary and 3 or 2)
            round(btn, 5)
            if action.Primary then
                btn.BackgroundColor3 = Pal.Accent
                btn.TextColor3 = readableOn(Pal.Accent)
            else
                btn.TextColor3 = accentOn(Pal.Surface)
            end
            btn.Activated:Connect(function()
                if n.dying then return end
                dismissNote(n)
                if type(action.Callback) == "function" then
                    task.spawn(function()
                        local ok, err = pcall(action.Callback)
                        if not ok then Cactus:MakeNotification({Name = "Action failed", Content = tostring(err), Type = "Error"}) end
                    end)
                end
            end)
        end
    end

    n.frame, n.title, n.body = frame, title, body
    n.stroke, n.icon, n.close = frameStroke, icon, close
    n.actionButtons = {}
    for _, child in ipairs(frame:GetDescendants()) do
        if child:IsA("TextButton") and string.sub(child.Name, 1, 7) == "Action_" then
            local index = tonumber(string.match(child.Name, "%d+"))
            n.actionButtons[index or (#n.actionButtons + 1)] = child
        end
    end
    frame.MouseEnter:Connect(function()
        n.hover = true
        tryExpand()
        play(frameStroke, 0.15, {Transparency = 0.48})
    end)
    frame.MouseLeave:Connect(function()
        n.hover = false
        tryCollapse()
        play(frameStroke, 0.2, {Transparency = 0.78})
    end)

    task.defer(function()
        if n.dying or not frame.Parent then return end
        local bodyH = 0
        if bodyText ~= "" then
            local sz = TextService:GetTextSize(bodyText, 12, Fonts[currentFont][1], Vector2.new(w - 82, 1000))
            bodyH = math.max(15, math.min(60, math.ceil(sz.Y / 15) * 15))
            body.Size = UDim2.new(1, -78, 0, bodyH)
        end
        n.height = hasActions and (42 + bodyH + 58) or math.max(76, 42 + bodyH + 18)
        if n.spawned then layoutAll(true) end
    end)

    table.insert(Notes.active, 1, n)
    if entry.dedupe then Notes.byKey[n.key] = n end
    handle.n = n
    task.delay(0.01, function()
        if n.dying or not frame.Parent then return end
        n.spawned = true
        layoutAll(true)
        play(frame, 0.38, {GroupTransparency = 0}, Enum.EasingStyle.Quart, Enum.EasingDirection.Out)
    end)
    if not n.sticky then ensureNoteLoop() end
    return n
end

dismissNote = function(n)
    if not n or n.dying then return end
    n.dying = true
    for i, x in ipairs(Notes.active) do if x == n then table.remove(Notes.active, i) break end end
    if Notes.byKey[n.key] == n then Notes.byKey[n.key] = nil end
    if n.hover then n.hover = false tryCollapse() end

    if n.frame and n.frame.Parent then
        local c = cornerOf()
        if n.depth == 0 or n.moved then
            local dx, dy = spawnOffset(c)
            local curPos = n.frame.Position
            local targetPos = UDim2.new(curPos.X.Scale, curPos.X.Offset + dx, curPos.Y.Scale, curPos.Y.Offset + dy)
            play(n.frame, 0.42, {Position = targetPos}, Enum.EasingStyle.Quart, Enum.EasingDirection.In)
            play(n.frame, 0.34, {GroupTransparency = 1}, Enum.EasingStyle.Quart, Enum.EasingDirection.In)
            play(n.scaleObj, 0.42, {Scale = 0.85}, Enum.EasingStyle.Quart, Enum.EasingDirection.In)
        else
            play(n.frame, 0.3, {GroupTransparency = 1}, Enum.EasingStyle.Quart, Enum.EasingDirection.In)
            play(n.scaleObj, 0.3, {Scale = 0.85}, Enum.EasingStyle.Quart, Enum.EasingDirection.In)
        end
        local f = n.frame
        task.delay(0.46, function() if f and f.Parent then f:Destroy() end end)
    end
    layoutAll(true)
    promoteQueue()
end

promoteQueue = function()
    while #Notes.active < Notes.max and #Notes.queue > 0 do
        local entry = table.remove(Notes.queue, 1)
        Notes.queuedKey[entry.key] = nil
        spawnNote(entry)
    end
end

function Cactus:MakeNotification(cfg)
    if type(cfg) ~= "table" then cfg = {Content = tostring(cfg)} end
    local kind    = Status[cfg.Type] and cfg.Type or "Info"
    local name    = tostring(cfg.Name or cfg.Title or "Notification")
    local content = tostring(cfg.Content or "")
    local key     = kind .. "|" .. name .. "|" .. content
    local dedupe  = not cfg.Sticky and not (type(cfg.Actions) == "table" and #cfg.Actions > 0)
    if dedupe then
        local live = Notes.byKey[key]
        if live and not live.dying then return live.handle end
        local waiting = Notes.queuedKey[key]
        if waiting then return waiting.handle end
    end
    local handle = {}
    function handle:Dismiss() if handle.n then dismissNote(handle.n) end end
    function handle:SetTitle(t) if handle.n and handle.n.title then handle.n.title.Text = tostring(t) end end
    function handle:SetContent(t) if handle.n and handle.n.body then handle.n.body.Text = tostring(t) end end
    local entry = {cfg = cfg, kind = kind, key = key, count = 1, handle = handle, dedupe = dedupe}
    if Notes.suspended or #Notes.active >= Notes.max then
        Notes.queue[#Notes.queue + 1] = entry
        if dedupe then Notes.queuedKey[key] = entry end
    else
        spawnNote(entry)
    end
    return handle
end

function Cactus:Notify(cfg) return Cactus:MakeNotification(cfg) end
function Cactus:Prompt(cfg)
    cfg = cfg or {}
    cfg.Sticky = true
    cfg.Actions = cfg.Actions or cfg.Buttons or {
        {Name = "Proceed", Primary = true},
        {Name = "Undo"},
    }
    return Cactus:MakeNotification(cfg)
end
function Cactus:SetNotificationLimit(n) Notes.max = math.clamp(math.floor(tonumber(n) or 5), 1, 10) end
function Cactus:SetNotificationTime(s) Notes.duration = math.clamp(tonumber(s) or 4, 1, 30) end
function Cactus:SetNotificationPosition(name)
    if not CORNERS[name] then return end
    Notes.position = name
    for _, n in ipairs(Notes.active) do
        if n.frame then local c = CORNERS[name] n.frame.AnchorPoint = Vector2.new(c.ax, c.ay) end
    end
    layoutAll(true)
end
function Cactus:ClearNotifications() Notes.queue = {} Notes.queuedKey = {} for i = #Notes.active, 1, -1 do dismissNote(Notes.active[i]) end end

local adConn = nil
local function fireCactusAd()
    pcall(function() Cactus:MakeNotification({Name = "CactusLib", Content = "Enjoying the UI? Check us out!", Type = "Info", Icon = "cactus", Time = 5}) end)
end
local function startCactusAds()
    if adConn then return end
    task.spawn(function() task.wait(1.5) fireCactusAd() end)
    adConn = task.spawn(function() while true do task.wait(Cactus.AdInterval or 600) fireCactusAd() end end)
end
Cactus._fireAd = fireCactusAd
Cactus._startAds = startCactusAds

-- =========================================================
-- DIALOG
-- =========================================================
function Cactus:Dialog(cfg)
    cfg = cfg or {}
    local layer = mk("TextButton", {Name="Dialog", Size=UDim2.fromScale(1,1), BackgroundColor3=Color3.new(0,0,0), BackgroundTransparency=1, ZIndex=200, Parent=Root})
    local w = math.clamp(viewport().X - 32, 260, 380)
    local box = mk("CanvasGroup", {AnchorPoint=Vector2.new(0.5,0.5), Position=UDim2.fromScale(0.5,0.5), Size=UDim2.fromOffset(w,0), AutomaticSize=Enum.AutomaticSize.Y, GroupTransparency=1, ZIndex=201, Parent=layer})
    bind(box, "BackgroundColor3", "Surface") box.BackgroundTransparency = 0.14 round(box, 12) outline(box, "Stroke", 1.2, 0.1)
    local sc = mk("UIScale", {Scale=0.9, Parent=box})
    local col = mk("Frame", {Size=UDim2.new(1,0,0,0), AutomaticSize=Enum.AutomaticSize.Y, BackgroundTransparency=1, Parent=box})
    inset(col, 20, 20, 20, 20) stack(col, 10)
    tx("TextLabel", {Text=tostring(cfg.Title or "Confirm"), TextSize=16, Size=UDim2.new(1,0,0,0), AutomaticSize=Enum.AutomaticSize.Y, TextWrapped=true, LayoutOrder=1, Parent=col}, 3)
    if cfg.Content and cfg.Content ~= "" then tx("TextLabel", {Text=tostring(cfg.Content), TextSize=13, Size=UDim2.new(1,0,0,0), AutomaticSize=Enum.AutomaticSize.Y, TextWrapped=true, LayoutOrder=2, Parent=col}, 1, "Sub") end
    local row = mk("Frame", {Size=UDim2.new(1,0,0,40), BackgroundTransparency=1, LayoutOrder=3, Parent=col})
    mk("UIListLayout", {FillDirection=Enum.FillDirection.Horizontal, HorizontalAlignment=Enum.HorizontalAlignment.Right, VerticalAlignment=Enum.VerticalAlignment.Bottom, Padding=UDim.new(0,10), SortOrder=Enum.SortOrder.LayoutOrder, Parent=row})
    local dialog = {} local closed = false
    function dialog:Close()
        if closed then return end closed = true
        play(layer, 0.22, {BackgroundTransparency = 1}) fadeGroup(box, 0.24, 1, Enum.EasingStyle.Quart, Enum.EasingDirection.In) play(sc, 0.24, {Scale = 0.94}) task.delay(0.34, function() layer:Destroy() end)
    end
    for i, b in ipairs(cfg.Buttons or {{Name="OK", Primary=true}}) do
        local label = tostring(b.Name or "OK")
        local size = TextService:GetTextSize(label, 13, Fonts[currentFont][3], Vector2.new(400, 34))
        local btn = tx("TextButton", {Text=label, Size=UDim2.fromOffset(math.max(80, size.X + 30), 36), LayoutOrder=i, TextXAlignment=Enum.TextXAlignment.Center, BackgroundTransparency=0, ZIndex=202, Parent=row}, 3)
        round(btn, 6)
        if b.Primary then
            if b.Danger then btn.BackgroundColor3 = Status.Error btn.TextColor3 = Color3.new(1, 1, 1) else bind(btn, "BackgroundColor3", "Accent") btn.TextColor3 = onAccent() end
        else bind(btn, "BackgroundColor3", "Elevated") end
        btn.Activated:Connect(function() dialog:Close() if b.Callback then task.spawn(function() local ok, err = pcall(b.Callback) if not ok then Cactus:MakeNotification({Name="Action failed", Content=tostring(err), Type="Error"}) end end) end end)
    end
    layer.Activated:Connect(function() if cfg.Dismissable ~= false then dialog:Close() end end)
    play(layer, 0.25, {BackgroundTransparency = 0.55}) fadeGroup(box, 0.3, 0, Enum.EasingStyle.Quart) play(sc, 0.4, {Scale = 1}, Enum.EasingStyle.Back)
    return dialog
end

-- =========================================================
-- CONFIG SYSTEM
-- =========================================================
local flagRefs, flagOrder, initFires, saveToken = {}, {}, {}, 0
local function encode(v)
    local t = typeof(v)
    if t == "Color3" then return {t="c", r=v.R, g=v.G, b=v.B}
    elseif t == "EnumItem" then return {t="k", n=v.Name, e=tostring(v.EnumType)}
    elseif t == "table" then local list = {} for i, x in ipairs(v) do list[i] = x end return {t="l", v=list} end
    if v == nil then return {t="k"} end
    return v
end
local function decode(v)
    if type(v) ~= "table" then return v end
    if v.t == "c" then return Color3.new(v.r, v.g, v.b)
    elseif v.t == "k" then
        if v.n == nil then return nil end
        if v.e and Enum[v.e] then local ok, item = pcall(function() return Enum[v.e][v.n] end) if ok and item then return item end end
        return Enum.KeyCode[v.n] or Enum.UserInputType[v.n]
    elseif v.t == "l" then return v.v end
    return v
end
local function fsReady() return type(writefile) == "function" and type(readfile) == "function" and type(isfile) == "function" and type(makefolder) == "function" and type(isfolder) == "function" end
local function cfgPath(name) return Cactus.Folder .. "/" .. name .. ".json" end
local function ensureFolder() if not isfolder(Cactus.Folder) then makefolder(Cactus.Folder) end end
local function snapshot() local data = {} for _, flag in ipairs(flagOrder) do local ref = flagRefs[flag] if ref.save then data[flag] = encode(ref.get()) end end return data end
function Cactus:SaveProfile(name) name = name or Cactus.Profile if not fsReady() then return false end return pcall(function() ensureFolder() writefile(cfgPath(name), HttpService:JSONEncode(snapshot())) end) end
function Cactus:LoadProfile(name) name = name or Cactus.Profile if not fsReady() then return false end local ok, data = pcall(function() if not isfile(cfgPath(name)) then return nil end return HttpService:JSONDecode(readfile(cfgPath(name))) end) if not ok or type(data) ~= "table" then return false end Cactus.Profile = name for _, flag in ipairs(flagOrder) do local ref = flagRefs[flag] if ref.save and data[flag] ~= nil then pcall(ref.set, decode(data[flag])) end end return true end
function Cactus:DeleteProfile(name) if not fsReady() or not delfile then return false end return pcall(function() if isfile(cfgPath(name or Cactus.Profile)) then delfile(cfgPath(name or Cactus.Profile)) end end) end
function Cactus:ListProfiles() local out = {} if not fsReady() or not listfiles then return out end pcall(function() ensureFolder() for _, p in ipairs(listfiles(Cactus.Folder)) do local n = p:match("([^/\\]+)%.json$") if n and n:sub(1,1) ~= "_" then out[#out + 1] = n end end end) table.sort(out) return out end
function Cactus:SetAutoload(name) if not fsReady() then return end pcall(function() ensureFolder() writefile(Cactus.Folder .. "/_meta.json", HttpService:JSONEncode({autoload = name})) end) end
function Cactus:GetAutoload() if not fsReady() then return nil end local ok, data = pcall(function() local p = Cactus.Folder .. "/_meta.json" if not isfile(p) then return nil end return HttpService:JSONDecode(readfile(p)) end) return ok and data and data.autoload or nil end
function Cactus:ExportConfig() return HttpService:JSONEncode(snapshot()) end
function Cactus:ImportConfig(str) local ok, data = pcall(function() return HttpService:JSONDecode(str) end) if not ok or type(data) ~= "table" then return false end for _, flag in ipairs(flagOrder) do local ref = flagRefs[flag] if ref.save and data[flag] ~= nil then pcall(ref.set, decode(data[flag])) end end return true end
local function queueSave() if not (Cactus.SaveConfig or Cactus.Autosave) or not Cactus._ready then return end saveToken = saveToken + 1 local mine = saveToken task.delay(Cactus.AutosaveDelay, function() if mine == saveToken then Cactus:SaveProfile() end end) end

local Hud = {enabled=false, style="Modern", scale=1, clock24=true, seconds=true, items={FPS=true, Ping=true, Clock=true, Memory=false, Name=false}, title="CactusLib", chips={}, elapsed=0}
local hudOrder = {"Name","FPS","Ping","Memory","Clock"}
local hudFrame = mk("Frame", {Name="HUD", BackgroundTransparency=1, AutomaticSize=Enum.AutomaticSize.XY, Size=UDim2.new(), Position=UDim2.fromOffset(120,10), Visible=false, ZIndex=90, Parent=Root})
stack(hudFrame, 6, Enum.FillDirection.Horizontal) mk("UIScale", {Parent=hudFrame})
local HudStyles = {
    Modern = {bg=function() return Pal.Surface end, bgT=0.12, radius=12, stroke=function() return Pal.Stroke end, strokeW=1, text=function() return Pal.Text end, font=Enum.Font.GothamBold, size=12, dot=true, padX=10, padY=6},
    Minimal = {bgT=1, radius=0, strokeW=0, text=function() return Pal.Text end, font=Enum.Font.GothamMedium, size=13, dot=true, padX=4, padY=2, textStroke=true},
    Neon = {bg=function() return Color3.fromRGB(8,8,14) end, bgT=0.1, radius=10, stroke=function() return Pal.Accent end, strokeW=1.5, text=function() return Pal.Accent end, font=Enum.Font.GothamBold, size=12, dot=false, padX=10, padY=6},
}
local HudStyleOrder = {"Modern","Minimal","Neon"}
local function hudStyleChip(item, c)
    local st = HudStyles[Hud.style] or HudStyles.Modern
    c.frame.BackgroundColor3 = st.bg and st.bg(item) or Color3.new(0,0,0)
    c.frame.BackgroundTransparency = st.bgT c.corner.CornerRadius = UDim.new(0, st.radius)
    c.stroke.Enabled = st.strokeW > 0 c.stroke.Thickness = st.strokeW c.stroke.Transparency = st.strokeT or 0.15
    if st.stroke then c.stroke.Color = st.stroke(item) end
    c.pad.PaddingLeft = UDim.new(0, st.padX) c.pad.PaddingRight = UDim.new(0, st.padX) c.pad.PaddingTop = UDim.new(0, st.padY) c.pad.PaddingBottom = UDim.new(0, st.padY)
    c.label.Font = st.font c.label.TextSize = st.size c.label.TextColor3 = st.text(item) c.label.TextStrokeTransparency = st.textStroke and 0.35 or 1 c.label.TextStrokeColor3 = Color3.new(0,0,0)
    c.dot.Visible = st.dot
end
local function hudText(item)
    local st = HudStyles[Hud.style] or HudStyles.Modern local pre = st.prefix or ""
    if item == "FPS" then return pre .. Metrics.fps .. " FPS" elseif item == "Ping" then return pre .. Metrics.ping .. " ms"
    elseif item == "Memory" then return pre .. Metrics.mem .. " MB" elseif item == "Name" then return pre .. Hud.title end
    local fmt = Hud.clock24 and (Hud.seconds and "%H:%M:%S" or "%H:%M") or (Hud.seconds and "%I:%M:%S %p" or "%I:%M %p") return pre .. os.date(fmt)
end
local function hudDotColor(item) if item == "FPS" then return Metrics.fps >= 50 and Status.Success or (Metrics.fps >= 30 and Status.Warning or Status.Error) elseif item == "Ping" then return Metrics.ping <= 90 and Status.Success or (Metrics.ping <= 170 and Status.Warning or Status.Error) elseif item == "Memory" then return Pal.Accent2 end return Pal.Accent end
local function hudUpdate() for item, c in pairs(Hud.chips) do c.label.Text = hudText(item) if c.dot.Visible then c.dot.BackgroundColor3 = hudDotColor(item) end end end
local function hudBuild()
    for _, c in pairs(Hud.chips) do c.frame:Destroy() end Hud.chips = {}
    for i, item in ipairs(hudOrder) do
        if Hud.items[item] then
            local frame = mk("Frame", {AutomaticSize=Enum.AutomaticSize.XY, Size=UDim2.new(), LayoutOrder=i, Parent=hudFrame})
            local c = {frame=frame} c.corner = mk("UICorner", {Parent=frame}) c.stroke = mk("UIStroke", {ApplyStrokeMode=Enum.ApplyStrokeMode.Border, Parent=frame}) c.pad = mk("UIPadding", {Parent=frame})
            mk("UIListLayout", {FillDirection=Enum.FillDirection.Horizontal, VerticalAlignment=Enum.VerticalAlignment.Center, Padding=UDim.new(0,6), SortOrder=Enum.SortOrder.LayoutOrder, Parent=frame})
            c.dot = mk("Frame", {Size=UDim2.fromOffset(8,8), LayoutOrder=1, Parent=frame}) round(c.dot, 4)
            c.label = mk("TextLabel", {BackgroundTransparency=1, AutomaticSize=Enum.AutomaticSize.XY, Size=UDim2.new(), LayoutOrder=2, Text="", Parent=frame})
            Hud.chips[item] = c hudStyleChip(item, c)
        end
    end
    hudUpdate()
end
local function hudRestyle() for item, c in pairs(Hud.chips) do hudStyleChip(item, c) end hudUpdate() end
function Hud.set(on) Hud.enabled = on and true or false hudFrame.Visible = Hud.enabled if Hud.enabled then hudBuild() end end
keep(RunService.Heartbeat:Connect(function(dt) if not Hud.enabled then return end Hud.elapsed = Hud.elapsed + dt if Hud.elapsed >= 0.25 then Hud.elapsed = 0 hudUpdate() end end))
makeDraggable({hudFrame}, hudFrame, {clamp=function(p) local v, s = viewport(), hudFrame.AbsoluteSize return Vector2.new(math.clamp(p.X, 0, math.max(0, v.X - s.X)), math.clamp(p.Y, 0, math.max(0, v.Y - s.Y))) end})
onTheme(function() if Hud.enabled then hudRestyle() end end)

local Watermark = {enabled=false, text="CactusLib", sub=nil, frame=nil}
function Watermark.set(on)
    Watermark.enabled = on and true or false
    if Watermark.enabled then
        if not Watermark.frame then
            local f = mk("Frame", {Name="Watermark", BackgroundColor3=Pal.Surface, BackgroundTransparency=0.15, Position=UDim2.new(0,16,0,16), Size=UDim2.fromOffset(180,40), ZIndex=95, Parent=Root})
            round(f, 12) local st = outline(f, "Stroke", 1.2, 0.4)
            local ico = makeIcon(f, "zap", 18, "Accent", {AnchorPoint=Vector2.new(0,0.5), Position=UDim2.new(0,12,0.5,0)})
            local lbl = tx("TextLabel", {Text=Watermark.text, TextSize=13, Position=UDim2.fromOffset(38,5), Size=UDim2.new(1,-46,0,16), ZIndex=96, Parent=f}, 3)
            local sub = tx("TextLabel", {Text=Watermark.sub or ("v"..Cactus.Version), TextSize=10, Position=UDim2.fromOffset(38,22), Size=UDim2.new(1,-46,0,14), ZIndex=96, Parent=f}, 1, "Sub")
            Watermark.frame = f Watermark.label = lbl Watermark.subLabel = sub Watermark.icon = ico
            makeDraggable({f}, f, {clamp=function(p) local v, s = viewport(), f.AbsoluteSize return Vector2.new(math.clamp(p.X, 0, v.X - s.X), math.clamp(p.Y, 0, v.Y - s.Y)) end})
            onTheme(function() if Watermark.frame then f.BackgroundColor3 = Pal.Surface st.Color = Pal.Stroke end end)
        end
        Watermark.frame.Visible = true fadeGroup(Watermark.frame, 0.25, 0)
    elseif Watermark.frame then Watermark.frame.Visible = false end
end
function Watermark.setText(t) Watermark.text = tostring(t) if Watermark.label then Watermark.label.Text = Watermark.text end end
function Watermark.setSub(t) Watermark.sub = tostring(t) if Watermark.subLabel then Watermark.subLabel.Text = Watermark.sub end end
Cactus.Watermark = Watermark Cactus.Hud = Hud

local kbEntries = {}
local kbFrame = mk("Frame", {Name="Keybinds", Size=UDim2.fromOffset(190,0), AutomaticSize=Enum.AutomaticSize.Y, Position=UDim2.fromOffset(16,150), Visible=false, ZIndex=90, Parent=Root})
bind(kbFrame, "BackgroundColor3", "Surface") round(kbFrame, 14) outline(kbFrame, "Stroke", 1.2, 0.15) inset(kbFrame, 10, 12, 12, 12) stack(kbFrame, 5) mk("UIScale", {Scale=1, Parent=kbFrame})
local kbVisible = false
local function keyText(k)
    if not k or typeof(k) ~= "EnumItem" then return "None" end
    local map = {LeftShift="LShift", RightShift="RShift", LeftControl="LCtrl", RightControl="RCtrl", LeftAlt="LAlt", RightAlt="RAlt", Backquote="`", Return="Enter"}
    local name = k.Name or "?" return map[name] or name
end
local function kbRebuild()
    for _, c in ipairs(kbFrame:GetChildren()) do if c:IsA("Frame") or c:IsA("TextLabel") then c:Destroy() end end
    tx("TextLabel", {Text="KEYBINDS", TextSize=11, Size=UDim2.new(1,0,0,16), LayoutOrder=0, Parent=kbFrame}, 3, "Accent")
    local shown = 0
    for i, e in ipairs(kbEntries) do
        local key = e.get()
        if key then
            shown = shown + 1
            local row = mk("Frame", {Size=UDim2.new(1,0,0,20), BackgroundTransparency=1, LayoutOrder=i, Parent=kbFrame})
            tx("TextLabel", {Text=e.name, Size=UDim2.new(1,-60,1,0), TextTruncate=Enum.TextTruncate.AtEnd, TextSize=12, Parent=row}, 2)
            tx("TextLabel", {Text=keyText(key), AnchorPoint=Vector2.new(1,0), Position=UDim2.fromScale(1,0), Size=UDim2.new(0,56,1,0), TextXAlignment=Enum.TextXAlignment.Right, TextSize=12, Parent=row}, 3, "Sub")
        end
    end
    if shown == 0 then tx("TextLabel", {Text="No binds", TextSize=12, Size=UDim2.new(1,0,0,18), LayoutOrder=1, Parent=kbFrame}, 1, "Sub") end
end
makeDraggable({kbFrame}, kbFrame, {clamp=function(p) local v, s = viewport(), kbFrame.AbsoluteSize return Vector2.new(math.clamp(p.X, 0, math.max(0, v.X - s.X)), math.clamp(p.Y, 0, math.max(0, v.Y - s.Y))) end})

local Stat = {}
function Stat.avatar(cb) task.spawn(function() local ok, img = pcall(function() return Players:GetUserThumbnailAsync(LocalPlayer.UserId, Enum.ThumbnailType.HeadShot, Enum.ThumbnailSize.Size150x150) end) if ok and img then cb(img) end end) end
function Stat.gameName(cb) task.spawn(function() local ok, info = pcall(function() return MarketplaceService:GetProductInfo(game.PlaceId) end) if ok and info and info.Name then cb(info.Name) end end) end
function Stat.humanoid() local ch = LocalPlayer.Character return ch and ch:FindFirstChildOfClass("Humanoid") end
function Stat.age() local d = LocalPlayer.AccountAge or 0 if d >= 365 then return string.format("%.1f yrs", d / 365) end return d .. " days" end
function Stat.session() local s = math.floor(os.clock() - (Cactus.Started or os.clock())) return string.format("%02d:%02d:%02d", math.floor(s/3600), math.floor(s/60)%60, s%60) end
function Stat.rows()
    local hum = Stat.humanoid() local root = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart") local pos = root and root.Position
    local rows = {
        {"Display name", LocalPlayer.DisplayName}, {"Username", "@"..LocalPlayer.Name}, {"User ID", tostring(LocalPlayer.UserId)}, {"Account age", Stat.age()},
        {"Membership", (tostring(LocalPlayer.MembershipType):gsub("Enum.MembershipType.",""))}, {"Team", LocalPlayer.Team and LocalPlayer.Team.Name or "None"},
        {"Health", hum and (math.floor(hum.Health).." / "..math.floor(hum.MaxHealth)) or "-"}, {"WalkSpeed", hum and string.format("%.0f", hum.WalkSpeed) or "-"},
        {"JumpPower", hum and string.format("%.0f", hum.UseJumpPower and hum.JumpPower or hum.JumpHeight) or "-"}, {"Position", pos and string.format("%d, %d, %d", pos.X, pos.Y, pos.Z) or "-"},
        {"FPS", Metrics.fps..""}, {"Ping", Metrics.ping.." ms"}, {"Memory", Metrics.mem.." MB"}, {"Players", #Players:GetPlayers().." / "..Players.MaxPlayers},
        {"Place ID", tostring(game.PlaceId)}, {"Server", game.JobId ~= "" and game.JobId:sub(1,8) or "Studio"}, {"Session", Stat.session()},
    }
    for _, r in ipairs(rows) do r[2] = tostring(r[2]) end
    return rows
end
Cactus.Started = os.clock()

-- =========================================================
-- WINDOW CONSTRUCTION (V9 Revamp - Player Pill Inside)
-- =========================================================
local Hooks = {attach=nil, _pending=nil}
local Sizes = {desktop={w=700,h=480,topH=50, sideW=200}, mobile={w=540,h=360,topH=46, sideW=160}}
local ALWAYS_ICON = "cactus" local ALWAYS_NAME = "Home - CactusLib" local SEARCH_ICON = "searchicon"

function Cactus:MakeWindow(cfg)
    cfg = cfg or {}
    Notes.suspended = cfg.IntroEnabled ~= false
    local title = tostring(cfg.Name or "CactusLib")
    local subtitle = cfg.Subtitle ~= nil and tostring(cfg.Subtitle) or ""
    local mobile = UserInputService.TouchEnabled
    Cactus.IsMobile = mobile
    local size = mobile and Sizes.mobile or Sizes.desktop
    local viewNow = viewport()
    local requestedW = tonumber(cfg.Width) or size.w
    local requestedH = tonumber(cfg.Height) or size.h
    local baseW = mobile and math.min(requestedW, math.max(200, viewNow.X - 24)) or requestedW
    local baseH = mobile and math.min(requestedH, math.max(200, viewNow.Y - 24)) or requestedH
    local topH = size.topH
    local sideW = mobile and math.clamp(math.floor(baseW * 0.31), 104, 142) or size.sideW

    Cactus.Folder = tostring(cfg.ConfigFolder or Cactus.Folder)
    Cactus.SaveConfig = cfg.SaveConfig == true
    Cactus.ShowLauncher = cfg.ShowLauncher ~= false
    Cactus.ShowResize = cfg.ShowResize ~= false
    Cactus.ShowSearch = cfg.ShowSearch ~= false
    Cactus.ShowMinimize = cfg.ShowMinimize ~= false
    Cactus.ShowClose = cfg.ShowClose ~= false
    if cfg.AutoShow ~= nil then Cactus.AutoShow = cfg.AutoShow ~= false end
    if cfg.AdInterval then Cactus.AdInterval = tonumber(cfg.AdInterval) or 600 end
    Hud.title = title Watermark.text = title Watermark.setSub(subtitle)

    if cfg.Theme and Themes[cfg.Theme] then setTheme(cfg.Theme, false) end
    if cfg.Font and Fonts[cfg.Font] then setFont(cfg.Font) end
    if cfg.Accent then setAccent(cfg.Accent, cfg.Accent2) end

    local toggleKey = cfg.ToggleKey or Enum.KeyCode.RightShift
    local Window = {Tabs={}, Name=title, Hidden=true, Minimized=false, Selected=nil, Scale=1, ToggleKey=toggleKey, Cfg=cfg, Morphing=false}
    Cactus.Windows[#Cactus.Windows + 1] = Window
    local searchIndex = {}

    local shell = mk("CanvasGroup", {
        Name="Shell", AnchorPoint=Vector2.new(0.5,0.5), Position=UDim2.fromScale(0.5,0.5),
        Size=UDim2.fromOffset(baseW, baseH), BackgroundTransparency=1, GroupTransparency=1, Visible=false, ZIndex=10, Parent=Root,
    })
    Window.Shell = shell
    local uiScale = mk("UIScale", {Scale=0.9, Parent=shell})

    local winCard = mk("CanvasGroup", {Name="WindowCard", Size=UDim2.fromScale(1,1), BackgroundTransparency=0.04, Parent=shell})
    bind(winCard, "BackgroundColor3", "WindowBg") round(winCard, 10) outline(winCard, "Stroke", 1, 0.32)

    local winClip = mk("Frame", {Size=UDim2.fromScale(1,1), BackgroundTransparency=1, ClipsDescendants=true, ZIndex=20, Parent=winCard}) round(winClip, 10)

    -- Top Header (Draggable)
    local header = mk("Frame", {Name="Header", Size=UDim2.new(1,0,0,topH), BackgroundTransparency=1, ZIndex=22, Parent=winClip})
    local grabStrip = mk("TextButton", {Name="GrabStrip", Size=UDim2.new(1,0,1,0), BackgroundTransparency=1, Text="", AutoButtonColor=false, ZIndex=21, Parent=header})
    
    tx("TextLabel", {Text=title, TextSize=14, Font=Fonts[currentFont][3], Position=UDim2.fromOffset(20,0), Size=UDim2.new(1,-100,1,0), TextXAlignment=Enum.TextXAlignment.Left, ZIndex=23, Parent=header}, 3)
    tx("TextLabel", {Text=subtitle, TextSize=12, Position=UDim2.fromOffset(20 + TextService:GetTextSize(title, 14, Fonts[currentFont][3], Vector2.new(1000,100)).X + 12, 0), Size=UDim2.new(1,-100,1,0), TextXAlignment=Enum.TextXAlignment.Left, Visible=subtitle ~= "", ZIndex=23, Parent=header}, 1, "Sub")

    -- Compact control bubble: minimize on the left, close on the right.
    local controlBubble = mk("Frame", {
        Name="WindowControls", AnchorPoint=Vector2.new(1,0.5),
        Position=UDim2.new(1,-12,0.5,0), Size=UDim2.fromOffset(62,26),
        BackgroundTransparency=0.18, ZIndex=30, Parent=header,
    })
    bind(controlBubble, "BackgroundColor3", "Elevated")
    round(controlBubble, 13)
    outline(controlBubble, "Stroke", 1, 0.42)

    local minBtn = mk("TextButton", {
        Name="Minimize", Position=UDim2.fromOffset(1,1),
        Size=UDim2.fromOffset(29,24), BackgroundTransparency=1,
        ZIndex=31, Parent=controlBubble,
    })
    local minIco = makeIcon(minBtn, "minus", 14, "Sub", {
        AnchorPoint=Vector2.new(0.5,0.5), Position=UDim2.fromScale(0.5,0.5), ZIndex=32,
    })
    minIco.Image.ZIndex = 32
    minIco.Glyph.ZIndex = 32

    local controlDivider = mk("Frame", {
        Name="ControlDivider", AnchorPoint=Vector2.new(0.5,0.5),
        Position=UDim2.new(0.5,0,0.5,0), Size=UDim2.new(0,1,0,13),
        BackgroundTransparency=0.35, ZIndex=32, Parent=controlBubble,
    })
    bind(controlDivider, "BackgroundColor3", "Stroke")

    local closeBtn = mk("TextButton", {
        Name="Close", Position=UDim2.new(0.5,1,0,1),
        Size=UDim2.fromOffset(29,24), BackgroundTransparency=1,
        ZIndex=31, Parent=controlBubble,
    })
    local closeIco = makeIcon(closeBtn, "x", 14, "Sub", {
        AnchorPoint=Vector2.new(0.5,0.5), Position=UDim2.fromScale(0.5,0.5), ZIndex=32,
    })
    closeIco.Image.ZIndex = 32
    closeIco.Glyph.ZIndex = 32

    minBtn.MouseEnter:Connect(function()
        play(minBtn, 0.14, {BackgroundTransparency=0.55, BackgroundColor3=Pal.Surface})
        minIco.Color(Pal.Text, true)
    end)
    minBtn.MouseLeave:Connect(function()
        play(minBtn, 0.18, {BackgroundTransparency=1})
        minIco.Color(Pal.Sub, true)
    end)
    closeBtn.MouseEnter:Connect(function()
        play(closeBtn, 0.14, {BackgroundTransparency=0.25, BackgroundColor3=Status.Error})
        closeIco.Color(Color3.new(1,1,1), true)
    end)
    closeBtn.MouseLeave:Connect(function()
        play(closeBtn, 0.18, {BackgroundTransparency=1})
        closeIco.Color(Pal.Sub, true)
    end)

    -- Sidebar
    local sidebar = mk("Frame", {Name="Sidebar", Position=UDim2.fromOffset(0,topH), Size=UDim2.new(0,sideW,1,-topH), BackgroundTransparency=1, ZIndex=21, Parent=winClip})
    local sideBg = mk("Frame", {Size=UDim2.fromScale(1,1), BackgroundTransparency=0.5, ZIndex=21, Parent=sidebar}) bind(sideBg, "BackgroundColor3", "Sidebar")
    
    -- Search Bar
    local searchBox = mk("Frame", {Position=UDim2.fromOffset(12,12), Size=UDim2.new(1,-24,0,34), ZIndex=22, Parent=sidebar})
    bind(searchBox, "BackgroundColor3", "Bg") searchBox.BackgroundTransparency = 0.5 round(searchBox, 8)
    local sIco = makeIcon(searchBox, SEARCH_ICON, 14, "Sub", {AnchorPoint=Vector2.new(0,0.5), Position=UDim2.new(0,10,0.5,0), ZIndex=23}) sIco.Image.ZIndex = 23 sIco.Glyph.ZIndex = 23
    local sText = tx("TextBox", {PlaceholderText="Search", Position=UDim2.fromOffset(32,0), Size=UDim2.new(1,-42,1,0), TextSize=13, ZIndex=23, Parent=searchBox}, 1, "Sub") sText.ClearTextOnFocus = false

    -- Tab List (Vertical)
    local tabScroll = mk("ScrollingFrame", {Name="TabScroll", Position=UDim2.fromOffset(10,56), Size=UDim2.new(1,-20,1,-116), BackgroundTransparency=1, ScrollBarThickness=0, CanvasSize=UDim2.new(), AutomaticCanvasSize=Enum.AutomaticSize.Y, ScrollingDirection=Enum.ScrollingDirection.Y, ZIndex=22, Parent=sidebar})
    stack(tabScroll, 4)
    
    -- Player Pill (Bottom Left inside Sidebar)
    local playerPill = mk("TextButton", {Name="PlayerInfo", Size=UDim2.new(1,-16,0,50), Position=UDim2.new(0,8,1,-58), Parent=sidebar, ZIndex=15})
    bind(playerPill, "BackgroundColor3", "Surface") playerPill.BackgroundTransparency = 0.14
    local pillStroke = outline(playerPill, "Stroke", 1.2, 0.5)
    local pillAvatar = mk("ImageLabel", {AnchorPoint=Vector2.new(0,0.5), Position=UDim2.new(0,8,0.5,0), Size=UDim2.fromOffset(34,34), ZIndex=16, Parent=playerPill})
    bind(pillAvatar, "BackgroundColor3", "Elevated") round(pillAvatar, 8)
    task.spawn(function() local ok, img = pcall(function() return Players:GetUserThumbnailAsync(LocalPlayer.UserId, Enum.ThumbnailType.HeadShot, Enum.ThumbnailSize.Size150x150) end) if ok and img and pillAvatar.Parent then pillAvatar.Image = img end end)
    tx("TextLabel", {Text=LocalPlayer.DisplayName, TextSize=12, Font=Fonts[currentFont][3], Position=UDim2.fromOffset(50,8), Size=UDim2.new(1,-60,0,16), TextXAlignment=Enum.TextXAlignment.Left, TextTruncate=Enum.TextTruncate.AtEnd, ZIndex=16, Parent=playerPill}, 3)
    tx("TextLabel", {Text="@"..LocalPlayer.Name, TextSize=10, Position=UDim2.fromOffset(50,24), Size=UDim2.new(1,-60,0,14), TextXAlignment=Enum.TextXAlignment.Left, TextTruncate=Enum.TextTruncate.AtEnd, ZIndex=16, Parent=playerPill}, 1, "Sub")
    playerPill.MouseEnter:Connect(function() play(pillStroke, 0.18, {Transparency = 0.05}) play(pillStroke, 0.4, {Thickness = 1.6}) end)
    playerPill.MouseLeave:Connect(function() play(pillStroke, 0.25, {Transparency = 0.5}) play(pillStroke, 0.4, {Thickness = 1.2}) end)

    local contentWrap = mk("Frame", {Name="ContentWrap", Position=UDim2.fromOffset(sideW, topH), Size=UDim2.new(1,-sideW,1,-topH), BackgroundTransparency=1, ClipsDescendants=true, ZIndex=21, Parent=winClip})
    local content = mk("Frame", {Name="Content", Size=UDim2.fromScale(1,1), BackgroundTransparency=1, ClipsDescendants=true, ZIndex=22, Parent=contentWrap})
    Window.Content = content

    -- Bottom-right resize handle. A clear ">" arrow marks the resize corner.
    local resizeGrip = mk("TextButton", {
        Name="ResizeGrip", AnchorPoint=Vector2.new(1,1),
        Position=UDim2.new(1,-3,1,-3), Size=UDim2.fromOffset(34,34),
        BackgroundTransparency=1, Text=">", TextSize=25,
        Font=Enum.Font.GothamBold, TextColor3=Pal.Sub,
        AutoButtonColor=false, Active=true, ZIndex=90, Parent=winClip,
    })
    local resizing, resizeStart, startW, startH = false, nil, baseW, baseH
    resizeGrip.InputBegan:Connect(function(input)
        if not isPointer(input) or Window.Hidden or Window.Minimized then return end
        resizing = true
        resizeStart = v2(input)
        local sc = math.max(uiScale.Scale, 0.01)
        startW = shell.AbsoluteSize.X / sc
        startH = shell.AbsoluteSize.Y / sc
        play(resizeGrip, 0.12, {TextColor3=Pal.Text, TextSize=28})
    end)
    keep(UserInputService.InputChanged:Connect(function(input)
        if not resizing then return end
        local isMouse = input.UserInputType == Enum.UserInputType.MouseMovement and UserInputService:IsMouseButtonPressed(Enum.UserInputType.MouseButton1)
        local isTouch = input.UserInputType == Enum.UserInputType.Touch
        if not isMouse and not isTouch then return end
        local d = Vector2.new(input.Position.X, input.Position.Y) - resizeStart
        local sc = math.max(uiScale.Scale, 0.01)
        local v = viewport()
        local maxW = math.max(200, (v.X - 20) / sc)
        local maxH = math.max(topH + 120, (v.Y - 20) / sc)
        local minW = math.min(360, maxW)
        local newW = math.clamp(startW + d.X / sc, minW, maxW)
        local newH = math.clamp(startH + d.Y / sc, topH + 120, maxH)
        shell.Size = UDim2.fromOffset(math.floor(newW), math.floor(newH))
        winCard.Size = UDim2.fromScale(1,1)
        -- Keep the window inside the viewport while it is being resized.
        local abs = shell.AbsolutePosition
        local px = math.clamp(abs.X, 4, math.max(4, v.X - shell.AbsoluteSize.X - 4))
        local py = math.clamp(abs.Y, 4, math.max(4, v.Y - shell.AbsoluteSize.Y - 4))
        shell.Position = UDim2.fromOffset(px + shell.AbsoluteSize.X/2, py + shell.AbsoluteSize.Y/2)
    end))
    keep(UserInputService.InputEnded:Connect(function(input)
        if not resizing or (input.UserInputType ~= Enum.UserInputType.MouseButton1 and input.UserInputType ~= Enum.UserInputType.Touch) then return end
        resizing = false
        play(resizeGrip, 0.16, {TextColor3=Pal.Sub, TextSize=25})
    end))

    -- Edge launcher: compact square at rest, smoothly expands sideways.
    local launcherCollapsedW = 48
    local launcherExpandedW = mobile and 174 or 190
    local launcherH = 48
    local launcher = mk("TextButton", {
        Name="Launcher", AnchorPoint=Vector2.new(0, 0.5),
        Position=UDim2.new(0, 10, 0.5, 0),
        Size=UDim2.fromOffset(launcherCollapsedW, launcherH),
        BackgroundColor3=Pal.Surface, BackgroundTransparency=0.04,
        Text="", AutoButtonColor=false, ClipsDescendants=true,
        Visible=false, Active=true, ZIndex=250, Parent=Root,
    })
    round(launcher, 15)
    local launcherStroke = outline(launcher, "Stroke", 1.2, 0.28)
    local launcherScale = mk("UIScale", {Scale=0, Parent=launcher})

    local launcherIconWrap = mk("Frame", {
        Name="LauncherIcon", Position=UDim2.fromOffset(0, 0),
        Size=UDim2.fromOffset(launcherH, launcherH),
        BackgroundTransparency=1, ZIndex=252, Parent=launcher,
    })
    local launcherIcon = makeIcon(launcherIconWrap, "sprout", 21, "Accent", {
        AnchorPoint=Vector2.new(0.5, 0.5), Position=UDim2.fromScale(0.5, 0.5), ZIndex=253,
    })
    launcherIcon.Image.ZIndex = 253
    launcherIcon.Glyph.ZIndex = 253

    local launcherTitle = tx("TextLabel", {
        Name="LauncherTitle", Text=title, TextSize=13,
        TextXAlignment=Enum.TextXAlignment.Left, TextTruncate=Enum.TextTruncate.AtEnd,
        Position=UDim2.fromOffset(launcherCollapsedW + 2, 0),
        Size=UDim2.new(1, -(launcherCollapsedW + 12), 1, 0),
        BackgroundTransparency=1, TextTransparency=1, ZIndex=252, Parent=launcher,
    }, 3)
    launcherTitle.TextColor3 = Pal.Text
    launcherTitle.Text = "" -- Never render a truncated "..." on the collapsed mobile toggle.
    launcherTitle.Visible = false

    Window.Launcher = launcher
    local launcherExpanded = false
    local launcherDragging = false

    local function setLauncherExpanded(on, instant)
        launcherExpanded = on == true
        launcherTitle.Text = launcherExpanded and title or ""
        launcherTitle.Visible = launcherExpanded
        local width = launcherExpanded and launcherExpandedW or launcherCollapsedW
        local duration = instant and 0 or 0.28
        play(launcher, duration, {Size = UDim2.fromOffset(width, launcherH)}, Enum.EasingStyle.Quint, Enum.EasingDirection.Out)
        play(launcherTitle, instant and 0 or 0.18, {
            TextTransparency = launcherExpanded and 0 or 1,
        }, Enum.EasingStyle.Quint, Enum.EasingDirection.Out)
        play(launcherStroke, instant and 0 or 0.2, {
            Transparency = launcherExpanded and 0.16 or 0.32,
        })
        if instant then
            launcher.Size = UDim2.fromOffset(width, launcherH)
            launcherTitle.TextTransparency = launcherExpanded and 0 or 1
            launcherTitle.Text = launcherExpanded and title or ""
            launcherTitle.Visible = launcherExpanded
            launcherStroke.Transparency = launcherExpanded and 0.16 or 0.32
        end
    end

    local function showLauncher(on)
        if on then
            launcher.Visible = true
            setLauncherExpanded(false, true)
            launcherScale.Scale = 0.2
            play(launcherScale, 0.42, {Scale = 1}, Enum.EasingStyle.Back, Enum.EasingDirection.Out)
            play(launcher, 0.28, {BackgroundTransparency = 0.04})
        else
            local tw = play(launcherScale, 0.22, {Scale = 0}, Enum.EasingStyle.Quint, Enum.EasingDirection.In)
            after(tw, function()
                if launcherScale.Scale <= 0.05 then launcher.Visible = false end
            end)
        end
    end

    if not mobile then
        launcher.MouseEnter:Connect(function()
            if not launcherDragging then setLauncherExpanded(true) end
        end)
        launcher.MouseLeave:Connect(function()
            if not launcherDragging then setLauncherExpanded(false) end
        end)
    end

    local show, hide
    makeDraggable({launcher}, launcher, {
        smoothing = 34,
        maxVelocity = 1500,
        clamp = function(topLeft)
            local v = viewport()
            local s = launcher.AbsoluteSize
            return Vector2.new(
                math.clamp(topLeft.X, 4, math.max(4, v.X - s.X - 4)),
                math.clamp(topLeft.Y, 4 + s.Y / 2, math.max(4 + s.Y / 2, v.Y - s.Y / 2 - 4))
            )
        end,
        onBegin = function() launcherDragging = true end,
        onEnd = function() launcherDragging = false end,
        onClick = function()
            if mobile and not launcherExpanded then
                setLauncherExpanded(true)
            else
                show(true)
            end
        end,
    })

    local closeToken = 0
    local placed = false
    local function fitScale()
        local v = viewport()
        local logicalW = shell.Size.X.Offset > 0 and shell.Size.X.Offset or baseW
        local logicalH = shell.Size.Y.Offset > 0 and shell.Size.Y.Offset or baseH
        local availableW = math.max(120, v.X - 24)
        local availableH = math.max(120, v.Y - 24)
        local fit = math.min(availableW / logicalW, availableH / logicalH, 1)
        -- Window.Scale may reduce the window, but must never enlarge it past
        -- the device's actual viewport.
        local requestedScale = fit * math.clamp(tonumber(Window.Scale) or 1, 0.25, 1)
        return math.max(0.1, math.min(requestedScale, fit))
    end
    local activeScale = 1
    local function keepWindowOnScreen()
        if not shell.Parent then return end
        local v, sz = viewport(), shell.AbsoluteSize
        local margin = 8
        local x = math.clamp(shell.AbsolutePosition.X, margin, math.max(margin, v.X - sz.X - margin))
        local y = math.clamp(shell.AbsolutePosition.Y, margin, math.max(margin, v.Y - sz.Y - margin))
        shell.Position = UDim2.fromOffset(x + sz.X * 0.5, y + sz.Y * 0.5)
    end
    local function applyScale(animated)
        activeScale = fitScale()
        currentScale = activeScale
        if animated then
            play(uiScale, 0.22, {Scale = activeScale})
            task.delay(0.24, keepWindowOnScreen)
        else
            uiScale.Scale = activeScale
            task.defer(keepWindowOnScreen)
        end
    end
    keep(Root:GetPropertyChangedSignal("AbsoluteSize"):Connect(function()
        task.defer(function()
            if shell.Parent then applyScale(true) end
        end)
    end))
    if workspace.CurrentCamera then
        keep(workspace.CurrentCamera:GetPropertyChangedSignal("ViewportSize"):Connect(function()
            task.defer(function()
                if shell.Parent then applyScale(true) end
            end)
        end))
    end

    show = function(fromMorph)
        Window.Morphing = false Window.Hidden = false Window.Minimized = false
        applyScale(false)
        shell.Position = UDim2.fromScale(0.5, 0.5)
        task.defer(keepWindowOnScreen)
        closeToken = closeToken + 1
        shell.Visible = true
        if fromMorph and launcher.Visible then
            Window.Morphing = true
            play(launcher, 0.3, {BackgroundTransparency = 1}) play(launcherScale, 0.3, {Scale = 0.15})
            shell.GroupTransparency = 1 uiScale.Scale = activeScale * 0.8
            play(uiScale, 0.5, {Scale = activeScale}, Enum.EasingStyle.Back) fadeGroup(shell, 0.3, 0)
            task.delay(0.35, function() launcher.Visible = false Window.Morphing = false end)
        else
            shell.GroupTransparency = 1 uiScale.Scale = activeScale * 0.85
            play(uiScale, 0.5, {Scale = activeScale}, Enum.EasingStyle.Elastic)
            fadeGroup(shell, 0.3, 0)
            if Cactus.ShowLauncher then showLauncher(false) end
        end
        play(CactusBlur, 0.5, {Size = 16})
    end

    hide = function(toMorph)
        Window.Morphing = false Window.Hidden = true
        Popup.close(true) if type(hideTip) == "function" then hideTip() end
        closeToken = closeToken + 1
        local mine = closeToken
        if toMorph and Cactus.ShowLauncher then
            Window.Morphing = true
            fadeGroup(shell, 0.3, 1, Enum.EasingStyle.Quart, Enum.EasingDirection.In)
            play(uiScale, 0.3, {Scale = activeScale * 0.8}, Enum.EasingStyle.Quart, Enum.EasingDirection.In)
            task.delay(0.32, function()
                if mine ~= closeToken then return end
                shell.Visible = false restoreGroup(shell) Window.Morphing = false
                showLauncher(true)
                play(launcher, 0.4, {BackgroundTransparency = 0})
                play(launcherStroke, 0.4, {Transparency = 0.55})
                play(launcherTitle, 0.35, {TextTransparency = 0})
            end)
        else
            local tw = play(uiScale, 0.22, {Scale = activeScale * 0.9}, Enum.EasingStyle.Quint, Enum.EasingDirection.In)
            fadeGroup(shell, 0.22, 1, Enum.EasingStyle.Quint, Enum.EasingDirection.In)
            after(tw, function() if Window.Hidden and mine == closeToken then shell.Visible = false end end)
        end
        play(CactusBlur, 0.35, {Size = 0})
    end

    Window.Show = function() show(false) end
    Window.Hide = function() hide(true) end
    function Window:Toggle() if Window.Morphing then return end if Window.Hidden then show(true) else hide(true) end end

    closeBtn.Activated:Connect(function() hide(true) end)
    minBtn.Activated:Connect(function() hide(true) end) 

    keep(UserInputService.InputBegan:Connect(function(input, gpe)
        if gpe or activeBindCapture then return end
        local k = Window.ToggleKey
        if not k then return end
        local hit = (k.EnumType == Enum.KeyCode and input.KeyCode == k) or (k.EnumType == Enum.UserInputType and input.UserInputType == k)
        if hit then Window:Toggle() end
    end))

    makeDraggable({grabStrip}, shell, {
        smoothing = 28,
        clamp = function(topLeft) local v = viewport() local s = shell.AbsoluteSize return Vector2.new(math.clamp(topLeft.X, 4, math.max(4, v.X - s.X - 4)), math.clamp(topLeft.Y, 4, math.max(4, v.Y - s.Y - 4))) end,
    })

    Window._parts = {
        shell=shell, winCard=winCard, winClip=winClip, header=header, sidebar=sidebar, sideBg=sideBg,
        contentWrap=contentWrap, content=content, tabScroll=tabScroll, uiScale=uiScale, applyScale=applyScale, topH=topH, mobile=mobile,
        searchIndex=searchIndex, baseW=baseW, baseH=baseH, launcher=launcher, searchBox=searchBox, sText=sText,
        resizeGrip=resizeGrip, playerPill=playerPill,
    }

    if not Cactus.ShowLauncher then launcher.Visible = false end
    if not Cactus.ShowResize then resizeGrip.Visible = false end
    if not Cactus.ShowMinimize then minBtn.Visible = false end
    if not Cactus.ShowClose then closeBtn.Visible = false end
    controlBubble.Visible = Cactus.ShowMinimize or Cactus.ShowClose
    if not Cactus.ShowSearch then searchBox.Visible = false end

    if Hooks.attach then Hooks.attach(Window)
    else Hooks._pending = Hooks._pending or {} Hooks._pending[#Hooks._pending + 1] = Window end

    -- Visibility is controlled by Init() after the intro animation completes.
    -- This prevents the main window from appearing underneath/over the loading screen.
    if not Cactus.AutoShow and Cactus.ShowLauncher then
        showLauncher(true)
    end

    -- Auto-initialize after the caller has finished adding tabs/components.
    -- This keeps the library compatible with loaders that only call MakeWindow().
    if not Cactus._initScheduled and not Cactus._ready then
        Cactus._initScheduled = true
        task.defer(function()
            Cactus._initScheduled = false
            if Cactus._ready or #Cactus.Windows == 0 then return end
            local ok, err = pcall(function() Cactus:Init() end)
            if not ok then warn("[CactusLib] Automatic initialization failed:", err) end
        end)
    end

    return Window
end

-- =========================================================
-- FLAG REGISTER + UTILITIES
-- =========================================================
local function registerFlag(flag, ref) if not flag then return end if not flagRefs[flag] then flagOrder[#flagOrder + 1] = flag end flagRefs[flag] = ref end
local function errorText(err) local s = tostring(err or "unknown error") s = s:gsub("^[%w_%.%-%/:]+:%d+:%s*", "") if #s > 90 then s = s:sub(1, 87) .. "..." end return s end
local function flashCard(card, color, seconds)
    if not card or not card.Parent then return end
    local sheet = mk("Frame", {Size=UDim2.fromScale(1,1), BackgroundColor3=color, BackgroundTransparency=0.55, ZIndex=44, Parent=card}) round(sheet, 12)
    local stroke = card:FindFirstChildOfClass("UIStroke") local oldTrans = stroke and stroke.Transparency
    if stroke then stroke.Color = color stroke.Transparency = 0 end
    local dur = seconds or 0.9
    local tw = play(sheet, dur, {BackgroundTransparency = 1}, Enum.EasingStyle.Quint) after(tw, function() if sheet.Parent then sheet:Destroy() end end)
    task.delay(dur, function() if stroke and stroke.Parent then play(stroke, 0.3, {Color = Pal.Stroke, Transparency = oldTrans or 0.45}) end if sheet.Parent then sheet:Destroy() end end)
end
local function shake(card)
    if not card or not card.Parent then return end
    local base = card.Position
    task.spawn(function() for _, dx in ipairs({6,-6,4,-4,2,0}) do if not card.Parent then return end card.Position = base + UDim2.fromOffset(dx, 0) task.wait(0.03) end if card.Parent then card.Position = base end end)
end

-- =========================================================
-- TAB IMPL (Vertical Sidebar Tabs + SubTabs)
-- =========================================================
local ElementFactory
local TabImpl = {}

function TabImpl.make(Window, tcfg)
    local P = Window._parts
    local mobile = P.mobile
    tcfg = tcfg or {}
    local name = tostring(tcfg.Name or "Tab")
    local pendingBuilder = type(tcfg.Builder) == "function" and tcfg.Builder or nil
    local tabBuilt = false
    local Tab = {Name=name, Sections={}, Window=Window, SubTabs={}}
    local index = #Window.Tabs + 1
    Tab.Index = index

    local btn = mk("TextButton", {Name="Tab_"..name, Size=UDim2.new(1,0,0,mobile and 42 or 36), BackgroundTransparency=1, LayoutOrder=index, ZIndex=17, Parent=P.tabScroll})
    round(btn, 6) Tab.Button = btn
    local ico = makeIcon(btn, tcfg.Icon or "chevron-right", 16, "Sub", {AnchorPoint=Vector2.new(0,0.5), Position=UDim2.new(0,10,0.5,0), ZIndex=18}) ico.Image.ZIndex = 18 ico.Glyph.ZIndex = 18 Tab.IconObj = ico
    local tabLabel = tx("TextLabel", {Text=name, TextSize=13, Position=UDim2.new(0,34,0,0), Size=UDim2.new(1,0,1,0), TextXAlignment=Enum.TextXAlignment.Left, ZIndex=18, Parent=btn}, 2) Tab.Label = tabLabel
    function Tab:SetIcon(id) ico.Set(id) end

    local page = mk("CanvasGroup", {Name="Page_"..name, Size=UDim2.fromScale(1,1), BackgroundTransparency=1, GroupTransparency=1, Visible=false, ZIndex=23, Parent=P.content})
    local scroll = mk("ScrollingFrame", {Name="Scroll", Size=UDim2.fromScale(1,1), BackgroundTransparency=1, ScrollBarThickness=4, ScrollBarImageTransparency=0.35, CanvasSize=UDim2.new(), AutomaticCanvasSize=Enum.AutomaticSize.Y, ScrollingDirection=Enum.ScrollingDirection.Y, ElasticBehavior=Enum.ElasticBehavior.Never, ZIndex=23, Parent=page})
    bind(scroll, "ScrollBarImageColor3", "Stroke") inset(scroll, 20, 20, 20, 20) stack(scroll, 12)
    Tab.Page, Tab.Scroll = page, scroll
    local scrollMemory = 0 Tab.Remember = function() scrollMemory = scroll.CanvasPosition.Y end Tab.Restore = function() scroll.CanvasPosition = Vector2.new(0, scrollMemory) end
    Window.Tabs[index] = Tab

    btn.MouseEnter:Connect(function() if Window.Selected ~= Tab then play(btn, 0.15, {BackgroundTransparency = 0.9}) ico.Color(Pal.Text) tabLabel.TextColor3 = Pal.Text end end)
    btn.MouseLeave:Connect(function() if Window.Selected ~= Tab then play(btn, 0.2, {BackgroundTransparency = 1}) ico.Color(Pal.Sub) tabLabel.TextColor3 = Pal.Sub end end)
    btn.InputBegan:Connect(function(i) if isPointer(i) and Window.SelectTab then Window:SelectTab(Tab) end end) -- FIXED nil check

    if #Window.Tabs == 1 then task.defer(function() task.wait() if Window.SelectTab then Window:SelectTab(Tab, true) end end) end -- FIXED nil check

    local tabApi = ElementFactory(Window, Tab, scroll, nil)
    tabApi.Window = Window tabApi.Tab = Tab

    function Tab:_EnsureBuilt() if tabBuilt then return end tabBuilt = true if pendingBuilder then pcall(pendingBuilder, tabApi) end end
    function tabApi:AddSubTab(subName) return tabApi:AddSection({Name=tostring(subName or "Tab")}) end

    function tabApi:AddSection(sc)
        sc = type(sc) == "table" and sc or {Name = sc}
        local secName = tostring(sc.Name or "Section")
        local holder = mk("Frame", {Name="Section_"..secName, Size=UDim2.new(1,0,0,0), AutomaticSize=Enum.AutomaticSize.Y, BackgroundTransparency=1, LayoutOrder=#Tab.Sections + 1, ZIndex=23, Parent=scroll})
        stack(holder, 8)
        local head = mk("TextButton", {Size=UDim2.new(1,0,0,mobile and 34 or 30), BackgroundTransparency=1, LayoutOrder=0, ZIndex=24, Parent=holder})
        local secLabel = tx("TextLabel", {Text=string.upper(secName), TextSize=12, Position=UDim2.fromOffset(4,0), Size=UDim2.new(1,-30,1,0), ZIndex=25, Parent=head}, 3, "Sub")
        local chev = makeIcon(head, "chevron-down", 14, "Sub", {AnchorPoint=Vector2.new(1,0.5), Position=UDim2.new(1,-4,0.5,0), ZIndex=25}) chev.Image.ZIndex = 25 chev.Glyph.ZIndex = 25
        local bodyClip = mk("Frame", {Name="Body", Size=UDim2.new(1,0,0,0), AutomaticSize=Enum.AutomaticSize.Y, BackgroundTransparency=1, LayoutOrder=1, ZIndex=24, Parent=holder})
        stack(bodyClip, 8)
        local section = ElementFactory(Window, Tab, bodyClip, secName) section.Holder = holder Tab.Sections[#Tab.Sections + 1] = section

        local collapsed = false local fullSize = 0 local collapseTween
        local function setCollapsed(state)
            if collapsed == state then return end
            collapsed = state Popup.close(true) if collapseTween then collapseTween:Cancel() end
            if state then
                fullSize = bodyClip.AbsoluteSize.Y / math.max(currentScale, 0.01)
                bodyClip.AutomaticSize = Enum.AutomaticSize.None bodyClip.ClipsDescendants = true bodyClip.Size = UDim2.new(1, 0, 0, fullSize)
                collapseTween = play(bodyClip, 0.32, {Size = UDim2.new(1, 0, 0, 0)}, Enum.EasingStyle.Quint, Enum.EasingDirection.InOut)
                play(chev.Image, 0.25, {Rotation = -90}) play(chev.Glyph, 0.25, {Rotation = -90})
            else
                play(chev.Image, 0.25, {Rotation = 0}) play(chev.Glyph, 0.25, {Rotation = 0})
                local target = fullSize bodyClip.Size = UDim2.new(1, 0, 0, 0) bodyClip.AutomaticSize = Enum.AutomaticSize.Y
                task.defer(function()
                    if collapsed then return end
                    local measured = bodyClip.AbsoluteSize.Y / math.max(currentScale, 0.01)
                    if measured > 0 then target = measured end
                    bodyClip.AutomaticSize = Enum.AutomaticSize.None bodyClip.ClipsDescendants = true
                    collapseTween = play(bodyClip, 0.34, {Size = UDim2.new(1, 0, 0, target)}, Enum.EasingStyle.Quint, Enum.EasingDirection.InOut)
                    after(collapseTween, function() if not collapsed then bodyClip.AutomaticSize = Enum.AutomaticSize.Y bodyClip.ClipsDescendants = false end end)
                end)
            end
        end
        head.InputBegan:Connect(function(i) if not isPointer(i) then return end if sc.Collapsible == false then return end setCollapsed(not collapsed) end)
        head.MouseEnter:Connect(function() secLabel.TextColor3 = Pal.Text end)
        head.MouseLeave:Connect(function() secLabel.TextColor3 = Pal.Sub end)
        if sc.Collapsible == false then chev.Holder.Visible = false end
        if sc.Collapsed then task.defer(function() setCollapsed(true) end) end
        function section:SetName(n) secLabel.Text = string.upper(tostring(n)) end function section:Collapse(state) setCollapsed(state ~= false) end function section:IsCollapsed() return collapsed end
        return section
    end

    function tabApi:SetAllCollapsed(state) state = state ~= false for _, sec in ipairs(Tab.Sections) do if sec.Collapse then pcall(sec.Collapse, state) end end end
    function tabApi:CollapseAll() tabApi:SetAllCollapsed(true) end
    function tabApi:ExpandAll() tabApi:SetAllCollapsed(false) end

    return tabApi
end

local function flipTabs(Window, from, to, forward)
    local P = Window._parts local dir = forward and 1 or -1 local contentW = P.content.AbsoluteSize.X
    if from and from ~= to then
        from.Remember() local outPage = from.Page
        outPage.Visible = true outPage.Position = UDim2.fromOffset(0, 0) outPage.GroupTransparency = 0
        play(outPage, 0.32, {Position = UDim2.fromOffset(-contentW * dir, 0)}, Enum.EasingStyle.Quart, Enum.EasingDirection.InOut)
        play(outPage, 0.26, {GroupTransparency = 1}, Enum.EasingStyle.Quart, Enum.EasingDirection.InOut)
        task.delay(0.34, function() if Window.Selected ~= from then outPage.Visible = false outPage.Position = UDim2.fromOffset(0, 0) outPage.GroupTransparency = 1 end end)
    end
    local inPage = to.Page inPage.Visible = true inPage.GroupTransparency = 1 inPage.Position = UDim2.fromOffset(contentW * dir, 0) to.Restore()
    play(inPage, 0.42, {Position = UDim2.fromOffset(0, 0)}, Enum.EasingStyle.Quart, Enum.EasingDirection.Out)
    play(inPage, 0.32, {GroupTransparency = 0}, Enum.EasingStyle.Quart, Enum.EasingDirection.Out)
end

function TabImpl.select(Window, target, instant)
    if type(target) == "number" then target = Window.Tabs[target] end
    if type(target) == "string" then for _, t in ipairs(Window.Tabs) do if t.Name == target then target = t break end end end
    if type(target) ~= "table" or not target.Button then return end
    local prev = Window.Selected if prev == target then return end
    Popup.close(true) if type(hideTip) == "function" then hideTip() end Window.Selected = target if target._EnsureBuilt then target:_EnsureBuilt() end
    local forward = not prev or target.Index > prev.Index
    if instant or not prev then for _, t in ipairs(Window.Tabs) do t.Page.Visible = t == target t.Page.GroupTransparency = t == target and 0 or 1 t.Page.Position = UDim2.fromOffset(0, 0) end if target.Restore then target.Restore() end -- FIXED nil check
    else flipTabs(Window, prev, target, forward) end
    for _, t in ipairs(Window.Tabs) do
        local active = t == target
        t.IconObj.Color(active and Pal.Accent or Pal.Sub, not instant)
        if t.Label then t.Label.TextColor3 = active and Pal.Text or Pal.Sub end
        if active then t.Button.BackgroundColor3 = Pal.Surface t.Button.BackgroundTransparency = 0.5
        else t.Button.BackgroundColor3 = Pal.Surface play(t.Button, 0.22, {BackgroundTransparency = 1}, Enum.EasingStyle.Quart) end
    end
    if Window.OnTabChanged then task.spawn(Window.OnTabChanged, target) end
end

local function numFormat(v, step, suffix)
    local s if step < 1 then local frac = (tostring(step):gsub("^0%.", "")) local places = math.min(3, math.max(1, #frac)) s = string.format("%."..places.."f", v) s = (s:gsub("0+$", "")) s = (s:gsub("%.$", ""))
    else s = tostring(math.floor(v + 0.5)) end
    if suffix and suffix ~= "" then return s.." "..suffix end return s
end
local function snapTo(v, step, min) if step <= 0 then return v end return min + math.floor((v - min) / step + 0.5) * step end
local function toneColor(name) if name == nil then return Pal.Accent end if typeof(name) == "Color3" then return name end if type(name) == "string" then if Pal[name] then return Pal[name] end if Status[name] then return Status[name] end end return Pal.Accent end

-- =========================================================
-- ELEMENT FACTORY
-- =========================================================
local function extendElements(E, ctx)
    local Window, Tab, P = ctx.Window, ctx.Tab, ctx.P
    local card, nameLabel, decorate, register, fail = ctx.card, ctx.nameLabel, ctx.decorate, ctx.register, ctx.fail
    local mobile, rowH = ctx.mobile, ctx.rowH

    function E:AddSlider(o)
        o = o or {} local label = tostring(o.Name or "Slider") local min, max = tonumber(o.Min) or 0, tonumber(o.Max) or 100
        if max <= min then max = min + 1 end local step = tonumber(o.Increment) or 1 local suffix = o.ValueName or ""
        local c = card(mobile and 62 or 60, true) local nm = nameLabel(c, label, UDim2.new(0.55, 0, 0, 22)) nm.Position = UDim2.fromOffset(16, 8)
        local valBox = tx("TextBox", {AnchorPoint=Vector2.new(1,0), Position=UDim2.new(1,-16,0,8), Size=UDim2.new(0.45,0,0,22), TextSize=12, TextXAlignment=Enum.TextXAlignment.Right, ZIndex=16, Parent=c}, 3, "Text") valBox.ClearTextOnFocus = true
        local rail = mk("TextButton", {Position=UDim2.new(0,16,1,mobile and -22 or -20), Size=UDim2.new(1,-32,0,mobile and 12 or 10), ZIndex=16, Parent=c}) bind(rail, "BackgroundColor3", "Elevated") round(rail, 4)
        local fillBar = mk("Frame", {Size=UDim2.new(0,0,1,0), BackgroundColor3=Pal.Accent, ZIndex=17, Parent=rail}) round(fillBar, 4)
        local knob = mk("Frame", {AnchorPoint=Vector2.new(0.5,0.5), Position=UDim2.new(0,0,0.5,0), Size=UDim2.fromOffset(mobile and 16 or 12, mobile and 16 or 12), BackgroundColor3=Color3.new(1,1,1), ZIndex=19, Parent=rail}) round(knob, 10)
        local value = math.clamp(tonumber(o.Default) or min, min, max) local obj = {Value=value}
        local function fracOf(v) return math.clamp((v - min) / (max - min), 0, 1) end local function draw(frac) fillBar.Size = UDim2.new(frac,0,1,0) knob.Position = UDim2.new(frac,0,0.5,0) end
        local firer = makeFirer(function() return obj.Value end, function(v) local ok, err = pcall(o.Callback or function() end, v) if not ok then fail(c, label, err) end end)
        local function commit(v, silent) v = math.clamp(snapTo(v, step, min), min, max) if v == obj.Value then return end obj.Value = v draw(fracOf(v)) valBox.Text = numFormat(v, step, suffix) if silent then firer.Sync(v) else firer.Fire() queueSave() end end
        function obj:Set(v, silent) commit(tonumber(v) or min, silent) end function obj:Get() return obj.Value end
        local function fromX(x) local rel = (x - rail.AbsolutePosition.X) / math.max(rail.AbsoluteSize.X, 1) commit(min + (max - min) * math.clamp(rel, 0, 1)) end
        local railDragging = false
        rail.InputBegan:Connect(function(input) if not isPointer(input) then return end if obj:IsLocked() then return end railDragging = true fromX(input.Position.X) play(knob, 0.15, {Size = UDim2.fromOffset(mobile and 20 or 16, mobile and 20 or 16)}) end)
        keep(UserInputService.InputChanged:Connect(function(input) if not railDragging then return end local isMouse = input.UserInputType == Enum.UserInputType.MouseMovement and UserInputService:IsMouseButtonPressed(Enum.UserInputType.MouseButton1) local isTouch = input.UserInputType == Enum.UserInputType.Touch if not isMouse and not isTouch then return end fromX(input.Position.X) end))
        keep(UserInputService.InputEnded:Connect(function(input) if not railDragging then return end if input.UserInputType ~= Enum.UserInputType.MouseButton1 and input.UserInputType ~= Enum.UserInputType.Touch then return end railDragging = false play(knob, 0.25, {Size = UDim2.fromOffset(mobile and 16 or 12, mobile and 16 or 12)}) end))
        valBox.FocusLost:Connect(function() local n = tonumber(valBox.Text:match("-?%d+%.?%d*")) if n then obj:Set(n) else valBox.Text = numFormat(obj.Value, step, suffix) end end)
        register(o.Flag, obj, o, function() return obj.Value end, function(v) obj:Set(v) end) decorate(obj, c, o, "Slider") valBox.Text = numFormat(value, step, suffix) draw(fracOf(value)) initFires[#initFires + 1] = function() firer.Fire() end
        return obj
    end

    function E:AddTextbox(o)
        o = o or {} local label = tostring(o.Name or "Textbox") local c = card(rowH, true) nameLabel(c, label, UDim2.new(0.42, 0, 1, 0))
        local box = tx("TextBox", {AnchorPoint=Vector2.new(1,0.5), Position=UDim2.new(1,-12,0.5,0), Size=UDim2.new(0.52,-6,0,30), Text=tostring(o.Default or ""), PlaceholderText=o.Placeholder or "type here", TextSize=12, TextTruncate=Enum.TextTruncate.AtEnd, ZIndex=16, Parent=c}, 2)
        bind(box, "BackgroundColor3", "Elevated") box.BackgroundTransparency = 0 round(box, 6) inset(box, 0, 10, 0, 10)
        local ring = outline(box, "Accent", 1.4, 1) box.Focused:Connect(function() play(ring, 0.15, {Transparency = 0.1}) end)
        local obj = {Value=box.Text}
        local firer = makeFirer(function() return obj.Value end, function(v) local ok, err = pcall(o.Callback or function() end, v) if not ok then fail(c, label, err) end end)
        box.FocusLost:Connect(function() play(ring, 0.2, {Transparency = 1}) obj.Value = box.Text firer.Sync(nil) firer.Fire() queueSave() if o.TextDisappear then box.Text = "" end end)
        function obj:Set(v, silent) box.Text = tostring(v) obj.Value = box.Text if silent then firer.Sync(obj.Value) else firer.Sync(nil) firer.Fire() queueSave() end end function obj:Get() return obj.Value end
        register(o.Flag, obj, o, function() return obj.Value end, function(v) obj:Set(v) end)
        return decorate(obj, c, o, "Textbox")
    end

    function E:AddBind(o)
        o = o or {} local label = tostring(o.Name or "Keybind") local c = card(rowH, true) nameLabel(c, label, UDim2.new(1, -110, 1, 0))
        local chip = tx("TextButton", {AnchorPoint=Vector2.new(1,0.5), Position=UDim2.new(1,-14,0.5,0), Size=UDim2.fromOffset(56,26), TextSize=12, TextXAlignment=Enum.TextXAlignment.Center, ZIndex=16, Parent=c}, 3)
        bind(chip, "BackgroundColor3", "Elevated") chip.BackgroundTransparency = 0 round(chip, 6)
        local obj = {Value=o.Default, Binding=false, Locked=false} function obj:IsLocked() return obj.Locked == true end function obj:SetLocked(v) obj.Locked = v and true or false return obj end
        local banned = {[Enum.KeyCode.Unknown]=true, [Enum.KeyCode.Return]=true, [Enum.KeyCode.Tab]=true}
        local function refresh() local t = obj.Binding and "Press key" or (obj.Value and keyText(obj.Value) or "None") chip.Text = t local w = math.max(50, #t * 8 + 22) play(chip, 0.25, {Size = UDim2.fromOffset(w, 26)}, Enum.EasingStyle.Back) if kbVisible then kbRebuild() end end
        function obj:Set(k, silent) if typeof(k) == "string" then k = Enum.KeyCode[k] or Enum.UserInputType[k] or nil end local old = obj.Value obj.Value = k obj.Binding = false refresh() if not silent then queueSave() end if old ~= k and type(o.OnChange) == "function" then local ok, err = pcall(o.OnChange, k) if not ok then Cactus:MakeNotification({Name=label.." bind", Content=errorText(err), Type="Warning", Time=4}) end end end
        function obj:Get() return obj.Value end
        chip.InputBegan:Connect(function(input) if not isPointer(input) then return end if obj:IsLocked() then return end if activeBindCapture and activeBindCapture ~= obj then activeBindCapture.Binding = false activeBindCapture = nil end activeBindCapture = obj obj.Binding = true refresh() end)
        keep(UserInputService.InputBegan:Connect(function(input, gpe)
            if obj.Binding then
                if input.UserInputType == Enum.UserInputType.Keyboard then if input.KeyCode == Enum.KeyCode.Escape then obj:Set(nil) activeBindCapture = nil elseif not banned[input.KeyCode] then obj:Set(input.KeyCode) activeBindCapture = nil end
                elseif input.UserInputType == Enum.UserInputType.MouseButton2 or input.UserInputType == Enum.UserInputType.MouseButton3 then obj:Set(input.UserInputType) activeBindCapture = nil end
                return
            end
            if gpe or not obj.Value or obj:IsLocked() then return end
            if input.KeyCode == obj.Value or input.UserInputType == obj.Value then task.spawn(function() local ok, err = pcall(o.Callback or function() end, true) if not ok then fail(c, label, err) end end) end
        end))
        register(o.Flag, obj, o, function() return obj.Value end, function(v) obj:Set(v, true) if type(o.OnChange) == "function" then local ok, err = pcall(o.OnChange, obj.Value) if not ok then Cactus:MakeNotification({Name=label.." bind", Content=errorText(err), Type="Warning", Time=4}) end end end)
        decorate(obj, c, o, "Keybind") kbEntries[#kbEntries + 1] = {name=label, get=function() return obj.Value end} obj:Set(o.Default, true)
        return obj
    end
    E.AddKeybind = E.AddBind

    local function buildDropdown(o, multi)
        o = o or {} local label = tostring(o.Name or (multi and "Multi Select" or "Dropdown")) local c = card(rowH, true)
        local header = mk("TextButton", {Size=UDim2.new(1,0,0,rowH), BackgroundTransparency=1, ZIndex=25, Parent=c})
        nameLabel(header, label, UDim2.new(0.45, 0, 1, 0))
        local valLbl = tx("TextLabel", {AnchorPoint=Vector2.new(1,0.5), Position=UDim2.new(1,-38,0.5,0), Size=UDim2.new(0.5,-46,1,0), TextXAlignment=Enum.TextXAlignment.Right, TextTruncate=Enum.TextTruncate.AtEnd, TextSize=12, ZIndex=15, Parent=header}, 3, "Sub")
        local arrow = makeIcon(header, "chevron-down", 14, "Sub", {AnchorPoint=Vector2.new(1,0.5), Position=UDim2.new(1,-14,0.5,0), ZIndex=15}) arrow.Image.ZIndex = 15 arrow.Glyph.ZIndex = 15
        local listFrame = mk("CanvasGroup", {Name="List", Position=UDim2.fromOffset(8, rowH + 4), Size=UDim2.new(1,-16,0,0), BackgroundTransparency=1, ClipsDescendants=true, ZIndex=24, Parent=c, GroupTransparency=1})
        local listScroll = mk("ScrollingFrame", {Size=UDim2.new(1,0,1,0), BackgroundTransparency=1, ScrollBarThickness=3, ScrollBarImageTransparency=0.35, CanvasSize=UDim2.new(), AutomaticCanvasSize=Enum.AutomaticSize.Y, ScrollingDirection=Enum.ScrollingDirection.Y, ElasticBehavior=Enum.ElasticBehavior.Never, ZIndex=24, Parent=listFrame})
        bind(listScroll, "ScrollBarImageColor3", "Accent") stack(listScroll, 2) inset(listScroll, 4, 4, 4, 4)
        local obj = {Options=o.Options or {}, Value=multi and {} or nil, IsOpen=false}
        local firer local rows = {}
        local function selected(opt) if multi then return obj.Value[opt] == true end return obj.Value == opt end
        local function orderedSelection() local out = {} for _, opt in ipairs(obj.Options) do if obj.Value[opt] then out[#out + 1] = opt end end return out end
        local function summary() if multi then local list = orderedSelection() if #list == 0 then return "None" end if #list <= 2 then return table.concat(list, ", ") end return #list .. " selected" end return obj.Value ~= nil and tostring(obj.Value) or "None" end
        local function current() if multi then return orderedSelection() end return obj.Value end
        firer = makeFirer(function() if multi then return table.concat(orderedSelection(), "\0") end return obj.Value end, function() local ok, err = pcall(o.Callback or function() end, current()) if not ok then fail(c, label, err) end end)
        local function restyle() valLbl.Text = summary() for opt, r in pairs(rows) do if r.btn.Parent then local on = selected(opt) play(r.btn, 0.15, {BackgroundTransparency = on and 0.9 or 1}) play(r.check, 0.15, {ImageTransparency = on and 0 or 1}) r.label.TextColor3 = on and Pal.Text or Pal.Sub end end end
        local function layoutList() local visible = 0 for _, r in pairs(rows) do if r.btn.Visible then visible = visible + 1 end end local h = math.min(visible * 32 + 8, 200) if obj.IsOpen then listFrame.GroupTransparency = 0 play(listFrame, 0.28, {Size = UDim2.new(1,-16,0,h)}, Enum.EasingStyle.Back) else play(listFrame, 0.2, {Size = UDim2.new(1,-16,0,0), GroupTransparency = 1}, Enum.EasingStyle.Quart, Enum.EasingDirection.In) end play(c, 0.28, {Size = UDim2.new(1,0,0,rowH + (obj.IsOpen and (h + 8) or 0))}, Enum.EasingStyle.Quart) play(arrow.Image, 0.25, {Rotation = obj.IsOpen and 180 or 0}) play(arrow.Glyph, 0.25, {Rotation = obj.IsOpen and 180 or 0}) end
        local function rebuildRows()
            for _, r in pairs(rows) do r.btn:Destroy() end rows = {}
            for i, opt in ipairs(obj.Options) do
                local b = mk("TextButton", {Size=UDim2.new(1,0,0,32), BackgroundColor3=Color3.new(1,1,1), BackgroundTransparency=1, LayoutOrder=i, ZIndex=25, Parent=listScroll}) round(b, 6)
                local l = tx("TextLabel", {Text=tostring(opt), TextSize=12, Position=UDim2.fromOffset(12,0), Size=UDim2.new(1,-44,1,0), TextTruncate=Enum.TextTruncate.AtEnd, ZIndex=26, Parent=b}, 2, "Sub")
                local ck = makeIcon(b, "check", 15, "Accent", {AnchorPoint=Vector2.new(1,0.5), Position=UDim2.new(1,-12,0.5,0), ZIndex=26}) ck.Image.ZIndex = 26 ck.Glyph.ZIndex = 26
                ck.Image.ImageTransparency = selected(opt) and 0 or 1 ck.Glyph.TextTransparency = selected(opt) and 0 or 1
                rows[opt] = {btn=b, label=l, check=ck.Image}
                b.MouseEnter:Connect(function() if not selected(opt) then play(b, 0.12, {BackgroundTransparency = 0.92}) end end)
                b.MouseLeave:Connect(function() if not selected(opt) then play(b, 0.18, {BackgroundTransparency = 1}) end end)
                b.InputBegan:Connect(function(input) if not isPointer(input) then return end if multi then obj.Value[opt] = (not obj.Value[opt]) or nil restyle() firer.Fire() queueSave() else obj:Set(opt) obj:Toggle() end end)
            end
            restyle()
        end
        function obj:Open() if obj.IsOpen or obj:IsLocked() then return end obj.IsOpen = true rebuildRows() layoutList() end
        function obj:Close() if not obj.IsOpen then return end obj.IsOpen = false layoutList() end
        function obj:Toggle() if obj.IsOpen then obj:Close() else obj:Open() end end
        function obj:Get() return current() end
        function obj:Set(v, silent) if multi then obj.Value = {} if type(v) == "table" then for k, x in pairs(v) do if type(k) == "number" then obj.Value[x] = true elseif x then obj.Value[k] = true end end end else if v ~= nil and not table.find(obj.Options, v) then return end obj.Value = v end restyle() if silent then firer.Sync(multi and table.concat(orderedSelection(), "\0") or obj.Value) else firer.Fire() queueSave() end end
        function obj:Refresh(list, keepValue) obj.Options = list or {} if not keepValue then obj.Value = multi and {} or nil elseif not multi and obj.Value ~= nil and not table.find(obj.Options, obj.Value) then obj.Value = nil end if obj.IsOpen then rebuildRows() layoutList() end valLbl.Text = summary() end
        function obj:Add(opt) obj.Options[#obj.Options + 1] = opt end
        header.InputBegan:Connect(function(input) if isPointer(input) then obj:Toggle() end end)
        register(o.Flag, obj, o, current, function(v) obj:Set(v) end) decorate(obj, c, o, multi and "Multi Dropdown" or "Dropdown")
        if multi then obj:Set(o.Default or {}, true) else local first = o.Default if first == nil and o.AllowNone ~= true then first = obj.Options[1] end obj:Set(first, true) end
        valLbl.Text = summary() initFires[#initFires + 1] = function() firer.Fire() end
        return obj
    end
    function E:AddDropdown(o) return buildDropdown(o, false) end
    function E:AddMultiDropdown(o) return buildDropdown(o, true) end

    function E:AddColorpicker(o)
        o = o or {} local label = tostring(o.Name or "Color") local c = card(rowH, true)
        local header = mk("TextButton", {Size=UDim2.new(1,0,0,rowH), BackgroundTransparency=1, ZIndex=25, Parent=c}) nameLabel(header, label, UDim2.new(1, -80, 1, 0))
        local swatch = mk("Frame", {AnchorPoint=Vector2.new(1,0.5), Position=UDim2.new(1,-14,0.5,0), Size=UDim2.fromOffset(36,22), ZIndex=15, Parent=header}) round(swatch, 6) outline(swatch, "Text", 1.2, 0.75)
        local arrow = makeIcon(header, "chevron-down", 12, "Sub", {AnchorPoint=Vector2.new(1,0.5), Position=UDim2.new(1,-58,0.5,0), ZIndex=15}) arrow.Image.ZIndex = 15 arrow.Glyph.ZIndex = 15
        local panel = mk("CanvasGroup", {Name="Panel", Position=UDim2.fromOffset(8, rowH + 4), Size=UDim2.new(1,-16,0,0), BackgroundTransparency=1, ClipsDescendants=true, ZIndex=24, Parent=c, GroupTransparency=1})
        local start = typeof(o.Default) == "Color3" and o.Default or Color3.fromRGB(255, 70, 90) local h, s, v = start:ToHSV() local obj = {Value=start, IsOpen=false, Rainbow=false}
        local firer = makeFirer(function() return obj.Value end, function(col) local ok, err = pcall(o.Callback or function() end, col) if not ok then fail(c, label, err) end end)
        local ui = {}
        local function apply(silent) local col = Color3.fromHSV(h, s, v) obj.Value = col swatch.BackgroundColor3 = col if ui.sv and ui.sv.Parent then ui.sv.BackgroundColor3 = Color3.fromHSV(h, 1, 1) ui.svKnob.Position = UDim2.fromScale(s, 1 - v) ui.svKnob.BackgroundColor3 = col ui.hueKnob.Position = UDim2.new(h, 0, 0.5, 0) if not ui.hex:IsFocused() then ui.hex.Text = "#"..col:ToHex():upper() end end if silent then firer.Sync(col) else firer.Fire() queueSave() end end
        local built = false
        local function buildPanel()
            if built then return end built = true inset(panel, 8, 8, 8, 8) local holder = mk("Frame", {Size=UDim2.new(1,0,1,0), BackgroundTransparency=1, Parent=panel})
            local sv = mk("TextButton", {Size=UDim2.new(1,0,0,120), BackgroundColor3=Color3.fromHSV(h,1,1), ZIndex=62, Parent=holder}) round(sv, 8)
            local white = mk("Frame", {Size=UDim2.fromScale(1,1), BackgroundColor3=Color3.new(1,1,1), ZIndex=63, Parent=sv}) round(white, 8) mk("UIGradient", {Transparency=NumberSequence.new(0,1), Parent=white})
            local black = mk("Frame", {Size=UDim2.fromScale(1,1), BackgroundColor3=Color3.new(0,0,0), ZIndex=64, Parent=sv}) round(black, 8) mk("UIGradient", {Transparency=NumberSequence.new(1,0), Rotation=90, Parent=black})
            local svKnob = mk("Frame", {AnchorPoint=Vector2.new(0.5,0.5), Size=UDim2.fromOffset(14,14), BackgroundColor3=obj.Value, ZIndex=66, Parent=sv}) round(svKnob, 7) mk("UIStroke", {Color=Color3.new(1,1,1), Thickness=2, Parent=svKnob})
            local hue = mk("TextButton", {Position=UDim2.fromOffset(0,128), Size=UDim2.new(1,0,0,12), BackgroundColor3=Color3.new(1,1,1), ZIndex=62, Parent=holder}) round(hue, 6)
            local keys = {} for i = 0, 6 do keys[#keys + 1] = ColorSequenceKeypoint.new(i/6, Color3.fromHSV(math.min(i/6, 0.999), 1, 1)) end mk("UIGradient", {Color=ColorSequence.new(keys), Parent=hue})
            local hueKnob = mk("Frame", {AnchorPoint=Vector2.new(0.5,0.5), Position=UDim2.new(h,0,0.5,0), Size=UDim2.fromOffset(4,16), BackgroundColor3=Color3.new(1,1,1), ZIndex=64, Parent=hue}) round(hueKnob, 2) mk("UIStroke", {Color=Color3.new(0,0,0), Transparency=0.5, Parent=hueKnob})
            local hex = tx("TextBox", {Position=UDim2.fromOffset(0,150), Size=UDim2.new(1,-86,0,26), PlaceholderText="#RRGGBB", TextSize=12, ZIndex=62, Parent=holder}, 2) bind(hex, "BackgroundColor3", "Elevated") hex.BackgroundTransparency = 0 round(hex, 6) inset(hex, 0, 8, 0, 8)
            local rb = tx("TextButton", {AnchorPoint=Vector2.new(1,0), Position=UDim2.new(1,0,0,150), Size=UDim2.fromOffset(78,26), Text="Rainbow", TextSize=11, TextXAlignment=Enum.TextXAlignment.Center, ZIndex=62, Parent=holder}, 3) bind(rb, "BackgroundColor3", "Elevated") rb.BackgroundTransparency = 0 round(rb, 6)
            local swatchRow = mk("Frame", {Position=UDim2.fromOffset(0,184), Size=UDim2.new(1,0,0,22), BackgroundTransparency=1, ZIndex=62, Parent=holder}) mk("UIListLayout", {FillDirection=Enum.FillDirection.Horizontal, Padding=UDim.new(0,5), SortOrder=Enum.SortOrder.LayoutOrder, Parent=swatchRow})
            local presets = {Color3.fromRGB(255,70,90), Color3.fromRGB(255,150,60), Color3.fromRGB(255,220,70), Color3.fromRGB(90,220,140), Color3.fromRGB(70,200,240), Color3.fromRGB(110,140,255), Color3.fromRGB(190,120,255), Color3.fromRGB(255,255,255)}
            for i, pc in ipairs(presets) do local p = mk("TextButton", {Size=UDim2.fromOffset(mobile and 20 or 22, 22), BackgroundColor3=pc, LayoutOrder=i, ZIndex=63, Parent=swatchRow}) round(p, 6) p.InputBegan:Connect(function(input) if not isPointer(input) then return end h, s, v = pc:ToHSV() obj.Rainbow = false apply() end) end
            ui = {sv=sv, svKnob=svKnob, hueKnob=hueKnob, hex=hex}
            local mode local function fromPos(pos) if mode == "sv" then s = math.clamp((pos.X - sv.AbsolutePosition.X) / sv.AbsoluteSize.X, 0, 1) v = 1 - math.clamp((pos.Y - sv.AbsolutePosition.Y) / sv.AbsoluteSize.Y, 0, 1) elseif mode == "hue" then h = math.clamp((pos.X - hue.AbsolutePosition.X) / hue.AbsoluteSize.X, 0, 0.999) end obj.Rainbow = false apply() end
            sv.InputBegan:Connect(function(input) if isPointer(input) then mode = "sv" fromPos(input.Position) end end) hue.InputBegan:Connect(function(input) if isPointer(input) then mode = "hue" fromPos(input.Position) end end)
            keep(UserInputService.InputChanged:Connect(function(input) if not mode then return end local isMouse = input.UserInputType == Enum.UserInputType.MouseMovement and UserInputService:IsMouseButtonPressed(Enum.UserInputType.MouseButton1) local isTouch = input.UserInputType == Enum.UserInputType.Touch if not isMouse and not isTouch then return end fromPos(input.Position) end))
            keep(UserInputService.InputEnded:Connect(function(input) if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then mode = nil end end))
            hex.FocusLost:Connect(function() local txt = hex.Text:gsub("#",""):upper() if #txt == 3 then txt = txt:sub(1,1):rep(2)..txt:sub(2,2):rep(2)..txt:sub(3,3):rep(2) end if #txt == 6 then local ok, col = pcall(Color3.fromHex, txt) if ok then h, s, v = col:ToHSV() apply() end end hex.Text = "#"..obj.Value:ToHex():upper() end)
            rb.InputBegan:Connect(function(input) if not isPointer(input) then return end obj.Rainbow = not obj.Rainbow rb.TextColor3 = obj.Rainbow and Pal.Accent or Pal.Text end)
            hex.Text = "#"..obj.Value:ToHex():upper() svKnob.Position = UDim2.fromScale(s, 1 - v)
        end
        function obj:Open() if obj.IsOpen or obj:IsLocked() then return end obj.IsOpen = true buildPanel() panel.GroupTransparency = 0 play(panel, 0.28, {Size = UDim2.new(1,-16,0,220)}, Enum.EasingStyle.Back) play(c, 0.28, {Size = UDim2.new(1,0,0,rowH + 228)}, Enum.EasingStyle.Quart) play(arrow.Image, 0.25, {Rotation = 180}) play(arrow.Glyph, 0.25, {Rotation = 180}) end
        function obj:Close() if not obj.IsOpen then return end obj.IsOpen = false play(panel, 0.2, {Size = UDim2.new(1,-16,0,0), GroupTransparency = 1}, Enum.EasingStyle.Quart) play(c, 0.28, {Size = UDim2.new(1,0,0,rowH)}, Enum.EasingStyle.Quart) play(arrow.Image, 0.25, {Rotation = 0}) play(arrow.Glyph, 0.25, {Rotation = 0}) end
        function obj:Toggle() if obj.IsOpen then obj:Close() else obj:Open() end end
        keep(RunService.Heartbeat:Connect(function() if obj.Rainbow then h = (os.clock()*0.2)%1 apply() end end))
        function obj:Set(col, silent) if typeof(col) ~= "Color3" then return end h, s, v = col:ToHSV() apply(silent) end function obj:Get() return obj.Value end
        header.InputBegan:Connect(function(input) if isPointer(input) then obj:Toggle() end end) register(o.Flag, obj, o, function() return obj.Value end, function(col) obj:Set(col) end) decorate(obj, c, o, "Colorpicker") apply(true)
        initFires[#initFires + 1] = function() local ok, err = pcall(o.Callback or function() end, obj.Value) if not ok then fail(c, label, err) end end
        return obj
    end

    function E:AddProgress(o)
        o = o or {} local label = tostring(o.Name or "Progress") local c = card(mobile and 62 or 58, false) c.Active = false
        local nm = nameLabel(c, label, UDim2.new(0.6, 0, 0, 22)) nm.Position = UDim2.fromOffset(16, 8)
        local valLbl = tx("TextLabel", {Text="0%", TextSize=11, AnchorPoint=Vector2.new(1,0), Position=UDim2.new(1,-16,0,8), Size=UDim2.new(0.4,0,0,22), TextXAlignment=Enum.TextXAlignment.Right, ZIndex=16, Parent=c}, 3, "Accent")
        local rail = mk("Frame", {Position=UDim2.new(0,16,1,mobile and -22 or -20), Size=UDim2.new(1,-32,0,mobile and 8 or 6), BackgroundColor3=Pal.Elevated, ZIndex=16, Parent=c}) round(rail, 3)
        local fill = mk("Frame", {Size=UDim2.new(0,0,1,0), BackgroundColor3=Pal.Accent, ZIndex=17, Parent=rail}) round(fill, 3)
        local value = math.clamp(tonumber(o.Default) or 0, 0, 1) local obj = {Value=value}
        local function draw() fill.Size = UDim2.new(obj.Value, 0, 1, 0) valLbl.Text = tostring(math.floor(obj.Value * 100 + 0.5)) .. "%" end
        function obj:Set(v, silent) v = math.clamp(tonumber(v) or 0, 0, 1) obj.Value = v play(fill, 0.25, {Size = UDim2.new(v, 0, 1, 0)}) valLbl.Text = tostring(math.floor(v * 100 + 0.5)) .. "%" if not silent and o.Callback then pcall(o.Callback, v) end end function obj:Get() return obj.Value end
        decorate(obj, c, o, "Progress") draw() return obj
    end

    function E:AddDivider(o)
        o = type(o) == "table" and o or {} local c = card(2, false) c.Active = false c.BackgroundTransparency = 1 c.Size = UDim2.new(1, 0, 0, 16)
        local line = mk("Frame", {AnchorPoint=Vector2.new(0.5,0.5), Position=UDim2.fromScale(0.5,0.5), Size=UDim2.new(1,-16,0,1), ZIndex=25, Parent=c})
        bind(line, "BackgroundColor3", "Stroke") line.BackgroundTransparency = o.Transparency or 0.4
        local obj = {} function obj:SetTransparency(t) line.BackgroundTransparency = math.clamp(tonumber(t) or 0.4, 0, 1) end decorate(obj, c, o, "Divider") return obj
    end

    function E:AddInput(o)
        o = o or {} local label = tostring(o.Name or "Input") local c = card(rowH, true) nameLabel(c, label, UDim2.new(0.4, 0, 1, 0))
        local box = tx("TextBox", {AnchorPoint=Vector2.new(1,0.5), Position=UDim2.new(1,-12,0.5,0), Size=UDim2.new(0.54,-6,0,30), Text=tostring(o.Default or ""), PlaceholderText=o.Placeholder or "type & press enter", TextSize=12, ZIndex=16, Parent=c}, 2)
        bind(box, "BackgroundColor3", "Elevated") box.BackgroundTransparency = 0 round(box, 6) inset(box, 0, 10, 0, 10) local ring = outline(box, "Accent", 1.4, 1)
        local obj = {Value=box.Text} local firer = makeFirer(function() return obj.Value end, function(v) local ok, err = pcall(o.Callback or function() end, v) if not ok then fail(c, label, err) end end)
        box.Focused:Connect(function() play(ring, 0.15, {Transparency = 0.1}) end)
        box.FocusLost:Connect(function(enter) play(ring, 0.2, {Transparency = 1}) obj.Value = box.Text if enter and o.OnEnter then local ok, err = pcall(o.OnEnter, box.Text) if not ok then fail(c, label, err) end end firer.Sync(nil) firer.Fire() queueSave() if o.ClearOnSubmit and enter then box.Text = "" obj.Value = "" end end)
        function obj:Set(v, silent) box.Text = tostring(v) obj.Value = box.Text if silent then firer.Sync(obj.Value) else firer.Sync(nil) firer.Fire() queueSave() end end function obj:Get() return obj.Value end function obj:Focus() box:CaptureFocus() end
        register(o.Flag, obj, o, function() return obj.Value end, function(v) obj:Set(v, true) end) return decorate(obj, c, o, "Input")
    end

    function E:AddNumberStepper(o)
        o = o or {} local label = tostring(o.Name or "Value") local min, max = tonumber(o.Min) or 0, tonumber(o.Max) or 100 local step = tonumber(o.Increment) or 1
        local c = card(rowH, true) nameLabel(c, label, UDim2.new(0.5, 0, 1, 0))
        local holder = mk("Frame", {AnchorPoint=Vector2.new(1,0.5), Position=UDim2.new(1,-12,0.5,0), Size=UDim2.fromOffset(120,28), BackgroundTransparency=1, ZIndex=16, Parent=c}) mk("UIListLayout", {FillDirection=Enum.FillDirection.Horizontal, Padding=UDim.new(0,4), VerticalAlignment=Enum.VerticalAlignment.Center, SortOrder=Enum.SortOrder.LayoutOrder, Parent=holder})
        local function stepBtn(order, glyph) local b = mk("TextButton", {Size=UDim2.fromOffset(26,26), LayoutOrder=order, BackgroundColor3=Pal.Elevated, ZIndex=17, Parent=holder}) round(b, 6) makeIcon(b, glyph, 14, "Text", {AnchorPoint=Vector2.new(0.5,0.5), Position=UDim2.fromScale(0.5,0.5), ZIndex=18}) return b end
        local minus = stepBtn(1, "minus") local valBox = tx("TextBox", {Size=UDim2.fromOffset(54,26), LayoutOrder=2, TextSize=13, TextXAlignment=Enum.TextXAlignment.Center, ZIndex=17, Parent=holder}, 3, "Text") bind(valBox, "BackgroundColor3", "Surface") valBox.BackgroundTransparency = 0 round(valBox, 6) local plus = stepBtn(3, "plus")
        local value = math.clamp(tonumber(o.Default) or min, min, max) local obj = {Value=value}
        local firer = makeFirer(function() return obj.Value end, function(v) local ok, err = pcall(o.Callback or function() end, v) if not ok then fail(c, label, err) end end)
        local function commit(v, silent) v = math.clamp(tonumber(v) or min, min, max) v = min + math.floor((v - min) / step + 0.5) * step v = math.clamp(v, min, max) obj.Value = v valBox.Text = numFormat(v, step, o.ValueName or "") if silent then firer.Sync(v) else firer.Fire() queueSave() end end
        minus.InputBegan:Connect(function(input) if isPointer(input) then commit(obj.Value - step) end end) plus.InputBegan:Connect(function(input) if isPointer(input) then commit(obj.Value + step) end end) valBox.FocusLost:Connect(function() commit(valBox.Text) end)
        function obj:Set(v, silent) commit(v, silent) end function obj:Get() return obj.Value end
        register(o.Flag, obj, o, function() return obj.Value end, function(v) obj:Set(v, true) end) decorate(obj, c, o, "Stepper") valBox.Text = numFormat(value, step, o.ValueName or "")
        return obj
    end

    function E:AddRadioGroup(o)
        o = o or {} local label = tostring(o.Name or "Choice") local options = o.Options or {}
        local c = card(0, false) c.AutomaticSize = Enum.AutomaticSize.Y c.Size = UDim2.new(1, 0, 0, 0) c.Active = false inset(c, 12, 14, 12, 14) stack(c, 8)
        tx("TextLabel", {Text=label, TextSize=12, Size=UDim2.new(1,0,0,16), LayoutOrder=1, ZIndex=26, Parent=c}, 2, "Sub")
        local row = mk("Frame", {Size=UDim2.new(1,0,0,28), BackgroundTransparency=1, LayoutOrder=2, ZIndex=26, Parent=c})
        mk("UIListLayout", {FillDirection=Enum.FillDirection.Horizontal, Padding=UDim.new(0,6), SortOrder=Enum.SortOrder.LayoutOrder, VerticalAlignment=Enum.VerticalAlignment.Center, Parent=row})
        local obj = {Value=o.Default or options[1]}
        local firer = makeFirer(function() return obj.Value end, function(v) local ok, err = pcall(o.Callback or function() end, v) if not ok then fail(c, label, err) end end)
        local buttons = {}
        local function paint() for opt, b in pairs(buttons) do local on = opt == obj.Value play(b, 0.15, {BackgroundTransparency = on and 0 or 0.85}) b.BackgroundColor3 = on and Pal.Accent or Pal.Elevated b.TextColor3 = on and onAccent() or Pal.Text end end
        for i, opt in ipairs(options) do
            local b = tx("TextButton", {Text=tostring(opt), TextSize=12, Size=UDim2.fromOffset(0,26), AutomaticSize=Enum.AutomaticSize.X, LayoutOrder=i, TextXAlignment=Enum.TextXAlignment.Center, ZIndex=27, Parent=row}, 3)
            inset(b, 0, 14, 0, 14) round(b, 6) b.BackgroundTransparency = 0
            buttons[opt] = b
            b.InputBegan:Connect(function(input) if not isPointer(input) then return end obj.Value = opt paint() firer.Fire() queueSave() end)
        end
        function obj:Set(v, silent) if not buttons[v] then return end obj.Value = v paint() if silent then firer.Sync(v) else firer.Fire() queueSave() end end function obj:Get() return obj.Value end
        register(o.Flag, obj, o, function() return obj.Value end, function(v) obj:Set(v, true) end) decorate(obj, c, o, "Radio") paint() return obj
    end

    function E:AddNote(o)
        o = type(o) == "table" and o or {Content = o} local kind = tostring(o.Type or "Info") local color = Status[kind] or Status.Info
        local c = card(0, false) c.AutomaticSize = Enum.AutomaticSize.Y c.Size = UDim2.new(1, 0, 0, 0) c.Active = false inset(c, 12, 14, 12, 14)
        local title = tx("TextLabel", {Text=tostring(o.Title or kind), TextSize=13, Size=UDim2.new(1,0,0,18), ZIndex=26, Parent=c}, 3) title.TextColor3 = color
        local body = tx("TextLabel", {Text=tostring(o.Content or ""), TextSize=12, Position=UDim2.fromOffset(0,24), Size=UDim2.new(1,0,0,0), AutomaticSize=Enum.AutomaticSize.Y, TextWrapped=true, TextXAlignment=Enum.TextXAlignment.Left, TextYAlignment=Enum.TextYAlignment.Top, ZIndex=26, Parent=c}, 1, "Sub")
        local obj = {} function obj:SetContent(t) body.Text = tostring(t) end function obj:SetTitle(t) title.Text = tostring(t) end
        return decorate(obj, c, o, "Note")
    end

    function E:AddTable(o)
        o = o or {} local headers = o.Headers or {"Key", "Value"}
        local c = card(0, false) c.AutomaticSize = Enum.AutomaticSize.Y c.Size = UDim2.new(1, 0, 0, 0) c.Active = false inset(c, 8, 8, 8, 8) stack(c, 2)
        local head = mk("Frame", {Size=UDim2.new(1,0,0,24), BackgroundTransparency=0.9, LayoutOrder=0, ZIndex=26, Parent=c}) bind(head, "BackgroundColor3", "Elevated") round(head, 6)
        local columns = math.max(#headers, 1) for i, h in ipairs(headers) do tx("TextLabel", {Text=tostring(h), TextSize=11, Size=UDim2.new(1/columns,-8,1,0), Position=UDim2.new((i-1)/columns,6,0,0), ZIndex=27, Parent=head}, 3, "Sub") end
        local bodyHolder = mk("Frame", {Size=UDim2.new(1,0,0,0), AutomaticSize=Enum.AutomaticSize.Y, BackgroundTransparency=1, LayoutOrder=1, ZIndex=25, Parent=c}) stack(bodyHolder, 2)
        local obj = {Headers=headers, Rows=o.Rows or {}}
        local function buildRows() for _, ch in ipairs(bodyHolder:GetChildren()) do if ch:IsA("Frame") then ch:Destroy() end end for i, r in ipairs(obj.Rows) do local rf = mk("Frame", {Size=UDim2.new(1,0,0,22), BackgroundTransparency=i%2==0 and 0.94 or 1, ZIndex=26, Parent=bodyHolder}) if i%2==0 then bind(rf, "BackgroundColor3", "Elevated") end round(rf, 6) for ci = 1, columns do tx("TextLabel", {Text=tostring(r[ci] or ""), TextSize=11, Size=UDim2.new(1/columns,-8,1,0), Position=UDim2.new((ci-1)/columns,6,0,0), ZIndex=27, Parent=rf, TextTruncate=Enum.TextTruncate.AtEnd}, 2, ci==1 and "Text" or "Sub") end end end
        function obj:SetRows(r) obj.Rows = r or {} buildRows() end function obj:AddRow(r) obj.Rows[#obj.Rows + 1] = r buildRows() end function obj:Clear() obj.Rows = {} buildRows() end
        buildRows() return decorate(obj, c, o, "Table")
    end

    function E:AddImage(o)
        o = o or {} local h = tonumber(o.Height) or 120 local c = card(h, false) c.Active = false inset(c, 6, 6, 6, 6)
        local img = mk("ImageLabel", {Size=UDim2.fromScale(1,1), BackgroundTransparency=1, ScaleType=Enum.ScaleType.Crop, Image=o.Image or "", ZIndex=25, Parent=c}) round(img, 8)
        local obj = {} function obj:SetImage(id) img.Image = tostring(id) end function obj:SetScale(t) img.ScaleType = t end
        return decorate(obj, c, o, "Image")
    end

    function E:AddCode(o)
        o = o or {} local code = tostring(o.Code or o.Content or "")
        local c = card(0, false) c.AutomaticSize = Enum.AutomaticSize.Y c.Size = UDim2.new(1, 0, 0, 0) c.Active = false inset(c, 10, 12, 10, 12)
        local head = mk("Frame", {Size=UDim2.new(1,0,0,18), BackgroundTransparency=1, ZIndex=26, Parent=c}) tx("TextLabel", {Text=tostring(o.Title or "Code"), TextSize=11, Size=UDim2.new(1,-60,1,0), ZIndex=27, Parent=head}, 2, "Sub")
        local copy = tx("TextButton", {Text="copy", TextSize=11, AnchorPoint=Vector2.new(1,0), Position=UDim2.new(1,0,0,0), Size=UDim2.fromOffset(48,18), TextXAlignment=Enum.TextXAlignment.Center, ZIndex=27, Parent=head}, 2, "Accent") bind(copy, "BackgroundColor3", "Elevated") copy.BackgroundTransparency = 0 round(copy, 4)
        local body = tx("TextLabel", {Text=code, TextSize=11, Position=UDim2.fromOffset(0,24), Size=UDim2.new(1,0,0,0), AutomaticSize=Enum.AutomaticSize.Y, TextWrapped=true, Font=Enum.Font.RobotoMono, TextXAlignment=Enum.TextXAlignment.Left, TextYAlignment=Enum.TextYAlignment.Top, ZIndex=26, Parent=c}, 1)
        bind(body, "BackgroundColor3", "Bg") body.BackgroundTransparency = 0 inset(body, 8, 8, 8, 8) round(body, 6)
        copy.InputBegan:Connect(function(input) if not isPointer(input) then return end if setclipboard then pcall(setclipboard, code) copy.Text = "copied" task.delay(1, function() if copy.Parent then copy.Text = "copy" end end) else Cactus:MakeNotification({Name="No clipboard", Content="setclipboard isn't available.", Type="Warning"}) end end)
        local obj = {} function obj:Set(t) code = tostring(t) body.Text = code end function obj:Get() return code end
        return decorate(obj, c, o, "Code")
    end

    function E:AddSpinner(o)
        o = o or {} local label = tostring(o.Name or "Loading") local c = card(rowH, false) c.Active = false nameLabel(c, label, UDim2.new(1, -50, 1, 0))
        local ring = mk("Frame", {AnchorPoint=Vector2.new(1,0.5), Position=UDim2.new(1,-14,0.5,0), Size=UDim2.fromOffset(18,18), BackgroundTransparency=1, ZIndex=26, Parent=c})
        local circle = mk("Frame", {Size=UDim2.fromScale(1,1), BackgroundTransparency=1, ZIndex=26, Parent=ring}) round(circle, 9)
        local stroke = mk("UIStroke", {Thickness=2, Color=Pal.Accent, Parent=circle}) stroke.Transparency = 0.3
        local conn = RunService.Heartbeat:Connect(function(dt) if not ring.Parent then return end circle.Rotation = (circle.Rotation + dt * 320) % 360 end) keep(conn)
        local obj = {} function obj:SetLabel(t) local l = c:FindFirstChild("Name") if l then l.Text = tostring(t) end end function obj:Stop() if conn then conn:Disconnect() end circle.Rotation = 0 stroke.Transparency = 1 end
        return decorate(obj, c, o, "Spinner")
    end

    function E:AddBadge(o)
        o = type(o) == "table" and o or {Text = o} local label = tostring(o.Name or "Badge") local count = tonumber(o.Count) or 0
        local c = card(rowH - 6, false) c.Active = false nameLabel(c, label, UDim2.new(1, -70, 1, 0))
        local badge = tx("TextLabel", {Text=tostring(count), TextSize=11, AnchorPoint=Vector2.new(1,0.5), Position=UDim2.new(1,-14,0.5,0), Size=UDim2.fromOffset(0,20), AutomaticSize=Enum.AutomaticSize.X, TextXAlignment=Enum.TextXAlignment.Center, BackgroundColor3=toneColor(o.Tone), BackgroundTransparency=0, ZIndex=26, Parent=c}, 3)
        inset(badge, 0, 10, 0, 10) round(badge, 10) badge.TextColor3 = onAccent()
        local obj = {} function obj:SetCount(n) count = tonumber(n) or 0 badge.Text = tostring(count) badge.Visible = count > 0 end function obj:Get() return count end obj:SetCount(count)
        return decorate(obj, c, o, "Badge")
    end

    function E:AddStatPill(o)
        o = o or {} local label = tostring(o.Name or "Stat") local value = tostring(o.Value or "-")
        local c = card(rowH - 6, false) c.Active = false nameLabel(c, label, UDim2.new(0.5, 0, 1, 0))
        local val = tx("TextLabel", {Text=value, TextSize=12, AnchorPoint=Vector2.new(1,0.5), Position=UDim2.new(1,-14,0.5,0), Size=UDim2.new(0.5,0,1,0), TextXAlignment=Enum.TextXAlignment.Right, TextTruncate=Enum.TextTruncate.AtEnd, TextColor3=toneColor(o.Tone), ZIndex=26, Parent=c}, 3)
        local obj = {} function obj:Set(v) val.Text = tostring(v) end function obj:Get() return val.Text end function obj:SetTone(t) local col = toneColor(t) play(val, 0.2, {TextColor3 = col}) end
        return decorate(obj, c, o, "StatPill")
    end

    function E:AddLinkButton(o)
        o = o or {} local label = tostring(o.Name or "Open link") local url = tostring(o.URL or "https://example.com")
        local c = card(rowH, true) nameLabel(c, label, UDim2.new(1, -60, 1, 0))
        local icon = makeIcon(c, o.Icon or "external-link", 15, "Accent", {AnchorPoint=Vector2.new(1,0.5), Position=UDim2.new(1,-14,0.5,0), ZIndex=25}) icon.Image.ZIndex = 25 icon.Glyph.ZIndex = 25
        c.InputBegan:Connect(function(input) if not isPointer(input) then return end if setclipboard then pcall(setclipboard, url) end if o.OnClick then pcall(o.OnClick, url) end pcall(function() if request then request({Url=url, Method="GET"}) end end) Cactus:MakeNotification({Name="Link copied", Content=url, Type="Info", Time=3}) end)
        local obj = {} function obj:GetURL() return url end function obj:SetURL(u) url = tostring(u) end
        return decorate(obj, c, o, "Link")
    end

    function E:AddAvatar(o)
        o = o or {} local label = tostring(o.Name or "User") local sub = tostring(o.Subtitle or "")
        local c = card(o.Compact and 48 or 58, false) c.Active = false
        local av = mk("ImageLabel", {AnchorPoint=Vector2.new(0,0.5), Position=UDim2.new(0,12,0.5,0), Size=UDim2.fromOffset(o.Compact and 30 or 36, o.Compact and 30 or 36), ZIndex=26, Parent=c})
        bind(av, "BackgroundColor3", "Elevated") round(av, o.Compact and 8 or 10)
        if o.Image then av.Image = tostring(o.Image) end
        local nm = tx("TextLabel", {Text=label, TextSize=13, Position=UDim2.fromOffset(o.Compact and 50 or 58, 8), Size=UDim2.new(1,-70,0,18), TextTruncate=Enum.TextTruncate.AtEnd, ZIndex=26, Parent=c}, 3)
        local sl = tx("TextLabel", {Text=sub, TextSize=11, Position=UDim2.fromOffset(o.Compact and 50 or 58, o.Compact and 27 or 28), Size=UDim2.new(1,-70,0,14), TextTruncate=Enum.TextTruncate.AtEnd, ZIndex=26, Parent=c}, 1, "Sub")
        sl.Visible = sub ~= ""
        local obj = {} function obj:SetImage(id) av.Image = tostring(id) end function obj:SetName(t) nm.Text = tostring(t) end function obj:SetSubtitle(t) sl.Text = tostring(t) sl.Visible = tostring(t) ~= "" end
        return decorate(obj, c, o, "Avatar")
    end

    function E:AddKeyValue(o)
        o = o or {} local label = tostring(o.Name or "Key") local value = tostring(o.Value or "-")
        local c = card(26, false) c.Active = false c.BackgroundTransparency = 0.5
        tx("TextLabel", {Text=label, TextSize=11, Position=UDim2.fromOffset(14,0), Size=UDim2.new(0.5,0,1,0), TextTruncate=Enum.TextTruncate.AtEnd, ZIndex=26, Parent=c}, 1, "Sub")
        local val = tx("TextLabel", {Text=value, TextSize=11, AnchorPoint=Vector2.new(1,0.5), Position=UDim2.new(1,-14,0.5,0), Size=UDim2.new(0.5,0,1,0), TextXAlignment=Enum.TextXAlignment.Right, TextTruncate=Enum.TextTruncate.AtEnd, ZIndex=26, Parent=c}, 2)
        local obj = {} function obj:Set(v) val.Text = tostring(v) end function obj:Get() return val.Text end
        return decorate(obj, c, o, "KeyValue")
    end
end

function ElementFactory(Window, Tab, parent, sectionName)
    local P = Window._parts local mobile = P.mobile local E = {_count = 0} local rowH = mobile and 44 or 42

    local function card(height, hover)
        local c = mk("TextButton", {Size=UDim2.new(1,0,0,height or rowH), BackgroundTransparency=0.42, ZIndex=24, LayoutOrder=E._count + 1, Parent=parent})
        bind(c, "BackgroundColor3", "Surface") round(c, 8) outline(c, "Stroke", 1, 0.6) c:SetAttribute("CactusCard", true)
        return c
    end

    local function nameLabel(c, text, width) return tx("TextLabel", {Name="Name", Text=tostring(text), TextSize=13, Position=UDim2.fromOffset(16,0), Size=width or UDim2.new(1,-90,1,0), TextTruncate=Enum.TextTruncate.AtEnd, ZIndex=25, Parent=c}, 2) end
    local function decorate(obj, c, opts, kind)
        E._count = E._count + 1 local locked = false
        local veil = mk("Frame", {Name="Lock", Size=UDim2.fromScale(1,1), BackgroundColor3=Color3.new(0,0,0), BackgroundTransparency=0.5, Visible=false, ZIndex=40, Parent=c}) round(veil, 8)
        local lockIco = makeIcon(veil, "lock", 15, "Sub", {AnchorPoint=Vector2.new(0.5,0.5), Position=UDim2.fromScale(0.5,0.5), ZIndex=41}) lockIco.Image.ZIndex = 41 lockIco.Glyph.ZIndex = 41
        function obj:Lock(v) if v == nil then v = true end locked = v and true or false veil.Visible = locked end function obj:IsLocked() return locked end function obj:SetVisible(v) c.Visible = v and true or false end function obj:Destroy() c:Destroy() for i, e in ipairs(P.searchIndex) do if e.owner == obj then table.remove(P.searchIndex, i) break end end end function obj:SetName(n) local l = c:FindFirstChild("Name") if l then l.Text = tostring(n) end end function obj:SetTooltip(t) if type(attachTip) == "function" then attachTip(c, t) end end
        obj.Card = c obj.Kind = kind if opts.Locked then obj:Lock(true) end if opts.Tooltip and type(attachTip) == "function" then attachTip(c, opts.Tooltip) end if opts.Visible == false then c.Visible = false end
        P.searchIndex[#P.searchIndex + 1] = { owner=obj, name=tostring(opts.Name or kind), tab=Tab.Name, section=sectionName, kind=kind, go = function() if Window.RequestOpen then Window.RequestOpen() end local alreadyOn = (Window.Selected == Tab) if not alreadyOn then task.wait(0.06) Window:SelectTab(Tab) end task.delay(alreadyOn and 0.05 or 0.28, function() if not c.Parent then return end local sc = Tab.Scroll local y = c.AbsolutePosition.Y - sc.AbsolutePosition.Y + sc.CanvasPosition.Y - 10 play(sc, 0.42, {CanvasPosition = Vector2.new(0, math.max(0, y))}, Enum.EasingStyle.Quart, Enum.EasingDirection.InOut) task.delay(0.22, function() if c.Parent then flashCard(c, Pal.Accent, 1.2) end end) end) end, }
        return obj
    end
    local function register(flag, obj, opts, get, set) if not flag then return end registerFlag(flag, {get=get, set=set, save=opts.Save==true, obj=obj}) Cactus.Flags[flag] = obj end
    local function fail(c, label, err) flashCard(c, Status.Error, 1.1) shake(c) Cactus:MakeNotification({Name=(label or "Action").." failed", Content=errorText(err), Type="Error", Time=5}) end

    function E:AddLabel(o)
        o = type(o) == "table" and o or {Name = o} local c = card(rowH - 6, false) c.Active = false local l = nameLabel(c, o.Name or "", UDim2.new(1, -28, 1, 0)) bind(l, "TextColor3", "Sub")
        local obj = {} function obj:Set(t) l.Text = tostring(t) end function obj:Get() return l.Text end
        return decorate(obj, c, o, "Label")
    end

    function E:AddParagraph(o)
        o = o or {} local c = card(0, false) c.AutomaticSize = Enum.AutomaticSize.Y c.Size = UDim2.new(1, 0, 0, 0) c.Active = false inset(c, 12, 14, 12, 14)
        local col = mk("Frame", {Size=UDim2.new(1,0,0,0), AutomaticSize=Enum.AutomaticSize.Y, BackgroundTransparency=1, ZIndex=25, Parent=c}) stack(col, 4)
        tx("TextLabel", {Text=tostring(o.Title or o.Name or "Note"), TextSize=13, Size=UDim2.new(1,0,0,18), TextWrapped=false, TextTruncate=Enum.TextTruncate.AtEnd, TextXAlignment=Enum.TextXAlignment.Left, TextYAlignment=Enum.TextYAlignment.Center, LayoutOrder=1, ZIndex=25, Parent=col}, 3)
        local text = tx("TextLabel", {Text=tostring(o.Content or ""), TextSize=12, TextWrapped=true, TextXAlignment=Enum.TextXAlignment.Left, TextYAlignment=Enum.TextYAlignment.Top, LineHeight=1.15, Size=UDim2.new(1,0,0,0), AutomaticSize=Enum.AutomaticSize.Y, LayoutOrder=2, ZIndex=25, Parent=col}, 1, "Sub")
        local obj = {} function obj:Set(t) text.Text = tostring(t) end function obj:Get() return text.Text end function obj:SetTitle(t) end
        return decorate(obj, c, o, "Paragraph")
    end

    function E:AddButton(o)
        o = o or {} local label = tostring(o.Name or "Button") local isPrimary = o.Primary == true or o.Priority == true
        local c = card(rowH, true) local icon = makeIcon(c, o.Icon or "chevron-right", 16, isPrimary and "Text" or "Sub", {AnchorPoint=Vector2.new(1,0.5), Position=UDim2.new(1,-16,0.5,0), ZIndex=30}) icon.Image.ZIndex = 30 icon.Glyph.ZIndex = 30 c.ClipsDescendants = false
        local nameLbl = nameLabel(c, label, UDim2.new(1, -60, 1, 0)) nameLbl.Position = UDim2.fromOffset(16, 0)
        if isPrimary then c.BackgroundTransparency = 0 local grad = mk("UIGradient", {Rotation = 20, Parent = c}) grad.Color = ColorSequence.new(Pal.Accent, Pal.Accent2) bind(grad, "Color", "Accent", function(_, p) return ColorSequence.new(p.Accent, p.Accent2) end) nameLbl.TextColor3 = onAccent() bind(nameLbl, "TextColor3", "Accent", function() return onAccent() end) icon.Color(onAccent()) end
        local obj = {} local running = false
        function obj:Fire(...) if obj:IsLocked() or running then if running then shake(c) end return false end running = true local sc = c:FindFirstChildOfClass("UIScale") or mk("UIScale", {Scale = 1, Parent = c}) play(c, 0.08, {BackgroundTransparency = isPrimary and 0.06 or 0.28}) play(sc, 0.1, {Scale = 0.97}) task.delay(0.1, function() play(c, 0.3, {BackgroundTransparency = isPrimary and 0 or 0.15}) play(sc, 0.4, {Scale = 1}, Enum.EasingStyle.Back) end) local args = table.pack(...) task.spawn(function() local cb = o.Callback if type(cb) ~= "function" then running = false fail(c, label, "no callback attached") return end local ok, err = pcall(cb, table.unpack(args, 1, args.n)) running = false if not ok then if type(o.OnError) == "function" then pcall(o.OnError, err, label) end fail(c, label, err) else flashCard(c, isPrimary and Pal.Accent2 or Status.Success, 0.5) end end) return true end
        c.InputBegan:Connect(function(input) if isPointer(input) then obj:Fire() end end) function obj:SetCallback(fn) o.Callback = fn end
        return decorate(obj, c, o, isPrimary and "Primary Button" or "Button")
    end
    E.CreateButton = E.AddButton E.MakeButton = E.AddButton

    function E:AddToggle(o)
        o = o or {} local label = tostring(o.Name or "Toggle") local c = card(rowH, true) nameLabel(c, label, UDim2.new(1, -80, 1, 0))
        local track = mk("Frame", {AnchorPoint=Vector2.new(1,0.5), Position=UDim2.new(1,-14,0.5,0), Size=UDim2.fromOffset(40,22), ZIndex=25, Parent=c}) bind(track, "BackgroundColor3", "Elevated") round(track, 11) outline(track, "Stroke", 1, 0.4)
        local fill = mk("Frame", {Size = UDim2.fromScale(1,1), BackgroundColor3 = Color3.new(1,1,1), BackgroundTransparency = 1, ZIndex = 26, Parent = track}) round(fill, 11)
        local fillGrad = mk("UIGradient", {Rotation = 25, Parent = fill}) bind(fillGrad, "Color", "Accent", function(_, p) return ColorSequence.new(p.Accent, p.Accent2) end)
        local knob = mk("Frame", {AnchorPoint=Vector2.new(0,0.5), Position=UDim2.new(0,2,0.5,0), Size=UDim2.fromOffset(18,18), BackgroundColor3=Color3.new(1,1,1), ZIndex=28, Parent=track}) round(knob, 9)
        local state = {value = false} local obj = {Value = false}
        local function paint(v, animated) local dur = animated and 0.3 or 0.001 play(fill, dur, {BackgroundTransparency = v and 0 or 1}, Enum.EasingStyle.Quart) play(knob, dur + 0.05, {Position = UDim2.new(0, v and 20 or 2, 0.5, 0)}, Enum.EasingStyle.Back) end
        local firer = makeFirer(function() return state.value end, function(v) local ok, err = pcall(o.Callback or function() end, v) if not ok then fail(c, label, err) end end)
        function obj:Set(v, silent) v = v and true or false state.value = v obj.Value = v paint(v, true) if silent then firer.Sync(v) else firer.Fire() queueSave() end end function obj:Get() return state.value end function obj:Toggle() if obj.IsLocked and obj:IsLocked() then return end obj:Set(not state.value) end
        c.Activated:Connect(function() if obj.IsLocked and obj:IsLocked() then return end obj:Set(not state.value) end)
        register(o.Flag, obj, o, function() return state.value end, function(v) obj:Set(v) end) decorate(obj, c, o, "Toggle")
        local start = o.Default and true or false state.value = start obj.Value = start paint(start, false)
        if start then initFires[#initFires + 1] = function() firer.Fire() end else firer.Sync(false) end
        return obj
    end

    extendElements(E, {Window=Window, Tab=Tab, P=P, card=card, nameLabel=nameLabel, decorate=decorate, register=register, fail=fail, mobile=mobile, rowH=rowH})
    return E
end

local function loadingScreen(cfg, title, done)
    local function finishIntro()
        Notes.suspended = false
        if promoteQueue then promoteQueue() end
        done()
    end
    if cfg.IntroEnabled == false then finishIntro() return end
    local layer = mk("Frame", {Name="Loading", Size=UDim2.fromScale(1,1), BackgroundColor3=Color3.new(0,0,0), BackgroundTransparency=1, ZIndex=400, Parent=Root})
    local card = mk("CanvasGroup", {AnchorPoint=Vector2.new(0.5,0.5), Position=UDim2.fromScale(0.5,0.5), Size=UDim2.fromOffset(280,120), GroupTransparency=1, ZIndex=401, Parent=layer})
    bind(card, "BackgroundColor3", "Bg") round(card, 12) outline(card, "Stroke", 1.2, 0.1) local cardScale = mk("UIScale", {Scale=0.88, Parent=card})
    tx("TextLabel", {Text=tostring(cfg.IntroText or title), TextSize=16, Font=Fonts[currentFont][3], AnchorPoint=Vector2.new(0.5,0), Position=UDim2.new(0.5,0,0,24), Size=UDim2.new(1,-30,0,20), TextXAlignment=Enum.TextXAlignment.Center, ZIndex=402, Parent=card}, 3)
    local rail = mk("Frame", {AnchorPoint=Vector2.new(0.5,0), Position=UDim2.new(0.5,0,0,60), Size=UDim2.new(1,-60,0,4), ZIndex=402, Parent=card}) bind(rail, "BackgroundColor3", "Elevated") round(rail, 2)
    local bar = mk("Frame", {Size=UDim2.new(0,0,1,0), BackgroundColor3=Color3.new(1,1,1), ZIndex=403, Parent=rail}) round(bar, 2) accentGradient(bar, 0)
    play(layer, 0.3, {BackgroundTransparency = 0.45}) fadeGroup(card, 0.32, 0) play(cardScale, 0.5, {Scale = 1}, Enum.EasingStyle.Back)
    task.spawn(function() play(bar, 0.9, {Size = UDim2.new(1, 0, 1, 0)}, Enum.EasingStyle.Quint) task.wait(1.0) fadeGroup(card, 0.28, 1, Enum.EasingStyle.Quart, Enum.EasingDirection.In) play(cardScale, 0.3, {Scale = 1.06}) play(layer, 0.3, {BackgroundTransparency = 1}) task.wait(0.22) play(cardScale, 0.22, {Scale = 0.9}) task.wait(0.24) layer:Destroy() finishIntro() end)
end

function Cactus:SetKeySystem(cfg)
    cfg = cfg or {} cfg.Title = cfg.Title or "Key System" cfg.Subtitle = cfg.Subtitle or "Enter your key to continue" cfg.ButtonText = cfg.ButtonText or "Verify" cfg.GetKeyText = cfg.GetKeyText or "Get Key" cfg.DiscordText = cfg.DiscordText or "Discord" cfg.Icon = cfg.Icon or "key"
    if cfg.KeyFile ~= nil then Cactus.KeyFile = cfg.KeyFile == true end if cfg.KeyFileName then Cactus.KeyFileName = tostring(cfg.KeyFileName) end if cfg.AutoVerify ~= nil then Cactus.AutoVerify = cfg.AutoVerify ~= false end Cactus._keyCfg = cfg
end
local function keyFSReady() return type(writefile) == "function" and type(readfile) == "function" and type(isfile) == "function" and type(makefolder) == "function" and type(isfolder) == "function" end
function Cactus:_keyFolder() return Cactus.Folder .. "/keys" end
function Cactus:_keyPath() return Cactus:_keyFolder() .. "/" .. tostring(Cactus.KeyFileName or "key") .. ".key" end
function Cactus:SaveKeyToFile(key) if not keyFSReady() or key == nil or key == "" then return false end return pcall(function() if not isfolder(Cactus:_keyFolder()) then makefolder(Cactus:_keyFolder()) end writefile(Cactus:_keyPath(), tostring(key)) end) end
function Cactus:LoadKeyFromFile() if not keyFSReady() then return nil end local path = Cactus:_keyPath() local ok, data = pcall(function() if not isfile(path) then return nil end return readfile(path) end) if ok and data and data ~= "" then return data end return nil end
function Cactus:_validateKey(key) local cfg = Cactus._keyCfg or {} if type(cfg.Validate) == "function" then local ok, r = pcall(cfg.Validate, key) return ok and r == true elseif cfg.Key ~= nil then return tostring(key) == tostring(cfg.Key) end return true end
function Cactus:_showKeyGate(onSuccess)
    local cfg = Cactus._keyCfg or {} local prefill = Cactus:LoadKeyFromFile()
    local layer = mk("TextButton", {Name="KeyGate", Size=UDim2.fromScale(1,1), BackgroundColor3=Color3.new(0,0,0), BackgroundTransparency=0.35, ZIndex=300, Parent=Root})
    local w = math.clamp(viewport().X - 32, 300, 420)
    local box = mk("CanvasGroup", {AnchorPoint=Vector2.new(0.5,0.5), Position=UDim2.fromScale(0.5,0.5), Size=UDim2.fromOffset(w,0), AutomaticSize=Enum.AutomaticSize.Y, GroupTransparency=1, ZIndex=301, Parent=layer})
    bind(box, "BackgroundColor3", "Bg") box.BackgroundTransparency = 0.14 round(box, 12) outline(box, "Stroke", 1, 0.2) local boxScale = mk("UIScale", {Scale=0.9, Parent=box})
    local col = mk("Frame", {Size=UDim2.new(1,0,0,0), AutomaticSize=Enum.AutomaticSize.Y, BackgroundTransparency=1, Parent=box}) inset(col, 20, 20, 20, 20) stack(col, 10)
    tx("TextLabel", {Text=tostring(cfg.Title or "Key System"), TextSize=18, Size=UDim2.new(1,0,0,24), TextTruncate=Enum.TextTruncate.AtEnd, LayoutOrder=1, ZIndex=302, Parent=col}, 3)
    tx("TextLabel", {Text=tostring(cfg.Subtitle or ""), TextSize=12, Size=UDim2.new(1,0,0,16), TextTruncate=Enum.TextTruncate.AtEnd, LayoutOrder=2, ZIndex=302, Parent=col}, 1, "Sub")
    local input = tx("TextBox", {Size=UDim2.new(1,0,0,40), LayoutOrder=3, PlaceholderText="Paste your key here...", Text=prefill or "", TextSize=13, TextXAlignment=Enum.TextXAlignment.Left, ZIndex=302, Parent=col}, 2) bind(input, "BackgroundColor3", "Elevated") input.BackgroundTransparency = 0 round(input, 8) inset(input, 0, 12, 0, 12)
    local ring = outline(input, "Accent", 1.4, 0.5) input.Focused:Connect(function() play(ring, 0.15, {Transparency = 0.1}) end) input.FocusLost:Connect(function() play(ring, 0.2, {Transparency = 0.5}) end)
    local row = mk("Frame", {Size=UDim2.new(1,0,0,36), BackgroundTransparency=1, LayoutOrder=4, Parent=col}) mk("UIListLayout", {FillDirection=Enum.FillDirection.Horizontal, HorizontalAlignment=Enum.HorizontalAlignment.Right, VerticalAlignment=Enum.VerticalAlignment.Center, Padding=UDim.new(0,8), SortOrder=Enum.SortOrder.LayoutOrder, Parent=row})
    local verifyBtn = tx("TextButton", {Text=tostring(cfg.ButtonText or "Verify"), TextSize=13, Size=UDim2.fromOffset(100,36), LayoutOrder=2, TextXAlignment=Enum.TextXAlignment.Center, ZIndex=302, Parent=row}, 3) bind(verifyBtn, "BackgroundColor3", "Accent") verifyBtn.BackgroundTransparency = 0 round(verifyBtn, 8) verifyBtn.TextColor3 = onAccent()
    play(layer, 0.25, {BackgroundTransparency = 0.35}) fadeGroup(box, 0.3, 0, Enum.EasingStyle.Quart) play(boxScale, 0.45, {Scale = 1}, Enum.EasingStyle.Back)
    local verifying = false
    local function doVerify() if verifying then return end local key = input.Text if key == nil or key == "" then return end verifying = true task.spawn(function() local ok = Cactus:_validateKey(key) if ok then Cactus._keyVerified = true if Cactus.KeyFile then Cactus:SaveKeyToFile(key) end task.wait(0.35) play(layer, 0.25, {BackgroundTransparency = 1}) fadeGroup(box, 0.26, 1, Enum.EasingStyle.Quart) task.wait(0.3) layer:Destroy() if onSuccess then onSuccess() end else verifying = false shake(box) end end) end
    verifyBtn.InputBegan:Connect(function(i) if isPointer(i) then doVerify() end end) input.FocusLost:Connect(function(enter) if enter then doVerify() end end)
end

local function populateAlwaysTab(tab)
    local Window = tab.Window or Cactus.Windows[1] if not Window then return end
    local profile = tab:AddSection({Name="Profile", Collapsible=false})
    local avatarRow = profile:AddAvatar({Name = LocalPlayer.DisplayName, Subtitle = "@"..LocalPlayer.Name.."  ·  v"..Cactus.Version, Image = (function() local ok, img = pcall(function() return Players:GetUserThumbnailAsync(LocalPlayer.UserId, Enum.ThumbnailType.HeadShot, Enum.ThumbnailSize.Size150x150) end) return ok and img or nil end)()})
    task.spawn(function() while avatarRow.Card.Parent do avatarRow:SetSubtitle("@"..LocalPlayer.Name.."  ·  "..Stat.session()) task.wait(1) end end)
    local server = tab:AddSection({Name="Server", Collapsible=false})
    local playerPill = server:AddStatPill({Name="Players", Value="-"}) local maxPill = server:AddStatPill({Name="Max Players", Value="-"})
    local latencyPill = server:AddStatPill({Name="Latency", Value="-"}) local sessionPill = server:AddStatPill({Name="Session", Value="-"})
    local function refreshServer() playerPill:Set(#Players:GetPlayers()) maxPill:Set(Players.MaxPlayers) sessionPill:Set(Stat.session()) end
    keep(Players.PlayerAdded:Connect(refreshServer)) keep(Players.PlayerRemoving:Connect(refreshServer))
    task.spawn(function() while server.Holder.Parent do refreshServer() latencyPill:Set(Metrics.ping.." ms") latencyPill:SetTone(Metrics.ping <= 90 and Status.Success or Metrics.ping <= 170 and Status.Warning or Status.Error) task.wait(1) end end)
    local wave = tab:AddSection({Name="Environment", Collapsible=false})
    local execName, execVer = Detect.executor() local supported = Detect.supportsScript()
    wave:AddStatPill({Name = "Status", Value = supported and "Supported" or "Limited", Tone = supported and Status.Success or Status.Warning})
    wave:AddKeyValue({Name="Executor", Value = execName or "Unknown"})
    if execVer then wave:AddKeyValue({Name="Version", Value=execVer}) end
end

local function attachSettings(Window)
    function Window:AddSettingsTab(opts)
        opts = opts or {} local tab = Window:MakeTab({Name=opts.Name or "Settings", Icon=opts.Icon or "settings"})
        local look = tab:AddSection({Name="Appearance"})
        look:AddDropdown({Name="Theme", Options=ThemeOrder, Default=themeName, Flag="_theme", Save=true, Callback=function(v) setTheme(v, true) end})
        look:AddDropdown({Name="Font", Options=FontOrder, Default=currentFont, Flag="_font", Save=true, Callback=function(v) setFont(v) end})
        look:AddColorpicker({Name="Accent color", Default=Pal.Accent, Flag="_accent", Save=true, Callback=function(col) if col == Pal.Accent then return end if rainbowConn then setRainbow(false) end setAccent(col) end})
        look:AddSlider({Name="UI scale", Min=60, Max=130, Default=100, Increment=5, ValueName="%", Flag="_scale", Save=true, Callback=function(v) Window:SetScale(v / 100) end})
        local cfgSec = tab:AddSection({Name="Config"})
        local nameBox = cfgSec:AddTextbox({Name="Profile name", Placeholder="my-config"})
        local profiles = cfgSec:AddDropdown({Name="Profiles", Options=Cactus:ListProfiles(), AllowNone=true})
        local function refreshProfiles() profiles:Refresh(Cactus:ListProfiles()) end
        cfgSec:AddButton({Name="Save profile", Icon="save", Primary=true, Callback=function() local n = nameBox:Get() if n == "" then n = profiles:Get() or "" end if n == "" then error("type a profile name first") end if not Cactus:SaveProfile(n) then error("could not write the file") end refreshProfiles() Cactus:MakeNotification({Name="Saved", Content=n, Type="Success"}) end})
        cfgSec:AddButton({Name="Load profile", Icon="download", Callback=function() local n = profiles:Get() if not n then error("choose a profile first") end if not Cactus:LoadProfile(n) then error("that profile could not be read") end refreshTheme(false) Cactus:MakeNotification({Name="Loaded", Content=n, Type="Success"}) end})
        return tab
    end
end

local function fuzzy(query, text)
    query, text = query:lower(), text:lower() if query == "" then return 1 end local at = text:find(query, 1, true) if at then return 100 - at end
    local qi, score = 1, 0 for i = 1, #text do if text:sub(i, i) == query:sub(qi, qi) then qi = qi + 1 score = score + 1 if qi > #query then return score end end end
    return nil
end

local function attachSearch(Window)
    local P = Window._parts local mobile = P.mobile
    local layer = mk("TextButton", {Name="Search", Size=UDim2.fromScale(1,1), BackgroundColor3=Color3.new(0,0,0), BackgroundTransparency=1, Visible=false, ZIndex=180, Parent=Root})
    local w = math.clamp(viewport().X - 32, 260, 440)
    local box = mk("CanvasGroup", {Name="Box", AnchorPoint=Vector2.new(0.5,0), Position=UDim2.new(0.5,0,0,mobile and 16 or 70), Size=UDim2.fromOffset(w,0), AutomaticSize=Enum.AutomaticSize.Y, GroupTransparency=1, ZIndex=181, Parent=layer})
    bind(box, "BackgroundColor3", "Surface") box.BackgroundTransparency = 0.14 round(box, 10) outline(box, "Stroke", 1.2, 0.1) local boxScale = mk("UIScale", {Scale=0.94, Parent=box}) stack(box, 0)
    local top = mk("Frame", {Size=UDim2.new(1,0,0,44), BackgroundTransparency=1, LayoutOrder=1, ZIndex=182, Parent=box}) makeIcon(top, SEARCH_ICON, 16, "Sub", {AnchorPoint=Vector2.new(0,0.5), Position=UDim2.new(0,16,0.5,0), ZIndex=183})
    local input = tx("TextBox", {Name="Input", Position=UDim2.fromOffset(42,0), Size=UDim2.new(1,-90,1,0), PlaceholderText="Search...", TextSize=14, ZIndex=183, Parent=top}, 2) input.ClearTextOnFocus = false
    local line = mk("Frame", {Size=UDim2.new(1,0,0,1), LayoutOrder=2, ZIndex=182, Parent=box}) bind(line, "BackgroundColor3", "Stroke")
    local list = mk("ScrollingFrame", {Size=UDim2.new(1,0,0,0), BackgroundTransparency=1, ScrollBarThickness=2, LayoutOrder=3, CanvasSize=UDim2.new(), AutomaticCanvasSize=Enum.AutomaticSize.Y, ZIndex=182, Parent=box}) inset(list, 6, 6, 6, 6) stack(list, 2)
    local open = false local buttons = {} local picked = 1 local shown = {}
    local function highlight() for i, b in ipairs(buttons) do play(b, 0.1, {BackgroundTransparency = i == picked and 0.84 or 1}) end end
    local function render()
        for _, b in ipairs(buttons) do b:Destroy() end buttons = {} shown = {}
        local q = input.Text local scored = {}
        for _, e in ipairs(P.searchIndex) do local sc = fuzzy(q, e.name.." "..e.tab.." "..e.kind) if sc then scored[#scored + 1] = {e=e, s=sc} end end
        table.sort(scored, function(a, b) return a.s > b.s end) for i = 1, math.min(#scored, 30) do shown[i] = scored[i].e end
        for i, e in ipairs(shown) do
            local b = mk("TextButton", {Size=UDim2.new(1,0,0,40), BackgroundColor3=Color3.new(1,1,1), BackgroundTransparency=1, LayoutOrder=i, ZIndex=183, Parent=list}) round(b, 6)
            tx("TextLabel", {Text=e.name, TextSize=13, Position=UDim2.fromOffset(12,5), Size=UDim2.new(1,-90,0,16), TextTruncate=Enum.TextTruncate.AtEnd, ZIndex=184, Parent=b}, 2)
            tx("TextLabel", {Text=e.tab..(e.section and (" / "..e.section) or ""), TextSize=10, Position=UDim2.fromOffset(12,22), Size=UDim2.new(1,-90,0,13), TextTruncate=Enum.TextTruncate.AtEnd, ZIndex=184, Parent=b}, 1, "Sub")
            b.InputBegan:Connect(function(input) if not isPointer(input) then return end Window:CloseSearch() task.delay(0.1, function() e.go() end) end) buttons[i] = b
        end
        picked = 1 local targetH = math.min(math.max(#shown, 1) * 40 + 12, mobile and 170 or 300) play(list, 0.28, {Size = UDim2.new(1, 0, 0, targetH)}, Enum.EasingStyle.Quart) highlight()
    end
    input:GetPropertyChangedSignal("Text"):Connect(function() if open then render() end end)
    function Window:OpenSearch() if open then return end open = true Popup.close(true) for _, t in ipairs(Window.Tabs) do if t._EnsureBuilt then t:_EnsureBuilt() end end input.Text = "" layer.Visible = true render() play(layer, 0.28, {BackgroundTransparency = 0.6}, Enum.EasingStyle.Quart, Enum.EasingDirection.Out) fadeGroup(box, 0.3, 0, Enum.EasingStyle.Quart, Enum.EasingDirection.Out) play(boxScale, 0.5, {Scale = 1}, Enum.EasingStyle.Back, Enum.EasingDirection.Out) if not mobile then task.delay(0.05, function() if open then input:CaptureFocus() end end) end end
    function Window:CloseSearch() if not open then return end open = false input:ReleaseFocus() play(layer, 0.22, {BackgroundTransparency = 1}, Enum.EasingStyle.Quart, Enum.EasingDirection.In) fadeGroup(box, 0.24, 1, Enum.EasingStyle.Quart, Enum.EasingDirection.In) play(boxScale, 0.24, {Scale = 0.94}, Enum.EasingStyle.Back, Enum.EasingDirection.In) task.delay(0.28, function() if not open then layer.Visible = false restoreGroup(box) end end) end
    layer.InputBegan:Connect(function(input) if isPointer(input) then Window:CloseSearch() end end) box.Active = true
    input.FocusLost:Connect(function(enter) if enter and shown[picked] then local e = shown[picked] Window:CloseSearch() task.delay(0.1, function() e.go() end) end end)
    keep(UserInputService.InputBegan:Connect(function(i, gpe)
        if i.KeyCode == Enum.KeyCode.K and (UserInputService:IsKeyDown(Enum.KeyCode.LeftControl) or UserInputService:IsKeyDown(Enum.KeyCode.RightControl)) then if open then Window:CloseSearch() else Window:OpenSearch() end return end
        if not open then return end
        if i.KeyCode == Enum.KeyCode.Escape then Window:CloseSearch() elseif i.KeyCode == Enum.KeyCode.Down then picked = math.min(picked + 1, #shown) highlight() elseif i.KeyCode == Enum.KeyCode.Up then picked = math.max(picked - 1, 1) highlight() end
    end))
end

local function attachWindowMethods(Window)
    function Window:MakeTab(cfg) return TabImpl.make(Window, cfg) end
    function Window:SelectTab(tab, instant) TabImpl.select(Window, tab, instant) end
    function Window:Notify(cfg) return Cactus:MakeNotification(cfg) end
    function Window:SetScale(s) Window.Scale = math.clamp(tonumber(s) or 1, 0.5, 1.4) Window._parts.applyScale(true) end
    function Window:SetTitle(t) Window._parts.titleLbl.Text = tostring(t) Hud.title = tostring(t) Watermark.setText(t) end
    function Window:SetSubtitle(t) Window._parts.subLbl.Text = tostring(t) Watermark.setSub(t) end
    attachSearch(Window) attachSettings(Window)
end

Hooks.attach = attachWindowMethods
if Hooks._pending then for _, w in ipairs(Hooks._pending) do attachWindowMethods(w) end Hooks._pending = nil end

function Cactus:Init()
    if Cactus._ready or Cactus._initRunning then return end
    Cactus._initRunning = true
    local window = Cactus.Windows[1] local cfg = window and window.Cfg or {}
    local function finish()
        if window then
            local has = false
            for _, t in ipairs(window.Tabs) do
                if t.Name == ALWAYS_NAME then
                    has = true
                    break
                end
            end
            if not has then
                local always = window:MakeTab({Name=ALWAYS_NAME, Icon=ALWAYS_ICON})
                populateAlwaysTab(always)
                local alwaysTab = nil
                for i, t in ipairs(window.Tabs) do
                    if t.Name == ALWAYS_NAME then
                        alwaysTab = t
                        break
                    end
                end
                if alwaysTab then
                    for i, t in ipairs(window.Tabs) do
                        if t == alwaysTab then
                            table.remove(window.Tabs, i)
                            break
                        end
                    end
                    table.insert(window.Tabs, 1, alwaysTab)
                    for i, t in ipairs(window.Tabs) do
                        t.Index = i
                        if t.Button then t.Button.LayoutOrder = i end
                    end
                    if alwaysTab.IconObj then alwaysTab.IconObj.Set(ALWAYS_ICON) end
                    window.Selected = nil
                    window:SelectTab(alwaysTab, true)
                end
            end
        end
        if Cactus.SaveConfig then local auto = Cactus:GetAutoload() Cactus:LoadProfile(auto or "default") end
        refreshTheme(false)
        for _, fn in ipairs(initFires) do task.spawn(pcall, fn) end table.clear(initFires) Cactus._ready = true Cactus._initRunning = false
        if window and Cactus.AutoShow and window.Hidden then window.Show()
        elseif window and not Cactus.AutoShow and Cactus.ShowLauncher then window.Launcher.Visible = true window.Launcher.BackgroundTransparency = 0 end
        startCactusAds()
    end
    local function afterKey() finish() end
    local function afterLoading()
        if Cactus._keyCfg and not Cactus._keyVerified then
            if Cactus.KeyFile and Cactus.AutoVerify then local saved = Cactus:LoadKeyFromFile() if saved and saved ~= "" and Cactus:_validateKey(saved) then Cactus._keyVerified = true if Cactus._keyCfg.OnSuccess then pcall(Cactus._keyCfg.OnSuccess, saved) end end end
            if not Cactus._keyVerified then Cactus:_showKeyGate(function() afterKey() end) return end
        end
        afterKey()
    end
    loadingScreen(cfg, window and window.Name or "CactusLib", afterLoading)
end

function Cactus:Destroy()
    Cactus._ready = false Cactus._initRunning = false Cactus._initScheduled = false Popup.close(true) if type(hideTip) == "function" then hideTip() end
    if rainbowConn then rainbowConn:Disconnect() rainbowConn = nil end
    if noteLoop then noteLoop:Disconnect() noteLoop = nil end
    if adConn then pcall(function() task.cancel(adConn) end) adConn = nil end
    for _, c in ipairs(conns) do pcall(function() c:Disconnect() end) end conns = {}
    for _, w in ipairs(Cactus.Windows) do pcall(function() w._parts.launcher:Destroy() end) end Cactus.Windows = {}
    if CactusBlur then CactusBlur:Destroy() CactusBlur = nil end
    pcall(function() Root:Destroy() end)
    if env.CactusLibInstance == Cactus then env.CactusLibInstance = nil end
end

return Cactus