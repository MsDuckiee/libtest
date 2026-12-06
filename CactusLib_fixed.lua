--[[ CactusLib | v9.2 (Quality Update) ]]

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
    Version = "9.2.0", Flags = {}, Windows = {}, Folder = "CactusLib", Profile = "default",
    SaveConfig = false, Autosave = false, AutosaveDelay = 1.5,
    IsMobile = UserInputService.TouchEnabled and not UserInputService.KeyboardEnabled,
    ShowLauncher = true, ShowResize = true, ShowSearch = true, ShowMinimize = true, ShowClose = true,
    AutoShow = true, _keyCfg = nil, _keyVerified = false,
    KeyFile = false, KeyFileName = "key", AutoVerify = true,
    AdInterval = 600, Started = os.clock(),
}
env.CactusLibInstance = Cactus

local conns = {}
local function keep(c) conns[#conns + 1] = c return c end

local Themes = {
    Midnight = {Bg=Color3.fromRGB(12,12,14), Surface=Color3.fromRGB(24,24,27), Elevated=Color3.fromRGB(36,36,40), Stroke=Color3.fromRGB(54,54,60), Text=Color3.fromRGB(240,240,245), Sub=Color3.fromRGB(140,140,150), Accent=Color3.fromRGB(110,140,255), Accent2=Color3.fromRGB(176,120,255), Header=Color3.fromRGB(18,18,20), Divider=Color3.fromRGB(40,40,45), WindowBg=Color3.fromRGB(14,14,18), ContentBg=Color3.fromRGB(18,18,20), Sidebar=Color3.fromRGB(20,20,22)},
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
local Glyphs = {["bell"]="B",["check-circle"]="+",["check"]="+",["alert-triangle"]="!",["alert-circle"]="!",["x-circle"]="x",["x"]="x",["minus"]="-",["plus"]="+",["chevron-down"]="v",["chevron-up"]="^",["chevron-right"]=">",["chevron-left"]="<",["search"]="o",["menu"]="=",["activity"]="~",["lock"]="#",["key"]="K",["discord"]="D",["sprout"]="*",["shield"]="S",["zap"]="Z",["settings"]="*",["save"]="S",["download"]="v",["trash-2"]="X",["refresh-cw"]="R",["external-link"]=">",["user"]="U",["home"]="H",["info"]="i",["palette"]="P",["cpu"]="C",["gamepad"]="G"}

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
    local v = Root.AbsoluteSize
    if v.X < 50 or v.Y < 50 then
        local cam = workspace.CurrentCamera
        if cam then return cam.ViewportSize end
        return Vector2.new(1280, 720)
    end
    return v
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

-- ICON SYSTEM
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

-- NOTIFICATIONS (REWORKED: icon side centered, text centered, disappear all at once)
local Notes = {active = {}, queue = {}, byKey = {}, queuedKey = {}, max = 4, duration = 4, position = "TopRight", expanded = false}
local noteLayer = mk("Frame", {Name = "Notifications", BackgroundTransparency = 1, Size = UDim2.fromScale(1, 1), ZIndex = 100, Parent = Root})
local CORNERS = {
    TopRight     = {ax = 1,   ay = 0, dy =  1}, TopLeft      = {ax = 0,   ay = 0, dy =  1},
    TopCenter    = {ax = 0.5, ay = 0, dy =  1}, BottomRight  = {ax = 1,   ay = 1, dy = -1},
    BottomLeft   = {ax = 0,   ay = 1, dy = -1}, BottomCenter = {ax = 0.5, ay = 1, dy = -1},
}
local PEEK = 12 local EDGE = 16 local GAP = 8 local noteLoop

local function cornerOf() return CORNERS[Notes.position] or CORNERS.TopRight end
local function stackWidth() local v = viewport() return math.clamp(math.floor(v.X - 32), 260, 360) end

local function layoutAll(animated)
    local c = cornerOf()
    local w = stackWidth()
    for i, n in ipairs(Notes.active) do
        if n.frame and n.frame.Parent and not n.dying then
            local depth = i - 1
            n.depth = depth
            local h = n.height or 70
            local xOff = (c.ax == 0.5) and 0 or (c.ax == 1 and -EDGE or EDGE)
            local yOff = (c.ay == 0) and EDGE or -EDGE
            local sc, pos
            if Notes.expanded then
                pos = UDim2.new(c.ax, xOff, c.ay, yOff + depth * (h + GAP) * c.dy)
                sc = 1
            else
                sc  = math.max(0.72, 1 - depth * 0.045)
                pos = UDim2.new(c.ax, xOff, c.ay, yOff + depth * PEEK * c.dy)
            end
            n.frame.ZIndex = 300 - i
            if animated then
                play(n.frame, 0.42, {Position = pos, Size = UDim2.fromOffset(w, h)}, Enum.EasingStyle.Quart)
                play(n.scaleObj, 0.42, {Scale = sc}, Enum.EasingStyle.Quart)
            else
                n.frame.Position = pos n.frame.Size = UDim2.fromOffset(w, h) n.scaleObj.Scale = sc
            end
        end
    end
end

local function tryExpand() if not Notes.expanded then Notes.expanded = true layoutAll(true) end end
local function tryCollapse()
    task.delay(0.22, function()
        local any = false
        for _, n in ipairs(Notes.active) do if n.hover then any = true break end end
        if not any and Notes.expanded then Notes.expanded = false layoutAll(true) end
    end)
end

local spawnNote, dismissNote, promoteQueue
local function ensureNoteLoop()
    if noteLoop then return end
    noteLoop = RunService.Heartbeat:Connect(function(dt)
        local now = os.clock()
        for i = #Notes.active, 1, -1 do
            local n = Notes.active[i]
            if n and not n.dying and not n.sticky then
                if n.hover then n.expires = (n.expires or now) + dt end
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
    local w = stackWidth()
    local c = cornerOf()
    local xOff = (c.ax == 0.5) and 0 or (c.ax == 1 and -EDGE or EDGE)
    local yOff = (c.ay == 0) and EDGE or -EDGE

    local n = {
        key = entry.key, count = entry.count, handle = handle, height = 64, depth = 0,
        time = math.max(1, tonumber(cfg.Time) or Notes.duration), sticky = cfg.Sticky == true,
        spawned = false, hover = false, dying = false,
    }
    n.expires = os.clock() + n.time
    local content   = tostring(cfg.Content or "")
    local titleText = tostring(cfg.Name or cfg.Title or "Notification")

    -- Entire notification as a single CanvasGroup so it disappears at once
    local frame = mk("CanvasGroup", {
        Name = "Note", AnchorPoint = Vector2.new(c.ax, c.ay),
        Position    = UDim2.new(c.ax, xOff + (c.ax == 1 and 120 or -120), c.ay, yOff),
        Size        = UDim2.fromOffset(w, n.height),
        BackgroundColor3 = Pal.Surface, BackgroundTransparency = 0.08, GroupTransparency = 1, Parent = noteLayer,
    })
    round(frame, 10)
    local frameStroke = mk("UIStroke", {Thickness = 1, Transparency = 0.55, ApplyStrokeMode = Enum.ApplyStrokeMode.Border, Color = Pal.Stroke, Parent = frame})

    local scaleObj = mk("UIScale", {Scale = 0.85, Parent = frame})
    n.scaleObj = scaleObj

    -- Icon on the LEFT, centered vertically
    local iconWrap = mk("Frame", {Position = UDim2.new(0, 14, 0.5, 0), AnchorPoint = Vector2.new(0, 0.5), Size = UDim2.fromOffset(30, 30), BackgroundTransparency = 1, ZIndex = 5, Parent = frame})
    local icon = makeIcon(iconWrap, cfg.Icon or firstIcon(StatusIcons[entry.kind]) or "bell", 22, false, {AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), ZIndex = 6})
    icon.Color(Status[entry.kind] or Color3.new(1,1,1))

    -- Text area NEXT to icon, vertically centered
    local textHolder = mk("Frame", {Position = UDim2.fromOffset(52, 0), AnchorPoint = Vector2.new(0, 0.5), Size = UDim2.new(1, -64, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, BackgroundTransparency = 1, Parent = frame})
    mk("UIListLayout", {SortOrder = Enum.SortOrder.LayoutOrder, Padding = UDim.new(0, 3), HorizontalAlignment = Enum.HorizontalAlignment.Left, VerticalAlignment = Enum.VerticalAlignment.Center, Parent = textHolder})

    local title = tx("TextLabel", {Text = titleText, TextSize = 13, Font = Fonts[currentFont][3], Size = UDim2.new(1, 0, 0, 16), TextXAlignment = Enum.TextXAlignment.Left, TextTruncate = Enum.TextTruncate.AtEnd, LayoutOrder = 1, ZIndex = 5, Parent = textHolder}, 3, "Text")
    local body = tx("TextLabel", {Text = content, TextSize = 11, Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, TextWrapped = true, TextXAlignment = Enum.TextXAlignment.Left, TextYAlignment = Enum.TextYAlignment.Top, Visible = content ~= "", LayoutOrder = 2, ZIndex = 5, Parent = textHolder}, 1, "Sub")

    -- Progress bar
    local barWrap = mk("Frame", {AnchorPoint = Vector2.new(0, 1), Position = UDim2.new(0, 12, 1, 0), Size = UDim2.new(1, -24, 0, 2), BackgroundColor3 = Pal.Divider, Visible = not n.sticky, ZIndex = 3, Parent = frame})
    round(barWrap, 1)
    n.bar = mk("Frame", {Size = UDim2.new(1, 0, 1, 0), BackgroundColor3 = Status[entry.kind] or Pal.Accent, ZIndex = 4, Parent = barWrap})
    round(n.bar, 1)

    n.frame, n.title, n.body = frame, title, body
    frame.MouseEnter:Connect(function() n.hover = true tryExpand() end)
    frame.MouseLeave:Connect(function() n.hover = false tryCollapse() end)

    -- Auto height
    task.defer(function()
        if n.dying or not frame.Parent then return end
        if content ~= "" then
            local sz = TextService:GetTextSize(content, 11, Fonts[currentFont][1], Vector2.new(w - 64, 1000))
            local lines = math.clamp(math.ceil(sz.Y / 15), 1, 3)
            body.Size = UDim2.new(1, 0, 0, lines * 14)
            n.height = 20 + 16 + 3 + (lines * 14) + 18
        else n.height = 56 end
        if n.spawned then layoutAll(true) end
    end)

    table.insert(Notes.active, 1, n)
    if entry.dedupe then Notes.byKey[n.key] = n end
    handle.n = n

    task.delay(0.01, function()
        if n.dying or not frame.Parent then return end
        n.spawned = true
        layoutAll(true)
        play(frame, 0.38, {GroupTransparency = 0})
    end)

    ensureNoteLoop()
    return n
end

-- Full dismiss — entire CanvasGroup fades together, no parts lingering
dismissNote = function(n)
    if not n or n.dying then return end
    n.dying = true
    for i, x in ipairs(Notes.active) do if x == n then table.remove(Notes.active, i) break end end
    if Notes.byKey[n.key] == n then Notes.byKey[n.key] = nil end
    if n.hover then n.hover = false tryCollapse() end
    if n.frame and n.frame.Parent then
        local c = cornerOf()
        local dx = (c.ax == 1 and 120) or (c.ax == 0 and -120) or 0
        local curPos = n.frame.Position
        local targetPos = UDim2.new(curPos.X.Scale, curPos.X.Offset + dx, curPos.Y.Scale, curPos.Y.Offset)
        play(n.frame, 0.32, {Position = targetPos, GroupTransparency = 1}, Enum.EasingStyle.Quart, Enum.EasingDirection.In)
        play(n.scaleObj, 0.32, {Scale = 0.85}, Enum.EasingStyle.Quart, Enum.EasingDirection.In)
        local f = n.frame
        task.delay(0.36, function() if f and f.Parent then f:Destroy() end end)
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
    local dedupe  = not cfg.Sticky
    if dedupe then
        local live = Notes.byKey[key]
        if live and not live.dying then return live.handle end
        local waiting = Notes.queuedKey[key]
        if waiting then return waiting.handle end
    end
    local handle = {}
    function handle:Dismiss() if handle.n then dismissNote(handle.n) end end
    local entry = {cfg = cfg, kind = kind, key = key, count = 1, handle = handle, dedupe = dedupe}
    if #Notes.active >= Notes.max then Notes.queue[#Notes.queue + 1] = entry if dedupe then Notes.queuedKey[key] = entry end
    else spawnNote(entry) end
    return handle
end

function Cactus:Notify(cfg) return Cactus:MakeNotification(cfg) end
function Cactus:SetNotificationLimit(n) Notes.max = math.clamp(math.floor(tonumber(n) or 5), 1, 10) end
function Cactus:SetNotificationTime(s) Notes.duration = math.clamp(tonumber(s) or 4, 1, 30) end
function Cactus:ClearNotifications() Notes.queue = {} Notes.queuedKey = {} for i = #Notes.active, 1, -1 do dismissNote(Notes.active[i]) end end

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
    task.delay(0.26, function() if cur.frame.Parent then cur.frame:Destroy() end end)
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
    round(frame, 10)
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
    play(frame, 0.26, {Size = UDim2.fromOffset(w, h)}, Enum.EasingStyle.Back)
    return frame
end

local themeListeners, customAccent, rainbowConn = {}, nil, nil
local function setTheme(name, animated)
    if not Themes[name] then return end
    themeName = name customAccent = nil loadPalette(name) refreshTheme(animated)
    for _, fn in ipairs(themeListeners) do pcall(fn, name) end
end
local function setAccent(c1, c2)
    customAccent = {c1, c2 or c1:Lerp(Color3.new(1, 1, 1), 0.25)}
    Pal.Accent = customAccent[1] Pal.Accent2 = customAccent[2]
    refreshTheme(true, true)
end
function Cactus:SetTheme(name) setTheme(name, true) end
function Cactus:SetAccent(c1, c2) setAccent(c1, c2) end
function Cactus:SetFont(name) setFont(name) end
function Cactus:GetThemes() local o = {} for _, n in ipairs(ThemeOrder) do o[#o + 1] = n end return o end
function Cactus:SetAnimationSpeed(s) animSpeed = math.clamp(tonumber(s) or 1, 0.1, 60) end

-- DIALOG
function Cactus:Dialog(cfg)
    cfg = cfg or {}
    local layer = mk("TextButton", {Name="Dialog", Size=UDim2.fromScale(1,1), BackgroundColor3=Color3.new(0,0,0), BackgroundTransparency=1, ZIndex=200, Parent=Root})
    local w = math.clamp(viewport().X - 32, 260, 380)
    local box = mk("CanvasGroup", {AnchorPoint=Vector2.new(0.5,0.5), Position=UDim2.fromScale(0.5,0.5), Size=UDim2.fromOffset(w,0), AutomaticSize=Enum.AutomaticSize.Y, GroupTransparency=1, ZIndex=201, Parent=layer})
    bind(box, "BackgroundColor3", "Surface") box.BackgroundTransparency = 0.1 round(box, 12) outline(box, "Stroke", 1.2, 0.1)
    local col = mk("Frame", {Size=UDim2.new(1,0,0,0), AutomaticSize=Enum.AutomaticSize.Y, BackgroundTransparency=1, Parent=box})
    inset(col, 20, 20, 20, 20) stack(col, 10)
    tx("TextLabel", {Text=tostring(cfg.Title or "Confirm"), TextSize=16, Size=UDim2.new(1,0,0,0), AutomaticSize=Enum.AutomaticSize.Y, TextWrapped=true, LayoutOrder=1, Parent=col}, 3)
    if cfg.Content and cfg.Content ~= "" then tx("TextLabel", {Text=tostring(cfg.Content), TextSize=13, Size=UDim2.new(1,0,0,0), AutomaticSize=Enum.AutomaticSize.Y, TextWrapped=true, LayoutOrder=2, Parent=col}, 1, "Sub") end
    local row = mk("Frame", {Size=UDim2.new(1,0,0,40), BackgroundTransparency=1, LayoutOrder=3, Parent=col})
    mk("UIListLayout", {FillDirection=Enum.FillDirection.Horizontal, HorizontalAlignment=Enum.HorizontalAlignment.Right, VerticalAlignment=Enum.VerticalAlignment.Bottom, Padding=UDim.new(0,10), SortOrder=Enum.SortOrder.LayoutOrder, Parent=row})
    local dialog = {} local closed = false
    function dialog:Close()
        if closed then return end closed = true
        play(layer, 0.22, {BackgroundTransparency = 1}) fadeGroup(box, 0.24, 1, Enum.EasingStyle.Quart, Enum.EasingDirection.In)
        task.delay(0.3, function() layer:Destroy() end)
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
    play(layer, 0.25, {BackgroundTransparency = 0.55}) fadeGroup(box, 0.3, 0, Enum.EasingStyle.Quart)
    return dialog
end

-- CONFIG SYSTEM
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
function Cactus:ExportConfig() return HttpService:JSONEncode(snapshot()) end
function Cactus:ImportConfig(str) local ok, data = pcall(function() return HttpService:JSONDecode(str) end) if not ok or type(data) ~= "table" then return false end for _, flag in ipairs(flagOrder) do local ref = flagRefs[flag] if ref.save and data[flag] ~= nil then pcall(ref.set, decode(data[flag])) end end return true end
local function queueSave() if not (Cactus.SaveConfig or Cactus.Autosave) or not Cactus._ready then return end saveToken = saveToken + 1 local mine = saveToken task.delay(Cactus.AutosaveDelay, function() if mine == saveToken then Cactus:SaveProfile() end end) end

-- HUD / WATERMARK / KEYBINDS (kept from original)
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
    if item == "FPS" then return Metrics.fps .. " FPS" elseif item == "Ping" then return Metrics.ping .. " ms"
    elseif item == "Memory" then return Metrics.mem .. " MB" elseif item == "Name" then return Hud.title end
    local fmt = Hud.clock24 and (Hud.seconds and "%H:%M:%S" or "%H:%M") or (Hud.seconds and "%I:%M:%S %p" or "%I:%M %p") return os.date(fmt)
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
function Hud.set(on) Hud.enabled = on and true or false hudFrame.Visible = Hud.enabled if Hud.enabled then hudBuild() end end
keep(RunService.Heartbeat:Connect(function(dt) if not Hud.enabled then return end Hud.elapsed = Hud.elapsed + dt if Hud.elapsed >= 0.25 then Hud.elapsed = 0 hudUpdate() end end))
makeDraggable({hudFrame}, hudFrame, {clamp=function(p) local v, s = viewport(), hudFrame.AbsoluteSize return Vector2.new(math.clamp(p.X, 0, math.max(0, v.X - s.X)), math.clamp(p.Y, 0, math.max(0, v.Y - s.Y))) end})
onTheme(function() if Hud.enabled then for item, c in pairs(Hud.chips) do hudStyleChip(item, c) end end end)

local Watermark = {enabled=false, text="CactusLib", sub=nil, frame=nil}
function Watermark.set(on)
    Watermark.enabled = on and true or false
    if Watermark.enabled then
        if not Watermark.frame then
            local f = mk("Frame", {Name="Watermark", BackgroundColor3=Pal.Surface, BackgroundTransparency=0.15, Position=UDim2.new(0,16,0,16), Size=UDim2.fromOffset(180,40), ZIndex=95, Parent=Root})
            round(f, 12) outline(f, "Stroke", 1.2, 0.4)
            makeIcon(f, "zap", 18, "Accent", {AnchorPoint=Vector2.new(0,0.5), Position=UDim2.new(0,12,0.5,0)})
            Watermark.label = tx("TextLabel", {Text=Watermark.text, TextSize=13, Position=UDim2.fromOffset(38,5), Size=UDim2.new(1,-46,0,16), ZIndex=96, Parent=f}, 3)
            Watermark.subLabel = tx("TextLabel", {Text=Watermark.sub or ("v"..Cactus.Version), TextSize=10, Position=UDim2.fromOffset(38,22), Size=UDim2.new(1,-46,0,14), ZIndex=96, Parent=f}, 1, "Sub")
            Watermark.frame = f
            makeDraggable({f}, f, {clamp=function(p) local v, s = viewport(), f.AbsoluteSize return Vector2.new(math.clamp(p.X, 0, v.X - s.X), math.clamp(p.Y, 0, v.Y - s.Y)) end})
            onTheme(function() if Watermark.frame then f.BackgroundColor3 = Pal.Surface end end)
        end
        Watermark.frame.Visible = true
    elseif Watermark.frame then Watermark.frame.Visible = false end
end
Cactus.Watermark = Watermark Cactus.Hud = Hud

-- =========================================================
-- WINDOW CONSTRUCTION
-- =========================================================
local Hooks = {attach=nil, _pending=nil}
local Sizes = {desktop={w=700,h=480,topH=50, sideW=200}, mobile={w=540,h=360,topH=46, sideW=160}}
local ALWAYS_ICON = "cactus" local ALWAYS_NAME = "Home - CactusLib" local SEARCH_ICON = "searchicon"

function Cactus:MakeWindow(cfg)
    cfg = cfg or {}
    local title = tostring(cfg.Name or "CactusLib")
    local subtitle = cfg.Subtitle ~= nil and tostring(cfg.Subtitle) or ""
    local mobile = Cactus.IsMobile
    local size = mobile and Sizes.mobile or Sizes.desktop
    local baseW = tonumber(cfg.Width) or size.w
    local baseH = tonumber(cfg.Height) or size.h
    local topH = size.topH
    local sideW = size.sideW

    Cactus.Folder = tostring(cfg.ConfigFolder or Cactus.Folder)
    Cactus.SaveConfig = cfg.SaveConfig == true
    Cactus.ShowLauncher = cfg.ShowLauncher ~= false
    Cactus.ShowResize = cfg.ShowResize ~= false
    Cactus.ShowSearch = cfg.ShowSearch ~= false
    Cactus.ShowMinimize = cfg.ShowMinimize ~= false
    Cactus.ShowClose = cfg.ShowClose ~= false
    if cfg.AutoShow ~= nil then Cactus.AutoShow = cfg.AutoShow ~= false end
    Hud.title = title Watermark.text = title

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

    -- Glassy window card
    local winCard = mk("CanvasGroup", {Name="WindowCard", Size=UDim2.fromOffset(baseW, baseH), BackgroundTransparency=0.12, Parent=shell})
    bind(winCard, "BackgroundColor3", "WindowBg") round(winCard, 12) outline(winCard, "Stroke", 1, 0.4)

    local winClip = mk("Frame", {Size=UDim2.fromScale(1,1), BackgroundTransparency=1, ClipsDescendants=true, ZIndex=20, Parent=winCard}) round(winClip, 12)

    -- Top Header
    local header = mk("Frame", {Name="Header", Size=UDim2.new(1,0,0,topH), BackgroundTransparency=1, ZIndex=22, Parent=winClip})
    local grabStrip = mk("TextButton", {Name="GrabStrip", Size=UDim2.new(1,0,1,0), BackgroundTransparency=1, Text="", AutoButtonColor=false, ZIndex=21, Parent=header})
    
    tx("TextLabel", {Text=title, TextSize=14, Font=Fonts[currentFont][3], Position=UDim2.fromOffset(20,0), Size=UDim2.new(1,-100,1,0), TextXAlignment=Enum.TextXAlignment.Left, ZIndex=23, Parent=header}, 3)

    local closeBtn = mk("TextButton", {Name="Close", AnchorPoint=Vector2.new(1,0.5), Position=UDim2.new(1,-16,0.5,0), Size=UDim2.fromOffset(26,26), BackgroundTransparency=1, ZIndex=31, Parent=header})
    round(closeBtn, 6) local closeIco = makeIcon(closeBtn, "x", 16, "Sub", {AnchorPoint=Vector2.new(0.5,0.5), Position=UDim2.fromScale(0.5,0.5), ZIndex=32})
    closeBtn.MouseEnter:Connect(function() play(closeBtn, 0.15, {BackgroundTransparency=0.8, BackgroundColor3=Status.Error}) closeIco.Color(Color3.new(1,1,1)) end)
    closeBtn.MouseLeave:Connect(function() play(closeBtn, 0.2, {BackgroundTransparency=1}) closeIco.Color(Pal.Sub) end)
    
    local minBtn = mk("TextButton", {Name="Minimize", AnchorPoint=Vector2.new(1,0.5), Position=UDim2.new(1,-46,0.5,0), Size=UDim2.fromOffset(26,26), BackgroundTransparency=1, ZIndex=31, Parent=header})
    round(minBtn, 6) local minIco = makeIcon(minBtn, "minus", 16, "Sub", {AnchorPoint=Vector2.new(0.5,0.5), Position=UDim2.fromScale(0.5,0.5), ZIndex=32})
    minBtn.MouseEnter:Connect(function() play(minBtn, 0.15, {BackgroundTransparency=0.8}) minIco.Color(Pal.Text) end)
    minBtn.MouseLeave:Connect(function() play(minBtn, 0.2, {BackgroundTransparency=1}) minIco.Color(Pal.Sub) end)

    -- Sidebar
    local sidebar = mk("Frame", {Name="Sidebar", Position=UDim2.fromOffset(0,topH), Size=UDim2.new(0,sideW,1,-topH), BackgroundTransparency=1, ZIndex=21, Parent=winClip})
    local sideBg = mk("Frame", {Size=UDim2.fromScale(1,1), BackgroundTransparency=0.5, ZIndex=21, Parent=sidebar}) bind(sideBg, "BackgroundColor3", "Sidebar")
    
    -- Search Bar (functional, modern)
    local searchBox = mk("Frame", {Position=UDim2.fromOffset(12,12), Size=UDim2.new(1,-24,0,34), ZIndex=22, Parent=sidebar})
    bind(searchBox, "BackgroundColor3", "Bg") searchBox.BackgroundTransparency = 0.4 round(searchBox, 8)
    makeIcon(searchBox, SEARCH_ICON, 14, "Sub", {AnchorPoint=Vector2.new(0,0.5), Position=UDim2.new(0,10,0.5,0), ZIndex=23})
    local sText = tx("TextBox", {PlaceholderText="Search", Position=UDim2.fromOffset(32,0), Size=UDim2.new(1,-42,1,0), TextSize=13, ZIndex=23, Parent=searchBox}, 1, "Sub") sText.ClearTextOnFocus = false

    -- Tab List
    local tabScroll = mk("ScrollingFrame", {Name="TabScroll", Position=UDim2.fromOffset(10,56), Size=UDim2.new(1,-20,1,-116), BackgroundTransparency=1, ScrollBarThickness=0, CanvasSize=UDim2.new(), AutomaticCanvasSize=Enum.AutomaticSize.Y, ScrollingDirection=Enum.ScrollingDirection.Y, ZIndex=22, Parent=sidebar})
    stack(tabScroll, 4)
    
    -- Player Pill (lighter)
    local playerPill = mk("TextButton", {Name="PlayerInfo", Size=UDim2.new(1,-16,0,50), Position=UDim2.new(0,8,1,-58), Parent=sidebar, ZIndex=15})
    bind(playerPill, "BackgroundColor3", "Elevated") playerPill.BackgroundTransparency = 0.3
    local pillStroke = outline(playerPill, "Stroke", 1.2, 0.5)
    local pillAvatar = mk("ImageLabel", {AnchorPoint=Vector2.new(0,0.5), Position=UDim2.new(0,8,0.5,0), Size=UDim2.fromOffset(34,34), ZIndex=16, Parent=playerPill})
    bind(pillAvatar, "BackgroundColor3", "Surface") round(pillAvatar, 8)
    task.spawn(function() local ok, img = pcall(function() return Players:GetUserThumbnailAsync(LocalPlayer.UserId, Enum.ThumbnailType.HeadShot, Enum.ThumbnailSize.Size150x150) end) if ok and img and pillAvatar.Parent then pillAvatar.Image = img end end)
    tx("TextLabel", {Text=LocalPlayer.DisplayName, TextSize=12, Font=Fonts[currentFont][3], Position=UDim2.fromOffset(50,8), Size=UDim2.new(1,-60,0,16), TextXAlignment=Enum.TextXAlignment.Left, TextTruncate=Enum.TextTruncate.AtEnd, ZIndex=16, Parent=playerPill}, 3)
    tx("TextLabel", {Text="@"..LocalPlayer.Name, TextSize=10, Position=UDim2.fromOffset(50,24), Size=UDim2.new(1,-60,0,14), TextXAlignment=Enum.TextXAlignment.Left, TextTruncate=Enum.TextTruncate.AtEnd, ZIndex=16, Parent=playerPill}, 1, "Sub")

    local contentWrap = mk("Frame", {Name="ContentWrap", Position=UDim2.fromOffset(sideW, topH), Size=UDim2.new(1,-sideW,1,-topH), BackgroundTransparency=1, ClipsDescendants=true, ZIndex=21, Parent=winClip})
    local content = mk("Frame", {Name="Content", Size=UDim2.fromScale(1,1), BackgroundTransparency=1, ClipsDescendants=true, ZIndex=22, Parent=contentWrap})
    Window.Content = content

    -- External resize handle (outside corner)
    local resizeHandle = mk("TextButton", {Name="ResizeHandle", AnchorPoint=Vector2.new(0,0), Position=UDim2.new(1,-4,1,-4), Size=UDim2.fromOffset(24,24), BackgroundTransparency=1, ZIndex=40, Parent=Root})
    local gripFrame = mk("Frame", {Size=UDim2.fromScale(1,1), BackgroundTransparency=0.3, ZIndex=40, Parent=resizeHandle})
    bind(gripFrame, "BackgroundColor3", "Surface") round(gripFrame, 12) outline(gripFrame, "Stroke", 1, 0.3)
    makeIcon(gripFrame, "chevron-right", 12, "Sub", {AnchorPoint=Vector2.new(0.5,0.5), Position=UDim2.fromScale(0.5,0.5), Rotation=45, ZIndex=41})
    local resizing, resizeStart, fullH = false, nil, baseH
    resizeHandle.InputBegan:Connect(function(input) if not isPointer(input) then return end if Window.Hidden or Window.Minimized then return end resizing = true resizeStart = v2(input) end)
    keep(UserInputService.InputChanged:Connect(function(input)
        if not resizing then return end
        local isMouse = input.UserInputType == Enum.UserInputType.MouseMovement and UserInputService:IsMouseButtonPressed(Enum.UserInputType.MouseButton1)
        local isTouch = input.UserInputType == Enum.UserInputType.Touch
        if not isMouse and not isTouch then return end
        local d = Vector2.new(input.Position.X, input.Position.Y) - resizeStart
        local sc = math.max(uiScale.Scale, 0.01)
        local newW = math.max(math.floor((baseW * sc) + d.X), math.floor(baseW * 0.55 * sc))
        local newH = math.max(math.floor((fullH * sc) + d.Y), math.floor((topH + 120) * sc))
        winCard.Size = UDim2.fromOffset(math.floor(newW / sc), math.floor(newH / sc))
        updateResizeHandle()
    end))
    keep(UserInputService.InputEnded:Connect(function(input) if not resizing then return end if input.UserInputType ~= Enum.UserInputType.MouseButton1 and input.UserInputType ~= Enum.UserInputType.Touch then return end resizing = false end))

    -- External drag bar (centered under window)
    local dragBar = mk("TextButton", {Name="DragBar", AnchorPoint=Vector2.new(0.5,0), Position=UDim2.new(0.5,0,0,0), Size=UDim2.fromOffset(120,18), BackgroundTransparency=0.4, ZIndex=9, Parent=Root, Visible=false})
    bind(dragBar, "BackgroundColor3", "Surface") round(dragBar, 9) outline(dragBar, "Stroke", 1, 0.4)
    local dragBarDot = mk("Frame", {AnchorPoint=Vector2.new(0.5,0.5), Position=UDim2.fromScale(0.5,0.5), Size=UDim2.fromOffset(30,3), BackgroundTransparency=0.3, ZIndex=10, Parent=dragBar})
    bind(dragBarDot, "BackgroundColor3", "Sub") round(dragBarDot, 2)
    
    local function updateResizeHandle()
        if not Window.Hidden and shell.Visible then
            local pos = shell.AbsolutePosition
            local sz = shell.AbsoluteSize
            resizeHandle.Position = UDim2.fromOffset(pos.X + sz.X - 8, pos.Y + sz.Y - 8)
            resizeHandle.Visible = true
        else
            resizeHandle.Visible = false
        end
    end

    local function updateDragBar()
        if not Window.Hidden and shell.Visible and not Window.Minimized then
            local pos = shell.AbsolutePosition
            local sz = shell.AbsoluteSize
            dragBar.Position = UDim2.new(0, pos.X + sz.X/2, 0, pos.Y + sz.Y + 6)
            dragBar.Visible = true
        else
            dragBar.Visible = false
        end
    end

    makeDraggable({dragBar}, shell, {
        smoothing = 28,
        clamp = function(topLeft) local v = viewport() local s = shell.AbsoluteSize return Vector2.new(math.clamp(topLeft.X, 4, math.max(4, v.X - s.X - 4)), math.clamp(topLeft.Y, 4, math.max(4, v.Y - s.Y - 4))) end,
        onMove = function() updateResizeHandle() updateDragBar() end,
    })

    -- Launcher (improved)
    local launcher = mk("TextButton", {Name="Launcher", AnchorPoint=Vector2.new(0.5,0), Position=UDim2.new(0.5,0,0,16), Size=UDim2.fromOffset(180,46), BackgroundTransparency=0.15, Visible=false, ZIndex=250, Parent=Root})
    bind(launcher, "BackgroundColor3", "Surface") round(launcher, 14)
    local launcherStroke = outline(launcher, "Stroke", 1.2, 0.25)
    makeIcon(launcher, ALWAYS_ICON, 20, "Accent", {AnchorPoint=Vector2.new(0,0.5), Position=UDim2.new(0,14,0.5,0)})
    tx("TextLabel", {Text=title, TextSize=13, Font=Fonts[currentFont][3], Position=UDim2.fromOffset(40,0), Size=UDim2.new(1,-50,1,0), TextXAlignment=Enum.TextXAlignment.Left, ZIndex=251, Parent=launcher}, 3)
    local launcherScale = mk("UIScale", {Scale=0, Parent=launcher})
    Window.Launcher = launcher
    makeDraggable({launcher}, launcher, {clamp=function(p) local v, s = viewport(), launcher.AbsoluteSize return Vector2.new(math.clamp(p.X, 0, v.X - s.X), math.clamp(p.Y, 0, v.Y - s.Y)) end})

    local function showLauncher(on)
        if on then
            launcher.Visible = true launcherScale.Scale = 0.2
            play(launcherScale, 0.5, {Scale = 1}, Enum.EasingStyle.Back, Enum.EasingDirection.Out)
        else
            local tw = play(launcherScale, 0.25, {Scale = 0}, Enum.EasingStyle.Quint, Enum.EasingDirection.In)
            after(tw, function() launcher.Visible = false end)
        end
    end

    local show, hide
    launcher.InputEnded:Connect(function(input) if isPointer(input) then show(true) end end)

    local closeToken = 0
    local function fitScale()
        local v = viewport()
        local fit = math.min((v.X - 20) / baseW, (v.Y - 20) / baseH, 1)
        return math.max(fit, 0.5) * Window.Scale
    end
    local activeScale = 1
    local function applyScale(animated)
        activeScale = fitScale() currentScale = activeScale
        if animated then play(uiScale, 0.3, {Scale = activeScale}) else uiScale.Scale = activeScale end
    end

    show = function(fromMorph)
        Window.Morphing = false Window.Hidden = false Window.Minimized = false
        applyScale(false)
        shell.Position = UDim2.fromScale(0.5, 0.5)
        closeToken = closeToken + 1
        shell.Visible = true
        if fromMorph and launcher.Visible then
            Window.Morphing = true
            play(launcherScale, 0.3, {Scale = 0.15})
            shell.GroupTransparency = 1 uiScale.Scale = activeScale * 0.8
            play(uiScale, 0.5, {Scale = activeScale}, Enum.EasingStyle.Back) fadeGroup(shell, 0.3, 0)
            task.delay(0.35, function() launcher.Visible = false Window.Morphing = false end)
        else
            shell.GroupTransparency = 1 uiScale.Scale = activeScale * 0.85
            play(uiScale, 0.5, {Scale = activeScale}, Enum.EasingStyle.Elastic)
            fadeGroup(shell, 0.3, 0)
            if Cactus.ShowLauncher then showLauncher(false) end
        end
        task.delay(0.4, function() updateResizeHandle() updateDragBar() end)
        play(CactusBlur, 0.5, {Size = 16})
    end

    hide = function(toMorph)
        Window.Morphing = false Window.Hidden = true
        Popup.close(true)
        closeToken = closeToken + 1
        local mine = closeToken
        resizeHandle.Visible = false
        dragBar.Visible = false
        if toMorph and Cactus.ShowLauncher then
            Window.Morphing = true
            fadeGroup(shell, 0.3, 1, Enum.EasingStyle.Quart, Enum.EasingDirection.In)
            play(uiScale, 0.3, {Scale = activeScale * 0.8}, Enum.EasingStyle.Quart, Enum.EasingDirection.In)
            task.delay(0.32, function()
                if mine ~= closeToken then return end
                shell.Visible = false restoreGroup(shell) Window.Morphing = false
                showLauncher(true)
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
    Window.Destroy = function()
        shell:Destroy() launcher:Destroy() resizeHandle:Destroy() dragBar:Destroy()
        for i, w in ipairs(Cactus.Windows) do if w == Window then table.remove(Cactus.Windows, i) break end end
    end

    closeBtn.Activated:Connect(function()
        Cactus:Dialog({
            Title = "Close Script",
            Content = "Are you sure you want to close the script?",
            Buttons = {
                {Name = "Cancel", Primary = false},
                {Name = "Close", Primary = true, Danger = true, Callback = function()
                    Window:Destroy()
                    pcall(function() Root:Destroy() end)
                    if CactusBlur then CactusBlur:Destroy() end
                end}
            }
        })
    end)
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
        onMove = function() updateResizeHandle() updateDragBar() end,
    })

    Window._parts = {
        shell=shell, winCard=winCard, winClip=winClip, header=header, sidebar=sidebar, sideBg=sideBg,
        contentWrap=contentWrap, content=content, tabScroll=tabScroll, uiScale=uiScale, applyScale=applyScale, topH=topH, mobile=mobile,
        searchIndex=searchIndex, baseW=baseW, baseH=baseH, launcher=launcher, searchBox=searchBox, sText=sText,
        playerPill=playerPill, resizeHandle=resizeHandle, dragBar=dragBar, updateResizeHandle=updateResizeHandle, updateDragBar=updateDragBar,
    }

    if not Cactus.ShowLauncher then launcher.Visible = false end
    if not Cactus.ShowResize then resizeHandle.Visible = false end
    if not Cactus.ShowMinimize then minBtn.Visible = false end
    if not Cactus.ShowClose then closeBtn.Visible = false end
    if not Cactus.ShowSearch then searchBox.Visible = false end

    if Hooks.attach then Hooks.attach(Window)
    else Hooks._pending = Hooks._pending or {} Hooks._pending[#Hooks._pending + 1] = Window end
    return Window
end

-- =========================================================
-- ELEMENT FACTORY (TAB IMPL)
-- =========================================================
local function snapTo(v, step, min)
    step = tonumber(step) or 1
    if step <= 0 then step = 1 end
    min = tonumber(min) or 0
    return min + math.floor(((v - min) / step) + 0.5) * step
end

local function numFormat(v, step, suffix)
    step = math.abs(tonumber(step) or 1)
    local decimals = 0
    if step > 0 then
        local n = step
        while decimals < 8 and math.abs(n - math.floor(n + 0.5)) > 1e-8 do
            n = n * 10
            decimals = decimals + 1
        end
    end
    local result = string.format("%." .. decimals .. "f", tonumber(v) or 0)
    if decimals > 0 then
        result = result:gsub("0+$", ""):gsub("%.$", "")
    end
    suffix = tostring(suffix or "")
    if suffix ~= "" then result = result .. " " .. suffix end
    return result
end

local ElementFactory

function ElementFactory(Window, Tab, parent, sectionName)
    local P = Window._parts
    local mobile = P.mobile
    local rowH = mobile and 48 or 44
    local elements = {}

    local function register(flag, obj, o, get, set)
        if not flag then return end
        obj.Flag = flag
        obj.Get = get
        obj.Set = set
        obj.Save = o.Save ~= false
        flagRefs[flag] = {get = get, set = set, save = obj.Save}
        if not flagOrder[1] then flagOrder[1] = flag
        elseif not table.find(flagOrder, flag) then flagOrder[#flagOrder + 1] = flag end
    end

    local function card(h, clickable)
        local c = mk("TextButton", {Size=UDim2.new(1,0,0,h or rowH), BackgroundTransparency=0.15, ZIndex=23, Parent=parent, AutoButtonColor=false})
        bind(c, "BackgroundColor3", "Surface") round(c, 8)
        return c
    end

    local function nameLabel(c, text, size)
        return tx("TextLabel", {Text=text, TextSize=13, Position=UDim2.fromOffset(16,0), Size=size or UDim2.new(0.6,0,1,0), TextXAlignment=Enum.TextXAlignment.Left, TextTruncate=Enum.TextTruncate.AtEnd, ZIndex=24, Parent=c}, 2)
    end

    local function decorate(obj, c, o, kind)
        obj.Locked = false
        function obj:IsLocked() return obj.Locked == true end
        function obj:SetLocked(v) obj.Locked = v and true or false return obj end
        if o.Tooltip then obj.Tooltip = o.Tooltip end
        return obj
    end

    local function fail(c, name, err)
        Cactus:MakeNotification({Name = name, Content = tostring(err):sub(1, 80), Type = "Error", Time = 3})
    end

    local E = {}
    E.AddSlider = function(self, o)
        o = o or {} local label = tostring(o.Name or "Slider") local min, max = tonumber(o.Min) or 0, tonumber(o.Max) or 100
        if max <= min then max = min + 1 end local step = tonumber(o.Increment) or 1
        local c = card(mobile and 62 or 58, true) nameLabel(c, label, UDim2.new(0.55, 0, 0, 22)).Position = UDim2.fromOffset(16, 8)
        local valBox = tx("TextBox", {AnchorPoint=Vector2.new(1,0), Position=UDim2.new(1,-16,0,8), Size=UDim2.new(0.45,0,0,22), TextSize=12, TextXAlignment=Enum.TextXAlignment.Right, ZIndex=16, Parent=c}, 3)
        valBox.ClearTextOnFocus = true
        local rail = mk("TextButton", {Position=UDim2.new(0,16,1,-20), Size=UDim2.new(1,-32,0,10), ZIndex=16, Parent=c})
        bind(rail, "BackgroundColor3", "Elevated") round(rail, 4)
        local fillBar = mk("Frame", {Size=UDim2.new(0,0,1,0), BackgroundColor3=Pal.Accent, ZIndex=17, Parent=rail}) round(fillBar, 4)
        local knob = mk("Frame", {AnchorPoint=Vector2.new(0.5,0.5), Position=UDim2.new(0,0,0.5,0), Size=UDim2.fromOffset(mobile and 16 or 12, mobile and 16 or 12), BackgroundColor3=Color3.new(1,1,1), ZIndex=19, Parent=rail}) round(knob, 10)
        local value = math.clamp(tonumber(o.Default) or min, min, max) local obj = {Value=value}
        local function fracOf(v) return math.clamp((v - min) / (max - min), 0, 1) end
        local function draw(frac) fillBar.Size = UDim2.new(frac,0,1,0) knob.Position = UDim2.new(frac,0,0.5,0) end
        local firer = makeFirer(function() return obj.Value end, function(v) local ok, err = pcall(o.Callback or function() end, v) if not ok then fail(c, label, err) end end)
        local function commit(v, silent) v = math.clamp(snapTo(v, step, min), min, max) if v == obj.Value then return end obj.Value = v draw(fracOf(v)) valBox.Text = numFormat(v, step, o.ValueName or "") if silent then firer.Sync(v) else firer.Fire() queueSave() end end
        function obj:Set(v, silent) commit(tonumber(v) or min, silent) end function obj:Get() return obj.Value end
        local function fromX(x) local rel = (x - rail.AbsolutePosition.X) / math.max(rail.AbsoluteSize.X, 1) commit(min + (max - min) * math.clamp(rel, 0, 1)) end
        local railDragging = false
        rail.InputBegan:Connect(function(input) if not isPointer(input) then return end if obj:IsLocked() then return end railDragging = true fromX(input.Position.X) play(knob, 0.15, {Size = UDim2.fromOffset(mobile and 20 or 16, mobile and 20 or 16)}) end)
        keep(UserInputService.InputChanged:Connect(function(input) if not railDragging then return end local isMouse = input.UserInputType == Enum.UserInputType.MouseMovement and UserInputService:IsMouseButtonPressed(Enum.UserInputType.MouseButton1) local isTouch = input.UserInputType == Enum.UserInputType.Touch if not isMouse and not isTouch then return end fromX(input.Position.X) end))
        keep(UserInputService.InputEnded:Connect(function(input) if not railDragging then return end if input.UserInputType ~= Enum.UserInputType.MouseButton1 and input.UserInputType ~= Enum.UserInputType.Touch then return end railDragging = false play(knob, 0.25, {Size = UDim2.fromOffset(mobile and 16 or 12, mobile and 16 or 12)}) end))
        valBox.FocusLost:Connect(function() local n = tonumber(valBox.Text:match("-?%d+%.?%d*")) if n then obj:Set(n) else valBox.Text = numFormat(obj.Value, step, o.ValueName or "") end end)
        register(o.Flag, obj, o, function() return obj.Value end, function(v) obj:Set(v) end)
        decorate(obj, c, o, "Slider") valBox.Text = numFormat(value, step, o.ValueName or "") draw(fracOf(value)) initFires[#initFires + 1] = function() firer.Fire() end
        return obj
    end

    E.AddTextbox = function(self, o)
        o = o or {} local label = tostring(o.Name or "Textbox") local c = card(rowH, true) nameLabel(c, label, UDim2.new(0.42, 0, 1, 0))
        local box = tx("TextBox", {AnchorPoint=Vector2.new(1,0.5), Position=UDim2.new(1,-12,0.5,0), Size=UDim2.new(0.52,-6,0,30), Text=tostring(o.Default or ""), PlaceholderText=o.Placeholder or "type here", TextSize=12, ZIndex=16, Parent=c}, 2)
        bind(box, "BackgroundColor3", "Elevated") round(box, 6) inset(box, 0, 10, 0, 10)
        local obj = {Value=box.Text}
        local firer = makeFirer(function() return obj.Value end, function(v) local ok, err = pcall(o.Callback or function() end, v) if not ok then fail(c, label, err) end end)
        box.FocusLost:Connect(function() obj.Value = box.Text firer.Sync(nil) firer.Fire() queueSave() if o.TextDisappear then box.Text = "" end end)
        function obj:Set(v, silent) box.Text = tostring(v) obj.Value = box.Text if silent then firer.Sync(obj.Value) else firer.Sync(nil) firer.Fire() queueSave() end end function obj:Get() return obj.Value end
        register(o.Flag, obj, o, function() return obj.Value end, function(v) obj:Set(v) end)
        return decorate(obj, c, o, "Textbox")
    end

    E.AddBind = function(self, o)
        o = o or {} local label = tostring(o.Name or "Keybind") local c = card(rowH, true) nameLabel(c, label, UDim2.new(1, -110, 1, 0))
        local chip = tx("TextButton", {AnchorPoint=Vector2.new(1,0.5), Position=UDim2.new(1,-14,0.5,0), Size=UDim2.fromOffset(56,26), TextSize=12, TextXAlignment=Enum.TextXAlignment.Center, ZIndex=16, Parent=c}, 3)
        bind(chip, "BackgroundColor3", "Elevated") round(chip, 6)
        local obj = {Value=o.Default, Binding=false, Locked=false}
        function obj:IsLocked() return obj.Locked == true end
        local function keyText(k) if not k or typeof(k) ~= "EnumItem" then return "None" end local name = k.Name or "?" return name end
        local function refresh() local t = obj.Binding and "..." or (obj.Value and keyText(obj.Value) or "None") chip.Text = t end
        function obj:Set(k, silent) if typeof(k) == "string" then k = Enum.KeyCode[k] or Enum.UserInputType[k] or nil end obj.Value = k obj.Binding = false refresh() if not silent then queueSave() end end
        function obj:Get() return obj.Value end
        chip.InputBegan:Connect(function(input) if not isPointer(input) then return end if obj:IsLocked() then return end activeBindCapture = obj obj.Binding = true refresh() end)
        keep(UserInputService.InputBegan:Connect(function(input, gpe)
            if obj.Binding then
                if input.UserInputType == Enum.UserInputType.Keyboard then
                    if input.KeyCode == Enum.KeyCode.Escape then obj:Set(nil) activeBindCapture = nil elseif input.KeyCode ~= Enum.KeyCode.Unknown then obj:Set(input.KeyCode) activeBindCapture = nil end
                elseif input.UserInputType == Enum.UserInputType.MouseButton2 or input.UserInputType == Enum.UserInputType.MouseButton3 then obj:Set(input.UserInputType) activeBindCapture = nil end
                return
            end
            if gpe or not obj.Value or obj:IsLocked() then return end
            if input.KeyCode == obj.Value or input.UserInputType == obj.Value then task.spawn(function() local ok, err = pcall(o.Callback or function() end, true) if not ok then fail(c, label, err) end end) end
        end))
        register(o.Flag, obj, o, function() return obj.Value end, function(v) obj:Set(v, true) end)
        decorate(obj, c, o, "Keybind") obj:Set(o.Default, true)
        return obj
    end
    E.AddKeybind = E.AddBind

    -- Dropdown with search
    E.AddDropdown = function(self, o)
        o = o or {} local label = tostring(o.Name or "Dropdown") local multi = o.Multi == true
        local c = card(rowH, true)
        local header = mk("TextButton", {Size=UDim2.new(1,0,0,rowH), BackgroundTransparency=1, ZIndex=25, Parent=c})
        nameLabel(header, label, UDim2.new(0.45, 0, 1, 0))
        local valLbl = tx("TextLabel", {AnchorPoint=Vector2.new(1,0.5), Position=UDim2.new(1,-38,0.5,0), Size=UDim2.new(0.5,-46,1,0), TextXAlignment=Enum.TextXAlignment.Right, TextTruncate=Enum.TextTruncate.AtEnd, TextSize=12, ZIndex=15, Parent=header}, 3, "Sub")
        makeIcon(header, "chevron-down", 14, "Sub", {AnchorPoint=Vector2.new(1,0.5), Position=UDim2.new(1,-14,0.5,0), ZIndex=15})
        local listFrame = mk("CanvasGroup", {Name="List", Position=UDim2.fromOffset(8, rowH + 4), Size=UDim2.new(1,-16,0,0), BackgroundTransparency=1, ClipsDescendants=true, ZIndex=24, Parent=c, GroupTransparency=1})
        local searchInput = tx("TextBox", {Size=UDim2.new(1,-8,0,28), Position=UDim2.fromOffset(4,4), PlaceholderText="Search...", TextSize=12, ZIndex=26, Parent=listFrame})
        bind(searchInput, "BackgroundColor3", "Elevated") round(searchInput, 6) inset(searchInput, 0, 8, 0, 8)
        local listScroll = mk("ScrollingFrame", {Position=UDim2.fromOffset(0,36), Size=UDim2.new(1,0,1,-36), BackgroundTransparency=1, ScrollBarThickness=3, ScrollBarImageTransparency=0.35, CanvasSize=UDim2.new(), AutomaticCanvasSize=Enum.AutomaticSize.Y, ScrollingDirection=Enum.ScrollingDirection.Y, ZIndex=24, Parent=listFrame})
        stack(listScroll, 2) inset(listScroll, 4, 4, 4, 4)
        local obj = {Options=o.Options or {}, Value=multi and {} or nil, IsOpen=false}
        local firer, rows = nil, {}
        local function selected(opt) if multi then return obj.Value[opt] == true end return obj.Value == opt end
        local function orderedSelection() local out = {} for _, opt in ipairs(obj.Options) do if obj.Value[opt] then out[#out + 1] = opt end end return out end
        local function summary() if multi then local list = orderedSelection() if #list == 0 then return "None" end return #list .. " selected" end return obj.Value ~= nil and tostring(obj.Value) or "None" end
        local function current() if multi then return orderedSelection() end return obj.Value end
        firer = makeFirer(function() if multi then return table.concat(orderedSelection(), "\0") end return obj.Value end, function() local ok, err = pcall(o.Callback or function() end, current()) if not ok then fail(c, label, err) end end)
        local function restyle() valLbl.Text = summary() end
        local function rebuildRows(filterText)
            for _, r in pairs(rows) do r.btn:Destroy() end rows = {}
            for i, opt in ipairs(obj.Options) do
                if filterText and filterText ~= "" then if not string.find(string.lower(tostring(opt)), string.lower(filterText), 1, true) then continue end end
                local b = mk("TextButton", {Size=UDim2.new(1,0,0,30), BackgroundColor3=Pal.Surface, BackgroundTransparency=1, LayoutOrder=i, ZIndex=25, Parent=listScroll})
                round(b, 6)
                tx("TextLabel", {Text=tostring(opt), TextSize=12, Position=UDim2.fromOffset(8,0), Size=UDim2.new(1,-20,1,0), TextXAlignment=Enum.TextXAlignment.Left, ZIndex=26, Parent=b}, 1)
                b.MouseEnter:Connect(function() play(b, 0.1, {BackgroundTransparency = 0.8}) end)
                b.MouseLeave:Connect(function() play(b, 0.15, {BackgroundTransparency = 1}) end)
                b.Activated:Connect(function()
                    if multi then obj.Value[opt] = not obj.Value[opt] else obj.Value = opt end
                    restyle() firer.Fire() queueSave()
                end)
                rows[opt] = {btn = b}
            end
        end
        local function toggle() obj.IsOpen = not obj.IsOpen
            if obj.IsOpen then rebuildRows(searchInput.Text) end
            local h = math.min(#obj.Options * 30 + 46, 220)
            play(listFrame, 0.28, {Size = UDim2.new(1,-16,0,obj.IsOpen and h or 0), GroupTransparency = obj.IsOpen and 0 or 1}, Enum.EasingStyle.Quart)
        end
        header.InputBegan:Connect(function(i) if isPointer(i) then toggle() end end)
        searchInput:GetPropertyChangedSignal("Text"):Connect(function() if obj.IsOpen then rebuildRows(searchInput.Text) end end)
        restyle()
        register(o.Flag, obj, o, function() return obj.Value end, function(v) obj.Value = v restyle() end)
        return decorate(obj, c, o, "Dropdown")
    end

    E.AddMultiDropdown = function(self, o) o = o or {} o.Multi = true return self:AddDropdown(o) end

    -- Color Picker
    E.AddColorPicker = function(self, o)
        o = o or {} local label = tostring(o.Name or "Color") local c = card(rowH, true) nameLabel(c, label, UDim2.new(0.6, 0, 1, 0))
        local swatch = mk("Frame", {AnchorPoint=Vector2.new(1,0.5), Position=UDim2.new(1,-14,0.5,0), Size=UDim2.fromOffset(40,24), BackgroundColor3=o.Default or Color3.new(1,1,1), ZIndex=16, Parent=c})
        round(swatch, 6) outline(swatch, "Stroke", 1, 0.3)
        local obj = {Value=o.Default or Color3.new(1,1,1)}
        local pickerFrame = nil
        local function makePicker()
            if pickerFrame then return end
            pickerFrame = mk("CanvasGroup", {Size=UDim2.new(1,0,0,0), AutomaticSize=Enum.AutomaticSize.Y, GroupTransparency=1, ZIndex=27, Parent=c})
            local holder = mk("Frame", {Size=UDim2.new(1,0,0,0), AutomaticSize=Enum.AutomaticSize.Y, BackgroundTransparency=1, Parent=pickerFrame})
            inset(holder, 8, 8, 8, 8) stack(holder, 6)
            local satVal = mk("Frame", {Size=UDim2.new(1,0,0,80), BackgroundColor3=Color3.fromHSV(0,1,1), ZIndex=28, Parent=holder})
            round(satVal, 6)
            local white = mk("Frame", {Size=UDim2.fromScale(1,1), BackgroundColor3=Color3.new(1,1,1), BackgroundTransparency=0, ZIndex=29, Parent=satVal}) round(white, 6)
            local black = mk("Frame", {Size=UDim2.fromScale(1,1), BackgroundColor3=Color3.new(0,0,0), BackgroundTransparency=0, ZIndex=30, Parent=satVal}) round(black, 6)
            local hGrad = mk("UIGradient", {Transparency=NumberSequence.new(0, 1), Rotation=0, Parent=white})
            local vGrad = mk("UIGradient", {Transparency=NumberSequence.new(0, 1), Rotation=90, Parent=black})
            local dot = mk("Frame", {AnchorPoint=Vector2.new(0.5,0.5), Size=UDim2.fromOffset(10,10), BackgroundTransparency=1, ZIndex=31, Parent=satVal})
            round(dot, 5) outline(dot, "Text", 2, 0)
            local hueBar = mk("Frame", {Size=UDim2.new(1,0,0,16), ZIndex=28, Parent=holder})
            round(hueBar, 6)
            local hueGrad = mk("UIGradient", {Color=ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1,0,0)), ColorSequenceKeypoint.new(0.17, Color3.new(1,1,0)), ColorSequenceKeypoint.new(0.33, Color3.new(0,1,0)), ColorSequenceKeypoint.new(0.5, Color3.new(0,1,1)), ColorSequenceKeypoint.new(0.67, Color3.new(0,0,1)), ColorSequenceKeypoint.new(0.83, Color3.new(1,0,1)), ColorSequenceKeypoint.new(1, Color3.new(1,0,0))}), Parent=hueBar})
            local h, s, v = obj.Value:ToHSV()
            local function update() satVal.BackgroundColor3 = Color3.fromHSV(h,1,1) dot.Position = UDim2.fromScale(s, 1-v) swatch.BackgroundColor3 = Color3.fromHSV(h,s,v) obj.Value = Color3.fromHSV(h,s,v) end
            update()
            local draggingSV, draggingHue = false, false
            satVal.InputBegan:Connect(function(input) if not isPointer(input) then return end draggingSV = true end)
            keep(UserInputService.InputChanged:Connect(function(input) if not draggingSV then return end local p = Vector2.new(input.Position.X, input.Position.Y); local a, sz = satVal.AbsolutePosition, satVal.AbsoluteSize; s = math.clamp((p.X-a.X)/sz.X,0,1); v = math.clamp(1-(p.Y-a.Y)/sz.Y,0,1); update() end))
            keep(UserInputService.InputEnded:Connect(function(input) if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then draggingSV = false end end))
            hueBar.InputBegan:Connect(function(input) if not isPointer(input) then return end draggingHue = true end)
            keep(UserInputService.InputChanged:Connect(function(input) if not draggingHue then return end local p = Vector2.new(input.Position.X, input.Position.Y); local a, sz = hueBar.AbsolutePosition, hueBar.AbsoluteSize; h = math.clamp((p.X-a.X)/sz.X,0,1); update() end))
            keep(UserInputService.InputEnded:Connect(function(input) if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then draggingHue = false; firer.Fire(); queueSave() end end))
            obj._update = update
        end
        local firer = makeFirer(function() return tostring(obj.Value) end, function() local ok, err = pcall(o.Callback or function() end, obj.Value) if not ok then fail(c, label, err) end end)
        swatch.InputBegan:Connect(function(input) if not isPointer(input) then return end makePicker() local isOpen = pickerFrame.Visible if isOpen then play(pickerFrame, 0.2, {Size = UDim2.new(1,0,0,0), GroupTransparency = 1}) else pickerFrame.Visible = true play(pickerFrame, 0.3, {Size = UDim2.new(1,0,0,130), GroupTransparency = 0}) end pickerFrame.Visible = not isOpen end)
        function obj:Set(v, silent) obj.Value = v swatch.BackgroundColor3 = v if obj._update then obj._update() end if not silent then firer.Fire() queueSave() end end
        function obj:Get() return obj.Value end
        register(o.Flag, obj, o, function() return obj.Value end, function(v) obj:Set(v) end)
        return decorate(obj, c, o, "ColorPicker")
    end

    E.AddButton = function(self, o)
        o = o or {} local label = tostring(o.Name or "Button")
        local c = card(rowH, true) tx("TextLabel", {Text=label, TextSize=13, Size=UDim2.fromScale(1,1), TextXAlignment=Enum.TextXAlignment.Center, ZIndex=24, Parent=c}, 3)
        c.Activated:Connect(function() local ok, err = pcall(o.Callback or function() end) if not ok then fail(c, label, err) end end)
        return c
    end

    E.AddToggle = function(self, o)
        o = o or {} local label = tostring(o.Name or "Toggle") local c = card(rowH, true) nameLabel(c, label, UDim2.new(1,-80,1,0))
        local pill = mk("Frame", {AnchorPoint=Vector2.new(1,0.5), Position=UDim2.new(1,-14,0.5,0), Size=UDim2.fromOffset(40,22), BackgroundColor3=Pal.Elevated, ZIndex=16, Parent=c})
        round(pill, 11)
        local thumb = mk("Frame", {AnchorPoint=Vector2.new(0,0.5), Position=UDim2.new(0,3,0.5,0), Size=UDim2.fromOffset(16,16), BackgroundColor3=Color3.new(1,1,1), ZIndex=18, Parent=pill})
        round(thumb, 8)
        local obj = {Value=o.Default == true}
        local firer = makeFirer(function() return obj.Value end, function(v) local ok, err = pcall(o.Callback or function() end, v) if not ok then fail(c, label, err) end end)
        local function refresh() if obj.Value then play(pill, 0.2, {BackgroundColor3 = Pal.Accent}) play(thumb, 0.2, {Position = UDim2.new(1,-19,0.5,0)}) else play(pill, 0.2, {BackgroundColor3 = Pal.Elevated}) play(thumb, 0.2, {Position = UDim2.new(0,3,0.5,0)}) end end
        function obj:Set(v, silent) obj.Value = v and true or false refresh() if silent then firer.Sync(obj.Value) else firer.Sync(nil) firer.Fire() queueSave() end end
        function obj:Get() return obj.Value end
        c.Activated:Connect(function() if obj:IsLocked() then return end obj:Set(not obj.Value) end)
        register(o.Flag, obj, o, function() return obj.Value end, function(v) obj:Set(v) end)
        refresh()
        return decorate(obj, c, o, "Toggle")
    end

    E.AddLabel = function(self, o)
        o = o or {} local c = mk("Frame", {Size=UDim2.new(1,0,0,rowH), BackgroundTransparency=1, ZIndex=23, Parent=parent})
        tx("TextLabel", {Text=tostring(o.Text or o.Name or ""), TextSize=13, Size=UDim2.fromScale(1,1), TextXAlignment=Enum.TextXAlignment.Left, TextWrapped=true, ZIndex=24, Parent=c}, 2, "Sub")
        return c
    end

    E.AddDivider = function(self)
        local d = mk("Frame", {Size=UDim2.new(1,0,0,1), BackgroundColor3=Pal.Divider, ZIndex=23, Parent=parent})
        return d
    end

    E.AddSection = function(self, sc)
        sc = type(sc) == "table" and sc or {Name = sc}
        local secName = tostring(sc.Name or "Section")
        local holder = mk("Frame", {Name="Section_"..secName, Size=UDim2.new(1,0,0,0), AutomaticSize=Enum.AutomaticSize.Y, BackgroundTransparency=1, LayoutOrder=#Tab.Sections + 1, ZIndex=23, Parent=parent})
        stack(holder, 8)
        local head = mk("TextButton", {Size=UDim2.new(1,0,0,mobile and 34 or 30), BackgroundTransparency=1, LayoutOrder=0, ZIndex=24, Parent=holder})
        local secLabel = tx("TextLabel", {Text=string.upper(secName), TextSize=12, Position=UDim2.fromOffset(4,0), Size=UDim2.new(1,-30,1,0), ZIndex=25, Parent=head}, 3, "Sub")
        local bodyClip = mk("Frame", {Name="Body", Size=UDim2.new(1,0,0,0), AutomaticSize=Enum.AutomaticSize.Y, BackgroundTransparency=1, LayoutOrder=1, ZIndex=24, Parent=holder})
        stack(bodyClip, 8)
        local section = ElementFactory(Window, Tab, bodyClip, secName) section.Holder = holder Tab.Sections[#Tab.Sections + 1] = section
        return section
    end

    return E
end

-- TAB IMPL (simplified, using ElementFactory)
local TabImpl = {}

function TabImpl.make(Window, tcfg)
    local P = Window._parts
    tcfg = tcfg or {}
    local name = tostring(tcfg.Name or "Tab")
    local pendingBuilder = type(tcfg.Builder) == "function" and tcfg.Builder or nil
    local tabBuilt = false
    local Tab = {Name=name, Sections={}, Window=Window, SubTabs={}}
    local index = #Window.Tabs + 1
    Tab.Index = index

    local btn = mk("TextButton", {Name="Tab_"..name, Size=UDim2.new(1,0,0,36), BackgroundTransparency=1, LayoutOrder=index, ZIndex=17, Parent=P.tabScroll})
    round(btn, 6) Tab.Button = btn
    local ico = makeIcon(btn, tcfg.Icon or "chevron-right", 16, "Sub", {AnchorPoint=Vector2.new(0,0.5), Position=UDim2.new(0,10,0.5,0), ZIndex=18}) Tab.IconObj = ico
    local tabLabel = tx("TextLabel", {Text=name, TextSize=13, Position=UDim2.new(0,34,0,0), Size=UDim2.new(1,0,1,0), TextXAlignment=Enum.TextXAlignment.Left, ZIndex=18, Parent=btn}, 2) Tab.Label = tabLabel

    local page = mk("CanvasGroup", {Name="Page_"..name, Size=UDim2.fromScale(1,1), BackgroundTransparency=1, GroupTransparency=1, Visible=false, ZIndex=23, Parent=P.content})
    local scroll = mk("ScrollingFrame", {Name="Scroll", Size=UDim2.fromScale(1,1), BackgroundTransparency=1, ScrollBarThickness=4, ScrollBarImageTransparency=0.35, CanvasSize=UDim2.new(), AutomaticCanvasSize=Enum.AutomaticSize.Y, ScrollingDirection=Enum.ScrollingDirection.Y, ElasticBehavior=Enum.ElasticBehavior.Never, ZIndex=23, Parent=page})
    bind(scroll, "ScrollBarImageColor3", "Stroke") inset(scroll, 20, 20, 20, 20) stack(scroll, 12)
    Tab.Page, Tab.Scroll = page, scroll
    local scrollMemory = 0 Tab.Remember = function() scrollMemory = scroll.CanvasPosition.Y end Tab.Restore = function() scroll.CanvasPosition = Vector2.new(0, scrollMemory) end
    Window.Tabs[index] = Tab

    btn.MouseEnter:Connect(function() if Window.Selected ~= Tab then play(btn, 0.15, {BackgroundTransparency = 0.9}) ico.Color(Pal.Text) tabLabel.TextColor3 = Pal.Text end end)
    btn.MouseLeave:Connect(function() if Window.Selected ~= Tab then play(btn, 0.2, {BackgroundTransparency = 1}) ico.Color(Pal.Sub) tabLabel.TextColor3 = Pal.Sub end end)
    btn.InputBegan:Connect(function(i) if isPointer(i) and Window.SelectTab then Window:SelectTab(Tab) end end)

    if #Window.Tabs == 1 then task.defer(function() task.wait() if Window.SelectTab then Window:SelectTab(Tab, true) end end) end

    local tabApi = ElementFactory(Window, Tab, scroll, nil)
    tabApi.Window = Window tabApi.Tab = Tab

    function Tab:_EnsureBuilt() if tabBuilt then return end tabBuilt = true if pendingBuilder then pcall(pendingBuilder, tabApi) end end

    function tabApi:AddSection(sc)
        sc = type(sc) == "table" and sc or {Name = sc}
        return TabImpl.makeSection(Window, Tab, sc)
    end

    return tabApi
end

function TabImpl.makeSection(Window, Tab, sc)
    local P = Window._parts
    local mobile = P.mobile
    local secName = tostring(sc.Name or "Section")
    local parent = Tab.Scroll
    local holder = mk("Frame", {Name="Section_"..secName, Size=UDim2.new(1,0,0,0), AutomaticSize=Enum.AutomaticSize.Y, BackgroundTransparency=1, LayoutOrder=#Tab.Sections + 1, ZIndex=23, Parent=parent})
    stack(holder, 8)
    local head = mk("TextButton", {Size=UDim2.new(1,0,0,mobile and 34 or 30), BackgroundTransparency=1, LayoutOrder=0, ZIndex=24, Parent=holder})
    local secLabel = tx("TextLabel", {Text=string.upper(secName), TextSize=12, Position=UDim2.fromOffset(4,0), Size=UDim2.new(1,-30,1,0), ZIndex=25, Parent=head}, 3, "Sub")
    local bodyClip = mk("Frame", {Name="Body", Size=UDim2.new(1,0,0,0), AutomaticSize=Enum.AutomaticSize.Y, BackgroundTransparency=1, LayoutOrder=1, ZIndex=24, Parent=holder})
    stack(bodyClip, 8)
    local section = ElementFactory(Window, Tab, bodyClip, secName) section.Holder = holder Tab.Sections[#Tab.Sections + 1] = section
    return section
end

function WindowSelectTab(Window, target, instant)
    if type(target) == "number" then target = Window.Tabs[target] end
    if type(target) == "string" then for _, t in ipairs(Window.Tabs) do if t.Name == target then target = t break end end end
    if type(target) ~= "table" or not target.Button then return end
    local prev = Window.Selected if prev == target then return end
    Window.Selected = target if target._EnsureBuilt then target:_EnsureBuilt() end
    for _, t in ipairs(Window.Tabs) do
        local active = t == target
        t.Page.Visible = active
        t.Page.GroupTransparency = active and 0 or 1
        t.IconObj.Color(active and Pal.Accent or Pal.Sub)
        if t.Label then t.Label.TextColor3 = active and Pal.Text or Pal.Sub end
        if active then t.Button.BackgroundColor3 = Pal.Surface t.Button.BackgroundTransparency = 0.5
        else t.Button.BackgroundColor3 = Pal.Surface play(t.Button, 0.22, {BackgroundTransparency = 1}, Enum.EasingStyle.Quart) end
    end
end

-- Attach SelectTab to window
do
    local originalMakeWindow = Cactus.MakeWindow
    -- Patch is done inside MakeWindow by setting Window.SelectTab
end

-- =========================================================
-- API METHODS
-- =========================================================
function Cactus:MakeTab(Window, tcfg)
    return TabImpl.make(Window, tcfg)
end

-- Patch Window:SelectTab on creation
local _oldMakeWindow = Cactus.MakeWindow
Cactus.MakeWindow = function(self, cfg)
    local w = _oldMakeWindow(self, cfg)
    w.SelectTab = function(window, target, instant) WindowSelectTab(window, target, instant) end
    return w
end

-- Example loader
--[[
local Cactus = loadstring(game:HttpGet("YOUR_URL_HERE"))()
local Window = Cactus:MakeWindow({
    Name = "My Script",
    Subtitle = "v1.0",
    Theme = "Midnight",
    Font = "Modern",
    ToggleKey = Enum.KeyCode.RightShift,
})

local Main = Cactus:MakeTab(Window, {Name = "Main", Icon = "home"})
local Section = Main:AddSection({Name = "Features"})

Section:AddToggle({Name = "Fly", Default = false, Flag = "fly", Callback = function(v) print("Fly:", v) end})
Section:AddSlider({Name = "Speed", Min = 1, Max = 100, Default = 50, Increment = 1, Flag = "speed", Callback = function(v) print("Speed:", v) end})
Section:AddDropdown({Name = "Mode", Options = {"A", "B", "C"}, Flag = "mode", Callback = function(v) print("Mode:", v) end})
Section:AddButton({Name = "Click Me", Callback = function() Cactus:MakeNotification({Name = "Clicked!", Content = "Button was pressed", Type = "Success"}) end})
Section:AddBind({Name = "Toggle Key", Default = Enum.KeyCode.F, Flag = "key", Callback = function() print("Bind pressed") end})
Section:AddColorPicker({Name = "ESP Color", Default = Color3.fromRGB(255, 0, 0), Flag = "color", Callback = function(v) print("Color:", v) end})
]]

return Cactus