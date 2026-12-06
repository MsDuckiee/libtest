--[[ CactusLib | v10.0 (Glassy Revamp) ]]

local UserInputService = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")
local RunService = game:GetService("RunService")
local Players = game:GetService("Players")
local HttpService = game:GetService("HttpService")
local Stats = game:GetService("Stats")
local MarketplaceService = game:GetService("MarketplaceService")
local TextService = game:GetService("TextService")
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
    Version = "10.0.0", Flags = {}, Windows = {}, Folder = "CactusLib", Profile = "default",
    SaveConfig = false, Autosave = false, AutosaveDelay = 1.5,
    IsMobile = UserInputService.TouchEnabled and not UserInputService.KeyboardEnabled,
    ShowLauncher = true, ShowResize = true, ShowSearch = true, ShowMinimize = true, ShowClose = true,
    AutoShow = true,
}
env.CactusLibInstance = Cactus

local conns = {}
local function keep(c) conns[#conns + 1] = c return c end

-- =========================================================
-- THEMES (glassy)
-- =========================================================
local Themes = {
    Midnight = {Bg=Color3.fromRGB(14,14,18), Surface=Color3.fromRGB(28,28,34), Elevated=Color3.fromRGB(42,42,50),
        Stroke=Color3.fromRGB(64,64,76), Text=Color3.fromRGB(242,242,250), Sub=Color3.fromRGB(160,160,175),
        Accent=Color3.fromRGB(110,140,255), Accent2=Color3.fromRGB(176,120,255), Glass=Color3.fromRGB(36,36,46),
        WindowBg=Color3.fromRGB(18,18,24), Sidebar=Color3.fromRGB(22,22,30)},
    MacOS = {Bg=Color3.fromRGB(242,243,248), Surface=Color3.fromRGB(255,255,255), Elevated=Color3.fromRGB(245,246,250),
        Stroke=Color3.fromRGB(210,214,222), Text=Color3.fromRGB(24,26,34), Sub=Color3.fromRGB(120,124,138),
        Accent=Color3.fromRGB(94,132,245), Accent2=Color3.fromRGB(140,170,255), Glass=Color3.fromRGB(240,242,250),
        WindowBg=Color3.fromRGB(248,249,253), Sidebar=Color3.fromRGB(252,252,255)},
    MacOSDark = {Bg=Color3.fromRGB(30,30,34), Surface=Color3.fromRGB(44,44,50), Elevated=Color3.fromRGB(60,60,68),
        Stroke=Color3.fromRGB(80,80,92), Text=Color3.fromRGB(244,244,250), Sub=Color3.fromRGB(156,156,170),
        Accent=Color3.fromRGB(10,132,255), Accent2=Color3.fromRGB(94,168,255), Glass=Color3.fromRGB(50,50,60),
        WindowBg=Color3.fromRGB(34,34,40), Sidebar=Color3.fromRGB(30,30,36)},
    Cactus = {Bg=Color3.fromRGB(22,28,24), Surface=Color3.fromRGB(32,44,36), Elevated=Color3.fromRGB(46,60,48),
        Stroke=Color3.fromRGB(62,84,66), Text=Color3.fromRGB(243,250,241), Sub=Color3.fromRGB(160,182,162),
        Accent=Color3.fromRGB(88,200,120), Accent2=Color3.fromRGB(180,220,90), Glass=Color3.fromRGB(38,50,40),
        WindowBg=Color3.fromRGB(24,32,26), Sidebar=Color3.fromRGB(26,34,28)},
    Sakura = {Bg=Color3.fromRGB(32,22,28), Surface=Color3.fromRGB(46,32,42), Elevated=Color3.fromRGB(62,44,56),
        Stroke=Color3.fromRGB(90,62,80), Text=Color3.fromRGB(253,242,248), Sub=Color3.fromRGB(190,156,180),
        Accent=Color3.fromRGB(255,133,178), Accent2=Color3.fromRGB(255,186,206), Glass=Color3.fromRGB(54,38,48),
        WindowBg=Color3.fromRGB(30,20,26), Sidebar=Color3.fromRGB(32,22,28)},
    Ocean = {Bg=Color3.fromRGB(14,24,40), Surface=Color3.fromRGB(24,38,60), Elevated=Color3.fromRGB(36,54,80),
        Stroke=Color3.fromRGB(52,78,112), Text=Color3.fromRGB(228,241,252), Sub=Color3.fromRGB(140,168,196),
        Accent=Color3.fromRGB(56,200,232), Accent2=Color3.fromRGB(72,128,255), Glass=Color3.fromRGB(30,46,68),
        WindowBg=Color3.fromRGB(16,28,46), Sidebar=Color3.fromRGB(14,26,44)},
    Forest = {Bg=Color3.fromRGB(16,26,20), Surface=Color3.fromRGB(24,40,30), Elevated=Color3.fromRGB(36,56,44),
        Stroke=Color3.fromRGB(54,86,66), Text=Color3.fromRGB(235,247,239), Sub=Color3.fromRGB(144,172,155),
        Accent=Color3.fromRGB(88,220,140), Accent2=Color3.fromRGB(176,232,92), Glass=Color3.fromRGB(28,46,34),
        WindowBg=Color3.fromRGB(18,30,22), Sidebar=Color3.fromRGB(16,26,20)},
    Sunset = {Bg=Color3.fromRGB(28,18,20), Surface=Color3.fromRGB(44,28,32), Elevated=Color3.fromRGB(62,40,44),
        Stroke=Color3.fromRGB(92,58,62), Text=Color3.fromRGB(252,242,238), Sub=Color3.fromRGB(188,158,152),
        Accent=Color3.fromRGB(255,128,78), Accent2=Color3.fromRGB(255,202,84), Glass=Color3.fromRGB(52,34,38),
        WindowBg=Color3.fromRGB(30,20,24), Sidebar=Color3.fromRGB(28,18,20)},
    Amoled = {Bg=Color3.fromRGB(0,0,0), Surface=Color3.fromRGB(14,14,18), Elevated=Color3.fromRGB(26,26,32),
        Stroke=Color3.fromRGB(44,44,52), Text=Color3.fromRGB(245,245,248), Sub=Color3.fromRGB(148,148,160),
        Accent=Color3.fromRGB(110,200,255), Accent2=Color3.fromRGB(170,140,255), Glass=Color3.fromRGB(20,20,26),
        WindowBg=Color3.fromRGB(0,0,0), Sidebar=Color3.fromRGB(4,4,6)},
    Dracula = {Bg=Color3.fromRGB(32,32,48), Surface=Color3.fromRGB(42,42,60), Elevated=Color3.fromRGB(56,56,78),
        Stroke=Color3.fromRGB(72,72,100), Text=Color3.fromRGB(248,248,242), Sub=Color3.fromRGB(172,172,192),
        Accent=Color3.fromRGB(189,147,249), Accent2=Color3.fromRGB(255,121,198), Glass=Color3.fromRGB(48,48,68),
        WindowBg=Color3.fromRGB(34,34,52), Sidebar=Color3.fromRGB(32,32,48)},
}
local ThemeOrder = {"Midnight","MacOS","MacOSDark","Cactus","Sakura","Ocean","Forest","Sunset","Amoled","Dracula"}
local Pal, themeName = {}, "Midnight"

local function loadPalette(name)
    local src = Themes[name] or Themes.Midnight
    for k in pairs(Pal) do Pal[k] = nil end
    for k, v in pairs(src) do Pal[k] = v end
end
loadPalette("Midnight")

local Status = {Info=Color3.fromRGB(150,150,160), Success=Color3.fromRGB(78,214,140), Warning=Color3.fromRGB(255,192,72), Error=Color3.fromRGB(255,90,102)}
local Glyphs = {bell="B", check="+", ["check-circle"]="+", alert="!", ["alert-triangle"]="!", ["alert-circle"]="!",
    x="x", ["x-circle"]="x", minus="-", plus="+", ["chevron-down"]="v", ["chevron-up"]="^", ["chevron-right"]=">",
    ["chevron-left"]="<", search="o", menu="=", activity="~", lock="#", key="K", discord="D", sprout="*", shield="S",
    zap="Z", settings="*", save="S", download="v", trash="X", refresh="R", ["external-link"]=">", home="H",
    players="P", palette="o", sun="*", moon="v"}

local Fonts = {Modern={Enum.Font.Gotham,Enum.Font.GothamMedium,Enum.Font.GothamBold},
    Rounded={Enum.Font.Nunito,Enum.Font.Nunito,Enum.Font.FredokaOne},
    Mono={Enum.Font.RobotoMono,Enum.Font.RobotoMono,Enum.Font.RobotoMono},
    Classic={Enum.Font.SourceSans,Enum.Font.SourceSansSemibold,Enum.Font.SourceSansBold},
    Clean={Enum.Font.Ubuntu,Enum.Font.Ubuntu,Enum.Font.Ubuntu}}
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
            play(d, dur, {Transparency = base + (1 - base) * target}, style, dir)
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
    local list = binds[obj] or {}
    binds[obj] = list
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
                        if animated and typeof(v) == "Color3" then play(obj, 0.35, {[rec.prop] = v})
                        else pcall(function() obj[rec.prop] = v end) end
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
    o.BackgroundTransparency = 1 o.BorderSizePixel = 0
    o.Font = Fonts[currentFont][weight or 2]
    o.TextSize = 13
    o.TextXAlignment = Enum.TextXAlignment.Left
    o.Text = ""
    if class == "TextButton" then o.AutoButtonColor = false
    elseif class == "TextBox" then o.ClearTextOnFocus = false bind(o, "PlaceholderColor3", "Sub") end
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
-- ICONS
-- =========================================================
local SpecialIcons = {
    searchicon = "112780490255100", search = "112780490255100",
    home = "13060262529", players = "117259180607823", settings = "7059346373",
    cactus = "72356031828033",
}
local IconMap = {}
pcall(function()
    local raw = game:HttpGet("https://raw.githubusercontent.com/evoincorp/lucideblox/master/src/modules/util/icons.json")
    local decoded = HttpService:JSONDecode(raw)
    local icons = decoded.icons or decoded
    if type(icons) == "table" then
        for name, val in pairs(icons) do
            if type(val) == "string" then IconMap[name] = {url = val}
            elseif type(val) == "number" then IconMap[name] = {url = "rbxassetid://" .. val} end
        end
    end
end)
local function resolveIcon(name)
    if name == nil then return nil end
    local s = tostring(name)
    if s == "" then return nil end
    local special = SpecialIcons[s:lower()]
    if special then return {url = "rbxassetid://" .. special} end
    if s:find("^rbxassetid://") or s:find("^rbxasset://") then return {url = s} end
    if tonumber(s) then return {url = "rbxassetid://" .. s} end
    return IconMap[s]
end

local function makeIcon(parent, name, size, tone, props)
    local holder = mk("Frame", {BackgroundTransparency = 1, Size = UDim2.fromOffset(size, size)})
    if props then for k, v in pairs(props) do holder[k] = v end end
    holder.Parent = parent
    local img = mk("ImageLabel", {BackgroundTransparency = 1, Size = UDim2.fromScale(1, 1), ScaleType = Enum.ScaleType.Fit, Parent = holder})
    local glyph = tx("TextLabel", {Size = UDim2.fromScale(1, 1), TextSize = math.floor(size * 0.9), TextXAlignment = Enum.TextXAlignment.Center, Visible = false, Parent = holder}, 3, tone or "Text")
    if tone ~= false then bind(img, "ImageColor3", tone or "Text") end
    local api = {Holder = holder, Image = img, Glyph = glyph}
    function api.Set(n)
        local resolved = resolveIcon(n)
        if resolved and resolved.url then
            img.Image = resolved.url img.Visible = true glyph.Visible = false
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

-- =========================================================
-- DRAGGABLE with bounce
-- =========================================================
local function makeDraggable(handles, target, opts)
    opts = opts or {}
    local state = {dragging=false, moved=false, startInput=Vector2.new(), startPos=Vector2.new(),
        lastInput=Vector2.new(), lastTime=0, velocity=Vector2.new(), currentPos=Vector2.new(),
        targetPos=Vector2.new(), runConn=nil}
    local smoothing = opts.smoothing or 26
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
                if math.abs(dx) > 0.5 then
                    state.velocity = Vector2.new(-state.velocity.X * 0.4, state.velocity.Y)
                    if opts.onBump then pcall(opts.onBump, "x", dx > 0 and 1 or -1) end
                end
                if math.abs(dy) > 0.5 then
                    state.velocity = Vector2.new(state.velocity.X, -state.velocity.Y * 0.4)
                    if opts.onBump then pcall(opts.onBump, "y", dy > 0 and 1 or -1) end
                end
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
            state.dragging = true state.moved = false
            local p = target.AbsolutePosition
            state.startInput = v2(input) state.startPos = p
            state.currentPos = p state.targetPos = p
            state.lastInput = v2(input) state.lastTime = os.clock()
            state.velocity = Vector2.new()
            ensureRun()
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
                if math.abs(dx) > 0.5 and opts.onBump then pcall(opts.onBump, "x", dx > 0 and 1 or -1) end
                if math.abs(dy) > 0.5 and opts.onBump then pcall(opts.onBump, "y", dy > 0 and 1 or -1) end
                want = clamped
            end
            state.targetPos = want
        end))
        keep(UserInputService.InputEnded:Connect(function(input)
            if not state.dragging then return end
            if input.UserInputType ~= Enum.UserInputType.MouseButton1 and input.UserInputType ~= Enum.UserInputType.Touch then return end
            state.dragging = false
            local maxV = opts.maxVelocity or 2400
            if state.velocity.Magnitude > maxV then state.velocity = state.velocity.Unit * maxV end
            if not state.moved and opts.onClick then opts.onClick() end
        end))
    end
end

-- =========================================================
-- POPUP
-- =========================================================
local Popup = {}
local catcher = mk("TextButton", {Name="PopupCatcher", Size=UDim2.fromScale(1,1), BackgroundTransparency=1, Visible=false, ZIndex=60, Parent=Root})
catcher.Activated:Connect(function() Popup.close() end)
function Popup.close(instant)
    local cur = Popup.current
    if not cur then return end
    Popup.current = nil
    catcher.Visible = false
    if cur.follow then cur.follow:Disconnect() end
    if cur.onClose then task.spawn(cur.onClose) end
    if instant then cur.frame:Destroy() return end
    play(cur.frame, 0.22, {Size = UDim2.fromOffset(cur.w, 0), GroupTransparency = 1}, Enum.EasingStyle.Quint, Enum.EasingDirection.In)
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
    local frame = mk("CanvasGroup", {Name="Popup", AnchorPoint=Vector2.new(0, up and 1 or 0), Size=UDim2.fromOffset(w, 0), ClipsDescendants=true, GroupTransparency=1, ZIndex=61, Parent=Root})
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
    local cur = {frame = frame, w = w, onClose = o.onClose}
    cur.follow = RunService.RenderStepped:Connect(function()
        if not anchor.Parent then Popup.close(true) return end
        place()
    end)
    Popup.current = cur
    play(frame, 0.28, {Size = UDim2.fromOffset(w, h), GroupTransparency = 0}, Enum.EasingStyle.Back)
    return frame
end

-- =========================================================
-- THEME / ACCENT
-- =========================================================
local themeListeners, customAccent, rainbowConn = {}, nil, nil
local function setTheme(name, animated)
    if not Themes[name] then return end
    themeName = name customAccent = nil loadPalette(name) refreshTheme(animated)
    for _, fn in ipairs(themeListeners) do pcall(fn, name) end
end
local function setAccent(c1, c2)
    customAccent = {c1, c2 or c1:Lerp(Color3.new(1,1,1), 0.25)}
    Pal.Accent = customAccent[1] Pal.Accent2 = customAccent[2]
    refreshTheme(true, true)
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
function Cactus:GetThemes() return ThemeOrder end
function Cactus:SetAnimationSpeed(s) animSpeed = math.clamp(tonumber(s) or 1, 0.1, 60) end
function Cactus:RefreshTheme() refreshTheme(false) end

-- =========================================================
-- METRICS
-- =========================================================
local Metrics = {fps = 60, ping = 0, mem = 0}
do
    local frames, clock, sample = 0, 0, 0
    keep(RunService.RenderStepped:Connect(function(dt)
        frames = frames + 1 clock = clock + dt sample = sample + dt
        if clock >= 0.5 then Metrics.fps = math.floor(frames/clock + 0.5) frames, clock = 0, 0 end
        if sample >= 1 then
            sample = 0
            local ok, v = pcall(function() return Stats.Network.ServerStatsItem["Data Ping"]:GetValue() end)
            if ok and v then Metrics.ping = math.floor(v + 0.5) end
            local okm, m = pcall(function() return Stats:GetTotalMemoryUsageMb() end)
            if okm and m then Metrics.mem = math.floor(m + 0.5) end
        end
    end))
end

-- =========================================================
-- NOTIFICATIONS (rewritten)
-- =========================================================
local Notes = {active={}, queue={}, max=4, duration=4, position="TopRight", expanded=false}
local noteLayer = mk("Frame", {Name="Notifications", BackgroundTransparency=1, Size=UDim2.fromScale(1,1), ZIndex=100, Parent=Root})
local CORNERS = {
    TopRight={ax=1,ay=0,dy=1}, TopLeft={ax=0,ay=0,dy=1}, TopCenter={ax=0.5,ay=0,dy=1},
    BottomRight={ax=1,ay=1,dy=-1}, BottomLeft={ax=0,ay=1,dy=-1}, BottomCenter={ax=0.5,ay=1,dy=-1},
}
local PEEK, EDGE, GAP = 12, 16, 8
local noteLoop, collapseToken = nil, 0

local function cornerOf() return CORNERS[Notes.position] or CORNERS.TopRight end
local function stackWidth() local v = viewport() return math.clamp(math.floor(v.X - 32), 260, 380) end
local function edgeOffset(c) return (c.ax == 0.5) and 0 or (c.ax == 1 and -EDGE or EDGE), (c.ay == 0) and EDGE or -EDGE end
local function anyHovered() for _, n in ipairs(Notes.active) do if n.hover then return true end end return false end

local function layoutAll(animated)
    local c = cornerOf() local w = stackWidth() local cum = 0
    for i, n in ipairs(Notes.active) do
        if n.frame and n.frame.Parent and not n.dying then
            local depth = i - 1 n.depth = depth
            local h = n.height or 70
            local xOff, yOff = edgeOffset(c)
            local sc, pos
            if Notes.expanded then
                pos = UDim2.new(c.ax, xOff, c.ay, yOff + cum * c.dy) sc = 1
                cum = cum + h + GAP
            else
                sc = math.max(0.72, 1 - depth * 0.045)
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
                if n.hover then n.expires = (n.expires or now) + dt end
                local left = (n.expires or now) - now
                if n.bar and n.bar.Parent and n.time and n.time > 0 then
                    n.bar.Size = UDim2.new(math.clamp(left / n.time, 0, 1), 0, 1, 0)
                end
                if left <= 0 then dismissNote(n) end
            end
        end
        if #Notes.active == 0 and noteLoop then noteLoop:Disconnect() noteLoop = nil end
    end)
end

spawnNote = function(entry)
    local cfg, handle = entry.cfg, entry.handle
    local kind = entry.kind
    local color = Status[kind] or Status.Info
    local w = stackWidth()
    local c = cornerOf()
    local xOff, yOff = edgeOffset(c)

    local n = {key=entry.key, handle=handle, height=72, depth=0,
        time=math.max(1, tonumber(cfg.Time) or Notes.duration), sticky=cfg.Sticky == true,
        hover=false, dying=false}
    n.expires = os.clock() + n.time

    local titleText = tostring(cfg.Name or cfg.Title or "Notification")
    local content = tostring(cfg.Content or "")

    local frame = mk("CanvasGroup", {Name="Note", AnchorPoint=Vector2.new(c.ax, c.ay),
        Position=UDim2.new(c.ax, xOff + (c.ax==1 and 120 or c.ax==0 and -120 or 0), c.ay, yOff),
        Size=UDim2.fromOffset(w, n.height), BackgroundColor3=color:Lerp(Color3.new(0,0,0), 0.72),
        BackgroundTransparency=0.08, GroupTransparency=1, Parent=noteLayer})
    round(frame, 12)
    local stroke = mk("UIStroke", {Thickness=1.2, Transparency=0.4, ApplyStrokeMode=Enum.ApplyStrokeMode.Border,
        Color=color:Lerp(Color3.new(1,1,1), 0.3), Parent=frame})
    local accentLine = mk("Frame", {Size=UDim2.new(0, 3, 1, -16), Position=UDim2.fromOffset(0, 8),
        BackgroundColor3=color, BackgroundTransparency=0.1, ZIndex=2, Parent=frame})
    round(accentLine, 2)

    local scaleObj = mk("UIScale", {Scale=0.88, Parent=frame})
    n.scaleObj = scaleObj

    -- Icon holder: fixed 40x40 at left, vertically centered
    local iconHolder = mk("Frame", {AnchorPoint=Vector2.new(0, 0.5), Position=UDim2.new(0, 16, 0.5, 0),
        Size=UDim2.fromOffset(36, 36), BackgroundColor3=color, BackgroundTransparency=0.82, ZIndex=3, Parent=frame})
    round(iconHolder, 10)
    local ico = makeIcon(iconHolder, cfg.Icon or "bell", 20, false,
        {AnchorPoint=Vector2.new(0.5, 0.5), Position=UDim2.fromScale(0.5, 0.5), ZIndex=4})
    ico.Color(color:Lerp(Color3.new(1,1,1), 0.15))

    -- Text holder: to right of icon, vertically centered
    local textHolder = mk("Frame", {AnchorPoint=Vector2.new(0, 0.5), Position=UDim2.new(0, 62, 0.5, 0),
        Size=UDim2.new(1, -74, 0, 0), AutomaticSize=Enum.AutomaticSize.Y, BackgroundTransparency=1, ZIndex=3, Parent=frame})
    mk("UIListLayout", {SortOrder=Enum.SortOrder.LayoutOrder, Padding=UDim.new(0, 2),
        HorizontalAlignment=Enum.HorizontalAlignment.Left, VerticalAlignment=Enum.VerticalAlignment.Center, Parent=textHolder})

    local title = tx("TextLabel", {Text=titleText, TextSize=14, Font=Fonts[currentFont][3],
        Size=UDim2.new(1, 0, 0, 18), TextXAlignment=Enum.TextXAlignment.Left, TextTruncate=Enum.TextTruncate.AtEnd,
        LayoutOrder=1, ZIndex=4, Parent=textHolder}, 3)
    title.TextColor3 = Color3.fromRGB(245, 245, 250)

    local body = tx("TextLabel", {Text=content, TextSize=12, Size=UDim2.new(1, 0, 0, 0),
        AutomaticSize=Enum.AutomaticSize.Y, TextWrapped=true, TextXAlignment=Enum.TextXAlignment.Left,
        TextYAlignment=Enum.TextYAlignment.Top, Visible=content ~= "", LayoutOrder=2, ZIndex=4, Parent=textHolder}, 1)
    body.TextColor3 = Color3.fromRGB(180, 180, 190)

    local barWrap = mk("Frame", {AnchorPoint=Vector2.new(0, 1), Position=UDim2.new(0, 16, 1, -2),
        Size=UDim2.new(1, -32, 0, 2), BackgroundColor3=color, BackgroundTransparency=0.7,
        Visible=not n.sticky, ZIndex=3, Parent=frame})
    round(barWrap, 1)
    n.bar = mk("Frame", {Size=UDim2.new(1, 0, 1, 0), BackgroundColor3=color, ZIndex=4, Parent=barWrap})
    round(n.bar, 1)
    n.frame, n.title, n.body = frame, title, body

    task.defer(function()
        if n.dying or not frame.Parent then return end
        if content ~= "" then
            local sz = TextService:GetTextSize(content, 12, Fonts[currentFont][1], Vector2.new(w - 74, 1000))
            local lines = math.clamp(math.ceil(sz.Y / 15), 1, 3)
            body.Size = UDim2.new(1, 0, 0, lines * 15)
            n.height = 24 + 18 + 2 + (lines * 15) + 16
        else n.height = 56 end
        if n.spawned then layoutAll(true) end
    end)

    frame.MouseEnter:Connect(function() n.hover = true tryExpand() play(stroke, 0.15, {Transparency = 0.15}) end)
    frame.MouseLeave:Connect(function() n.hover = false tryCollapse() play(stroke, 0.2, {Transparency = 0.4}) end)

    table.insert(Notes.active, 1, n)
    handle.n = n

    task.delay(0.01, function()
        if n.dying or not frame.Parent then return end
        n.spawned = true
        layoutAll(true)
        play(frame, 0.4, {GroupTransparency = 0}, Enum.EasingStyle.Quart, Enum.EasingDirection.Out)
    end)
    ensureNoteLoop()
    return n
end

dismissNote = function(n)
    if not n or n.dying then return end
    n.dying = true
    for i, x in ipairs(Notes.active) do if x == n then table.remove(Notes.active, i) break end end
    if n.hover then n.hover = false tryCollapse() end

    if n.frame and n.frame.Parent then
        -- Single unified tween: fade + scale simultaneously, no sliding
        local f = n.frame
        local tw1 = play(f, 0.26, {GroupTransparency = 1}, Enum.EasingStyle.Quart, Enum.EasingDirection.In)
        play(n.scaleObj, 0.26, {Scale = 0.85}, Enum.EasingStyle.Quart, Enum.EasingDirection.In)
        task.delay(0.3, function() if f and f.Parent then f:Destroy() end end)
    end
    layoutAll(true)
    promoteQueue()
end

promoteQueue = function()
    while #Notes.active < Notes.max and #Notes.queue > 0 do
        local entry = table.remove(Notes.queue, 1)
        spawnNote(entry)
    end
end

function Cactus:MakeNotification(cfg)
    if type(cfg) ~= "table" then cfg = {Content = tostring(cfg)} end
    local kind = Status[cfg.Type] and cfg.Type or "Info"
    local name = tostring(cfg.Name or cfg.Title or "Notification")
    local content = tostring(cfg.Content or "")
    local key = kind .. "|" .. name .. "|" .. content
    local handle = {}
    function handle:Dismiss() if handle.n then dismissNote(handle.n) end end
    local entry = {cfg = cfg, kind = kind, key = key, handle = handle}
    if #Notes.active >= Notes.max then Notes.queue[#Notes.queue + 1] = entry
    else spawnNote(entry) end
    return handle
end

function Cactus:Notify(cfg) return Cactus:MakeNotification(cfg) end
function Cactus:SetNotificationLimit(n) Notes.max = math.clamp(math.floor(tonumber(n) or 5), 1, 10) end
function Cactus:SetNotificationTime(s) Notes.duration = math.clamp(tonumber(s) or 4, 1, 30) end
function Cactus:ClearNotifications() Notes.queue = {} for i = #Notes.active, 1, -1 do dismissNote(Notes.active[i]) end end

-- =========================================================
-- DIALOG
-- =========================================================
function Cactus:Dialog(cfg)
    cfg = cfg or {}
    local layer = mk("TextButton", {Name="Dialog", Size=UDim2.fromScale(1,1), BackgroundColor3=Color3.new(0,0,0),
        BackgroundTransparency=1, ZIndex=200, Parent=Root})
    local w = math.clamp(viewport().X - 32, 260, 380)
    local box = mk("CanvasGroup", {AnchorPoint=Vector2.new(0.5,0.5), Position=UDim2.fromScale(0.5,0.5),
        Size=UDim2.fromOffset(w,0), AutomaticSize=Enum.AutomaticSize.Y, GroupTransparency=1, ZIndex=201, Parent=layer})
    bind(box, "BackgroundColor3", "Surface")
    box.BackgroundTransparency = 0.1 round(box, 14) outline(box, "Stroke", 1.2, 0.1)
    local sc = mk("UIScale", {Scale=0.9, Parent=box})
    local col = mk("Frame", {Size=UDim2.new(1,0,0,0), AutomaticSize=Enum.AutomaticSize.Y, BackgroundTransparency=1, Parent=box})
    inset(col, 20, 20, 20, 20) stack(col, 10)
    tx("TextLabel", {Text=tostring(cfg.Title or "Confirm"), TextSize=16, Size=UDim2.new(1,0,0,0),
        AutomaticSize=Enum.AutomaticSize.Y, TextWrapped=true, LayoutOrder=1, Parent=col}, 3)
    if cfg.Content and cfg.Content ~= "" then
        tx("TextLabel", {Text=tostring(cfg.Content), TextSize=13, Size=UDim2.new(1,0,0,0),
            AutomaticSize=Enum.AutomaticSize.Y, TextWrapped=true, LayoutOrder=2, Parent=col}, 1, "Sub")
    end
    local row = mk("Frame", {Size=UDim2.new(1,0,0,40), BackgroundTransparency=1, LayoutOrder=3, Parent=col})
    mk("UIListLayout", {FillDirection=Enum.FillDirection.Horizontal, HorizontalAlignment=Enum.HorizontalAlignment.Right,
        VerticalAlignment=Enum.VerticalAlignment.Bottom, Padding=UDim.new(0,10), SortOrder=Enum.SortOrder.LayoutOrder, Parent=row})
    local dialog = {} local closed = false
    function dialog:Close()
        if closed then return end closed = true
        play(layer, 0.22, {BackgroundTransparency = 1})
        fadeGroup(box, 0.24, 1, Enum.EasingStyle.Quart, Enum.EasingDirection.In)
        play(sc, 0.24, {Scale = 0.94})
        task.delay(0.34, function() layer:Destroy() end)
    end
    for i, b in ipairs(cfg.Buttons or {{Name="OK", Primary=true}}) do
        local label = tostring(b.Name or "OK")
        local size = TextService:GetTextSize(label, 13, Fonts[currentFont][3], Vector2.new(400, 34))
        local btn = tx("TextButton", {Text=label, Size=UDim2.fromOffset(math.max(80, size.X + 30), 36),
            LayoutOrder=i, TextXAlignment=Enum.TextXAlignment.Center, BackgroundTransparency=0, ZIndex=202, Parent=row}, 3)
        round(btn, 8)
        if b.Primary then
            if b.Danger then btn.BackgroundColor3 = Status.Error btn.TextColor3 = Color3.new(1,1,1)
            else bind(btn, "BackgroundColor3", "Accent") btn.TextColor3 = Color3.new(1,1,1) end
        else bind(btn, "BackgroundColor3", "Elevated") end
        btn.Activated:Connect(function()
            dialog:Close()
            if b.Callback then task.spawn(function() pcall(b.Callback) end) end
        end)
    end
    layer.Activated:Connect(function() if cfg.Dismissable ~= false then dialog:Close() end end)
    play(layer, 0.25, {BackgroundTransparency = 0.55})
    fadeGroup(box, 0.3, 0, Enum.EasingStyle.Quart)
    play(sc, 0.4, {Scale = 1}, Enum.EasingStyle.Back)
    return dialog
end

-- =========================================================
-- CONFIG
-- =========================================================
local flagRefs, flagOrder = {}, {}
local function registerFlag(flag, ref) if not flag then return end if not flagRefs[flag] then flagOrder[#flagOrder + 1] = flag end flagRefs[flag] = ref end
local function fsReady() return type(writefile) == "function" and type(readfile) == "function" and type(isfile) == "function" and type(makefolder) == "function" and type(isfolder) == "function" end
local function cfgPath(name) return Cactus.Folder .. "/" .. name .. ".json" end
local function ensureFolder() if not isfolder(Cactus.Folder) then makefolder(Cactus.Folder) end end
local function encode(v)
    local t = typeof(v)
    if t == "Color3" then return {t="c", r=v.R, g=v.G, b=v.B} end
    if v == nil then return {t="k"} end
    return v
end
local function decode(v)
    if type(v) ~= "table" then return v end
    if v.t == "c" then return Color3.new(v.r, v.g, v.b) end
    if v.t == "k" then return nil end
    return v
end
local function snapshot() local data = {} for _, flag in ipairs(flagOrder) do local ref = flagRefs[flag] if ref.save then data[flag] = encode(ref.get()) end end return data end
function Cactus:SaveProfile(name) name = name or Cactus.Profile if not fsReady() then return false end return pcall(function() ensureFolder() writefile(cfgPath(name), HttpService:JSONEncode(snapshot())) end) end
function Cactus:LoadProfile(name) name = name or Cactus.Profile if not fsReady() then return false end local ok, data = pcall(function() if not isfile(cfgPath(name)) then return nil end return HttpService:JSONDecode(readfile(cfgPath(name))) end) if not ok or type(data) ~= "table" then return false end for _, flag in ipairs(flagOrder) do local ref = flagRefs[flag] if ref.save and data[flag] ~= nil then pcall(ref.set, decode(data[flag])) end end return true end

-- =========================================================
-- HUD / WATERMARK
-- =========================================================
local Hud = {enabled=false, style="Modern", items={FPS=true, Ping=true, Clock=true, Memory=false, Name=false}, title="CactusLib", chips={}, elapsed=0}
local hudFrame = mk("Frame", {Name="HUD", BackgroundTransparency=1, AutomaticSize=Enum.AutomaticSize.XY,
    Size=UDim2.new(), Position=UDim2.fromOffset(120,10), Visible=false, ZIndex=90, Parent=Root})
stack(hudFrame, 6, Enum.FillDirection.Horizontal) mk("UIScale", {Parent=hudFrame})
local function hudText(item)
    if item == "FPS" then return Metrics.fps .. " FPS"
    elseif item == "Ping" then return Metrics.ping .. " ms"
    elseif item == "Memory" then return Metrics.mem .. " MB"
    elseif item == "Name" then return Hud.title end
    return os.date("%H:%M:%S")
end
local function hudDotColor(item)
    if item == "FPS" then return Metrics.fps >= 50 and Status.Success or (Metrics.fps >= 30 and Status.Warning or Status.Error)
    elseif item == "Ping" then return Metrics.ping <= 90 and Status.Success or Status.Error end
    return Pal.Accent
end
local function hudUpdate() for item, c in pairs(Hud.chips) do c.label.Text = hudText(item) if c.dot.Visible then c.dot.BackgroundColor3 = hudDotColor(item) end end end
local function hudBuild()
    for _, c in pairs(Hud.chips) do c.frame:Destroy() end Hud.chips = {}
    for i, item in ipairs({"Name","FPS","Ping","Memory","Clock"}) do
        if Hud.items[item] then
            local frame = mk("Frame", {AutomaticSize=Enum.AutomaticSize.XY, Size=UDim2.new(), LayoutOrder=i, Parent=hudFrame})
            local c = {frame=frame}
            bind(frame, "BackgroundColor3", "Surface") frame.BackgroundTransparency = 0.12
            c.corner = mk("UICorner", {CornerRadius=UDim.new(0,12), Parent=frame})
            c.stroke = mk("UIStroke", {Thickness=1, Transparency=0.2, ApplyStrokeMode=Enum.ApplyStrokeMode.Border, Parent=frame})
            bind(c.stroke, "Color", "Stroke")
            c.pad = mk("UIPadding", {PaddingTop=UDim.new(0,6), PaddingBottom=UDim.new(0,6),
                PaddingLeft=UDim.new(0,10), PaddingRight=UDim.new(0,10), Parent=frame})
            mk("UIListLayout", {FillDirection=Enum.FillDirection.Horizontal, VerticalAlignment=Enum.VerticalAlignment.Center, Padding=UDim.new(0,6), SortOrder=Enum.SortOrder.LayoutOrder, Parent=frame})
            c.dot = mk("Frame", {Size=UDim2.fromOffset(8,8), LayoutOrder=1, Parent=frame}) round(c.dot, 4)
            c.label = mk("TextLabel", {BackgroundTransparency=1, AutomaticSize=Enum.AutomaticSize.XY, Size=UDim2.new(), LayoutOrder=2, Text="", Font=Fonts[currentFont][3], TextSize=12, Parent=frame})
            bind(c.label, "TextColor3", "Text")
            Hud.chips[item] = c
        end
    end
    hudUpdate()
end
function Hud.set(on) Hud.enabled = on and true or false hudFrame.Visible = Hud.enabled if Hud.enabled then hudBuild() end end
keep(RunService.Heartbeat:Connect(function(dt) if not Hud.enabled then return end Hud.elapsed = Hud.elapsed + dt if Hud.elapsed >= 0.25 then Hud.elapsed = 0 hudUpdate() end end))
makeDraggable({hudFrame}, hudFrame, {clamp=function(p) local v, s = viewport(), hudFrame.AbsoluteSize return Vector2.new(math.clamp(p.X, 0, v.X - s.X), math.clamp(p.Y, 0, v.Y - s.Y)) end})
Cactus.Hud = Hud

-- =========================================================
-- WINDOW
-- =========================================================
local Hooks = {attach=nil, _pending=nil}
local ALWAYS_NAME = "Home"

local function buildHomeTab(api, Window)
    local Tab = api.Tab
    Tab:AddSection({Name="You"})
    -- Player card
    local playerRow = api:AddCard and api:AddCard({Height = 100}) or nil
    -- Since we don't have AddCard, let's build a manual player card
    local body = Tab.Sections[#Tab.Sections]
    local pl = mk("Frame", {Size=UDim2.new(1,0,0,100), BackgroundTransparency=1, LayoutOrder=-1, Parent=body})
    -- Use direct frame instead
    pl:Destroy()
    
    local playerFrame = mk("Frame", {Size=UDim2.new(1,0,0,90), BackgroundTransparency=1, ZIndex=15, Parent=body})
    bind(playerFrame, "BackgroundColor3", "Elevated") playerFrame.BackgroundTransparency = 0.15
    round(playerFrame, 14) outline(playerFrame, "Stroke", 1.2, 0.3)
    local av = mk("ImageLabel", {AnchorPoint=Vector2.new(0,0.5), Position=UDim2.new(0,14,0.5,0), Size=UDim2.fromOffset(60,60), ZIndex=16, Parent=playerFrame})
    bind(av, "BackgroundColor3", "Surface") round(av, 12)
    task.spawn(function() local ok, img = pcall(function() return Players:GetUserThumbnailAsync(LocalPlayer.UserId, Enum.ThumbnailType.HeadShot, Enum.ThumbnailSize.Size150x150) end) if ok and img and av.Parent then av.Image = img end end)
    tx("TextLabel", {Text=LocalPlayer.DisplayName, TextSize=18, Font=Fonts[currentFont][3],
        Position=UDim2.fromOffset(88, 20), Size=UDim2.new(1,-100,0,22), ZIndex=16, Parent=playerFrame}, 3)
    tx("TextLabel", {Text="@"..LocalPlayer.Name, TextSize=13, Position=UDim2.fromOffset(88, 46), Size=UDim2.new(1,-100,0,18), ZIndex=16, Parent=playerFrame}, 1, "Sub")

    Tab:AddSection({Name="Live Stats"})
    local statGrid = mk("Frame", {Size=UDim2.new(1,0,0,80), BackgroundTransparency=1, LayoutOrder=0, Parent=body})
    mk("UIGridLayout", {CellSize=UDim2.fromOffset(120, 72), CellPadding=UDim2.fromOffset(8,8), SortOrder=Enum.SortOrder.LayoutOrder, Parent=statGrid})
    local function makeStat(name, getter, order)
        local s = mk("Frame", {Size=UDim2.fromOffset(120,72), LayoutOrder=order, Parent=statGrid})
        bind(s, "BackgroundColor3", "Elevated") s.BackgroundTransparency = 0.2 round(s, 10)
        local stroke = outline(s, "Stroke", 1, 0.4)
        local lbl = tx("TextLabel", {Text=name, TextSize=11, Position=UDim2.fromOffset(12,8), Size=UDim2.new(1,-24,0,14), ZIndex=16, Parent=s}, 2, "Sub")
        local val = tx("TextLabel", {Text=getter(), TextSize=20, Font=Fonts[currentFont][3], Position=UDim2.fromOffset(12,28), Size=UDim2.new(1,-24,0,26), ZIndex=16, Parent=s}, 3)
        task.spawn(function() while s.Parent do task.wait(0.5) if not s.Parent then break end val.Text = getter() end end)
    end
    makeStat("FPS", function() return tostring(Metrics.fps) end, 1)
    makeStat("Ping", function() return Metrics.ping.."ms" end, 2)
    makeStat("Memory", function() return Metrics.mem.."MB" end, 3)
    makeStat("Players", function() return #Players:GetPlayers().."/"..Players.MaxPlayers end, 4)

    Tab:AddSection({Name="Appearance"})
    local themeNames = Cactus:GetThemes()
    api:AddDropdown({Name="Theme", Options=themeNames, Default=themeName, Callback=function(v) Cactus:SetTheme(v) end, Searchable=true})
    api:AddToggle({Name="Rainbow Accent", Default=false, Callback=function(on) Cactus:SetRainbow(on) end})

    Tab:AddSection({Name="Quick Actions"})
    api:AddButton({Name="Copy Config", Icon="save", Callback=function()
        if setclipboard then pcall(setclipboard, Cactus:ExportConfig and Cactus:ExportConfig() or "")
            Cactus:MakeNotification({Name="Copied", Content="Config copied to clipboard", Type="Success"}) end
    end})
    api:AddButton({Name="Refresh UI", Icon="refresh", Callback=function() refreshTheme(true) end})
    api:AddButton({Name="Clear Notifications", Icon="trash", Callback=function() Cactus:ClearNotifications() end})
    api:AddButton({Name="Rebuild Home", Icon="home", Callback=function()
        Cactus:MakeNotification({Name="Info", Content="Home rebuilt", Type="Info"})
    end})
end

function Cactus:MakeWindow(cfg)
    cfg = cfg or {}
    local title = tostring(cfg.Name or "CactusLib")
    local subtitle = cfg.Subtitle ~= nil and tostring(cfg.Subtitle) or ""
    local mobile = Cactus.IsMobile
    local baseW = tonumber(cfg.Width) or (mobile and 540 or 700)
    local baseH = tonumber(cfg.Height) or (mobile and 380 or 480)
    local topH = mobile and 46 or 50
    local sideW = mobile and 160 or 200

    Cactus.Folder = tostring(cfg.ConfigFolder or Cactus.Folder)
    Cactus.ShowLauncher = cfg.ShowLauncher ~= false
    Cactus.ShowResize = cfg.ShowResize ~= false
    Cactus.ShowSearch = cfg.ShowSearch ~= false
    Cactus.ShowMinimize = cfg.ShowMinimize ~= false
    Cactus.ShowClose = cfg.ShowClose ~= false
    if cfg.Theme and Themes[cfg.Theme] then setTheme(cfg.Theme, false) end
    if cfg.Font and Fonts[cfg.Font] then setFont(cfg.Font) end
    if cfg.Accent then setAccent(cfg.Accent, cfg.Accent2) end
    Hud.title = title

    local Window = {Tabs={}, Name=title, Hidden=true, Minimized=false, Selected=nil, Cfg=cfg, SearchItems={}}
    Cactus.Windows[#Cactus.Windows + 1] = Window

    local toggleKey = cfg.ToggleKey or Enum.KeyCode.RightShift
    Window.ToggleKey = toggleKey

    -- Shell = main window visual + resizable + draggable
    local shell = mk("CanvasGroup", {Name="Shell", AnchorPoint=Vector2.new(0.5,0.5), Position=UDim2.fromScale(0.5,0.5),
        Size=UDim2.fromOffset(baseW, baseH), BackgroundColor3=Pal.WindowBg, BackgroundTransparency=0.12,
        GroupTransparency=1, Visible=false, ZIndex=10, Parent=Root})
    round(shell, 16) outline(shell, "Stroke", 1.2, 0.3)
    local uiScale = mk("UIScale", {Scale=0.9, Parent=shell})
    Window.Shell, Window.UIScale = shell, uiScale

    -- Glass overlay (subtle gradient)
    local glassGrad = mk("UIGradient", {Rotation=135, Parent=shell})
    bind(glassGrad, "Color", "Glass", function(_, p)
        return ColorSequence.new({ColorSequenceKeypoint.new(0, p.Glass), ColorSequenceKeypoint.new(1, p.WindowBg)})
    end)
    glassGrad.Transparency = NumberSequence.new({NumberSequenceKeypoint.new(0, 0.4), NumberSequenceKeypoint.new(1, 0.85)})

    -- Content clip
    local winClip = mk("Frame", {Size=UDim2.fromScale(1,1), BackgroundTransparency=1, ClipsDescendants=true, ZIndex=20, Parent=shell})
    round(winClip, 16)

    -- Header
    local header = mk("Frame", {Name="Header", Size=UDim2.new(1,0,0,topH), BackgroundTransparency=1, ZIndex=22, Parent=winClip})
    local grabStrip = mk("TextButton", {Name="GrabStrip", Size=UDim2.fromScale(1,1), BackgroundTransparency=1, ZIndex=21, Parent=header})

    tx("TextLabel", {Text=title, TextSize=14, Font=Fonts[currentFont][3], Position=UDim2.fromOffset(20,0),
        Size=UDim2.new(1,-140,1,0), TextXAlignment=Enum.TextXAlignment.Left, ZIndex=23, Parent=header}, 3)

    -- Buttons
    local closeBtn = mk("TextButton", {Name="Close", AnchorPoint=Vector2.new(1,0.5), Position=UDim2.new(1,-16,0.5,0),
        Size=UDim2.fromOffset(28,28), BackgroundTransparency=1, ZIndex=31, Parent=header})
    round(closeBtn, 8)
    local closeIco = makeIcon(closeBtn, "x", 16, "Sub", {AnchorPoint=Vector2.new(0.5,0.5), Position=UDim2.fromScale(0.5,0.5), ZIndex=32})
    closeIco.Image.ZIndex = 32 closeIco.Glyph.ZIndex = 32
    closeBtn.MouseEnter:Connect(function() play(closeBtn, 0.15, {BackgroundTransparency=0.85, BackgroundColor3=Status.Error}) closeIco.Color(Color3.new(1,1,1)) end)
    closeBtn.MouseLeave:Connect(function() play(closeBtn, 0.2, {BackgroundTransparency=1}) closeIco.Color(Pal.Sub) end)

    local minBtn = mk("TextButton", {Name="Minimize", AnchorPoint=Vector2.new(1,0.5), Position=UDim2.new(1,-50,0.5,0),
        Size=UDim2.fromOffset(28,28), BackgroundTransparency=1, ZIndex=31, Parent=header})
    round(minBtn, 8)
    local minIco = makeIcon(minBtn, "minus", 16, "Sub", {AnchorPoint=Vector2.new(0.5,0.5), Position=UDim2.fromScale(0.5,0.5), ZIndex=32})
    minIco.Image.ZIndex = 32 minIco.Glyph.ZIndex = 32
    minBtn.MouseEnter:Connect(function() play(minBtn, 0.15, {BackgroundTransparency=0.85, BackgroundColor3=Pal.Elevated}) minIco.Color(Pal.Text) end)
    minBtn.MouseLeave:Connect(function() play(minBtn, 0.2, {BackgroundTransparency=1}) minIco.Color(Pal.Sub) end)

    -- Sidebar
    local sidebar = mk("Frame", {Name="Sidebar", Position=UDim2.fromOffset(0,topH), Size=UDim2.new(0,sideW,1,-topH),
        BackgroundTransparency=1, ZIndex=21, Parent=winClip})
    local sideBg = mk("Frame", {Size=UDim2.fromScale(1,1), BackgroundTransparency=0.6, ZIndex=21, Parent=sidebar})
    bind(sideBg, "BackgroundColor3", "Sidebar")

    -- Search
    local searchBox = mk("Frame", {Position=UDim2.fromOffset(12,12), Size=UDim2.new(1,-24,0,34), BackgroundTransparency=0.4, ZIndex=22, Parent=sidebar})
    bind(searchBox, "BackgroundColor3", "Bg") round(searchBox, 10)
    local searchStroke = outline(searchBox, "Stroke", 1, 0.6)
    makeIcon(searchBox, "search", 14, "Sub", {AnchorPoint=Vector2.new(0,0.5), Position=UDim2.new(0,10,0.5,0), ZIndex=23})
    local sText = tx("TextBox", {PlaceholderText="Search anything", Position=UDim2.fromOffset(32,0),
        Size=UDim2.new(1,-42,1,0), TextSize=13, TextXAlignment=Enum.TextXAlignment.Left, ZIndex=23, Parent=searchBox}, 1, "Sub")
    sText.ClearTextOnFocus = false
    sText.Focused:Connect(function() play(searchStroke, 0.2, {Transparency = 0.1}) end)
    sText.FocusLost:Connect(function() play(searchStroke, 0.2, {Transparency = 0.6}) end)

    -- Tab list
    local tabScroll = mk("ScrollingFrame", {Name="TabScroll", Position=UDim2.fromOffset(10,58),
        Size=UDim2.new(1,-20,1,-128), BackgroundTransparency=1, ScrollBarThickness=0,
        CanvasSize=UDim2.new(), AutomaticCanvasSize=Enum.AutomaticSize.Y,
        ScrollingDirection=Enum.ScrollingDirection.Y, ZIndex=22, Parent=sidebar})
    stack(tabScroll, 4)

    -- Player pill (lighter, less blurred feel)
    local playerPill = mk("TextButton", {Name="PlayerInfo", Size=UDim2.new(1,-16,0,52),
        Position=UDim2.new(0,8,1,-60), Parent=sidebar, ZIndex=15})
    bind(playerPill, "BackgroundColor3", "Elevated") playerPill.BackgroundTransparency = 0.05
    local pillStroke = outline(playerPill, "Stroke", 1.2, 0.4)
    round(playerPill, 14)
    local pillAvatar = mk("ImageLabel", {AnchorPoint=Vector2.new(0,0.5), Position=UDim2.new(0,10,0.5,0),
        Size=UDim2.fromOffset(36,36), ZIndex=16, Parent=playerPill})
    bind(pillAvatar, "BackgroundColor3", "Surface") round(pillAvatar, 10)
    task.spawn(function() local ok, img = pcall(function() return Players:GetUserThumbnailAsync(LocalPlayer.UserId, Enum.ThumbnailType.HeadShot, Enum.ThumbnailSize.Size150x150) end) if ok and img and pillAvatar.Parent then pillAvatar.Image = img end end)
    tx("TextLabel", {Text=LocalPlayer.DisplayName, TextSize=12, Font=Fonts[currentFont][3],
        Position=UDim2.fromOffset(54,9), Size=UDim2.new(1,-64,0,16), TextXAlignment=Enum.TextXAlignment.Left,
        TextTruncate=Enum.TextTruncate.AtEnd, ZIndex=16, Parent=playerPill}, 3)
    tx("TextLabel", {Text="@"..LocalPlayer.Name, TextSize=10, Position=UDim2.fromOffset(54,25),
        Size=UDim2.new(1,-64,0,14), TextXAlignment=Enum.TextXAlignment.Left,
        TextTruncate=Enum.TextTruncate.AtEnd, ZIndex=16, Parent=playerPill}, 1, "Sub")
    playerPill.MouseEnter:Connect(function() play(pillStroke, 0.18, {Transparency = 0.05}) end)
    playerPill.MouseLeave:Connect(function() play(pillStroke, 0.25, {Transparency = 0.4}) end)

    -- Content area
    local contentWrap = mk("Frame", {Name="ContentWrap", Position=UDim2.fromOffset(sideW, topH),
        Size=UDim2.new(1,-sideW,1,-topH), BackgroundTransparency=1, ClipsDescendants=true, ZIndex=21, Parent=winClip})
    local content = mk("Frame", {Name="Content", Size=UDim2.fromScale(1,1), BackgroundTransparency=1, ClipsDescendants=true, ZIndex=22, Parent=contentWrap})
    Window.Content = content

    -- Drag bar (below window)
    local dragBar = mk("TextButton", {Name="DragBar", AnchorPoint=Vector2.new(0.5,0), Position=UDim2.new(0.5,0,1,10),
        Size=UDim2.fromOffset(70,6), BackgroundTransparency=0.5, ZIndex=5, Parent=shell})
    bind(dragBar, "BackgroundColor3", "Accent")
    round(dragBar, 3)
    dragBar.MouseEnter:Connect(function() play(dragBar, 0.2, {BackgroundTransparency = 0.15}) play(dragBar, 0.2, {Size = UDim2.fromOffset(90, 6)}) end)
    dragBar.MouseLeave:Connect(function() play(dragBar, 0.3, {BackgroundTransparency = 0.5}) play(dragBar, 0.3, {Size = UDim2.fromOffset(70, 6)}) end)

    -- Resize grip at corner
    local resizeGrip = mk("TextButton", {Name="ResizeGrip", AnchorPoint=Vector2.new(1,1),
        Position=UDim2.new(1,3,1,3), Size=UDim2.fromOffset(24,24), BackgroundTransparency=0.3, ZIndex=60, Parent=shell})
    bind(resizeGrip, "BackgroundColor3", "Accent")
    round(resizeGrip, 12)
    local resizeLines = mk("Frame", {Size=UDim2.fromOffset(10,10), AnchorPoint=Vector2.new(0.5,0.5),
        Position=UDim2.fromScale(0.5,0.5), BackgroundTransparency=1, Parent=resizeGrip})
    local l1 = mk("Frame", {Size=UDim2.fromOffset(8,2), Position=UDim2.fromOffset(0,0), BackgroundColor3=Color3.new(1,1,1), Parent=resizeLines})
    local l2 = mk("Frame", {Size=UDim2.fromOffset(2,8), Position=UDim2.fromOffset(0,0), BackgroundColor3=Color3.new(1,1,1), Parent=resizeLines})
    round(l1, 1) round(l2, 1)
    resizeGrip.MouseEnter:Connect(function() play(resizeGrip, 0.2, {BackgroundTransparency = 0.1}) end)
    resizeGrip.MouseLeave:Connect(function() play(resizeGrip, 0.3, {BackgroundTransparency = 0.3}) end)

    -- Resize logic
    local resizing = false local resizeStart, startSize = nil, nil
    resizeGrip.InputBegan:Connect(function(input) if not isPointer(input) then return end
        if Window.Hidden then return end
        resizing = true resizeStart = v2(input) startSize = shell.AbsoluteSize / uiScale.Scale
    end)
    keep(UserInputService.InputChanged:Connect(function(input)
        if not resizing then return end
        local isMouse = input.UserInputType == Enum.UserInputType.MouseMovement and UserInputService:IsMouseButtonPressed(Enum.UserInputType.MouseButton1)
        local isTouch = input.UserInputType == Enum.UserInputType.Touch
        if not isMouse and not isTouch then return end
        local d = v2(input) - resizeStart
        local sc = math.max(uiScale.Scale, 0.01)
        local newW = math.max(300, startSize.X + d.X / sc)
        local newH = math.max(220, startSize.Y + d.Y / sc)
        shell.Size = UDim2.fromOffset(math.floor(newW), math.floor(newH))
    end))
    keep(UserInputService.InputEnded:Connect(function(input)
        if not resizing then return end
        if input.UserInputType ~= Enum.UserInputType.MouseButton1 and input.UserInputType ~= Enum.UserInputType.Touch then return end
        resizing = false
    end))

    -- Launcher
    local launcher = mk("TextButton", {Name="Launcher", AnchorPoint=Vector2.new(0.5,0), Position=UDim2.new(0.5,0,0,16),
        Size=UDim2.fromOffset(220,56), BackgroundColor3=Pal.Surface, BackgroundTransparency=0.06, Visible=false, ZIndex=250, Parent=Root})
    round(launcher, 16)
    local launcherStroke = outline(launcher, "Stroke", 1.4, 0.3)
    local accentBar = mk("Frame", {Size=UDim2.new(1,-24,0,2), Position=UDim2.fromOffset(12,0), BackgroundTransparency=0.2, Parent=launcher})
    bind(accentBar, "BackgroundColor3", "Accent")
    round(accentBar, 1)
    accentGradient(accentBar)
    local launcherIco = makeIcon(launcher, "cactus", 24, "Accent", {AnchorPoint=Vector2.new(0,0.5), Position=UDim2.new(0,18,0.5,0)})
    launcherIco.Image.ZIndex = 251 launcherIco.Glyph.ZIndex = 251
    local launcherTitle = tx("TextLabel", {Text=title, TextSize=15, Font=Fonts[currentFont][3],
        Position=UDim2.fromOffset(50,10), Size=UDim2.new(1,-64,0,20), ZIndex=251, Parent=launcher}, 3)
    local launcherSub = tx("TextLabel", {Text="Tap to open", TextSize=11,
        Position=UDim2.fromOffset(50,28), Size=UDim2.new(1,-64,0,16), ZIndex=251, Parent=launcher}, 1, "Sub")
    local launcherScale = mk("UIScale", {Scale=0, Parent=launcher})
    Window.Launcher = launcher

    local function showLauncher(on)
        if on then
            launcher.BackgroundTransparency = 0.06 launcherStroke.Transparency = 0.3
            launcherTitle.TextTransparency = 0 launcherSub.TextTransparency = 0
            launcherIco.Image.ImageTransparency = 0 launcherIco.Glyph.TextTransparency = 0
            launcher.Visible = true launcherScale.Scale = 0.2
            play(launcherScale, 0.5, {Scale = 1}, Enum.EasingStyle.Back, Enum.EasingDirection.Out)
        else
            local tw = play(launcherScale, 0.25, {Scale = 0}, Enum.EasingStyle.Quint, Enum.EasingDirection.In)
            after(tw, function() launcher.Visible = false end)
        end
    end

    -- Draggable launcher with bounce
    makeDraggable({launcher}, launcher, {
        smoothing = 26,
        clamp = function(p) local v, s = viewport(), launcher.AbsoluteSize
            return Vector2.new(math.clamp(p.X, 8, v.X - s.X - 8), math.clamp(p.Y, 8, v.Y - s.Y - 8)) end,
        onBump = function(axis, dir) play(launcher, 0.12, {BackgroundColor3 = Pal.Accent}) task.delay(0.15, function() play(launcher, 0.25, {BackgroundColor3 = Pal.Surface}) end) end,
    })
    launcher.InputEnded:Connect(function(input) if isPointer(input) then show(true) end end)

    -- Scale to fit
    local function fitScale()
        local v = viewport()
        local s = shell.Size
        local w = s.X.Offset > 0 and s.X.Offset or baseW
        local h = s.Y.Offset > 0 and s.Y.Offset or baseH
        local fit = math.min((v.X - 40) / w, (v.Y - 40) / h, 1)
        return math.max(fit, 0.55)
    end
    local function applyScale(animated)
        local ns = fitScale()
        currentScale = ns
        if animated then play(uiScale, 0.3, {Scale = ns}) else uiScale.Scale = ns end
    end

    local show, hide
    local closeToken = 0
    show = function(fromMorph)
        Window.Hidden = false Window.Minimized = false
        applyScale(false)
        shell.Position = UDim2.fromScale(0.5, 0.5)
        closeToken = closeToken + 1
        shell.Visible = true
        if fromMorph then
            play(launcherScale, 0.3, {Scale = 0.15})
            shell.GroupTransparency = 1 uiScale.Scale = currentScale * 0.82
            play(uiScale, 0.5, {Scale = currentScale}, Enum.EasingStyle.Back)
            fadeGroup(shell, 0.3, 0)
            task.delay(0.35, function() launcher.Visible = false end)
        else
            shell.GroupTransparency = 1 uiScale.Scale = currentScale * 0.85
            play(uiScale, 0.5, {Scale = currentScale}, Enum.EasingStyle.Elastic)
            fadeGroup(shell, 0.3, 0)
            if Cactus.ShowLauncher then showLauncher(false) end
        end
        play(CactusBlur, 0.5, {Size = 10})
    end
    hide = function(toMorph)
        Window.Hidden = true
        Popup.close(true)
        closeToken = closeToken + 1
        local mine = closeToken
        if toMorph and Cactus.ShowLauncher then
            fadeGroup(shell, 0.3, 1, Enum.EasingStyle.Quart, Enum.EasingDirection.In)
            play(uiScale, 0.3, {Scale = currentScale * 0.82}, Enum.EasingStyle.Quart, Enum.EasingDirection.In)
            task.delay(0.32, function()
                if mine ~= closeToken then return end
                shell.Visible = false restoreGroup(shell)
                showLauncher(true)
            end)
        else
            local tw = play(uiScale, 0.22, {Scale = currentScale * 0.9}, Enum.EasingStyle.Quint, Enum.EasingDirection.In)
            fadeGroup(shell, 0.22, 1, Enum.EasingStyle.Quint, Enum.EasingDirection.In)
            after(tw, function() if Window.Hidden and mine == closeToken then shell.Visible = false end end)
        end
        play(CactusBlur, 0.35, {Size = 0})
    end

    Window.Show = function() show(false) end
    Window.Hide = function() hide(true) end
    function Window:Toggle() if Window.Hidden then show(true) else hide(true) end end

    -- Close button with confirmation
    closeBtn.Activated:Connect(function()
        Cactus:Dialog({
            Title = "Close CactusLib?",
            Content = "Are you sure you want to close the script? The UI will be destroyed.",
            Buttons = {
                {Name = "Cancel"},
                {Name = "Close", Primary = true, Danger = true, Callback = function() Cactus:Destroy() end},
            },
        })
    end)
    minBtn.Activated:Connect(function() hide(true) end)

    -- Toggle key
    keep(UserInputService.InputBegan:Connect(function(input, gpe)
        if gpe or activeBindCapture then return end
        local k = Window.ToggleKey
        if not k then return end
        local hit = (k.EnumType == Enum.KeyCode and input.KeyCode == k) or (k.EnumType == Enum.UserInputType and input.UserInputType == k)
        if hit then Window:Toggle() end
    end))

    -- Draggable (header + drag bar)
    makeDraggable({grabStrip, dragBar}, shell, {
        smoothing = 28,
        clamp = function(topLeft) local v = viewport() local s = shell.AbsoluteSize
            return Vector2.new(math.clamp(topLeft.X, 4, math.max(4, v.X - s.X - 4)),
                math.clamp(topLeft.Y, 4, math.max(4, v.Y - s.Y - 4))) end,
    })

    -- Show/hide controls based on config
    if not Cactus.ShowLauncher then launcher.Visible = false end
    if not Cactus.ShowResize then resizeGrip.Visible = false end
    if not Cactus.ShowMinimize then minBtn.Visible = false end
    if not Cactus.ShowClose then closeBtn.Visible = false end
    if not Cactus.ShowSearch then searchBox.Visible = false end

    -- Search functionality
    if Cactus.ShowSearch then
        keep(sText:GetPropertyChangedSignal("Text"):Connect(function()
            local q = sText.Text:lower()
            for _, tab in ipairs(Window.Tabs) do
                local tabMatch = q == "" or tab.Name:lower():find(q, 1, true) ~= nil
                local anyChildMatch = false
                if q ~= "" then
                    for _, item in ipairs(Window.SearchItems) do
                        if item.Tab == tab then
                            local elMatch = item.Name:lower():find(q, 1, true) ~= nil
                            item.Frame.Visible = elMatch
                            if elMatch then anyChildMatch = true end
                        end
                    end
                else
                    for _, item in ipairs(Window.SearchItems) do item.Frame.Visible = true end
                end
                tab.Button.Visible = tabMatch or anyChildMatch or q == ""
            end
        end))
    end

    -- Attach pending
    if Hooks.attach then Hooks.attach(Window)
    else Hooks._pending = Hooks._pending or {} Hooks._pending[#Hooks._pending + 1] = Window end

    return Window
end

-- =========================================================
-- ELEMENT FACTORY
-- =========================================================
local TabImpl = {}

function TabImpl.make(Window, tcfg)
    tcfg = tcfg or {}
    local name = tostring(tcfg.Name or "Tab")
    local pendingBuilder = type(tcfg.Builder) == "function" and tcfg.Builder or nil
    local tabBuilt = false
    local Tab = {Name=name, Sections={}, Window=Window}
    local index = #Window.Tabs + 1
    Tab.Index = index
    local P = Window

    local btn = mk("TextButton", {Name="Tab_"..name, Size=UDim2.new(1,0,0,38),
        BackgroundTransparency=1, LayoutOrder=index, ZIndex=17, Parent=Window.Shell:FindFirstChild("TabScroll") or (function()
            -- fallback: find tabScroll
            for _, d in ipairs(Window.Shell:GetDescendants()) do if d.Name == "TabScroll" then return d end end
        end)()})
    if not btn.Parent then
        -- retry
        for _, d in ipairs(Window.Shell:GetDescendants()) do
            if d.Name == "TabScroll" then btn.Parent = d break end
        end
    end
    round(btn, 19)
    Tab.Button = btn
    local ico = makeIcon(btn, tcfg.Icon or "chevron-right", 16, "Sub",
        {AnchorPoint=Vector2.new(0,0.5), Position=UDim2.new(0,12,0.5,0), ZIndex=18})
    ico.Image.ZIndex = 18 ico.Glyph.ZIndex = 18
    Tab.IconObj = ico
    local tabLabel = tx("TextLabel", {Text=name, TextSize=13, Position=UDim2.new(0,36,0,0),
        Size=UDim2.new(1,-44,1,0), TextXAlignment=Enum.TextXAlignment.Left, ZIndex=18, Parent=btn}, 2)
    Tab.Label = tabLabel

    local contentParent = nil
    for _, d in ipairs(Window.Shell:GetDescendants()) do if d.Name == "Content" then contentParent = d break end end
    if not contentParent then contentParent = Window.Content end

    local page = mk("CanvasGroup", {Name="Page_"..name, Size=UDim2.fromScale(1,1), BackgroundTransparency=1,
        GroupTransparency=1, Visible=false, ZIndex=23, Parent=contentParent})
    local scroll = mk("ScrollingFrame", {Name="Scroll", Size=UDim2.fromScale(1,1), BackgroundTransparency=1,
        ScrollBarThickness=4, ScrollBarImageTransparency=0.35, CanvasSize=UDim2.new(),
        AutomaticCanvasSize=Enum.AutomaticSize.Y, ScrollingDirection=Enum.ScrollingDirection.Y,
        ElasticBehavior=Enum.ElasticBehavior.Never, ZIndex=23, Parent=page})
    bind(scroll, "ScrollBarImageColor3", "Stroke")
    inset(scroll, 18, 18, 18, 18) stack(scroll, 12)
    Tab.Page, Tab.Scroll = page, scroll

    btn.MouseEnter:Connect(function()
        if Window.Selected ~= Tab then
            play(btn, 0.15, {BackgroundTransparency = 0.85})
            ico.Color(Pal.Text)
            tabLabel.TextColor3 = Pal.Text
        end
    end)
    btn.MouseLeave:Connect(function()
        if Window.Selected ~= Tab then
            play(btn, 0.2, {BackgroundTransparency = 1})
            ico.Color(Pal.Sub)
            tabLabel.TextColor3 = Pal.Sub
        end
    end)
    btn.InputBegan:Connect(function(i) if isPointer(i) then TabImpl.select(Window, Tab) end end)

    if index == 1 then task.defer(function() task.wait(0.05) TabImpl.select(Window, Tab, true) end) end

    -- Factory
    local E = {}
    local mobile = Cactus.IsMobile

    local function registerSearch(label, frame) Window.SearchItems[#Window.SearchItems + 1] = {Name = label, Frame = frame, Tab = Tab} end

    local function makeCard(height, order)
        local c = mk("Frame", {Size=UDim2.new(1,0,0,height or 44), BackgroundTransparency=0.15,
            LayoutOrder=order or 0, ZIndex=16, Parent=scroll})
        bind(c, "BackgroundColor3", "Surface")
        round(c, 12)
        local st = outline(c, "Stroke", 1.2, 0.4)
        return c, st
    end

    local function addName(c, label, size)
        return tx("TextLabel", {Text=label, TextSize=13, Position=UDim2.fromOffset(16,0),
            Size=size or UDim2.new(0.55,0,1,0), TextTruncate=Enum.TextTruncate.AtEnd, ZIndex=16, Parent=c}, 2)
    end

    local function decorateFlag(o, c, label)
        registerFlag(o.Flag, {
            get = function() return o.Get and o:Get() or o.Value end,
            set = function(v) if o.Set then o:Set(v, true) else o.Value = v end end,
            save = o.Flag and true or false,
        })
        registerSearch(label, c)
    end

    local function fireCallback(c, label, cb, ...)
        local ok, err = pcall(cb or function() end, ...)
        if not ok then
            Cactus:MakeNotification({Name = label, Content = tostring(err), Type = "Error", Time = 4})
        end
    end

    function E:AddButton(o)
        o = o or {}
        local label = tostring(o.Name or "Button")
        local c = makeCard(mobile and 52 or 44)
        local txt = addName(c, label, UDim2.new(0.7,0,1,0))
        if o.Icon then
            local ic = makeIcon(c, o.Icon, 16, "Accent", {AnchorPoint=Vector2.new(1,0.5), Position=UDim2.new(1,-16,0.5,0), ZIndex=17})
            ic.Image.ZIndex = 17 ic.Glyph.ZIndex = 17
        end
        local btn = mk("TextButton", {Size=UDim2.fromScale(1,1), BackgroundTransparency=1, ZIndex=18, Parent=c})
        btn.MouseEnter:Connect(function() play(c, 0.2, {BackgroundTransparency = 0}) txt.TextColor3 = Pal.Accent end)
        btn.MouseLeave:Connect(function() play(c, 0.25, {BackgroundTransparency = 0.15}) txt.TextColor3 = Pal.Text end)
        btn.Activated:Connect(function() fireCallback(c, label, o.Callback) end)
        local obj = {Frame = c}
        function obj:SetName(n) txt.Text = tostring(n) end
        registerSearch(label, c)
        return obj
    end

    function E:AddToggle(o)
        o = o or {}
        local label = tostring(o.Name or "Toggle")
        local c = makeCard(mobile and 52 or 44)
        local nm = addName(c, label, UDim2.new(1,-80,1,0))
        nm.Position = UDim2.fromOffset(16, 0)
        local pillBg = mk("Frame", {AnchorPoint=Vector2.new(1,0.5), Position=UDim2.new(1,-14,0.5,0),
            Size=UDim2.fromOffset(40,22), BackgroundTransparency=0, ZIndex=16, Parent=c})
        bind(pillBg, "BackgroundColor3", "Elevated")
        round(pillBg, 11)
        local pillKnob = mk("Frame", {AnchorPoint=Vector2.new(0,0.5), Position=UDim2.new(0,2,0.5,0),
            Size=UDim2.fromOffset(18,18), BackgroundColor3=Color3.new(1,1,1), ZIndex=17, Parent=pillBg})
        round(pillKnob, 9)
        local obj = {Value = o.Default and true or false}
        local knobSlot
        local function draw(animated)
            local target = obj.Value
            if animated then
                play(pillBg, 0.25, {BackgroundColor3 = target and Pal.Accent or Pal.Elevated}, Enum.EasingStyle.Quint)
                play(pillKnob, 0.25, {Position = target and UDim2.new(1,-20,0.5,0) or UDim2.new(0,2,0.5,0)}, Enum.EasingStyle.Back)
            else
                pillBg.BackgroundColor3 = target and Pal.Accent or Pal.Elevated
                pillKnob.Position = target and UDim2.new(1,-20,0.5,0) or UDim2.new(0,2,0.5,0)
            end
        end
        function obj:Set(v, silent)
            v = v and true or false
            if obj.Value == v then return end
            obj.Value = v
            draw(true)
            if not silent then fireCallback(c, label, o.Callback, v) queueSave() end
        end
        function obj:Get() return obj.Value end
        local btn = mk("TextButton", {Size=UDim2.fromScale(1,1), BackgroundTransparency=1, ZIndex=18, Parent=c})
        btn.Activated:Connect(function() obj:Set(not obj.Value) end)
        decorateFlag(o, c, label)
        obj.Flag = o.Flag
        obj.Value = o.Default and true or false
        draw(false)
        return obj
    end

    function E:AddSlider(o)
        o = o or {}
        local label = tostring(o.Name or "Slider")
        local min, max = tonumber(o.Min) or 0, tonumber(o.Max) or 100
        if max <= min then max = min + 1 end
        local step = tonumber(o.Increment) or 1
        local suffix = o.ValueName or ""
        local c = makeCard(mobile and 68 or 62)
        addName(c, label, UDim2.new(0.55,0,0,22)).Position = UDim2.fromOffset(16, 10)
        local valBox = tx("TextLabel", {AnchorPoint=Vector2.new(1,0), Position=UDim2.new(1,-16,0,10),
            Size=UDim2.new(0.45,0,0,22), TextSize=12, TextXAlignment=Enum.TextXAlignment.Right, ZIndex=16, Parent=c}, 3, "Text")
        local rail = mk("TextButton", {Position=UDim2.new(0,16,1,-22), Size=UDim2.new(1,-32,0,mobile and 14 or 10),
            BackgroundTransparency=0, ZIndex=16, Parent=c})
        bind(rail, "BackgroundColor3", "Elevated")
        round(rail, 7)
        local fillBar = mk("Frame", {Size=UDim2.new(0,0,1,0), BackgroundColor3=Pal.Accent, ZIndex=17, Parent=rail})
        bind(fillBar, "BackgroundColor3", "Accent")
        round(fillBar, 7)
        local knob = mk("Frame", {AnchorPoint=Vector2.new(0.5,0.5), Position=UDim2.new(0,0,0.5,0),
            Size=UDim2.fromOffset(mobile and 18 or 14, mobile and 18 or 14), BackgroundColor3=Color3.new(1,1,1), ZIndex=19, Parent=rail})
        round(knob, 9)
        local obj = {Value = math.clamp(tonumber(o.Default) or min, min, max)}
        local function fracOf(v) return math.clamp((v - min) / (max - min), 0, 1) end
        local function draw(frac)
            fillBar.Size = UDim2.new(frac, 0, 1, 0)
            knob.Position = UDim2.new(frac, 0, 0.5, 0)
        end
        local function fmt(v)
            local s
            if step < 1 then s = string.format("%.2f", v) else s = tostring(math.floor(v + 0.5)) end
            if suffix ~= "" then return s.." "..suffix end
            return s
        end
        local function commit(v, silent)
            v = math.clamp(min + math.floor((v - min) / step + 0.5) * step, min, max)
            if v == obj.Value and silent then return end
            obj.Value = v
            draw(fracOf(v))
            valBox.Text = fmt(v)
            if not silent then fireCallback(c, label, o.Callback, v) queueSave() end
        end
        function obj:Set(v, silent) commit(tonumber(v) or min, silent) end
        function obj:Get() return obj.Value end
        local dragging = false
        local function fromX(x) local rel = (x - rail.AbsolutePosition.X) / math.max(rail.AbsoluteSize.X, 1) commit(min + (max - min) * math.clamp(rel, 0, 1)) end
        rail.InputBegan:Connect(function(input) if not isPointer(input) then return end
            dragging = true fromX(input.Position.X) play(knob, 0.15, {Size = UDim2.fromOffset(mobile and 22 or 18, mobile and 22 or 18)}) end)
        keep(UserInputService.InputChanged:Connect(function(input)
            if not dragging then return end
            local isMouse = input.UserInputType == Enum.UserInputType.MouseMovement and UserInputService:IsMouseButtonPressed(Enum.UserInputType.MouseButton1)
            if not isMouse and input.UserInputType ~= Enum.UserInputType.Touch then return end
            fromX(input.Position.X)
        end))
        keep(UserInputService.InputEnded:Connect(function(input)
            if not dragging then return end
            if input.UserInputType ~= Enum.UserInputType.MouseButton1 and input.UserInputType ~= Enum.UserInputType.Touch then return end
            dragging = false play(knob, 0.25, {Size = UDim2.fromOffset(mobile and 18 or 14, mobile and 18 or 14)})
        end))
        obj.Flag = o.Flag
        valBox.Text = fmt(obj.Value)
        draw(fracOf(obj.Value))
        decorateFlag(o, c, label)
        return obj
    end

    function E:AddTextbox(o)
        o = o or {}
        local label = tostring(o.Name or "Textbox")
        local c = makeCard(mobile and 52 or 44)
        addName(c, label, UDim2.new(0.42,0,1,0))
        local box = tx("TextBox", {AnchorPoint=Vector2.new(1,0.5), Position=UDim2.new(1,-12,0.5,0),
            Size=UDim2.new(0.52,-6,0,mobile and 32 or 28), Text=tostring(o.Default or ""),
            PlaceholderText=o.Placeholder or "type here", TextSize=12, TextTruncate=Enum.TextTruncate.AtEnd,
            ZIndex=16, Parent=c}, 2)
        bind(box, "BackgroundColor3", "Elevated")
        box.BackgroundTransparency = 0.1
        round(box, 8) inset(box, 0, 10, 0, 10)
        local obj = {Value = box.Text}
        box.FocusLost:Connect(function()
            obj.Value = box.Text
            fireCallback(c, label, o.Callback, box.Text)
            queueSave()
            if o.TextDisappear then box.Text = "" end
        end)
        function obj:Set(v, silent) box.Text = tostring(v) obj.Value = box.Text if not silent then fireCallback(c, label, o.Callback, obj.Value) end end
        function obj:Get() return obj.Value end
        obj.Flag = o.Flag
        decorateFlag(o, c, label)
        return obj
    end

    function E:AddDivider()
        local d = mk("Frame", {Size=UDim2.new(1,0,0,1), BackgroundTransparency=0.7, LayoutOrder=0, Parent=scroll})
        bind(d, "BackgroundColor3", "Stroke")
        return d
    end

    function E:AddLabel(o)
        if type(o) == "string" then o = {Text = o} end
        o = o or {}
        local label = tx("TextLabel", {Text=tostring(o.Text or ""), TextSize=13, Size=UDim2.new(1,0,0,20),
            TextXAlignment=Enum.TextXAlignment.Left, TextWrapped=true, AutomaticSize=Enum.AutomaticSize.Y,
            LayoutOrder=0, Parent=scroll}, 1)
        local obj = {Frame = label}
        function obj:SetText(t) label.Text = tostring(t) end
        return obj
    end

    function E:AddParagraph(o)
        if type(o) == "string" then o = {Title = "Info", Text = o} end
        o = o or {}
        local c = makeCard(mobile and 70 or 60)
        local title = tx("TextLabel", {Text=tostring(o.Title or "Info"), TextSize=13, Font=Fonts[currentFont][3],
            Position=UDim2.fromOffset(16,10), Size=UDim2.new(1,-32,0,18), ZIndex=16, Parent=c}, 3)
        local body = tx("TextLabel", {Text=tostring(o.Text or ""), TextSize=12, Position=UDim2.fromOffset(16,32),
            Size=UDim2.new(1,-32,0,0), AutomaticSize=Enum.AutomaticSize.Y, TextWrapped=true,
            TextXAlignment=Enum.TextXAlignment.Left, TextYAlignment=Enum.TextYAlignment.Top, ZIndex=16, Parent=c}, 1, "Sub")
        task.defer(function()
            local sz = TextService:GetTextSize(body.Text, 12, Fonts[currentFont][1], Vector2.new(c.AbsoluteSize.X - 32, 1000))
            c.Size = UDim2.new(1, 0, 0, 40 + sz.Y + 8)
        end)
        local obj = {Frame = c}
        function obj:SetText(t) body.Text = tostring(t) end
        registerSearch(o.Title or "", c)
        return obj
    end

    function E:AddBind(o)
        o = o or {}
        local label = tostring(o.Name or "Keybind")
        local c = makeCard(mobile and 52 or 44)
        addName(c, label, UDim2.new(1,-110,1,0))
        local chip = tx("TextButton", {AnchorPoint=Vector2.new(1,0.5), Position=UDim2.new(1,-14,0.5,0),
            Size=UDim2.fromOffset(56,26), TextSize=12, TextXAlignment=Enum.TextXAlignment.Center,
            ZIndex=16, Parent=c}, 3)
        bind(chip, "BackgroundColor3", "Elevated")
        chip.BackgroundTransparency = 0.1
        round(chip, 8)
        local obj = {Value = o.Default, Binding = false}
        local banned = {[Enum.KeyCode.Unknown] = true}
        local function refresh()
            local t = obj.Binding and "..." or (obj.Value and obj.Value.Name or "None")
            chip.Text = t
        end
        function obj:Set(k, silent)
            if typeof(k) == "string" then k = Enum.KeyCode[k] or Enum.UserInputType[k] or nil end
            obj.Value = k obj.Binding = false refresh()
            if not silent and type(o.OnChange) == "function" then pcall(o.OnChange, k) end
        end
        function obj:Get() return obj.Value end
        chip.InputBegan:Connect(function(input)
            if not isPointer(input) then return end
            if activeBindCapture and activeBindCapture ~= obj then activeBindCapture.Binding = false end
            activeBindCapture = obj obj.Binding = true refresh()
        end)
        keep(UserInputService.InputBegan:Connect(function(input, gpe)
            if obj.Binding then
                if input.UserInputType == Enum.UserInputType.Keyboard then
                    if input.KeyCode == Enum.KeyCode.Escape then obj:Set(nil) activeBindCapture = nil
                    elseif not banned[input.KeyCode] then obj:Set(input.KeyCode) activeBindCapture = nil end
                elseif input.UserInputType == Enum.UserInputType.MouseButton2 or input.UserInputType == Enum.UserInputType.MouseButton3 then
                    obj:Set(input.UserInputType) activeBindCapture = nil
                end
                return
            end
            if gpe or not obj.Value then return end
            if input.KeyCode == obj.Value or input.UserInputType == obj.Value then
                fireCallback(c, label, o.Callback, true)
            end
        end))
        obj.Flag = o.Flag
        refresh()
        decorateFlag(o, c, label)
        return obj
    end
    E.AddKeybind = E.AddBind

    function E:AddDropdown(o)
        o = o or {}
        local label = tostring(o.Name or "Dropdown")
        local options = o.Options or {}
        local searchable = o.Searchable
        if searchable == nil then searchable = #options > 6 end
        local c = makeCard(mobile and 52 or 44)
        local header = mk("TextButton", {Size=UDim2.new(1,0,0,mobile and 52 or 44), BackgroundTransparency=1, ZIndex=17, Parent=c})
        addName(header, label, UDim2.new(0.45,0,1,0))
        local valLbl = tx("TextLabel", {AnchorPoint=Vector2.new(1,0.5), Position=UDim2.new(1,-38,0.5,0),
            Size=UDim2.new(0.5,-46,1,0), TextXAlignment=Enum.TextXAlignment.Right,
            TextTruncate=Enum.TextTruncate.AtEnd, TextSize=12, ZIndex=17, Parent=header}, 3, "Sub")
        makeIcon(header, "chevron-down", 14, "Sub", {AnchorPoint=Vector2.new(1,0.5), Position=UDim2.new(1,-14,0.5,0), ZIndex=17})

        local listFrame = mk("CanvasGroup", {Name="List", Position=UDim2.fromOffset(8, mobile and 52 or 44),
            Size=UDim2.new(1,-16,0,0), BackgroundTransparency=1, ClipsDescendants=true, GroupTransparency=1,
            ZIndex=24, Parent=c})
        local listScroll = mk("ScrollingFrame", {Size=UDim2.new(1,0,1,0), BackgroundTransparency=1,
            ScrollBarThickness=3, ScrollBarImageTransparency=0.4, CanvasSize=UDim2.new(),
            AutomaticCanvasSize=Enum.AutomaticSize.Y, ScrollingDirection=Enum.ScrollingDirection.Y, ZIndex=24, Parent=listFrame})
        bind(listScroll, "ScrollBarImageColor3", "Accent")
        stack(listScroll, 2) inset(listScroll, 4, 4, 4, 4)

        -- Optional search inside
        local searchBox = nil
        if searchable then
            local sb = mk("Frame", {Size=UDim2.new(1,0,0,30), BackgroundTransparency=0.4, ZIndex=25, Parent=listScroll})
            bind(sb, "BackgroundColor3", "Bg")
            round(sb, 6)
            inset(sb, 0, 8, 0, 8)
            makeIcon(sb, "search", 12, "Sub", {AnchorPoint=Vector2.new(0,0.5), Position=UDim2.new(0,8,0.5,0), ZIndex=26})
            local st = tx("TextBox", {PlaceholderText="Search", Position=UDim2.fromOffset(26,0),
                Size=UDim2.new(1,-32,1,0), TextSize=12, TextXAlignment=Enum.TextXAlignment.Left, ZIndex=26, Parent=sb}, 1, "Sub")
            st.ClearTextOnFocus = false
            searchBox = st
        end

        local obj = {Options = options, Value = o.Default, IsOpen = false, Rows = {}, Filter = ""}
        local function selected(opt) return obj.Value == opt end
        local function summary() return obj.Value ~= nil and tostring(obj.Value) or "Select" end
        local function restyle()
            valLbl.Text = summary()
            for opt, r in pairs(obj.Rows) do
                if r.btn.Parent then
                    local on = selected(opt)
                    r.btn.BackgroundTransparency = on and 0.85 or 1
                    r.label.TextColor3 = on and Pal.Accent or Pal.Sub
                end
            end
        end
        local function rebuild()
            for _, r in pairs(obj.Rows) do r.btn:Destroy() end
            obj.Rows = {}
            local q = (obj.Filter or ""):lower()
            local order = searchBox and 1 or 0
            for i, opt in ipairs(obj.Options) do
                local optStr = tostring(opt)
                if q == "" or optStr:lower():find(q, 1, true) then
                    local b = mk("TextButton", {Size=UDim2.new(1,0,0,32), BackgroundColor3=Color3.new(1,1,1),
                        BackgroundTransparency=1, LayoutOrder=order + i, ZIndex=25, Parent=listScroll})
                    round(b, 6)
                    local l = tx("TextLabel", {Text=optStr, TextSize=12, Position=UDim2.fromOffset(10,0),
                        Size=UDim2.new(1,-20,1,0), TextTruncate=Enum.TextTruncate.AtEnd, ZIndex=26, Parent=b}, 2, "Sub")
                    b.MouseEnter:Connect(function() play(b, 0.15, {BackgroundTransparency = 0.9}) end)
                    b.MouseLeave:Connect(function() if not selected(opt) then play(b, 0.2, {BackgroundTransparency = 1}) end end)
                    b.Activated:Connect(function()
                        obj.Value = opt
                        restyle()
                        fireCallback(c, label, o.Callback, opt)
                        queueSave()
                        obj.IsOpen = false
                        refreshOpen()
                    end)
                    obj.Rows[opt] = {btn = b, label = l}
                end
            end
            restyle()
        end
        local function measureH()
            local visible = 0
            for _, r in pairs(obj.Rows) do if r.btn.Parent then visible = visible + 1 end end
            local searchH = searchBox and 34 or 0
            return math.min(visible * 32 + searchH + 8, 220)
        end
        local function refreshOpen()
            local targetH = obj.IsOpen and measureH() or 0
            local targetCardH = (mobile and 52 or 44) + targetH
            play(c, 0.28, {Size = UDim2.new(1,0,0,targetCardH)}, Enum.EasingStyle.Quart)
            play(listFrame, 0.26, {Size = UDim2.new(1,-16,0,targetH),
                GroupTransparency = obj.IsOpen and 0 or 1}, Enum.EasingStyle.Quart)
        end
        header.Activated:Connect(function()
            obj.IsOpen = not obj.IsOpen
            if searchBox then searchBox.Text = "" obj.Filter = "" end
            rebuild()
            refreshOpen()
        end)
        if searchBox then
            searchBox:GetPropertyChangedSignal("Text"):Connect(function()
                obj.Filter = searchBox.Text
                rebuild()
                if obj.IsOpen then refreshOpen() end
            end)
        end
        obj.Flag = o.Flag
        rebuild()
        decorateFlag(o, c, label)
        function obj:Set(v, silent) obj.Value = v restyle() if not silent then fireCallback(c, label, o.Callback, v) end end
        function obj:Get() return obj.Value end
        return obj
    end

    function E:AddMultiDropdown(o)
        o = o or {}
        local label = tostring(o.Name or "Multi Select")
        local options = o.Options or {}
        local c = makeCard(mobile and 52 or 44)
        local header = mk("TextButton", {Size=UDim2.new(1,0,0,mobile and 52 or 44), BackgroundTransparency=1, ZIndex=17, Parent=c})
        addName(header, label, UDim2.new(0.45,0,1,0))
        local valLbl = tx("TextLabel", {AnchorPoint=Vector2.new(1,0.5), Position=UDim2.new(1,-38,0.5,0),
            Size=UDim2.new(0.5,-46,1,0), TextXAlignment=Enum.TextXAlignment.Right,
            TextTruncate=Enum.TextTruncate.AtEnd, TextSize=12, ZIndex=17, Parent=header}, 3, "Sub")
        makeIcon(header, "chevron-down", 14, "Sub", {AnchorPoint=Vector2.new(1,0.5), Position=UDim2.new(1,-14,0.5,0), ZIndex=17})
        local listFrame = mk("CanvasGroup", {Name="List", Position=UDim2.fromOffset(8, mobile and 52 or 44),
            Size=UDim2.new(1,-16,0,0), BackgroundTransparency=1, ClipsDescendants=true, GroupTransparency=1,
            ZIndex=24, Parent=c})
        local listScroll = mk("ScrollingFrame", {Size=UDim2.new(1,0,1,0), BackgroundTransparency=1,
            ScrollBarThickness=3, ScrollBarImageTransparency=0.4, CanvasSize=UDim2.new(),
            AutomaticCanvasSize=Enum.AutomaticSize.Y, ZIndex=24, Parent=listFrame})
        bind(listScroll, "ScrollBarImageColor3", "Accent")
        stack(listScroll, 2) inset(listScroll, 4, 4, 4, 4)
        local searchBox
        local sb = mk("Frame", {Size=UDim2.new(1,0,0,30), BackgroundTransparency=0.4, ZIndex=25, Parent=listScroll})
        bind(sb, "BackgroundColor3", "Bg")
        round(sb, 6) inset(sb, 0, 8, 0, 8)
        makeIcon(sb, "search", 12, "Sub", {AnchorPoint=Vector2.new(0,0.5), Position=UDim2.new(0,8,0.5,0), ZIndex=26})
        searchBox = tx("TextBox", {PlaceholderText="Search", Position=UDim2.fromOffset(26,0),
            Size=UDim2.new(1,-32,1,0), TextSize=12, TextXAlignment=Enum.TextXAlignment.Left, ZIndex=26, Parent=sb}, 1, "Sub")
        local obj = {Options = options, Value = {}, IsOpen = false, Rows = {}, Filter = ""}
        local function selected(opt) return obj.Value[opt] == true end
        local function summary()
            local count = 0
            for _, v in pairs(obj.Value) do if v then count = count + 1 end end
            if count == 0 then return "None" end
            if count == 1 then for k, v in pairs(obj.Value) do if v then return tostring(k) end end end
            return count .. " selected"
        end
        local function restyle() valLbl.Text = summary() end
        local function rebuild()
            for _, r in pairs(obj.Rows) do r.btn:Destroy() end
            obj.Rows = {}
            local q = (obj.Filter or ""):lower()
            for i, opt in ipairs(obj.Options) do
                local optStr = tostring(opt)
                if q == "" or optStr:lower():find(q, 1, true) then
                    local b = mk("TextButton", {Size=UDim2.new(1,0,0,32), BackgroundColor3=Color3.new(1,1,1),
                        BackgroundTransparency=1, LayoutOrder=i + 1, ZIndex=25, Parent=listScroll})
                    round(b, 6)
                    local l = tx("TextLabel", {Text=optStr, TextSize=12, Position=UDim2.fromOffset(10,0),
                        Size=UDim2.new(1,-20,1,0), ZIndex=26, Parent=b}, 2, "Sub")
                    b.Activated:Connect(function()
                        obj.Value[opt] = not obj.Value[opt] or nil
                        restyle()
                        rebuild()
                        fireCallback(c, label, o.Callback, obj.Value)
                    end)
                    obj.Rows[opt] = {btn = b, label = l}
                end
            end
        end
        local function measureH()
            local visible = 0 for _, r in pairs(obj.Rows) do if r.btn.Parent then visible = visible + 1 end end
            return math.min(visible * 32 + 38, 220)
        end
        local function refreshOpen()
            local targetH = obj.IsOpen and measureH() or 0
            play(c, 0.28, {Size = UDim2.new(1,0,0,(mobile and 52 or 44) + targetH)}, Enum.EasingStyle.Quart)
            play(listFrame, 0.26, {Size = UDim2.new(1,-16,0,targetH),
                GroupTransparency = obj.IsOpen and 0 or 1}, Enum.EasingStyle.Quart)
        end
        header.Activated:Connect(function()
            obj.IsOpen = not obj.IsOpen
            if searchBox then searchBox.Text = "" obj.Filter = "" end
            rebuild() refreshOpen()
        end)
        searchBox:GetPropertyChangedSignal("Text"):Connect(function()
            obj.Filter = searchBox.Text rebuild()
            if obj.IsOpen then refreshOpen() end
        end)
        obj.Flag = o.Flag
        rebuild()
        decorateFlag(o, c, label)
        function obj:Set(v) obj.Value = v restyle() rebuild() fireCallback(c, label, o.Callback, v) end
        function obj:Get() return obj.Value end
        return obj
    end

    -- Preset colors with names
    local PresetColors = {
        {"Red", Color3.fromRGB(255,80,80)}, {"Blue", Color3.fromRGB(80,140,255)},
        {"Green", Color3.fromRGB(80,220,120)}, {"Yellow", Color3.fromRGB(255,220,80)},
        {"Orange", Color3.fromRGB(255,150,60)}, {"Purple", Color3.fromRGB(180,100,255)},
        {"Pink", Color3.fromRGB(255,120,180)}, {"Cyan", Color3.fromRGB(80,220,240)},
        {"Lime", Color3.fromRGB(180,240,80)}, {"Teal", Color3.fromRGB(60,200,180)},
        {"White", Color3.fromRGB(245,245,250)}, {"Black", Color3.fromRGB(20,20,24)},
        {"Gray", Color3.fromRGB(140,140,150)}, {"Accent", nil},
    }

    function E:AddColorPicker(o)
        o = o or {}
        local label = tostring(o.Name or "Color")
        local c = makeCard(mobile and 52 or 44)
        local header = mk("TextButton", {Size=UDim2.new(1,0,0,mobile and 52 or 44), BackgroundTransparency=1, ZIndex=17, Parent=c})
        addName(header, label, UDim2.new(0.45,0,1,0))
        local swatch = mk("Frame", {AnchorPoint=Vector2.new(1,0.5), Position=UDim2.new(1,-38,0.5,0),
            Size=UDim2.fromOffset(28,20), ZIndex=17, Parent=header})
        round(swatch, 6)
        bind(swatch, "BackgroundColor3", "Accent", function(_, p) return p.Accent end)
        makeIcon(header, "chevron-down", 14, "Sub", {AnchorPoint=Vector2.new(1,0.5), Position=UDim2.new(1,-14,0.5,0), ZIndex=17})
        local listFrame = mk("CanvasGroup", {Name="List", Position=UDim2.fromOffset(8, mobile and 52 or 44),
            Size=UDim2.new(1,-16,0,0), BackgroundTransparency=1, ClipsDescendants=true, GroupTransparency=1,
            ZIndex=24, Parent=c})
        local listScroll = mk("ScrollingFrame", {Size=UDim2.new(1,0,1,0), BackgroundTransparency=1,
            ScrollBarThickness=3, ScrollBarImageTransparency=0.4, CanvasSize=UDim2.new(),
            AutomaticCanvasSize=Enum.AutomaticSize.Y, ZIndex=24, Parent=listFrame})
        bind(listScroll, "ScrollBarImageColor3", "Accent")
        stack(listScroll, 2) inset(listScroll, 4, 4, 4, 4)
        -- Search
        local sb = mk("Frame", {Size=UDim2.new(1,0,0,30), BackgroundTransparency=0.4, ZIndex=25, Parent=listScroll})
        bind(sb, "BackgroundColor3", "Bg")
        round(sb, 6) inset(sb, 0, 8, 0, 8)
        makeIcon(sb, "search", 12, "Sub", {AnchorPoint=Vector2.new(0,0.5), Position=UDim2.new(0,8,0.5,0), ZIndex=26})
        local searchBox = tx("TextBox", {PlaceholderText="Search colors", Position=UDim2.fromOffset(26,0),
            Size=UDim2.new(1,-32,1,0), TextSize=12, TextXAlignment=Enum.TextXAlignment.Left, ZIndex=26, Parent=sb}, 1, "Sub")
        -- Hex row
        local hexRow = mk("Frame", {Size=UDim2.new(1,0,0,30), BackgroundTransparency=1, ZIndex=25, Parent=listScroll})
        local hexBox = tx("TextBox", {Text="#6E8CFF", Position=UDim2.fromOffset(0,2), Size=UDim2.new(1,-70,0,26),
            TextSize=12, TextXAlignment=Enum.TextXAlignment.Center, ZIndex=25, Parent=hexRow}, 2)
        bind(hexBox, "BackgroundColor3", "Elevated")
        hexBox.BackgroundTransparency = 0.1
        round(hexBox, 6)
        local applyBtn = tx("TextButton", {Text="Apply", AnchorPoint=Vector2.new(1,0), Position=UDim2.fromOffset(0,0),
            Size=UDim2.fromOffset(60,26), TextSize=12, TextXAlignment=Enum.TextXAlignment.Center, ZIndex=25, Parent=hexRow}, 3)
        bind(applyBtn, "BackgroundColor3", "Accent") applyBtn.TextColor3 = Color3.new(1,1,1)
        round(applyBtn, 6)
        applyBtn.Position = UDim2.new(1, 0, 0, 2)
        local obj = {Value = o.Default or Color3.fromRGB(110,140,255), IsOpen = false, Filter = "", Rows = {}}
        local function hex(c) return string.format("#%02X%02X%02X", math.floor(c.R*255+0.5), math.floor(c.G*255+0.5), math.floor(c.B*255+0.5)) end
        local function parseHex(s)
            local h = s:gsub("#", "")
            if #h ~= 6 then return nil end
            local r = tonumber(h:sub(1,2), 16) local g = tonumber(h:sub(3,4), 16) local b = tonumber(h:sub(5,6), 16)
            if r and g and b then return Color3.fromRGB(r, g, b) end
        end
        local function update() swatch.BackgroundColor3 = obj.Value hexBox.Text = hex(obj.Value) end
        local function rebuild()
            for _, r in pairs(obj.Rows) do r.btn:Destroy() end
            obj.Rows = {}
            local q = (obj.Filter or ""):lower()
            for i, pc in ipairs(PresetColors) do
                local pcName, pcColor = pc[1], pc[2] or Pal.Accent
                if q == "" or pcName:lower():find(q, 1, true) then
                    local b = mk("TextButton", {Size=UDim2.new(1,0,0,32), BackgroundColor3=pcColor,
                        BackgroundTransparency=0, LayoutOrder=i + 2, ZIndex=25, Parent=listScroll})
                    round(b, 6)
                    local lbl = tx("TextLabel", {Text=pcName, TextSize=12, Position=UDim2.fromOffset(10,0),
                        Size=UDim2.new(1,-20,1,0), TextColor3=Color3.new(1,1,1),
                        TextStrokeTransparency=0.5, TextStrokeColor3=Color3.new(0,0,0),
                        TextXAlignment=Enum.TextXAlignment.Left, ZIndex=26, Parent=b}, 2)
                    b.Activated:Connect(function()
                        obj.Value = pcColor
                        update()
                        fireCallback(c, label, o.Callback, pcColor)
                        queueSave()
                        obj.IsOpen = false
                        refreshOpen()
                    end)
                    obj.Rows[pcName] = {btn = b}
                end
            end
        end
        local function measureH()
            local visible = 0
            for _, r in pairs(obj.Rows) do if r.btn.Parent then visible = visible + 1 end end
            return math.min(visible * 32 + 72, 260)
        end
        local function refreshOpen()
            local targetH = obj.IsOpen and measureH() or 0
            play(c, 0.28, {Size = UDim2.new(1,0,0,(mobile and 52 or 44) + targetH)}, Enum.EasingStyle.Quart)
            play(listFrame, 0.26, {Size = UDim2.new(1,-16,0,targetH),
                GroupTransparency = obj.IsOpen and 0 or 1}, Enum.EasingStyle.Quart)
        end
        header.Activated:Connect(function()
            obj.IsOpen = not obj.IsOpen
            searchBox.Text = "" obj.Filter = ""
            rebuild() refreshOpen()
        end)
        searchBox:GetPropertyChangedSignal("Text"):Connect(function()
            obj.Filter = searchBox.Text rebuild()
            if obj.IsOpen then refreshOpen() end
        end)
        applyBtn.Activated:Connect(function()
            local c2 = parseHex(hexBox.Text)
            if c2 then
                obj.Value = c2 update()
                fireCallback(c, label, o.Callback, c2)
                queueSave()
            end
        end)
        obj.Flag = o.Flag
        update() rebuild()
        decorateFlag(o, c, label)
        function obj:Set(v) obj.Value = v update() if o.Callback then pcall(o.Callback, v) end end
        function obj:Get() return obj.Value end
        return obj
    end

    function E:AddSection(sc)
        sc = type(sc) == "table" and sc or {Name = sc}
        local secName = tostring(sc.Name or "Section")
        local holder = mk("Frame", {Name="Section_"..secName, Size=UDim2.new(1,0,0,0),
            AutomaticSize=Enum.AutomaticSize.Y, BackgroundTransparency=1,
            LayoutOrder=#Tab.Sections + 1, ZIndex=23, Parent=scroll})
        stack(holder, 8)
        local head = mk("TextButton", {Size=UDim2.new(1,0,0,mobile and 34 or 30), BackgroundTransparency=1,
            LayoutOrder=0, ZIndex=24, Parent=holder})
        local secLabel = tx("TextLabel", {Text=string.upper(secName), TextSize=11,
            Position=UDim2.fromOffset(4,0), Size=UDim2.new(1,-30,1,0), ZIndex=25, Parent=head}, 3, "Sub")
        local chev = makeIcon(head, "chevron-down", 14, "Sub",
            {AnchorPoint=Vector2.new(1,0.5), Position=UDim2.new(1,-4,0.5,0), ZIndex=25})
        local bodyClip = mk("Frame", {Name="Body", Size=UDim2.new(1,0,0,0),
            AutomaticSize=Enum.AutomaticSize.Y, BackgroundTransparency=1, LayoutOrder=1, ZIndex=24, Parent=holder})
        stack(bodyClip, 8)
        local section = {Holder = holder, Name = secName}
        Tab.Sections[#Tab.Sections + 1] = section

        local collapsed = false
        local function setCollapsed(state)
            if collapsed == state then return end
            collapsed = state Popup.close(true)
            if state then
                bodyClip.AutomaticSize = Enum.AutomaticSize.None
                local h = bodyClip.AbsoluteSize.Y / math.max(currentScale, 0.01)
                bodyClip.Size = UDim2.new(1, 0, 0, h)
                bodyClip.ClipsDescendants = true
                play(bodyClip, 0.28, {Size = UDim2.new(1, 0, 0, 0)}, Enum.EasingStyle.Quart, Enum.EasingDirection.InOut)
                play(chev.Image, 0.25, {Rotation = -90}) play(chev.Glyph, 0.25, {Rotation = -90})
            else
                play(chev.Image, 0.25, {Rotation = 0}) play(chev.Glyph, 0.25, {Rotation = 0})
                bodyClip.Size = UDim2.new(1, 0, 0, 0)
                bodyClip.AutomaticSize = Enum.AutomaticSize.Y
                task.defer(function()
                    if collapsed then return end
                    local h = bodyClip.AbsoluteSize.Y / math.max(currentScale, 0.01)
                    bodyClip.AutomaticSize = Enum.AutomaticSize.None
                    play(bodyClip, 0.3, {Size = UDim2.new(1, 0, 0, h)}, Enum.EasingStyle.Quart)
                    task.delay(0.32, function() if not collapsed then bodyClip.AutomaticSize = Enum.AutomaticSize.Y end end)
                end)
            end
        end
        head.InputBegan:Connect(function(i) if not isPointer(i) then return end
            if sc.Collapsible == false then return end setCollapsed(not collapsed) end)
        if sc.Collapsible == false then chev.Holder.Visible = false end
        if sc.Collapsed then task.defer(function() setCollapsed(true) end) end

        local sectionApi = {}
        for k, v in pairs(E) do sectionApi[k] = v end
        sectionApi.Holder = holder
        return sectionApi
    end

    function Tab:_EnsureBuilt()
        if tabBuilt then return end
        tabBuilt = true
        if pendingBuilder then pcall(pendingBuilder, E) end
    end

    -- Tab API additions
    local oldAddSection = E.AddSection
    local tabApi = E
    tabApi.Tab = Tab
    tabApi.Window = Window

    return tabApi
end

-- Tab selection
function TabImpl.select(Window, target, instant)
    if type(target) == "number" then target = Window.Tabs[target] end
    if type(target) == "string" then for _, t in ipairs(Window.Tabs) do if t.Name == target then target = t break end end end
    if type(target) ~= "table" or not target.Button then return end
    local prev = Window.Selected if prev == target then return end
    Popup.close(true) Window.Selected = target
    if target._EnsureBuilt then target:_EnsureBuilt() end
    local forward = not prev or target.Index > prev.Index
    for _, t in ipairs(Window.Tabs) do
        local active = t == target
        t.Page.Visible = active
        t.IconObj.Color(active and Pal.Accent or Pal.Sub, not instant)
        if t.Label then t.Label.TextColor3 = active and Pal.Text or Pal.Sub end
        if active then
            t.Button.BackgroundColor3 = Pal.Accent
            t.Button.BackgroundTransparency = 0.75
            play(t.Button, 0.3, {BackgroundTransparency = 0.75}, Enum.EasingStyle.Quart)
            if t.Label then play(t.Label, 0.3, {TextColor3 = Pal.Text}) end
        else
            play(t.Button, 0.22, {BackgroundTransparency = 1})
        end
    end
    if instant or not prev then
        for _, t in ipairs(Window.Tabs) do
            t.Page.GroupTransparency = t == target and 0 or 1
        end
    else
        local inPage = target.Page
        inPage.Visible = true inPage.GroupTransparency = 1
        inPage.Position = UDim2.fromOffset(forward and 20 or -20, 0)
        play(inPage, 0.3, {Position = UDim2.fromOffset(0, 0)}, Enum.EasingStyle.Quart)
        play(inPage, 0.28, {GroupTransparency = 0}, Enum.EasingStyle.Quart)
        if prev then
            local outPage = prev.Page
            local tw = play(outPage, 0.24, {GroupTransparency = 1, Position = UDim2.fromOffset(forward and -20 or 20, 0)}, Enum.EasingStyle.Quart)
            after(tw, function() if Window.Selected ~= prev then outPage.Visible = false outPage.Position = UDim2.fromOffset(0,0) end end)
        end
    end
end

-- =========================================================
-- PUBLIC API: CreateTab on Window
-- =========================================================
function TabImpl.attach(Window)
    function Window:CreateTab(cfg)
        if type(cfg) == "string" then cfg = {Name = cfg} end
        local api = TabImpl.make(self, cfg)
        return api
    end
    function Window:SelectTab(target) return TabImpl.select(self, target) end
end

Hooks.attach = function(Window)
    TabImpl.attach(Window)
    Window.Show()
end

-- =========================================================
-- EXPORT
-- =========================================================
function Cactus:Destroy()
    for _, c in ipairs(conns) do pcall(function() c:Disconnect() end) end
    for _, w in ipairs(Cactus.Windows) do
        if w.Shell then pcall(function() w.Shell:Destroy() end) end
        if w.Launcher then pcall(function() w.Launcher:Destroy() end) end
    end
    pcall(function() Root:Destroy() end)
    pcall(function() CactusBlur:Destroy() end)
    env.CactusLibInstance = nil
end

function Cactus:ExportConfig() return HttpService:JSONEncode(snapshot()) end
function Cactus:ImportConfig(str) local ok, data = pcall(HttpService.JSONDecode, HttpService, str) if ok and type(data) == "table" then for _, flag in ipairs(flagOrder) do local ref = flagRefs[flag] if ref.save and data[flag] ~= nil then pcall(ref.set, decode(data[flag])) end end return true end return false end

-- Launcher notification
task.delay(1.5, function()
    pcall(function() Cactus:MakeNotification({Name = "CactusLib v"..Cactus.Version, Content = "Library loaded successfully", Type = "Success", Time = 5}) end)
end)

return Cactus