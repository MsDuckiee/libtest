--[[ CactusLib v10 | Glass • Smooth • Mobile-First ]]

local UserInputService = game:GetService("UserInputService")
local TweenService      = game:GetService("TweenService")
local RunService        = game:GetService("RunService")
local Players           = game:GetService("Players")
local HttpService       = game:GetService("HttpService")
local Stats             = game:GetService("Stats")
local MarketplaceService= game:GetService("MarketplaceService")
local TextService       = game:GetService("TextService")
local Lighting          = game:GetService("Lighting")

local LocalPlayer = Players.LocalPlayer
local env = (getgenv and getgenv()) or _G
if type(env.CactusLibInstance) == "table" and type(env.CactusLibInstance.Destroy) == "function" then
    pcall(env.CactusLibInstance.Destroy, env.CactusLibInstance)
end

local CactusBlur = Instance.new("BlurEffect")
CactusBlur.Name = "CactusLibBlur"; CactusBlur.Size = 0; CactusBlur.Parent = Lighting

local Cactus = {
    Version = "10.0.0", Flags = {}, Windows = {}, Folder = "CactusLib",
    Profile = "default", SaveConfig = false, Autosave = false, AutosaveDelay = 1.5,
    IsMobile = UserInputService.TouchEnabled and not UserInputService.KeyboardEnabled,
    ShowLauncher = true, ShowResize = true, ShowSearch = true, ShowMinimize = true, ShowClose = true,
    AutoShow = true, AdInterval = 600,
}
env.CactusLibInstance = Cactus

local conns = {}
local function keep(c) conns[#conns+1] = c; return c end

-- =========================================================
-- THEMES (glassy — lower alpha, higher contrast on text)
-- =========================================================
local Themes = {
    Midnight = {Bg=Color3.fromRGB(10,10,14), Surface=Color3.fromRGB(26,26,34), Elevated=Color3.fromRGB(40,40,52),
                Stroke=Color3.fromRGB(70,70,90), Text=Color3.fromRGB(242,242,248), Sub=Color3.fromRGB(150,150,168),
                Accent=Color3.fromRGB(110,145,255), Accent2=Color3.fromRGB(180,130,255),
                Header=Color3.fromRGB(16,16,22), Divider=Color3.fromRGB(44,44,58),
                WindowBg=Color3.fromRGB(16,16,24), ContentBg=Color3.fromRGB(20,20,30), Sidebar=Color3.fromRGB(22,22,32)},
    MacOS = {Bg=Color3.fromRGB(238,240,248), Surface=Color3.fromRGB(255,255,255), Elevated=Color3.fromRGB(244,246,252),
             Stroke=Color3.fromRGB(200,205,218), Text=Color3.fromRGB(26,28,38), Sub=Color3.fromRGB(110,116,136),
             Accent=Color3.fromRGB(90,128,245), Accent2=Color3.fromRGB(140,172,255),
             Header=Color3.fromRGB(250,251,255), Divider=Color3.fromRGB(220,224,236),
             WindowBg=Color3.fromRGB(244,246,252), ContentBg=Color3.fromRGB(232,236,248), Sidebar=Color3.fromRGB(248,249,254)},
    MacOSDark = {Bg=Color3.fromRGB(24,24,28), Surface=Color3.fromRGB(44,44,52), Elevated=Color3.fromRGB(60,60,72),
                 Stroke=Color3.fromRGB(86,86,102), Text=Color3.fromRGB(244,244,250), Sub=Color3.fromRGB(158,158,172),
                 Accent=Color3.fromRGB(10,132,255), Accent2=Color3.fromRGB(96,170,255),
                 Header=Color3.fromRGB(34,34,40), Divider=Color3.fromRGB(52,52,64),
                 WindowBg=Color3.fromRGB(30,30,36), ContentBg=Color3.fromRGB(22,22,28), Sidebar=Color3.fromRGB(26,26,32)},
    Cactus = {Bg=Color3.fromRGB(16,24,20), Surface=Color3.fromRGB(32,44,36), Elevated=Color3.fromRGB(46,62,50),
              Stroke=Color3.fromRGB(66,90,70), Text=Color3.fromRGB(244,250,242), Sub=Color3.fromRGB(156,180,160),
              Accent=Color3.fromRGB(96,210,130), Accent2=Color3.fromRGB(190,224,96),
              Header=Color3.fromRGB(22,32,26), Divider=Color3.fromRGB(48,64,52),
              WindowBg=Color3.fromRGB(20,28,22), ContentBg=Color3.fromRGB(14,20,16), Sidebar=Color3.fromRGB(18,26,20)},
    Sakura = {Bg=Color3.fromRGB(30,20,28), Surface=Color3.fromRGB(52,34,46), Elevated=Color3.fromRGB(68,46,60),
              Stroke=Color3.fromRGB(96,66,86), Text=Color3.fromRGB(254,242,248), Sub=Color3.fromRGB(190,156,178),
              Accent=Color3.fromRGB(255,135,180), Accent2=Color3.fromRGB(255,190,210),
              Header=Color3.fromRGB(38,24,34), Divider=Color3.fromRGB(68,46,60),
              WindowBg=Color3.fromRGB(28,18,24), ContentBg=Color3.fromRGB(22,14,18), Sidebar=Color3.fromRGB(26,18,22)},
    Ocean = {Bg=Color3.fromRGB(10,22,38), Surface=Color3.fromRGB(26,42,64), Elevated=Color3.fromRGB(38,58,86),
             Stroke=Color3.fromRGB(56,84,120), Text=Color3.fromRGB(228,242,252), Sub=Color3.fromRGB(140,168,196),
             Accent=Color3.fromRGB(64,204,236), Accent2=Color3.fromRGB(80,136,255),
             Header=Color3.fromRGB(14,26,44), Divider=Color3.fromRGB(34,54,80),
             WindowBg=Color3.fromRGB(12,22,38), ContentBg=Color3.fromRGB(8,14,24), Sidebar=Color3.fromRGB(12,22,38)},
    Forest = {Bg=Color3.fromRGB(12,22,16), Surface=Color3.fromRGB(26,42,32), Elevated=Color3.fromRGB(38,60,46),
              Stroke=Color3.fromRGB(58,90,66), Text=Color3.fromRGB(236,248,240), Sub=Color3.fromRGB(144,172,152),
              Accent=Color3.fromRGB(94,224,146), Accent2=Color3.fromRGB(180,232,100),
              Header=Color3.fromRGB(16,28,20), Divider=Color3.fromRGB(34,54,40),
              WindowBg=Color3.fromRGB(14,24,16), ContentBg=Color3.fromRGB(8,16,12), Sidebar=Color3.fromRGB(14,24,16)},
    Sunset = {Bg=Color3.fromRGB(28,16,18), Surface=Color3.fromRGB(48,30,34), Elevated=Color3.fromRGB(64,42,46),
              Stroke=Color3.fromRGB(94,62,64), Text=Color3.fromRGB(254,244,240), Sub=Color3.fromRGB(186,158,152),
              Accent=Color3.fromRGB(255,132,80), Accent2=Color3.fromRGB(255,204,88),
              Header=Color3.fromRGB(36,22,26), Divider=Color3.fromRGB(58,38,42),
              WindowBg=Color3.fromRGB(28,16,18), ContentBg=Color3.fromRGB(20,12,14), Sidebar=Color3.fromRGB(28,16,18)},
    Amoled = {Bg=Color3.fromRGB(0,0,0), Surface=Color3.fromRGB(14,14,18), Elevated=Color3.fromRGB(24,24,30),
              Stroke=Color3.fromRGB(42,42,52), Text=Color3.fromRGB(248,248,250), Sub=Color3.fromRGB(140,140,158),
              Accent=Color3.fromRGB(110,204,255), Accent2=Color3.fromRGB(180,145,255),
              Header=Color3.fromRGB(0,0,0), Divider=Color3.fromRGB(22,22,28),
              WindowBg=Color3.fromRGB(0,0,0), ContentBg=Color3.fromRGB(8,8,12), Sidebar=Color3.fromRGB(0,0,0)},
    Dracula = {Bg=Color3.fromRGB(30,30,46), Surface=Color3.fromRGB(42,42,62), Elevated=Color3.fromRGB(56,56,80),
               Stroke=Color3.fromRGB(76,76,104), Text=Color3.fromRGB(248,248,244), Sub=Color3.fromRGB(170,170,192),
               Accent=Color3.fromRGB(196,154,255), Accent2=Color3.fromRGB(255,128,204),
               Header=Color3.fromRGB(34,34,54), Divider=Color3.fromRGB(54,54,76),
               WindowBg=Color3.fromRGB(26,26,42), ContentBg=Color3.fromRGB(20,20,32), Sidebar=Color3.fromRGB(30,30,46)},
}
local ThemeOrder = {"Midnight","MacOS","MacOSDark","Cactus","Sakura","Ocean","Forest","Sunset","Amoled","Dracula"}
local Pal, themeName = {}, "Midnight"

local function loadPalette(name)
    for k in pairs(Pal) do Pal[k] = nil end
    for k, v in pairs(Themes.Midnight) do Pal[k] = v end
    for k, v in pairs(Themes[name] or {}) do Pal[k] = v end
end
loadPalette("Midnight")

local Status = {
    Info    = Color3.fromRGB(150,150,165),
    Success = Color3.fromRGB(84,220,148),
    Warning = Color3.fromRGB(255,198,84),
    Error   = Color3.fromRGB(255,96,110),
}
local StatusIcons = {Info={"bell"}, Success={"check","check-circle"}, Warning={"alert-triangle","alert-circle"}, Error={"x-circle","x"}}
local Glyphs = {bell="🔔",["check-circle"]="✓",check="✓",["alert-triangle"]="!",["alert-circle"]="!",["x-circle"]="✕",x="✕",minus="—",plus="+",
    ["chevron-down"]="v",["chevron-up"]="^",["chevron-right"]=">",["chevron-left"]="<",search="⌕",menu="≡",lock="🔒",key="🔑",
    discord="🎮",cactus="🌵",settings="⚙",save="💾",trash="🗑",refresh="⟳",["external-link"]="↗",zap="⚡",sprout="🌱",
    user="👤",home="⌂",shield="🛡",code="</>",info="i",star="★",heart="♥"}

local Fonts = {
    Modern  = {Enum.Font.Gotham, Enum.Font.GothamMedium, Enum.Font.GothamBold},
    Rounded = {Enum.Font.Nunito, Enum.Font.Nunito, Enum.Font.FredokaOne},
    Mono    = {Enum.Font.RobotoMono, Enum.Font.RobotoMono, Enum.Font.RobotoMono},
    Classic = {Enum.Font.SourceSans, Enum.Font.SourceSansSemibold, Enum.Font.SourceSansBold},
    Clean   = {Enum.Font.Ubuntu, Enum.Font.Ubuntu, Enum.Font.Ubuntu},
}
local FontOrder = {"Modern","Rounded","Mono","Classic","Clean"}
local currentFont, animSpeed = "Modern", 1

-- =========================================================
-- ROOT GUI
-- =========================================================
local Root = Instance.new("ScreenGui")
Root.Name = "CactusLib"; Root.ResetOnSpawn = false; Root.IgnoreGuiInset = true
Root.ZIndexBehavior = Enum.ZIndexBehavior.Sibling; Root.DisplayOrder = 9999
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

local binds = setmetatable({}, {__mode="k"})
local fontObjs = setmetatable({}, {__mode="k"})
local themeHooks, tweens = {}, setmetatable({}, {__mode="k"})
local activeBindCapture = nil

local function play(obj, dur, props, style, dir)
    if not obj or not obj.Parent then return end
    local names = {}
    for k in pairs(props) do names[#names+1] = k end
    table.sort(names)
    local key = table.concat(names, ",")
    local slot = tweens[obj] or {}; tweens[obj] = slot
    if slot[key] then slot[key]:Cancel() end
    local info = TweenInfo.new(math.max(dur/animSpeed, 0.001), style or Enum.EasingStyle.Quint, dir or Enum.EasingDirection.Out)
    local tw = TweenService:Create(obj, info, props)
    slot[key] = tw; tw:Play(); return tw
end

local function after(tw, fn)
    if not tw then return end
    local c; c = tw.Completed:Connect(function(state)
        if c then c:Disconnect() end
        if state == Enum.PlaybackState.Completed then fn() end
    end)
end

local function mk(class, props, kids)
    local inst = Instance.new(class)
    if inst:IsA("GuiObject") then inst.BorderSizePixel = 0 end
    if class == "TextButton" then inst.Text = ""; inst.AutoButtonColor = false
    elseif class == "TextLabel" then inst.Text = "" end
    local parent
    if props then for k, v in pairs(props) do
        if k == "Parent" then parent = v else inst[k] = v end
    end end
    if kids then for _, c in ipairs(kids) do c.Parent = inst end end
    if parent then inst.Parent = parent end
    return inst
end

local function bind(obj, prop, key, fn)
    local list = binds[obj]; if not list then list = {}; binds[obj] = list end
    list[#list+1] = {prop=prop, key=key, fn=fn}
    local v = Pal[key]
    if fn then v = fn(v, Pal) end
    if v ~= nil then pcall(function() obj[prop] = v end) end
    return obj
end

local function refreshTheme(animated, accentOnly)
    for _, h in ipairs(themeHooks) do pcall(h, animated) end
    for obj, list in pairs(binds) do
        if not obj.Parent then binds[obj] = nil
        else
            for _, rec in ipairs(list) do
                if not accentOnly or rec.key == "Accent" or rec.key == "Accent2" then
                    local v = Pal[rec.key]
                    if rec.fn then v = rec.fn(v, Pal) end
                    if v ~= nil then
                        if animated and typeof(v) == "Color3" then play(obj, 0.32, {[rec.prop]=v})
                        else pcall(function() obj[rec.prop] = v end) end
                    end
                end
            end
        end
    end
end
local function onTheme(fn) themeHooks[#themeHooks+1] = fn end

local function round(p, r) return mk("UICorner", {CornerRadius = UDim.new(0, r), Parent = p}) end
local function outline(parent, key, thick, trans)
    local s = mk("UIStroke", {Thickness = thick or 1, Transparency = trans or 0, ApplyStrokeMode = Enum.ApplyStrokeMode.Border, Parent = parent})
    bind(s, "Color", key or "Stroke"); s:SetAttribute("_baseTrans", trans or 0)
    return s
end
local function inset(p, t, r, b, l)
    return mk("UIPadding", {PaddingTop=UDim.new(0,t or 0), PaddingRight=UDim.new(0,r or 0), PaddingBottom=UDim.new(0,b or 0), PaddingLeft=UDim.new(0,l or 0), Parent=p})
end
local function stack(p, gap, dir)
    return mk("UIListLayout", {SortOrder=Enum.SortOrder.LayoutOrder, Padding=UDim.new(0,gap or 0), FillDirection=dir or Enum.FillDirection.Vertical, Parent=p})
end
local function accentGradient(parent, rot)
    local g = mk("UIGradient", {Rotation = rot or 0, Parent = parent})
    bind(g, "Color", "Accent", function(_, p) return ColorSequence.new(p.Accent, p.Accent2) end)
    return g
end

local function tx(class, props, weight, tone)
    local o = Instance.new(class)
    o.BackgroundTransparency = 1; o.BorderSizePixel = 0
    o.Font = Fonts[currentFont][weight or 2]; o.TextSize = 13
    o.TextXAlignment = Enum.TextXAlignment.Left; o.Text = ""
    if class == "TextButton" then o.AutoButtonColor = false
    elseif class == "TextBox" then o.ClearTextOnFocus = false; bind(o, "PlaceholderColor3", "Sub") end
    local parent
    if props then for k, v in pairs(props) do
        if k == "Parent" then parent = v else o[k] = v end
    end end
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
    searchicon="112780490255100", ["search-icon"]="112780490255100", search="112780490255100",
    home="13060262529", combat="100240689224561", players="117259180607823",
    settings="7059346373", cactus="72356031828033",
}
local IconMap = {}
pcall(function()
    local raw = game:HttpGet("https://raw.githubusercontent.com/evoincorp/lucideblox/master/src/modules/util/icons.json")
    local decoded = HttpService:JSONDecode(raw)
    local icons = decoded.icons or decoded
    if type(icons) == "table" then
        for name, val in pairs(icons) do
            if type(val) == "string" then IconMap[name] = {url = val}
            elseif type(val) == "number" then IconMap[name] = {url = "rbxassetid://"..val}
            elseif type(val) == "table" and val.url then IconMap[name] = {url = tostring(val.url)} end
        end
    end
end)

local function resolveIcon(name)
    if name == nil then return nil end
    local s = tostring(name); if s == "" then return nil end
    local special = SpecialIcons[s:lower()]
    if special then return {url = "rbxassetid://"..special} end
    if s:find("^rbxassetid://") or s:find("^rbxasset://") or s:find("^rbxthumb://") then return {url = s} end
    if tonumber(s) then return {url = "rbxassetid://"..s} end
    return IconMap[s]
end
local function firstIcon(list)
    for _, n in ipairs(list) do if resolveIcon(n) then return n end end
    return list[1]
end

local function makeIcon(parent, name, size, tone, props)
    local holder = mk("Frame", {BackgroundTransparency = 1, Size = UDim2.fromOffset(size, size)})
    if props then for k, v in pairs(props) do holder[k] = v end end
    holder.Parent = parent
    local img = mk("ImageLabel", {BackgroundTransparency = 1, Size = UDim2.fromScale(1,1), ScaleType = Enum.ScaleType.Fit, Parent = holder})
    local glyph = tx("TextLabel", {Size=UDim2.fromScale(1,1), TextSize=math.floor(size*0.9),
        TextXAlignment=Enum.TextXAlignment.Center, Visible=false, Parent=holder}, 3, tone or "Text")
    if tone ~= false then bind(img, "ImageColor3", tone or "Text") end
    local api = {Holder=holder, Image=img, Glyph=glyph}
    function api.Set(n)
        local r = resolveIcon(n)
        if r and r.url then
            img.Image = r.url; img.ImageRectSize = Vector2.new(0,0); img.ImageRectOffset = Vector2.new(0,0)
            img.Visible = true; glyph.Visible = false
        else
            img.Visible = false; glyph.Visible = true
            local k = tostring(n or "")
            glyph.Text = Glyphs[k] or k:sub(1,1):upper()
        end
    end
    function api.Color(c, animated)
        if animated then play(img, 0.2, {ImageColor3=c}); play(glyph, 0.2, {TextColor3=c})
        else img.ImageColor3 = c; glyph.TextColor3 = c end
    end
    api.Set(name)
    return api
end

local function isPointer(i)
    return i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch
end
local function v2(input) return Vector2.new(input.Position.X, input.Position.Y) end

-- =========================================================
-- DRAGGABLE  (with bounce)
-- =========================================================
local function makeDraggable(handles, target, opts)
    opts = opts or {}
    local st = {dragging=false, moved=false, startInput=Vector2.new(), startPos=Vector2.new(),
                lastInput=Vector2.new(), lastTime=0, velocity=Vector2.new(),
                currentPos=Vector2.new(), targetPos=Vector2.new(), runConn=nil}
    local smoothing = opts.smoothing or 26
    local function sToP(sp)
        local parent = target.Parent; if not parent then return sp end
        local pp = parent.AbsolutePosition; local size = target.AbsoluteSize; local ap = target.AnchorPoint
        return sp - pp + Vector2.new(size.X*ap.X, size.Y*ap.Y)
    end
    local function step(dt)
        if not target.Parent then
            if st.runConn then st.runConn:Disconnect(); st.runConn = nil end; return
        end
        if not st.dragging then
            st.targetPos = st.targetPos + st.velocity * dt
            st.velocity = st.velocity * math.exp(-dt * 6)
            if st.velocity.Magnitude < 2 then st.velocity = Vector2.new() end
            if opts.clamp then st.targetPos = opts.clamp(st.targetPos) end
        end
        local a = 1 - math.exp(-dt * smoothing)
        st.currentPos = st.currentPos:Lerp(st.targetPos, a)
        local p = sToP(st.currentPos)
        target.Position = UDim2.fromOffset(math.floor(p.X + 0.5), math.floor(p.Y + 0.5))
        if not st.dragging and st.velocity.Magnitude < 0.6 and (st.currentPos - st.targetPos).Magnitude < 0.6 then
            st.currentPos = st.targetPos
            if st.runConn then st.runConn:Disconnect(); st.runConn = nil end
        end
    end
    local function ensure() if st.runConn then return end; st.runConn = RunService.RenderStepped:Connect(step) end
    for _, h in ipairs(handles) do
        if h:IsA("GuiObject") then h.Active = true; if h:IsA("TextButton") then h.AutoButtonColor = false end end
        keep(h.InputBegan:Connect(function(input)
            if not isPointer(input) then return end
            if opts.canDrag and not opts.canDrag() then return end
            st.dragging = true; st.moved = false
            local p = target.AbsolutePosition
            st.startInput = v2(input); st.startPos = p; st.currentPos = p; st.targetPos = p
            st.lastInput = v2(input); st.lastTime = os.clock(); st.velocity = Vector2.new()
            ensure()
            if opts.onBegin then opts.onBegin() end
        end))
        keep(UserInputService.InputChanged:Connect(function(input)
            if not st.dragging then return end
            local isMouse = input.UserInputType == Enum.UserInputType.MouseMovement and UserInputService:IsMouseButtonPressed(Enum.UserInputType.MouseButton1)
            local isTouch = input.UserInputType == Enum.UserInputType.Touch
            if not isMouse and not isTouch then return end
            local now = os.clock(); local np = v2(input); local dt = now - st.lastTime
            if dt > 0.001 and dt < 0.25 then
                local inst = (np - st.lastInput) / dt
                st.velocity = st.velocity:Lerp(inst, 0.45)
            end
            st.lastInput = np; st.lastTime = now
            local d = np - st.startInput
            if not st.moved and d.Magnitude < 3 then return end
            st.moved = true
            local want = st.startPos + d
            if opts.clamp then want = opts.clamp(want) end
            st.targetPos = want
            if opts.onMove then opts.onMove(want) end
        end))
        keep(UserInputService.InputEnded:Connect(function(input)
            if not st.dragging then return end
            if input.UserInputType ~= Enum.UserInputType.MouseButton1 and input.UserInputType ~= Enum.UserInputType.Touch then return end
            st.dragging = false
            local mv = opts.maxVelocity or 2400
            if st.velocity.Magnitude > mv then st.velocity = st.velocity.Unit * mv end
            if opts.onEnd then opts.onEnd(st.moved) end
            if not st.moved and opts.onClick then opts.onClick() end
        end))
    end
end

local function makeFirer(getValue, run)
    local last = {}; local busy = false; local api = {}
    function api.Fire()
        if busy then return end; busy = true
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
    if (c.R*0.299 + c.G*0.587 + c.B*0.114) > 0.62 then return Color3.fromRGB(16,16,22) end
    return Color3.new(1,1,1)
end

-- =========================================================
-- METRICS
-- =========================================================
local Metrics = {fps=60, ping=0, mem=0}
do
    local frames, clock, sample = 0, 0, 0
    keep(RunService.RenderStepped:Connect(function(dt)
        frames = frames + 1; clock = clock + dt; sample = sample + dt
        if clock >= 0.5 then Metrics.fps = math.floor(frames/clock + 0.5); frames, clock = 0, 0 end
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
-- DETECT / FRIENDS
-- =========================================================
local Detect = {}
function Detect.executor()
    if type(identifyexecutor) == "function" then
        local ok, name, ver = pcall(identifyexecutor)
        if ok and name and tostring(name):lower() ~= "unknown" then return tostring(name), ver end
    end
    if syn and syn.protect_gui then return "Synapse" end
    if ScriptWare then return "Script-Ware" end
    if KRNL_LOADED then return "Krnl" end
    if is_sirhurt_closure then return "SirHurt" end
    return nil, nil
end
Detect.supportsScript = function() return (type(game.HttpGet)=="function" or type(game.http_get)=="function") and type(writefile)=="function" and type(getgenv)=="function" end
local friendsCache = nil
local function fetchFriends()
    if friendsCache then return friendsCache end
    local list = {}
    local ok, pages = pcall(function() return Players:GetFriendsAsync(LocalPlayer.UserId) end)
    if ok and pages then
        local guard = 0
        while guard < 25 do
            guard = guard + 1
            local pOk, page = pcall(function() return pages:GetCurrentPage() end)
            if not pOk or type(page) ~= "table" then break end
            for _, f in ipairs(page) do list[#list+1] = {Id=f.Id, Username=f.Username, DisplayName=f.DisplayName, IsOnline=f.IsOnline} end
            if pages.IsFinished then break end
            if not pcall(function() pages:AdvanceToNextPageAsync() end) then break end
        end
    end
    friendsCache = list
    return list
end
Detect.friendStats = function()
    local list = fetchFriends()
    local inServer, online, offline = {}, 0, 0
    local inGame = {}
    for _, p in ipairs(Players:GetPlayers()) do inGame[p.UserId] = true end
    for _, f in ipairs(list) do
        if inGame[f.Id] then inServer[#inServer+1] = f end
        if f.IsOnline then online = online + 1 else offline = offline + 1 end
    end
    return {total=#list, online=online, offline=offline, inServer=inServer}
end
Cactus.Detect = Detect; Cactus._fetchFriends = fetchFriends

-- =========================================================
-- NOTIFICATIONS (fixed: icon left, text right, both centered, fade at once)
-- =========================================================
local Notes = {
    active={}, queue={}, byKey={}, queuedKey={}, max=4, duration=4, position="TopRight", expanded=false,
}
local noteLayer = mk("Frame", {Name="Notifications", BackgroundTransparency=1, Size=UDim2.fromScale(1,1), ZIndex=100, Parent=Root})
local CORNERS = {
    TopRight     = {ax=1,   ay=0, dy= 1}, TopLeft      = {ax=0,   ay=0, dy= 1},
    TopCenter    = {ax=0.5, ay=0, dy= 1}, BottomRight  = {ax=1,   ay=1, dy=-1},
    BottomLeft   = {ax=0,   ay=1, dy=-1}, BottomCenter = {ax=0.5, ay=1, dy=-1},
}
local PEEK, EDGE, GAP = 12, 16, 8
local noteLoop, collapseToken = nil, 0

local function cornerOf() return CORNERS[Notes.position] or CORNERS.TopRight end
local function stackWidth() local v = viewport() return math.clamp(math.floor(v.X - 32), 260, 380) end
local function edgeOffset(c) local xo = (c.ax==0.5) and 0 or (c.ax==1 and -EDGE or EDGE); local yo = (c.ay==0) and EDGE or -EDGE; return xo, yo end
local function anyHovered() for _, n in ipairs(Notes.active) do if n.hover then return true end end return false end

local function layoutAll(animated)
    local c = cornerOf(); local w = stackWidth(); local cum = 0
    for i, n in ipairs(Notes.active) do
        if n.frame and n.frame.Parent and not n.dying and not n.dragging then
            local depth = i - 1; n.depth = depth
            local h = n.height or 70
            local xo, yo = edgeOffset(c)
            local sc, pos
            if Notes.expanded then
                pos = UDim2.new(c.ax, xo, c.ay, yo + cum * c.dy); sc = 1; cum = cum + h + GAP
            else
                sc = math.max(0.72, 1 - depth * 0.045)
                pos = UDim2.new(c.ax, xo, c.ay, yo + depth * PEEK * c.dy)
            end
            n.frame.ZIndex = 300 - i
            if animated then
                play(n.frame, 0.46, {Position=pos, Size=UDim2.fromOffset(w, h)}, Enum.EasingStyle.Quart, Enum.EasingDirection.Out)
                play(n.scaleObj, 0.46, {Scale=sc}, Enum.EasingStyle.Quart, Enum.EasingDirection.Out)
            else
                n.frame.Position = pos; n.frame.Size = UDim2.fromOffset(w, h); n.scaleObj.Scale = sc
            end
        end
    end
end
local function tryExpand() collapseToken = collapseToken + 1 if not Notes.expanded then Notes.expanded = true; layoutAll(true) end end
local function tryCollapse()
    collapseToken = collapseToken + 1; local mine = collapseToken
    task.delay(0.22, function() if mine == collapseToken and not anyHovered() and Notes.expanded then Notes.expanded = false; layoutAll(true) end end)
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
                    n.bar.Size = UDim2.new(math.clamp(left / n.time, 0, 1), 0, 1, 0)
                end
                if left <= 0 then dismissNote(n) end
            end
        end
        if #Notes.active == 0 and noteLoop then noteLoop:Disconnect(); noteLoop = nil end
    end)
end

spawnNote = function(entry)
    local cfg, handle = entry.cfg, entry.handle
    local color = Status[entry.kind]
    local w = stackWidth(); local c = cornerOf(); local xo, yo = edgeOffset(c)

    local n = {
        key=entry.key, count=entry.count, handle=handle, height=76, depth=0,
        time=math.max(1, tonumber(cfg.Time) or Notes.duration), sticky=cfg.Sticky==true,
        spawned=false, dragging=false, hover=false, dying=false,
    }
    n.expires = os.clock() + n.time
    local content   = tostring(cfg.Content or "")
    local titleText = tostring(cfg.Name or cfg.Title or "Notification")

    local frame = mk("CanvasGroup", {
        Name = "Note", AnchorPoint = Vector2.new(c.ax, c.ay),
        Position = UDim2.new(c.ax, xo, c.ay, yo),
        Size = UDim2.fromOffset(w, n.height),
        BackgroundColor3 = Pal.Surface,
        BackgroundTransparency = 0.08,
        GroupTransparency = 1, Parent = noteLayer,
    })
    round(frame, 14)
    local frameStroke = mk("UIStroke", {Thickness=1, Transparency=0.55,
        ApplyStrokeMode=Enum.ApplyStrokeMode.Border, Color=Pal.Stroke, Parent=frame})
    -- subtle top highlight
    local highlight = mk("Frame", {Size=UDim2.new(1,0,0,1), BackgroundColor3=Pal.Accent,
        BackgroundTransparency=0.7, ZIndex=2, Parent=frame})
    round(highlight, 1)

    local scaleObj = mk("UIScale", {Scale=0.86, Parent=frame})
    n.scaleObj = scaleObj

    -- ICON on left, vertically centered
    local iconSize = 26
    local iconWrap = mk("Frame", {
        AnchorPoint=Vector2.new(0, 0.5), Position=UDim2.new(0, 16, 0.5, 0),
        Size=UDim2.fromOffset(iconSize, iconSize), BackgroundTransparency=1, ZIndex=5, Parent=frame,
    })
    local icon = makeIcon(iconWrap, cfg.Icon or firstIcon(StatusIcons[entry.kind]) or "bell",
        iconSize, false, {AnchorPoint=Vector2.new(0.5,0.5), Position=UDim2.fromScale(0.5,0.5), ZIndex=6})
    icon.Color(Color3.fromRGB(240,240,248))

    -- TEXT on right, vertically centered (title + body stacked)
    local textHolder = mk("Frame", {
        AnchorPoint=Vector2.new(0, 0.5), Position=UDim2.new(0, 16 + iconSize + 12, 0.5, 0),
        Size=UDim2.new(1, -(16 + iconSize + 12 + 16), 0, 0),
        AutomaticSize=Enum.AutomaticSize.Y, BackgroundTransparency=1, Parent=frame,
    })
    mk("UIListLayout", {SortOrder=Enum.SortOrder.LayoutOrder, Padding=UDim.new(0, 3),
        HorizontalAlignment=Enum.HorizontalAlignment.Left, VerticalAlignment=Enum.VerticalAlignment.Center, Parent=textHolder})

    local title = tx("TextLabel", {Text=titleText, TextSize=13, Font=Fonts[currentFont][3],
        Size=UDim2.new(1,0,0,17), TextXAlignment=Enum.TextXAlignment.Left,
        TextTruncate=Enum.TextTruncate.AtEnd, LayoutOrder=1, ZIndex=5, Parent=textHolder}, 3)
    title.TextColor3 = Color3.new(1,1,1)

    local body = tx("TextLabel", {Text=content, TextSize=12,
        Size=UDim2.new(1,0,0,0), AutomaticSize=Enum.AutomaticSize.Y, TextWrapped=true,
        TextXAlignment=Enum.TextXAlignment.Left, TextYAlignment=Enum.TextYAlignment.Top,
        Visible=content~="", LayoutOrder=2, ZIndex=5, Parent=textHolder}, 1)
    body.TextColor3 = Color3.fromRGB(160,160,172)

    -- progress bar
    local barWrap = mk("Frame", {AnchorPoint=Vector2.new(0,1), Position=UDim2.new(0, 16, 1, -10),
        Size=UDim2.new(1, -32, 0, 2), BackgroundColor3=Pal.Elevated, BackgroundTransparency=0.4,
        Visible=not n.sticky, ZIndex=3, Parent=frame})
    round(barWrap, 1)
    n.bar = mk("Frame", {Size=UDim2.new(1,0,1,0), BackgroundColor3=Color3.new(1,1,1),
        BackgroundTransparency=0.15, ZIndex=4, Parent=barWrap})
    round(n.bar, 1)

    n.frame, n.title, n.body = frame, title, body

    frame.MouseEnter:Connect(function()
        n.hover = true; tryExpand()
        play(frameStroke, 0.15, {Color=Pal.Accent, Transparency=0.2})
    end)
    frame.MouseLeave:Connect(function()
        n.hover = false; tryCollapse()
        play(frameStroke, 0.2, {Color=Pal.Stroke, Transparency=0.55})
    end)

    task.defer(function()
        if n.dying or not frame.Parent then return end
        if content ~= "" then
            local sz = TextService:GetTextSize(content, 12, Fonts[currentFont][1], Vector2.new(w - 90, 1000))
            local lines = math.clamp(math.ceil(sz.Y / 15), 1, 3)
            body.Size = UDim2.new(1,0,0,lines*15)
            n.height = 22 + 17 + 3 + (lines*15) + 22
        else n.height = 66 end
        if n.spawned then layoutAll(true) end
    end)

    table.insert(Notes.active, 1, n)
    if entry.dedupe then Notes.byKey[n.key] = n end
    handle.n = n

    task.delay(0.01, function()
        if n.dying or not frame.Parent then return end
        n.spawned = true; layoutAll(true)
        play(frame, 0.4, {GroupTransparency=0}, Enum.EasingStyle.Quart, Enum.EasingDirection.Out)
    end)

    ensureNoteLoop()
    return n
end

-- Dismiss: fade whole thing at once
dismissNote = function(n)
    if not n or n.dying then return end
    n.dying = true
    for i, x in ipairs(Notes.active) do if x == n then table.remove(Notes.active, i); break end end
    if Notes.byKey[n.key] == n then Notes.byKey[n.key] = nil end
    if n.hover then n.hover = false; tryCollapse() end

    if n.frame and n.frame.Parent then
        local f = n.frame
        play(f, 0.32, {GroupTransparency=1}, Enum.EasingStyle.Quart, Enum.EasingDirection.In)
        play(n.scaleObj, 0.32, {Scale=0.85}, Enum.EasingStyle.Quart, Enum.EasingDirection.In)
        task.delay(0.34, function() if f and f.Parent then f:Destroy() end end)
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
    if type(cfg) ~= "table" then cfg = {Content=tostring(cfg)} end
    local kind    = Status[cfg.Type] and cfg.Type or "Info"
    local name    = tostring(cfg.Name or cfg.Title or "Notification")
    local content = tostring(cfg.Content or "")
    local key     = kind.."|"..name.."|"..content
    local dedupe  = not cfg.Sticky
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
    local entry = {cfg=cfg, kind=kind, key=key, count=1, handle=handle, dedupe=dedupe}
    if #Notes.active >= Notes.max then Notes.queue[#Notes.queue+1] = entry; if dedupe then Notes.queuedKey[key] = entry end
    else spawnNote(entry) end
    return handle
end
function Cactus:Notify(cfg) return Cactus:MakeNotification(cfg) end
function Cactus:SetNotificationLimit(n) Notes.max = math.clamp(math.floor(tonumber(n) or 5), 1, 10) end
function Cactus:SetNotificationTime(s) Notes.duration = math.clamp(tonumber(s) or 4, 1, 30) end
function Cactus:SetNotificationPosition(name)
    if not CORNERS[name] then return end
    Notes.position = name
    for _, n in ipairs(Notes.active) do
        if n.frame then local c = CORNERS[name]; n.frame.AnchorPoint = Vector2.new(c.ax, c.ay) end
    end
    layoutAll(true)
end
function Cactus:ClearNotifications()
    Notes.queue = {}; Notes.queuedKey = {}
    for i = #Notes.active, 1, -1 do dismissNote(Notes.active[i]) end
end

-- =========================================================
-- DIALOG
-- =========================================================
function Cactus:Dialog(cfg)
    cfg = cfg or {}
    local layer = mk("TextButton", {Name="Dialog", Size=UDim2.fromScale(1,1),
        BackgroundColor3=Color3.new(0,0,0), BackgroundTransparency=1, ZIndex=200, Parent=Root})
    local w = math.clamp(viewport().X - 32, 260, 380)
    local box = mk("CanvasGroup", {AnchorPoint=Vector2.new(0.5,0.5), Position=UDim2.fromScale(0.5,0.5),
        Size=UDim2.fromOffset(w,0), AutomaticSize=Enum.AutomaticSize.Y, GroupTransparency=1, ZIndex=201, Parent=layer})
    bind(box, "BackgroundColor3", "Surface"); box.BackgroundTransparency = 0.12
    round(box, 16); outline(box, "Stroke", 1.2, 0.1)
    local sc = mk("UIScale", {Scale=0.9, Parent=box})
    local col = mk("Frame", {Size=UDim2.new(1,0,0,0), AutomaticSize=Enum.AutomaticSize.Y, BackgroundTransparency=1, Parent=box})
    inset(col, 20, 20, 20, 20); stack(col, 10)
    tx("TextLabel", {Text=tostring(cfg.Title or "Confirm"), TextSize=16,
        Size=UDim2.new(1,0,0,0), AutomaticSize=Enum.AutomaticSize.Y, TextWrapped=true, LayoutOrder=1, Parent=col}, 3)
    if cfg.Content and cfg.Content ~= "" then
        tx("TextLabel", {Text=tostring(cfg.Content), TextSize=13, Size=UDim2.new(1,0,0,0),
            AutomaticSize=Enum.AutomaticSize.Y, TextWrapped=true, LayoutOrder=2, Parent=col}, 1, "Sub")
    end
    local row = mk("Frame", {Size=UDim2.new(1,0,0,40), BackgroundTransparency=1, LayoutOrder=3, Parent=col})
    mk("UIListLayout", {FillDirection=Enum.FillDirection.Horizontal, HorizontalAlignment=Enum.HorizontalAlignment.Right,
        VerticalAlignment=Enum.VerticalAlignment.Bottom, Padding=UDim.new(0,10), SortOrder=Enum.SortOrder.LayoutOrder, Parent=row})
    local dialog = {}; local closed = false
    function dialog:Close()
        if closed then return end; closed = true
        play(layer, 0.22, {BackgroundTransparency=1})
        play(box, 0.24, {GroupTransparency=1}, Enum.EasingStyle.Quart, Enum.EasingDirection.In)
        play(sc, 0.24, {Scale=0.94})
        task.delay(0.34, function() layer:Destroy() end)
    end
    for i, b in ipairs(cfg.Buttons or {{Name="OK", Primary=true}}) do
        local label = tostring(b.Name or "OK")
        local size = TextService:GetTextSize(label, 13, Fonts[currentFont][3], Vector2.new(400,34))
        local btn = tx("TextButton", {Text=label, Size=UDim2.fromOffset(math.max(80, size.X + 30), 36),
            LayoutOrder=i, TextXAlignment=Enum.TextXAlignment.Center, BackgroundTransparency=0, ZIndex=202, Parent=row}, 3)
        round(btn, 8)
        if b.Primary then
            if b.Danger then btn.BackgroundColor3 = Status.Error; btn.TextColor3 = Color3.new(1,1,1)
            else bind(btn, "BackgroundColor3", "Accent"); btn.TextColor3 = onAccent() end
        else bind(btn, "BackgroundColor3", "Elevated") end
        btn.Activated:Connect(function()
            dialog:Close()
            if b.Callback then task.spawn(function()
                local ok, err = pcall(b.Callback)
                if not ok then Cactus:MakeNotification({Name="Action failed", Content=tostring(err), Type="Error"}) end
            end) end
        end)
    end
    layer.Activated:Connect(function() if cfg.Dismissable ~= false then dialog:Close() end end)
    play(layer, 0.25, {BackgroundTransparency=0.55})
    play(box, 0.3, {GroupTransparency=0}, Enum.EasingStyle.Quart)
    play(sc, 0.4, {Scale=1}, Enum.EasingStyle.Back)
    return dialog
end

-- =========================================================
-- CONFIG
-- =========================================================
local flagRefs, flagOrder, initFires, saveToken = {}, {}, {}, 0
local function encode(v)
    local t = typeof(v)
    if t == "Color3" then return {t="c", r=v.R, g=v.G, b=v.B}
    elseif t == "EnumItem" then return {t="k", n=v.Name, e=tostring(v.EnumType)}
    elseif t == "table" then local list = {}; for i, x in ipairs(v) do list[i] = x end; return {t="l", v=list} end
    if v == nil then return {t="k"} end
    return v
end
local function decode(v)
    if type(v) ~= "table" then return v end
    if v.t == "c" then return Color3.new(v.r, v.g, v.b)
    elseif v.t == "k" then
        if v.n == nil then return nil end
        if v.e and Enum[v.e] then local ok, item = pcall(function() return Enum[v.e][v.n] end); if ok and item then return item end end
        return Enum.KeyCode[v.n] or Enum.UserInputType[v.n]
    elseif v.t == "l" then return v.v end
    return v
end
local function fsReady() return type(writefile)=="function" and type(readfile)=="function" and type(isfile)=="function" and type(makefolder)=="function" and type(isfolder)=="function" end
local function cfgPath(name) return Cactus.Folder.."/"..name..".json" end
local function ensureFolder() if not isfolder(Cactus.Folder) then makefolder(Cactus.Folder) end end
local function snapshot() local d = {}; for _, f in ipairs(flagOrder) do local r = flagRefs[f]; if r.save then d[f] = encode(r.get()) end end; return d end
function Cactus:SaveProfile(name) name = name or Cactus.Profile; if not fsReady() then return false end
    return pcall(function() ensureFolder(); writefile(cfgPath(name), HttpService:JSONEncode(snapshot())) end) end
function Cactus:LoadProfile(name)
    name = name or Cactus.Profile; if not fsReady() then return false end
    local ok, data = pcall(function() if not isfile(cfgPath(name)) then return nil end; return HttpService:JSONDecode(readfile(cfgPath(name))) end)
    if not ok or type(data) ~= "table" then return false end
    Cactus.Profile = name
    for _, f in ipairs(flagOrder) do
        local r = flagRefs[f]; if r.save and data[f] ~= nil then pcall(r.set, decode(data[f])) end
    end
    return true
end
function Cactus:DeleteProfile(name) if not fsReady() or not delfile then return false end
    return pcall(function() if isfile(cfgPath(name or Cactus.Profile)) then delfile(cfgPath(name or Cactus.Profile)) end end) end
function Cactus:ListProfiles()
    local out = {}; if not fsReady() or not listfiles then return out end
    pcall(function() ensureFolder()
        for _, p in ipairs(listfiles(Cactus.Folder)) do
            local n = p:match("([^/\\]+)%.json$"); if n and n:sub(1,1) ~= "_" then out[#out+1] = n end
        end
    end)
    table.sort(out); return out
end
function Cactus:ExportConfig() return HttpService:JSONEncode(snapshot()) end
function Cactus:ImportConfig(str)
    local ok, data = pcall(function() return HttpService:JSONDecode(str) end)
    if not ok or type(data) ~= "table" then return false end
    for _, f in ipairs(flagOrder) do
        local r = flagRefs[f]; if r.save and data[f] ~= nil then pcall(r.set, decode(data[f])) end
    end
    return true
end
local function queueSave()
    if not (Cactus.SaveConfig or Cactus.Autosave) or not Cactus._ready then return end
    saveToken = saveToken + 1; local mine = saveToken
    task.delay(Cactus.AutosaveDelay, function() if mine == saveToken then Cactus:SaveProfile() end end)
end

-- =========================================================
-- HUD / WATERMARK
-- =========================================================
local Hud = {enabled=false, style="Modern", scale=1, clock24=true, seconds=true,
    items={FPS=true, Ping=true, Clock=true, Memory=false, Name=false}, title="CactusLib", chips={}, elapsed=0}
local hudOrder = {"Name","FPS","Ping","Memory","Clock"}
local hudFrame = mk("Frame", {Name="HUD", BackgroundTransparency=1, AutomaticSize=Enum.AutomaticSize.XY,
    Size=UDim2.new(), Position=UDim2.fromOffset(120,10), Visible=false, ZIndex=90, Parent=Root})
stack(hudFrame, 6, Enum.FillDirection.Horizontal)
mk("UIScale", {Parent=hudFrame})
local HudStyles = {
    Modern  = {bg=function() return Pal.Surface end, bgT=0.12, radius=12, stroke=function() return Pal.Stroke end,
               strokeW=1, text=function() return Pal.Text end, font=Enum.Font.GothamBold, size=12, dot=true, padX=10, padY=6},
    Minimal = {bgT=1, radius=0, strokeW=0, text=function() return Pal.Text end, font=Enum.Font.GothamMedium,
               size=13, dot=true, padX=4, padY=2, textStroke=true},
    Neon    = {bg=function() return Color3.fromRGB(8,8,14) end, bgT=0.1, radius=10,
               stroke=function() return Pal.Accent end, strokeW=1.5, text=function() return Pal.Accent end,
               font=Enum.Font.GothamBold, size=12, dot=false, padX=10, padY=6},
}
local function hudStyleChip(item, c)
    local st = HudStyles[Hud.style] or HudStyles.Modern
    c.frame.BackgroundColor3 = st.bg and st.bg(item) or Color3.new(0,0,0)
    c.frame.BackgroundTransparency = st.bgT; c.corner.CornerRadius = UDim.new(0, st.radius)
    c.stroke.Enabled = st.strokeW > 0; c.stroke.Thickness = st.strokeW; c.stroke.Transparency = st.strokeT or 0.15
    if st.stroke then c.stroke.Color = st.stroke(item) end
    c.pad.PaddingLeft = UDim.new(0, st.padX); c.pad.PaddingRight = UDim.new(0, st.padX)
    c.pad.PaddingTop = UDim.new(0, st.padY); c.pad.PaddingBottom = UDim.new(0, st.padY)
    c.label.Font = st.font; c.label.TextSize = st.size; c.label.TextColor3 = st.text(item)
    c.label.TextStrokeTransparency = st.textStroke and 0.35 or 1
    c.dot.Visible = st.dot
end
local function hudText(item)
    if item == "FPS" then return Metrics.fps.." FPS"
    elseif item == "Ping" then return Metrics.ping.." ms"
    elseif item == "Memory" then return Metrics.mem.." MB"
    elseif item == "Name" then return Hud.title end
    local fmt = Hud.clock24 and (Hud.seconds and "%H:%M:%S" or "%H:%M") or (Hud.seconds and "%I:%M:%S %p" or "%I:%M %p")
    return os.date(fmt)
end
local function hudDotColor(item)
    if item == "FPS" then return Metrics.fps>=50 and Status.Success or (Metrics.fps>=30 and Status.Warning or Status.Error)
    elseif item == "Ping" then return Metrics.ping<=90 and Status.Success or (Metrics.ping<=170 and Status.Warning or Status.Error)
    elseif item == "Memory" then return Pal.Accent2 end
    return Pal.Accent
end
local function hudUpdate() for item, c in pairs(Hud.chips) do c.label.Text = hudText(item); if c.dot.Visible then c.dot.BackgroundColor3 = hudDotColor(item) end end end
local function hudBuild()
    for _, c in pairs(Hud.chips) do c.frame:Destroy() end; Hud.chips = {}
    for i, item in ipairs(hudOrder) do
        if Hud.items[item] then
            local frame = mk("Frame", {AutomaticSize=Enum.AutomaticSize.XY, Size=UDim2.new(), LayoutOrder=i, Parent=hudFrame})
            local c = {frame=frame}
            c.corner = mk("UICorner", {Parent=frame})
            c.stroke = mk("UIStroke", {ApplyStrokeMode=Enum.ApplyStrokeMode.Border, Parent=frame})
            c.pad = mk("UIPadding", {Parent=frame})
            mk("UIListLayout", {FillDirection=Enum.FillDirection.Horizontal, VerticalAlignment=Enum.VerticalAlignment.Center,
                Padding=UDim.new(0,6), SortOrder=Enum.SortOrder.LayoutOrder, Parent=frame})
            c.dot = mk("Frame", {Size=UDim2.fromOffset(8,8), LayoutOrder=1, Parent=frame}); round(c.dot, 4)
            c.label = mk("TextLabel", {BackgroundTransparency=1, AutomaticSize=Enum.AutomaticSize.XY, Size=UDim2.new(),
                LayoutOrder=2, Text="", Parent=frame})
            Hud.chips[item] = c; hudStyleChip(item, c)
        end
    end
    hudUpdate()
end
local function hudRestyle() for item, c in pairs(Hud.chips) do hudStyleChip(item, c) end; hudUpdate() end
function Hud.set(on) Hud.enabled = on and true or false; hudFrame.Visible = Hud.enabled; if Hud.enabled then hudBuild() end end
keep(RunService.Heartbeat:Connect(function(dt)
    if not Hud.enabled then return end
    Hud.elapsed = Hud.elapsed + dt
    if Hud.elapsed >= 0.25 then Hud.elapsed = 0; hudUpdate() end
end))
makeDraggable({hudFrame}, hudFrame, {clamp=function(p)
    local v, s = viewport(), hudFrame.AbsoluteSize
    return Vector2.new(math.clamp(p.X, 0, math.max(0, v.X - s.X)), math.clamp(p.Y, 0, math.max(0, v.Y - s.Y)))
end})
onTheme(function() if Hud.enabled then hudRestyle() end end)

local Watermark = {enabled=false, text="CactusLib", sub=nil, frame=nil}
function Watermark.set(on)
    Watermark.enabled = on and true or false
    if Watermark.enabled then
        if not Watermark.frame then
            local f = mk("Frame", {Name="Watermark", BackgroundColor3=Pal.Surface, BackgroundTransparency=0.15,
                Position=UDim2.new(0,16,0,16), Size=UDim2.fromOffset(180,40), ZIndex=95, Parent=Root})
            round(f, 12); local st = outline(f, "Stroke", 1.2, 0.4)
            makeIcon(f, "cactus", 18, "Accent", {AnchorPoint=Vector2.new(0,0.5), Position=UDim2.new(0,12,0.5,0)})
            local lbl = tx("TextLabel", {Text=Watermark.text, TextSize=13, Position=UDim2.fromOffset(38,5),
                Size=UDim2.new(1,-46,0,16), ZIndex=96, Parent=f}, 3)
            local sub = tx("TextLabel", {Text=Watermark.sub or ("v"..Cactus.Version), TextSize=10,
                Position=UDim2.fromOffset(38,22), Size=UDim2.new(1,-46,0,14), ZIndex=96, Parent=f}, 1, "Sub")
            Watermark.frame = f; Watermark.label = lbl; Watermark.subLabel = sub
            makeDraggable({f}, f, {clamp=function(p)
                local v, s = viewport(), f.AbsoluteSize
                return Vector2.new(math.clamp(p.X, 0, v.X - s.X), math.clamp(p.Y, 0, v.Y - s.Y))
            end})
            onTheme(function() if f.Parent then f.BackgroundColor3 = Pal.Surface; st.Color = Pal.Stroke end end)
        end
        Watermark.frame.Visible = true
        play(Watermark.frame, 0.25, {GroupTransparency=0})
    elseif Watermark.frame then
        Watermark.frame.Visible = false
    end
end
function Watermark.setText(t) Watermark.text = tostring(t); if Watermark.label then Watermark.label.Text = Watermark.text end end
function Watermark.setSub(t) Watermark.sub = tostring(t); if Watermark.subLabel then Watermark.subLabel.Text = Watermark.sub end end
Cactus.Watermark = Watermark; Cactus.Hud = Hud

-- =========================================================
-- THEME / FONT CONTROLS
-- =========================================================
local themeListeners, customAccent, rainbowConn = {}, nil, nil
local function setTheme(name, animated)
    if not Themes[name] then return end
    themeName = name; customAccent = nil; loadPalette(name); refreshTheme(animated)
    task.defer(function() refreshTheme(false) end)
    for _, fn in ipairs(themeListeners) do pcall(fn, name) end
end
local function setAccent(c1, c2)
    customAccent = {c1, c2 or c1:Lerp(Color3.new(1,1,1), 0.25)}
    Pal.Accent = customAccent[1]; Pal.Accent2 = customAccent[2]
    refreshTheme(true, true); task.defer(function() refreshTheme(false, true) end)
end
local function setRainbow(on)
    if on and not rainbowConn then
        local acc = 0
        rainbowConn = RunService.Heartbeat:Connect(function(dt)
            acc = acc + dt; if acc < 0.066 then return end; acc = 0
            local h = (os.clock() * 0.12) % 1
            Pal.Accent = Color3.fromHSV(h, 0.62, 1); Pal.Accent2 = Color3.fromHSV((h + 0.1) % 1, 0.55, 1)
            refreshTheme(false, true)
        end)
    elseif not on and rainbowConn then
        rainbowConn:Disconnect(); rainbowConn = nil; loadPalette(themeName)
        if customAccent then Pal.Accent, Pal.Accent2 = customAccent[1], customAccent[2] end
        refreshTheme(true)
    end
end
function Cactus:SetTheme(name) setTheme(name, true) end
function Cactus:SetAccent(c1, c2) setAccent(c1, c2) end
function Cactus:SetRainbow(on) setRainbow(on and true or false) end
function Cactus:SetFont(name) setFont(name) end
function Cactus:GetThemes() local o = {}; for _, n in ipairs(ThemeOrder) do o[#o+1] = n end; return o end
function Cactus:GetFonts() local o = {}; for _, n in ipairs(FontOrder) do o[#o+1] = n end; return o end
function Cactus:SetAnimationSpeed(s) animSpeed = math.clamp(tonumber(s) or 1, 0.1, 60) end
function Cactus:RefreshTheme() refreshTheme(false) end
function Cactus:SetAutosave(on, delay) Cactus.Autosave = on and true or false; if delay then Cactus.AutosaveDelay = math.clamp(tonumber(delay) or 1.5, 0.2, 20) end end
function Cactus:Destroy()
    for _, c in ipairs(conns) do pcall(function() c:Disconnect() end) end
    conns = {}
    if rainbowConn then rainbowConn:Disconnect() end
    if CactusBlur then CactusBlur:Destroy() end
    if Root then Root:Destroy() end
end

-- =========================================================
-- WINDOW + ELEMENTS  (deferred until we define factory)
-- =========================================================
local Sizes = {desktop={w=720,h=500,topH=52,sideW=210}, mobile={w=560,h=380,topH=46,sideW=170}}
local ALWAYS_ICON, ALWAYS_NAME = "cactus", "Home"

-- forward decl
local ElementFactory

local TabImpl = {}
local function flipTabs(Window, from, to, forward)
    local P = Window._parts; local dir = forward and 1 or -1
    local contentW = P.contentWrap.AbsoluteSize.X
    if from and from ~= to then
        local outPage = from.Page
        outPage.Visible = true; outPage.Position = UDim2.fromOffset(0,0); outPage.GroupTransparency = 0
        play(outPage, 0.32, {Position=UDim2.fromOffset(-contentW*dir, 0)}, Enum.EasingStyle.Quart, Enum.EasingDirection.InOut)
        play(outPage, 0.26, {GroupTransparency=1}, Enum.EasingStyle.Quart, Enum.EasingDirection.InOut)
        task.delay(0.34, function()
            if Window.Selected ~= from then
                outPage.Visible = false; outPage.Position = UDim2.fromOffset(0,0); outPage.GroupTransparency = 1
            end
        end)
    end
    local inPage = to.Page
    inPage.Visible = true; inPage.GroupTransparency = 1; inPage.Position = UDim2.fromOffset(contentW*dir, 0)
    if to.Restore then to.Restore() end
    play(inPage, 0.42, {Position=UDim2.fromOffset(0,0)}, Enum.EasingStyle.Quart, Enum.EasingDirection.Out)
    play(inPage, 0.32, {GroupTransparency=0}, Enum.EasingStyle.Quart, Enum.EasingDirection.Out)
end

function TabImpl.select(Window, target, instant)
    if type(target) == "number" then target = Window.Tabs[target] end
    if type(target) == "string" then
        for _, t in ipairs(Window.Tabs) do if t.Name == target then target = t; break end end
    end
    if type(target) ~= "table" or not target.Button then return end
    local prev = Window.Selected
    if prev == target then return end
    Window.Selected = target
    if target._EnsureBuilt then target:_EnsureBuilt() end
    local forward = not prev or target.Index > prev.Index
    if instant or not prev then
        for _, t in ipairs(Window.Tabs) do
            t.Page.Visible = t == target
            t.Page.GroupTransparency = t == target and 0 or 1
            t.Page.Position = UDim2.fromOffset(0,0)
        end
        if target.Restore then target.Restore() end
    else flipTabs(Window, prev, target, forward) end
    for _, t in ipairs(Window.Tabs) do
        local active = t == target
        t.IconObj.Color(active and Pal.Accent or Pal.Sub, not instant)
        if t.Label then t.Label.TextColor3 = active and Pal.Text or Pal.Sub end
        if t.Bubble then
            play(t.Bubble, 0.28, {BackgroundColor3=active and Pal.Accent or Pal.Surface,
                                 BackgroundTransparency=active and 0 or 0.55}, Enum.EasingStyle.Quart)
            play(t.BubbleStroke, 0.28, {Transparency=active and 0 or 0.5})
        end
    end
    if Window.OnTabChanged then task.spawn(Window.OnTabChanged, target) end
end

local function numFormat(v, step, suffix)
    local s
    if step < 1 then
        local frac = tostring(step):gsub("^0%.","")
        local places = math.min(3, math.max(1, #frac))
        s = string.format("%."..places.."f", v):gsub("0+$",""):gsub("%.$","")
    else s = tostring(math.floor(v + 0.5)) end
    if suffix and suffix ~= "" then return s.." "..suffix end
    return s
end
local function snapTo(v, step, min) if step <= 0 then return v end; return min + math.floor((v-min)/step + 0.5)*step end
local function toneColor(n)
    if n == nil then return Pal.Accent end
    if typeof(n) == "Color3" then return n end
    if type(n) == "string" then
        if Pal[n] then return Pal[n] end
        if Status[n] then return Status[n] end
    end
    return Pal.Accent
end

-- =========================================================
-- ELEMENT FACTORY  (buttons, toggles, sliders, textboxes, binds,
-- dropdown with search, color picker with search, labels, dividers)
-- =========================================================
local registerFlag
ElementFactory = function(Window, Tab, parent, sectionName)
    local E = {}
    local mobile = Cactus.IsMobile
    local function addCard(h)
        local c = mk("Frame", {Size=UDim2.new(1,0,0,h or 44), BackgroundColor3=Pal.Surface,
            BackgroundTransparency=0.14, LayoutOrder=#parent:GetChildren(), ZIndex=15, Parent=parent})
        round(c, 10); outline(c, "Stroke", 1, 0.55)
        return c
    end
    local function nameLabel(c, text, size)
        return tx("TextLabel", {Text=tostring(text), TextSize=13, Position=UDim2.fromOffset(16,0),
            Size=size or UDim2.new(1,-120,1,0), TextTruncate=Enum.TextTruncate.AtEnd, ZIndex=16, Parent=c}, 2)
    end
    local function fail(c, label, err)
        local s = tostring(err or "unknown error"):gsub("^[%w_%.%-%/:]+:%d+:%s*","")
        if #s > 90 then s = s:sub(1,87).."..." end
        Cactus:MakeNotification({Name=label, Content=s, Type="Error", Time=5})
        if c then
            local sheet = mk("Frame", {Size=UDim2.fromScale(1,1), BackgroundColor3=Status.Error,
                BackgroundTransparency=0.65, ZIndex=44, Parent=c}); round(sheet, 10)
            play(sheet, 0.9, {BackgroundTransparency=1}, Enum.EasingStyle.Quint)
            task.delay(0.9, function() if sheet.Parent then sheet:Destroy() end end)
        end
    end
    local function decorate(obj, c, o, kind)
        obj.Locked = false
        function obj:IsLocked() return self.Locked end
        function obj:SetLocked(v) self.Locked = v and true or false; return self end
        if o.Locked then obj.Locked = true end
        if o.Tooltip then
            local tip = mk("TextLabel", {Text=o.Tooltip, TextSize=11, BackgroundColor3=Pal.Elevated,
                BackgroundTransparency=0.05, Size=UDim2.new(), AutomaticSize=Enum.AutomaticSize.XY,
                Visible=false, ZIndex=60, Parent=Root})
            inset(tip, 5,8,5,8); round(tip, 6)
            local tipStroke = mk("UIStroke", {Thickness=1, Color=Pal.Stroke, Transparency=0.3, Parent=tip})
            c.MouseEnter:Connect(function()
                local v = viewport(); local ap, as = c.AbsolutePosition, c.AbsoluteSize
                tip.Position = UDim2.fromOffset(math.clamp(ap.X, 4, v.X - 200), math.clamp(ap.Y + as.Y + 4, 4, v.Y - 40))
                tip.Visible = true
            end)
            c.MouseLeave:Connect(function() tip.Visible = false end)
        end
        return obj
    end
    local function addFlag(flag, obj, o, get, set)
        if flag then
            if not Cactus.Flags[flag] then obj.Flag = flag end
            Cactus.Flags[flag] = obj
            registerFlag(flag, {get=get, set=set, save=o.Save~=false})
        end
    end

    function E:AddButton(o)
        o = o or {}
        local c = addCard(mobile and 46 or 44)
        local btn = tx("TextButton", {Size=UDim2.fromScale(1,1), Text=tostring(o.Name or "Button"),
            TextSize=13, TextXAlignment=Enum.TextXAlignment.Left, Position=UDim2.fromOffset(16,0),
            Size=UDim2.new(1,-16,1,0), BackgroundTransparency=1, ZIndex=17, Parent=c}, 3)
        local arrow = makeIcon(c, "chevron-right", 14, "Sub", {AnchorPoint=Vector2.new(1,0.5),
            Position=UDim2.new(1,-14,0.5,0), ZIndex=17}); arrow.Image.ZIndex = 17; arrow.Glyph.ZIndex = 17
        local function fire()
            local ok, err = pcall(o.Callback or function() end)
            if not ok then fail(c, o.Name or "Button", err) end
        end
        btn.Activated:Connect(fire)
        btn.MouseEnter:Connect(function() play(c, 0.15, {BackgroundTransparency=0.05}); play(c:FindFirstChildOfClass("UIStroke"), 0.15, {Transparency=0.3}) end)
        btn.MouseLeave:Connect(function() play(c, 0.2, {BackgroundTransparency=0.14}); play(c:FindFirstChildOfClass("UIStroke"), 0.2, {Transparency=0.55}) end)
        return decorate({}, c, o, "Button")
    end

    function E:AddToggle(o)
        o = o or {}
        local label = tostring(o.Name or "Toggle")
        local c = addCard(mobile and 46 or 44)
        nameLabel(c, label, UDim2.new(1,-70,1,0))
        local track = mk("Frame", {AnchorPoint=Vector2.new(1,0.5), Position=UDim2.new(1,-16,0.5,0),
            Size=UDim2.fromOffset(mobile and 40 or 36, mobile and 22 or 20), BackgroundColor3=Pal.Elevated,
            ZIndex=16, Parent=c}); round(track, 10)
        local knob = mk("Frame", {AnchorPoint=Vector2.new(0,0.5), Position=UDim2.new(0,2,0.5,0),
            Size=UDim2.fromOffset(mobile and 18 or 16, mobile and 18 or 16), BackgroundColor3=Color3.new(1,1,1),
            ZIndex=18, Parent=track}); round(knob, 10)
        local state = o.Default == true
        local btn = mk("TextButton", {Size=UDim2.fromScale(1,1), BackgroundTransparency=1, ZIndex=20, Parent=c})
        local firer = makeFirer(function() return state end, function(v)
            local ok, err = pcall(o.Callback or function() end, v)
            if not ok then fail(c, label, err) end
        end)
        local function draw(animated)
            if animated then
                play(track, 0.22, {BackgroundColor3=state and Pal.Accent or Pal.Elevated})
                local pos = state and UDim2.new(1,-(mobile and 20 or 18),0.5,0) or UDim2.new(0,2,0.5,0)
                play(knob, 0.28, {Position=pos}, Enum.EasingStyle.Back)
            else
                track.BackgroundColor3 = state and Pal.Accent or Pal.Elevated
                knob.Position = state and UDim2.new(1,-(mobile and 20 or 18),0.5,0) or UDim2.new(0,2,0.5,0)
            end
        end
        local obj = {Value=state}
        function obj:Set(v, silent)
            state = v and true or false; obj.Value = state; draw(true)
            if silent then firer.Sync(v) else firer.Fire() end
            queueSave()
        end
        function obj:Get() return state end
        btn.Activated:Connect(function() if obj:IsLocked() then return end obj:Set(not state) end)
        addFlag(o.Flag, obj, o, function() return state end, function(v) obj:Set(v, true) end)
        draw(false)
        return decorate(obj, c, o, "Toggle")
    end

    function E:AddSlider(o)
        o = o or {}
        local label = tostring(o.Name or "Slider")
        local min, max = tonumber(o.Min) or 0, tonumber(o.Max) or 100
        if max <= min then max = min + 1 end
        local step = tonumber(o.Increment) or 1
        local suffix = o.ValueName or ""
        local c = addCard(mobile and 66 or 62)
        local nm = nameLabel(c, label, UDim2.new(0.6,0,0,22)); nm.Position = UDim2.fromOffset(16,8)
        local valBox = tx("TextBox", {AnchorPoint=Vector2.new(1,0), Position=UDim2.new(1,-16,0,8),
            Size=UDim2.new(0.4,0,0,22), TextSize=12, TextXAlignment=Enum.TextXAlignment.Right,
            ZIndex=16, Parent=c}, 3, "Text")
        valBox.ClearTextOnFocus = true
        local rail = mk("TextButton", {Position=UDim2.new(0,16,1,mobile and -24 or -22),
            Size=UDim2.new(1,-32,0,mobile and 14 or 10), ZIndex=16, Parent=c})
        bind(rail, "BackgroundColor3", "Elevated"); round(rail, 4)
        local fillBar = mk("Frame", {Size=UDim2.new(0,0,1,0), BackgroundColor3=Pal.Accent, ZIndex=17, Parent=rail}); round(fillBar, 4)
        local knob = mk("Frame", {AnchorPoint=Vector2.new(0.5,0.5), Position=UDim2.new(0,0,0.5,0),
            Size=UDim2.fromOffset(mobile and 16 or 12, mobile and 16 or 12),
            BackgroundColor3=Color3.new(1,1,1), ZIndex=19, Parent=rail}); round(knob, 10)
        local value = math.clamp(tonumber(o.Default) or min, min, max)
        local obj = {Value=value}
        local function fracOf(v) return math.clamp((v-min)/(max-min), 0, 1) end
        local function draw(frac) fillBar.Size = UDim2.new(frac,0,1,0); knob.Position = UDim2.new(frac,0,0.5,0) end
        local firer = makeFirer(function() return obj.Value end, function(v)
            local ok, err = pcall(o.Callback or function() end, v)
            if not ok then fail(c, label, err) end
        end)
        local function commit(v, silent)
            v = math.clamp(snapTo(v, step, min), min, max)
            if v == obj.Value then return end
            obj.Value = v; draw(fracOf(v)); valBox.Text = numFormat(v, step, suffix)
            if silent then firer.Sync(v) else firer.Fire() end
            queueSave()
        end
        function obj:Set(v, silent) commit(tonumber(v) or min, silent) end
        function obj:Get() return obj.Value end
        local function fromX(x)
            local rel = (x - rail.AbsolutePosition.X) / math.max(rail.AbsoluteSize.X, 1)
            commit(min + (max-min)*math.clamp(rel, 0, 1))
        end
        local railDragging = false
        rail.InputBegan:Connect(function(input)
            if not isPointer(input) then return end
            if obj:IsLocked() then return end
            railDragging = true; fromX(input.Position.X)
            play(knob, 0.15, {Size=UDim2.fromOffset(mobile and 20 or 16, mobile and 20 or 16)})
        end)
        keep(UserInputService.InputChanged:Connect(function(input)
            if not railDragging then return end
            local isMouse = input.UserInputType == Enum.UserInputType.MouseMovement and UserInputService:IsMouseButtonPressed(Enum.UserInputType.MouseButton1)
            local isTouch = input.UserInputType == Enum.UserInputType.Touch
            if not isMouse and not isTouch then return end
            fromX(input.Position.X)
        end))
        keep(UserInputService.InputEnded:Connect(function(input)
            if not railDragging then return end
            if input.UserInputType ~= Enum.UserInputType.MouseButton1 and input.UserInputType ~= Enum.UserInputType.Touch then return end
            railDragging = false
            play(knob, 0.25, {Size=UDim2.fromOffset(mobile and 16 or 12, mobile and 16 or 12)})
        end))
        valBox.FocusLost:Connect(function()
            local n = tonumber(valBox.Text:match("-?%d+%.?%d*"))
            if n then obj:Set(n) else valBox.Text = numFormat(obj.Value, step, suffix) end
        end)
        addFlag(o.Flag, obj, o, function() return obj.Value end, function(v) obj:Set(v) end)
        decorate(obj, c, o, "Slider")
        valBox.Text = numFormat(value, step, suffix); draw(fracOf(value))
        initFires[#initFires+1] = function() firer.Fire() end
        return obj
    end

    function E:AddTextbox(o)
        o = o or {}
        local label = tostring(o.Name or "Textbox")
        local c = addCard(mobile and 52 or 46)
        nameLabel(c, label, UDim2.new(0.42,0,1,0))
        local box = tx("TextBox", {AnchorPoint=Vector2.new(1,0.5), Position=UDim2.new(1,-12,0.5,0),
            Size=UDim2.new(0.52,-6,0,32), Text=tostring(o.Default or ""),
            PlaceholderText=o.Placeholder or "type here", TextSize=12,
            TextTruncate=Enum.TextTruncate.AtEnd, ZIndex=16, Parent=c}, 2)
        bind(box, "BackgroundColor3", "Elevated"); box.BackgroundTransparency = 0
        round(box, 8); inset(box, 0, 10, 0, 10)
        local ring = outline(box, "Accent", 1.4, 1)
        box.Focused:Connect(function() play(ring, 0.15, {Transparency=0.1}) end)
        local obj = {Value=box.Text}
        local firer = makeFirer(function() return obj.Value end, function(v)
            local ok, err = pcall(o.Callback or function() end, v)
            if not ok then fail(c, label, err) end
        end)
        box.FocusLost:Connect(function()
            play(ring, 0.2, {Transparency=1})
            obj.Value = box.Text; firer.Sync(nil); firer.Fire(); queueSave()
            if o.TextDisappear then box.Text = "" end
        end)
        function obj:Set(v, silent)
            box.Text = tostring(v); obj.Value = box.Text
            if silent then firer.Sync(obj.Value) else firer.Sync(nil); firer.Fire() end
            queueSave()
        end
        function obj:Get() return obj.Value end
        addFlag(o.Flag, obj, o, function() return obj.Value end, function(v) obj:Set(v) end)
        return decorate(obj, c, o, "Textbox")
    end

    function E:AddBind(o)
        o = o or {}
        local label = tostring(o.Name or "Keybind")
        local c = addCard(mobile and 48 or 44)
        nameLabel(c, label, UDim2.new(1,-110,1,0))
        local chip = tx("TextButton", {AnchorPoint=Vector2.new(1,0.5), Position=UDim2.new(1,-14,0.5,0),
            Size=UDim2.fromOffset(56,26), TextSize=12, TextXAlignment=Enum.TextXAlignment.Center,
            ZIndex=16, Parent=c}, 3)
        bind(chip, "BackgroundColor3", "Elevated"); chip.BackgroundTransparency = 0; round(chip, 8)
        local obj = {Value=o.Default, Binding=false, Locked=false}
        function obj:IsLocked() return obj.Locked == true end
        function obj:SetLocked(v) obj.Locked = v and true or false; return obj end
        local banned = {[Enum.KeyCode.Unknown]=true, [Enum.KeyCode.Return]=true, [Enum.KeyCode.Tab]=true}
        local function keyText(k)
            if not k or typeof(k) ~= "EnumItem" then return "None" end
            local map = {LeftShift="LShift", RightShift="RShift", LeftControl="LCtrl", RightControl="RCtrl",
                         LeftAlt="LAlt", RightAlt="RAlt", Backquote="`", Return="Enter"}
            local name = k.Name or "?"; return map[name] or name
        end
        local function refresh()
            local t = obj.Binding and "..." or (obj.Value and keyText(obj.Value) or "None")
            chip.Text = t
            local w = math.max(50, #t * 8 + 22)
            play(chip, 0.25, {Size=UDim2.fromOffset(w, 26)}, Enum.EasingStyle.Back)
        end
        function obj:Set(k, silent)
            if typeof(k) == "string" then k = Enum.KeyCode[k] or Enum.UserInputType[k] or nil end
            local old = obj.Value; obj.Value = k; obj.Binding = false; refresh()
            if not silent then queueSave() end
            if old ~= k and type(o.OnChange) == "function" then
                local ok, err = pcall(o.OnChange, k)
                if not ok then Cactus:MakeNotification({Name=label.." bind", Content=tostring(err), Type="Warning", Time=4}) end
            end
        end
        function obj:Get() return obj.Value end
        chip.InputBegan:Connect(function(input)
            if not isPointer(input) then return end
            if obj:IsLocked() then return end
            if activeBindCapture and activeBindCapture ~= obj then activeBindCapture.Binding = false; activeBindCapture = nil end
            activeBindCapture = obj; obj.Binding = true; refresh()
        end)
        keep(UserInputService.InputBegan:Connect(function(input, gpe)
            if obj.Binding then
                if input.UserInputType == Enum.UserInputType.Keyboard then
                    if input.KeyCode == Enum.KeyCode.Escape then obj:Set(nil); activeBindCapture = nil
                    elseif not banned[input.KeyCode] then obj:Set(input.KeyCode); activeBindCapture = nil end
                elseif input.UserInputType == Enum.UserInputType.MouseButton2 or input.UserInputType == Enum.UserInputType.MouseButton3 then
                    obj:Set(input.UserInputType); activeBindCapture = nil
                end
                return
            end
            if gpe or not obj.Value or obj:IsLocked() then return end
            if input.KeyCode == obj.Value or input.UserInputType == obj.Value then
                task.spawn(function()
                    local ok, err = pcall(o.Callback or function() end, true)
                    if not ok then fail(c, label, err) end
                end)
            end
        end))
        addFlag(o.Flag, obj, o, function() return obj.Value end, function(v) obj:Set(v, true) end)
        decorate(obj, c, o, "Keybind")
        obj:Set(o.Default, true)
        return obj
    end
    E.AddKeybind = E.AddBind

    -- DROPDOWN with search
    local function buildDropdown(o, multi)
        o = o or {}
        local label = tostring(o.Name or (multi and "Multi Select" or "Dropdown"))
        local c = addCard(mobile and 50 or 46)
        local header = mk("TextButton", {Size=UDim2.new(1,0,0,mobile and 50 or 46), BackgroundTransparency=1, ZIndex=25, Parent=c})
        nameLabel(header, label, UDim2.new(0.42,0,1,0))
        local valLbl = tx("TextLabel", {AnchorPoint=Vector2.new(1,0.5), Position=UDim2.new(1,-38,0.5,0),
            Size=UDim2.new(0.5,-46,1,0), TextXAlignment=Enum.TextXAlignment.Right,
            TextTruncate=Enum.TextTruncate.AtEnd, TextSize=12, ZIndex=15, Parent=header}, 3, "Sub")
        local arrow = makeIcon(header, "chevron-down", 14, "Sub", {AnchorPoint=Vector2.new(1,0.5),
            Position=UDim2.new(1,-14,0.5,0), ZIndex=15}); arrow.Image.ZIndex = 15; arrow.Glyph.ZIndex = 15
        -- search + list container
        local listFrame = mk("CanvasGroup", {Name="List", Position=UDim2.fromOffset(8, (mobile and 50 or 46) + 4),
            Size=UDim2.new(1,-16,0,0), BackgroundTransparency=1, ClipsDescendants=true,
            ZIndex=24, Parent=c, GroupTransparency=1})
        local searchRow = mk("Frame", {Size=UDim2.new(1,0,0,32), BackgroundTransparency=1, Parent=listFrame})
        local searchBox = mk("Frame", {Size=UDim2.new(1,-8,0,30), Position=UDim2.fromOffset(4,1),
            BackgroundColor3=Pal.Elevated, BackgroundTransparency=0.15, Parent=searchRow})
        round(searchBox, 6)
        local sIcon = makeIcon(searchBox, "search", 14, "Sub", {AnchorPoint=Vector2.new(0,0.5),
            Position=UDim2.new(0,8,0.5,0)})
        local sText = tx("TextBox", {PlaceholderText="Search...", Position=UDim2.fromOffset(28,0),
            Size=UDim2.new(1,-36,1,0), TextSize=12, Parent=searchBox}, 2, "Text")
        inset(sText, 0, 6, 0, 0)
        local listScroll = mk("ScrollingFrame", {Position=UDim2.fromOffset(0,36), Size=UDim2.new(1,0,1,-36),
            BackgroundTransparency=1, ScrollBarThickness=3, ScrollBarImageTransparency=0.35,
            CanvasSize=UDim2.new(), AutomaticCanvasSize=Enum.AutomaticSize.Y,
            ScrollingDirection=Enum.ScrollingDirection.Y, ElasticBehavior=Enum.ElasticBehavior.Never, Parent=listFrame})
        bind(listScroll, "ScrollBarImageColor3", "Accent")
        stack(listScroll, 2); inset(listScroll, 4, 4, 4, 4)
        local obj = {Options=o.Options or {}, Value=multi and {} or nil, IsOpen=false, Filter=""}
        local firer; local rows = {}
        local function selected(opt) return multi and obj.Value[opt] == true or obj.Value == opt end
        local function orderedSelection()
            local out = {}
            for _, opt in ipairs(obj.Options) do if obj.Value[opt] then out[#out+1] = opt end end
            return out
        end
        local function summary()
            if multi then
                local list = orderedSelection()
                if #list == 0 then return "None" end
                if #list <= 2 then return table.concat(list, ", ") end
                return #list.." selected"
            end
            return obj.Value ~= nil and tostring(obj.Value) or "None"
        end
        local function current() return multi and orderedSelection() or obj.Value end
        firer = makeFirer(function()
            if multi then return table.concat(orderedSelection(), "\0") end
            return obj.Value
        end, function() local ok, err = pcall(o.Callback or function() end, current())
            if not ok then fail(c, label, err) end
        end)
        local function restyle()
            valLbl.Text = summary()
            for opt, r in pairs(rows) do
                if r.btn.Parent then
                    local on = selected(opt)
                    play(r.btn, 0.15, {BackgroundTransparency = on and 0.85 or 1})
                    r.check.Visible = on
                    r.label.TextColor3 = on and Pal.Text or Pal.Sub
                end
            end
        end
        local function layoutList()
            local visible = 0
            for _, r in pairs(rows) do if r.btn.Visible then visible = visible + 1 end end
            local h = math.min(visible * 30 + 42, 260)
            if obj.IsOpen then
                listFrame.GroupTransparency = 0
                play(listFrame, 0.28, {Size=UDim2.new(1,-16,0,h)}, Enum.EasingStyle.Back)
            else
                play(listFrame, 0.2, {Size=UDim2.new(1,-16,0,0), GroupTransparency=1}, Enum.EasingStyle.Quart, Enum.EasingDirection.In)
            end
            play(c, 0.28, {Size=UDim2.new(1,0,0,(mobile and 50 or 46) + (obj.IsOpen and (h + 8) or 0))}, Enum.EasingStyle.Quart)
            play(arrow.Image, 0.25, {Rotation = obj.IsOpen and 180 or 0})
            play(arrow.Glyph, 0.25, {Rotation = obj.IsOpen and 180 or 0})
        end
        local function rebuildRows()
            for _, r in pairs(rows) do r.btn:Destroy() end; rows = {}
            local filter = obj.Filter:lower()
            local idx = 0
            for _, opt in ipairs(obj.Options) do
                local optStr = tostring(opt)
                if filter == "" or optStr:lower():find(filter, 1, true) then
                    idx = idx + 1
                    local b = mk("TextButton", {Size=UDim2.new(1,0,0,30), BackgroundColor3=Color3.new(1,1,1),
                        BackgroundTransparency=1, LayoutOrder=idx, ZIndex=25, Parent=listScroll}); round(b, 6)
                    local l = tx("TextLabel", {Text=optStr, TextSize=12, Position=UDim2.fromOffset(10,0),
                        Size=UDim2.new(1,-36,1,0), TextTruncate=Enum.TextTruncate.AtEnd, Parent=b}, 2, "Sub")
                    local ck = mk("Frame", {AnchorPoint=Vector2.new(1,0.5), Position=UDim2.new(1,-10,0.5,0),
                        Size=UDim2.fromOffset(14,14), BackgroundColor3=Pal.Accent, Visible=false, Parent=b}); round(ck, 4)
                    local ic = makeIcon(ck, "check", 10, false, {AnchorPoint=Vector2.new(0.5,0.5), Position=UDim2.fromScale(0.5,0.5)})
                    ic.Color(Color3.new(1,1,1))
                    b.Activated:Connect(function()
                        if obj:IsLocked() then return end
                        if multi then
                            obj.Value[opt] = not obj.Value[opt] or nil
                            if not obj.Value[opt] then obj.Value[opt] = nil end
                            restyle(); firer.Fire(); queueSave()
                        else
                            obj.Value = opt; obj.IsOpen = false; restyle(); layoutList(); firer.Fire(); queueSave()
                        end
                    end)
                    b.MouseEnter:Connect(function() play(b, 0.12, {BackgroundTransparency=0.85}) end)
                    b.MouseLeave:Connect(function() if not selected(opt) then play(b, 0.15, {BackgroundTransparency=1}) end end)
                    rows[opt] = {btn=b, label=l, check=ck}
                end
            end
            restyle(); layoutList()
        end
        sText:GetPropertyChangedSignal("Text"):Connect(function()
            obj.Filter = sText.Text or ""; rebuildRows()
        end)
        local function setOpen(state)
            obj.IsOpen = state
            if state then rebuildRows()
            else layoutList() end
        end
        header.Activated:Connect(function() if obj:IsLocked() then return end setOpen(not obj.IsOpen) end)
        function obj:Set(v, silent)
            if multi then
                obj.Value = {}
                if type(v) == "table" then for _, x in ipairs(v) do obj.Value[x] = true end end
            else
                obj.Value = v
            end
            restyle()
            if silent then firer.Sync(nil) else firer.Fire() end
            queueSave()
        end
        function obj:Get() return current() end
        function obj:IsLocked() return self.Locked end
        function obj:SetLocked(v) self.Locked = v and true or false; return self end
        decorate(obj, c, o, multi and "MultiDropdown" or "Dropdown")
        restyle()
        addFlag(o.Flag, obj, o, function() return obj:Get() end, function(v) obj:Set(v, true) end)
        return obj
    end

    function E:AddDropdown(o) return buildDropdown(o, false) end
    function E:AddMultiDropdown(o) return buildDropdown(o, true) end

    -- COLOR PICKER with search (search filters preset palette)
    function E:AddColorPicker(o)
        o = o or {}
        local label = tostring(o.Name or "Color")
        local c = addCard(mobile and 48 or 44)
        local header = mk("TextButton", {Size=UDim2.new(1,0,0,mobile and 48 or 44), BackgroundTransparency=1, ZIndex=25, Parent=c})
        nameLabel(header, label, UDim2.new(1,-80,1,0))
        local swatch = mk("Frame", {AnchorPoint=Vector2.new(1,0.5), Position=UDim2.new(1,-14,0.5,0),
            Size=UDim2.fromOffset(40,20), BackgroundColor3=o.Default or Color3.fromRGB(110,145,255),
            ZIndex=16, Parent=header}); round(swatch, 6)
        outline(swatch, "Stroke", 1, 0.4)
        local listFrame = mk("CanvasGroup", {Position=UDim2.fromOffset(8, (mobile and 48 or 44) + 4),
            Size=UDim2.new(1,-16,0,0), BackgroundTransparency=1, ClipsDescendants=true,
            ZIndex=24, Parent=c, GroupTransparency=1})
        local searchRow = mk("Frame", {Size=UDim2.new(1,0,0,32), BackgroundTransparency=1, Parent=listFrame})
        local searchBox = mk("Frame", {Size=UDim2.new(1,-8,0,30), Position=UDim2.fromOffset(4,1),
            BackgroundColor3=Pal.Elevated, BackgroundTransparency=0.15, Parent=searchRow}); round(searchBox, 6)
        makeIcon(searchBox, "search", 14, "Sub", {AnchorPoint=Vector2.new(0,0.5), Position=UDim2.new(0,8,0.5,0)})
        local sText = tx("TextBox", {PlaceholderText="Search colors...", Position=UDim2.fromOffset(28,0),
            Size=UDim2.new(1,-36,1,0), TextSize=12, Parent=searchBox}, 2, "Text")
        -- preset color grid
        local presets = {
            {"Red", Color3.fromRGB(255,80,80)}, {"Green", Color3.fromRGB(80,220,120)},
            {"Blue", Color3.fromRGB(90,140,255)}, {"Purple", Color3.fromRGB(180,120,255)},
            {"Pink", Color3.fromRGB(255,120,180)}, {"Orange", Color3.fromRGB(255,160,80)},
            {"Yellow", Color3.fromRGB(255,210,90)}, {"Cyan", Color3.fromRGB(80,220,220)},
            {"White", Color3.new(1,1,1)}, {"Black", Color3.new(0,0,0)},
        }
        local gridScroll = mk("ScrollingFrame", {Position=UDim2.fromOffset(0,36), Size=UDim2.new(1,0,0,72),
            BackgroundTransparency=1, ScrollBarThickness=0, CanvasSize=UDim2.new(), AutomaticCanvasSize=Enum.AutomaticSize.Y, Parent=listFrame})
        local gridLayout = mk("UIGridLayout", {CellSize=UDim2.fromOffset(28, 28), CellPadding=UDim2.fromOffset(6,6),
            SortOrder=Enum.SortOrder.LayoutOrder, Parent=gridScroll})
        -- HSV sliders
        local hueRow = mk("Frame", {Position=UDim2.fromOffset(4,114), Size=UDim2.new(1,-8,0,16), Parent=listFrame})
        local hueBar = mk("Frame", {Size=UDim2.fromScale(1,1), Parent=hueRow}); round(hueBar, 4)
        local hueGrad = mk("UIGradient", {Color=ColorSequence.new{
            ColorSequenceKeypoint.new(0, Color3.new(1,0,0)),
            ColorSequenceKeypoint.new(0.17, Color3.new(1,1,0)),
            ColorSequenceKeypoint.new(0.33, Color3.new(0,1,0)),
            ColorSequenceKeypoint.new(0.5, Color3.new(0,1,1)),
            ColorSequenceKeypoint.new(0.67, Color3.new(0,0,1)),
            ColorSequenceKeypoint.new(0.83, Color3.new(1,0,1)),
            ColorSequenceKeypoint.new(1, Color3.new(1,0,0)),
        }, Parent=hueBar})
        local satRow = mk("Frame", {Position=UDim2.fromOffset(4,136), Size=UDim2.new(1,-8,0,16), Parent=listFrame})
        local satBar = mk("Frame", {Size=UDim2.fromScale(1,1), Parent=satRow}); round(satBar, 4)
        local satGrad = mk("UIGradient", {Color=ColorSequence.new(Color3.fromRGB(180,180,180), o.Default or Color3.fromRGB(110,145,255)), Parent=satBar})
        -- hex input
        local hexRow = mk("Frame", {Position=UDim2.fromOffset(4,158), Size=UDim2.new(1,-8,0,30), Parent=listFrame})
        local hexBox = tx("TextBox", {Text="#6E91FF", Size=UDim2.fromScale(1,1), TextSize=12,
            TextXAlignment=Enum.TextXAlignment.Center, BackgroundColor3=Pal.Elevated,
            BackgroundTransparency=0.15, Parent=hexRow}, 2, "Text")
        round(hexBox, 6)
        local obj = {Value=o.Default or Color3.fromRGB(110,145,255), IsOpen=false, Filter=""}
        local hue, sat, val = 0.62, 0.6, 1
        local firer = makeFirer(function()
            return tostring(obj.Value.R)..","..tostring(obj.Value.G)..","..tostring(obj.Value.B)
        end, function() local ok, err = pcall(o.Callback or function() end, obj.Value)
            if not ok then fail(c, label, err) end
        end)
        local function syncFromColor()
            local h, s, v = Color3.toHSV(obj.Value)
            hue, sat, val = h, s, v
            satGrad.Color = ColorSequence.new(Color3.fromRGB(180,180,180), Color3.fromHSV(hue, 1, 1))
            hexBox.Text = string.format("#%02X%02X%02X", math.floor(obj.Value.R*255+.5),
                math.floor(obj.Value.G*255+.5), math.floor(obj.Value.B*255+.5))
            swatch.BackgroundColor3 = obj.Value
        end
        function obj:Set(col, silent)
            if typeof(col) ~= "Color3" then return end
            obj.Value = col; syncFromColor()
            if silent then firer.Sync(nil) else firer.Fire() end
            queueSave()
        end
        function obj:Get() return obj.Value end
        function obj:IsLocked() return self.Locked end
        function obj:SetLocked(v) self.Locked = v and true or false; return self end
        -- build preset grid
        local function rebuildGrid()
            for _, ch in ipairs(gridScroll:GetChildren()) do
                if ch:IsA("TextButton") then ch:Destroy() end
            end
            local filter = obj.Filter:lower()
            for _, p in ipairs(presets) do
                if filter == "" or p[1]:lower():find(filter, 1, true) then
                    local sw = mk("TextButton", {BackgroundColor3=p[2], Parent=gridScroll})
                    round(sw, 6); outline(sw, "Stroke", 1, 0.4)
                    sw.Activated:Connect(function()
                        if obj:IsLocked() then return end
                        obj:Set(p[2])
                    end)
                end
            end
        end
        sText:GetPropertyChangedSignal("Text"):Connect(function()
            obj.Filter = sText.Text or ""; rebuildGrid()
        end)
        hexBox.FocusLost:Connect(function()
            local hex = hexBox.Text:gsub("#","")
            if #hex == 6 then
                local ok, col = pcall(function()
                    return Color3.fromRGB(tonumber(hex:sub(1,2),16), tonumber(hex:sub(3,4),16), tonumber(hex:sub(5,6),16))
                end)
                if ok and col then obj:Set(col) end
            end
        end)
        local function layoutList()
            local h = obj.IsOpen and 202 or 0
            if obj.IsOpen then
                listFrame.GroupTransparency = 0
                play(listFrame, 0.28, {Size=UDim2.new(1,-16,0,h)}, Enum.EasingStyle.Back)
            else
                play(listFrame, 0.2, {Size=UDim2.new(1,-16,0,0), GroupTransparency=1}, Enum.EasingStyle.Quart, Enum.EasingDirection.In)
            end
            play(c, 0.28, {Size=UDim2.new(1,0,0,(mobile and 48 or 44) + (obj.IsOpen and (h + 8) or 0))}, Enum.EasingStyle.Quart)
        end
        header.Activated:Connect(function()
            if obj:IsLocked() then return end
            obj.IsOpen = not obj.IsOpen
            if obj.IsOpen then rebuildGrid() end
            layoutList()
        end)
        syncFromColor()
        decorate(obj, c, o, "ColorPicker")
        addFlag(o.Flag, obj, o, function() return obj.Value end, function(v) obj:Set(v, true) end)
        return obj
    end

    function E:AddLabel(o)
        o = o or {}
        local label = tx("TextLabel", {Text=tostring(o.Name or ""), TextSize=o.TextSize or 13,
            Size=UDim2.new(1,0,0,0), AutomaticSize=Enum.AutomaticSize.Y, TextWrapped=true,
            TextXAlignment=Enum.TextXAlignment.Left, LayoutOrder=#parent:GetChildren(), Parent=parent}, o.Bold and 3 or 2,
            o.Tone or "Text")
        inset(label, 4, 4, 4, 4)
        return label
    end

    function E:AddDivider()
        local d = mk("Frame", {Size=UDim2.new(1,0,0,1), BackgroundColor3=Pal.Divider,
            LayoutOrder=#parent:GetChildren(), Parent=parent})
        return d
    end

    function E:AddParagraph(o)
        o = o or {}
        local c = addCard(mobile and 70 or 66)
        local t1 = tx("TextLabel", {Text=tostring(o.Title or ""), TextSize=13, Position=UDim2.fromOffset(16,10),
            Size=UDim2.new(1,-32,0,18), ZIndex=16, Parent=c}, 3)
        local t2 = tx("TextLabel", {Text=tostring(o.Content or ""), TextSize=12, Position=UDim2.fromOffset(16,32),
            Size=UDim2.new(1,-32,0,0), AutomaticSize=Enum.AutomaticSize.Y, TextWrapped=true,
            TextXAlignment=Enum.TextXAlignment.Left, ZIndex=16, Parent=c}, 1, "Sub")
        return c
    end

    function E:AddSection(sc) return E:AddSection(sc) end -- forward-declared

    return E
end

-- =========================================================
-- MAIN WINDOW
-- =========================================================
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
    if cfg.ShowLauncher ~= nil then Cactus.ShowLauncher = cfg.ShowLauncher end
    if cfg.ShowResize   ~= nil then Cactus.ShowResize   = cfg.ShowResize end
    if cfg.ShowSearch   ~= nil then Cactus.ShowSearch   = cfg.ShowSearch end
    if cfg.ShowMinimize ~= nil then Cactus.ShowMinimize = cfg.ShowMinimize end
    if cfg.ShowClose    ~= nil then Cactus.ShowClose    = cfg.ShowClose end
    if cfg.AutoShow ~= nil then Cactus.AutoShow = cfg.AutoShow ~= false end
    Hud.title = title; Watermark.text = title; Watermark.setSub(subtitle)

    if cfg.Theme and Themes[cfg.Theme] then setTheme(cfg.Theme, false) end
    if cfg.Font and Fonts[cfg.Font] then setFont(cfg.Font) end
    if cfg.Accent then setAccent(cfg.Accent, cfg.Accent2) end

    local toggleKey = cfg.ToggleKey or Enum.KeyCode.RightShift
    local Window = {Tabs={}, Name=title, Hidden=true, Minimized=false, Selected=nil,
                    Scale=1, ToggleKey=toggleKey, Cfg=cfg, Morphing=false}
    Cactus.Windows[#Cactus.Windows+1] = Window
    local searchIndex = {}

    -- OUTER SHELL (holds card + handles + dragbar)
    local shell = mk("CanvasGroup", {
        Name="Shell", AnchorPoint=Vector2.new(0.5,0.5), Position=UDim2.fromScale(0.5,0.5),
        Size=UDim2.fromOffset(baseW, baseH), BackgroundTransparency=1, GroupTransparency=1,
        Visible=false, ZIndex=10, Parent=Root,
    })
    Window.Shell = shell
    local uiScale = mk("UIScale", {Scale=0.9, Parent=shell})

    -- GLASS WINDOW CARD
    local winCard = mk("CanvasGroup", {Name="WindowCard", Size=UDim2.fromScale(1,1),
        BackgroundTransparency=0.14, Parent=shell})
    bind(winCard, "BackgroundColor3", "WindowBg")
    round(winCard, 14)
    local winStroke = outline(winCard, "Stroke", 1.2, 0.42)
    -- glass highlight gradient
    local hl = mk("Frame", {Size=UDim2.new(1,0,0,90), BackgroundTransparency=1, ZIndex=19, Parent=winCard})
    round(hl, 14)
    local hlGrad = mk("UIGradient", {Rotation=90, Color=ColorSequence.new{
        ColorSequenceKeypoint.new(0, Color3.fromRGB(255,255,255)),
        ColorSequenceKeypoint.new(1, Color3.fromRGB(255,255,255)),
    }, Transparency=NumberSequence.new{
        NumberSequenceKeypoint.new(0, 0.9),
        NumberSequenceKeypoint.new(1, 1),
    }, Parent=hl})

    local winClip = mk("Frame", {Size=UDim2.fromScale(1,1), BackgroundTransparency=1,
        ClipsDescendants=true, ZIndex=20, Parent=winCard}); round(winClip, 14)

    -- HEADER (with drag grab strip)
    local header = mk("Frame", {Name="Header", Size=UDim2.new(1,0,0,topH), BackgroundTransparency=1,
        ZIndex=22, Parent=winClip})
    local grabStrip = mk("TextButton", {Name="GrabStrip", Size=UDim2.new(1,0,1,0),
        BackgroundTransparency=1, Text="", AutoButtonColor=false, ZIndex=21, Parent=header})

    local titleLbl = tx("TextLabel", {Text=title, TextSize=14, Font=Fonts[currentFont][3],
        Position=UDim2.fromOffset(20,0), Size=UDim2.new(1,-140,1,0),
        TextXAlignment=Enum.TextXAlignment.Left, ZIndex=23, Parent=header}, 3)
    local subLbl = tx("TextLabel", {Text=subtitle, TextSize=12,
        Position=UDim2.fromOffset(20 + TextService:GetTextSize(title, 14, Fonts[currentFont][3], Vector2.new(1000,100)).X + 12, 0),
        Size=UDim2.new(1,-140,1,0), TextXAlignment=Enum.TextXAlignment.Left,
        Visible=subtitle~="", ZIndex=23, Parent=header}, 1, "Sub")

    -- Close / Minimize (right, relative so they stay inside)
    local closeBtn = mk("TextButton", {Name="Close", AnchorPoint=Vector2.new(1,0.5),
        Position=UDim2.new(1,-14,0.5,0), Size=UDim2.fromOffset(mobile and 30 or 26, mobile and 30 or 26),
        BackgroundTransparency=1, ZIndex=31, Parent=header})
    round(closeBtn, 8)
    local closeIco = makeIcon(closeBtn, "x", 16, "Sub", {AnchorPoint=Vector2.new(0.5,0.5),
        Position=UDim2.fromScale(0.5,0.5), ZIndex=32})
    closeIco.Image.ZIndex = 32; closeIco.Glyph.ZIndex = 32
    closeBtn.MouseEnter:Connect(function()
        play(closeBtn, 0.15, {BackgroundTransparency=0.8, BackgroundColor3=Status.Error})
        closeIco.Color(Color3.new(1,1,1))
    end)
    closeBtn.MouseLeave:Connect(function()
        play(closeBtn, 0.2, {BackgroundTransparency=1})
        closeIco.Color(Pal.Sub)
    end)

    local minBtn = mk("TextButton", {Name="Minimize", AnchorPoint=Vector2.new(1,0.5),
        Position=UDim2.new(1,-50,0.5,0), Size=UDim2.fromOffset(mobile and 30 or 26, mobile and 30 or 26),
        BackgroundTransparency=1, ZIndex=31, Parent=header})
    round(minBtn, 8)
    local minIco = makeIcon(minBtn, "minus", 16, "Sub", {AnchorPoint=Vector2.new(0.5,0.5),
        Position=UDim2.fromScale(0.5,0.5), ZIndex=32})
    minIco.Image.ZIndex = 32; minIco.Glyph.ZIndex = 32
    minBtn.MouseEnter:Connect(function() play(minBtn, 0.15, {BackgroundTransparency=0.8}); minIco.Color(Pal.Text) end)
    minBtn.MouseLeave:Connect(function() play(minBtn, 0.2, {BackgroundTransparency=1}); minIco.Color(Pal.Sub) end)

    -- SIDEBAR
    local sidebar = mk("Frame", {Name="Sidebar", Position=UDim2.fromOffset(0,topH),
        Size=UDim2.new(0,sideW,1,-topH), BackgroundTransparency=1, ZIndex=21, Parent=winClip})
    local sideBg = mk("Frame", {Size=UDim2.fromScale(1,1), BackgroundTransparency=0.55, ZIndex=21, Parent=sidebar})
    bind(sideBg, "BackgroundColor3", "Sidebar")

    -- SEARCH BAR (working)
    local searchBox = mk("Frame", {Position=UDim2.fromOffset(12,12), Size=UDim2.new(1,-24,0,36),
        ZIndex=22, Parent=sidebar})
    bind(searchBox, "BackgroundColor3", "Bg"); searchBox.BackgroundTransparency = 0.35
    round(searchBox, 10)
    makeIcon(searchBox, "search", 14, "Sub", {AnchorPoint=Vector2.new(0,0.5),
        Position=UDim2.new(0,10,0.5,0), ZIndex=23})
    local sText = tx("TextBox", {PlaceholderText="Search tabs...",
        Position=UDim2.fromOffset(32,0), Size=UDim2.new(1,-60,1,0), TextSize=13,
        ZIndex=23, Parent=searchBox}, 2, "Text")
    local clearBtn = mk("TextButton", {AnchorPoint=Vector2.new(1,0.5), Position=UDim2.new(1,-8,0.5,0),
        Size=UDim2.fromOffset(20,20), BackgroundTransparency=1, Visible=false, ZIndex=23, Parent=searchBox})
    local clearIco = makeIcon(clearBtn, "x", 12, "Sub", {AnchorPoint=Vector2.new(0.5,0.5), Position=UDim2.fromScale(0.5,0.5), ZIndex=24})
    clearIco.Image.ZIndex = 24; clearIco.Glyph.ZIndex = 24
    clearBtn.Activated:Connect(function() sText.Text = "" end)

    -- TAB SCROLL
    local tabScroll = mk("ScrollingFrame", {Name="TabScroll", Position=UDim2.fromOffset(10,58),
        Size=UDim2.new(1,-20,1,-118), BackgroundTransparency=1, ScrollBarThickness=0,
        CanvasSize=UDim2.new(), AutomaticCanvasSize=Enum.AutomaticSize.Y,
        ScrollingDirection=Enum.ScrollingDirection.Y, ZIndex=22, Parent=sidebar})
    stack(tabScroll, 6)

    -- PLAYER PILL (lighter, less blur)
    local playerPill = mk("TextButton", {Name="PlayerInfo", Size=UDim2.new(1,-16,0,54),
        Position=UDim2.new(0,8,1,-62), Parent=sidebar, ZIndex=15})
    bind(playerPill, "BackgroundColor3", "Surface"); playerPill.BackgroundTransparency = 0.02
    outline(playerPill, "Stroke", 1.2, 0.35)
    round(playerPill, 10)
    local pillAvatar = mk("ImageLabel", {AnchorPoint=Vector2.new(0,0.5), Position=UDim2.new(0,8,0.5,0),
        Size=UDim2.fromOffset(36,36), ZIndex=16, Parent=playerPill})
    bind(pillAvatar, "BackgroundColor3", "Elevated"); round(pillAvatar, 8)
    task.spawn(function()
        local ok, img = pcall(function()
            return Players:GetUserThumbnailAsync(LocalPlayer.UserId, Enum.ThumbnailType.HeadShot, Enum.ThumbnailSize.Size150x150)
        end)
        if ok and img and pillAvatar.Parent then pillAvatar.Image = img end
    end)
    tx("TextLabel", {Text=LocalPlayer.DisplayName, TextSize=12, Font=Fonts[currentFont][3],
        Position=UDim2.fromOffset(52,10), Size=UDim2.new(1,-60,0,16),
        TextXAlignment=Enum.TextXAlignment.Left, TextTruncate=Enum.TextTruncate.AtEnd, ZIndex=16, Parent=playerPill}, 3)
    tx("TextLabel", {Text="@"..LocalPlayer.Name, TextSize=10, Position=UDim2.fromOffset(52,26),
        Size=UDim2.new(1,-60,0,14), TextXAlignment=Enum.TextXAlignment.Left,
        TextTruncate=Enum.TextTruncate.AtEnd, ZIndex=16, Parent=playerPill}, 1, "Sub")

    -- CONTENT
    local contentWrap = mk("Frame", {Name="ContentWrap", Position=UDim2.fromOffset(sideW, topH),
        Size=UDim2.new(1,-sideW,1,-topH), BackgroundTransparency=1,
        ClipsDescendants=true, ZIndex=21, Parent=winClip})
    local content = mk("Frame", {Name="Content", Size=UDim2.fromScale(1,1),
        BackgroundTransparency=1, ClipsDescendants=true, ZIndex=22, Parent=contentWrap})
    Window.Content = content

    -- DRAG BAR (below window, centered) — for off-screen recovery
    local dragBar = mk("TextButton", {Name="DragBar", AnchorPoint=Vector2.new(0.5,0),
        Position=UDim2.new(0.5, 0, 1, 6), Size=UDim2.fromOffset(120, 6),
        BackgroundColor3=Pal.Accent, BackgroundTransparency=0.55, ZIndex=25, Parent=shell})
    round(dragBar, 3)
    outline(dragBar, "Accent", 1, 0.7)

    -- RESIZE CORNER (outside window, takes UICorner shape)
    local resizeCorner = mk("TextButton", {Name="ResizeCorner", AnchorPoint=Vector2.new(1,1),
        Position=UDim2.new(1, 8, 1, 8), Size=UDim2.fromOffset(28,28),
        BackgroundColor3=Pal.Accent, BackgroundTransparency=0.35, ZIndex=40, Parent=shell})
    round(resizeCorner, 14)
    local rcIcon = makeIcon(resizeCorner, "chevron-right", 14, false,
        {AnchorPoint=Vector2.new(0.5,0.5), Position=UDim2.fromScale(0.5,0.5), ZIndex=41, Rotation=45})
    rcIcon.Image.ZIndex = 41; rcIcon.Glyph.ZIndex = 41
    rcIcon.Image.Rotation = 45; rcIcon.Glyph.Rotation = 45
    rcIcon.Color(Color3.new(1,1,1))

    -- resizing
    local resizing, resizeStart = false, nil
    local minW, minH = 380, 260
    resizeCorner.InputBegan:Connect(function(input)
        if not isPointer(input) then return end
        if Window.Hidden or Window.Minimized then return end
        resizing = true; resizeStart = v2(input)
        play(resizeCorner, 0.15, {BackgroundTransparency=0.1})
    end)
    keep(UserInputService.InputChanged:Connect(function(input)
        if not resizing then return end
        local isMouse = input.UserInputType == Enum.UserInputType.MouseMovement and UserInputService:IsMouseButtonPressed(Enum.UserInputType.MouseButton1)
        local isTouch = input.UserInputType == Enum.UserInputType.Touch
        if not isMouse and not isTouch then return end
        local d = Vector2.new(input.Position.X, input.Position.Y) - resizeStart
        local sc = math.max(uiScale.Scale, 0.01)
        local curW = shell.AbsoluteSize.X / sc
        local curH = shell.AbsoluteSize.Y / sc
        local newW = math.max(minW, curW + d.X / sc)
        local newH = math.max(minH, curH + d.Y / sc)
        shell.Size = UDim2.fromOffset(newW, newH)
    end))
    keep(UserInputService.InputEnded:Connect(function(input)
        if not resizing then return end
        if input.UserInputType ~= Enum.UserInputType.MouseButton1 and input.UserInputType ~= Enum.UserInputType.Touch then return end
        resizing = false
        play(resizeCorner, 0.25, {BackgroundTransparency=0.35})
    end))

    -- LAUNCHER (draggable with bounce, icons, glassy)
    local launcher = mk("TextButton", {Name="Launcher", AnchorPoint=Vector2.new(0.5,0),
        Position=UDim2.new(0.5,0,0,20), Size=UDim2.fromOffset(220, 54),
        BackgroundColor3=Pal.Surface, BackgroundTransparency=0.05, Visible=false, ZIndex=250, Parent=Root})
    round(launcher, 16)
    local launcherStroke = outline(launcher, "Stroke", 1.4, 0.35)
    launcherStroke:SetAttribute("_baseTrans", 0.35)
    local launcherIco = makeIcon(launcher, ALWAYS_ICON, 22, "Accent",
        {AnchorPoint=Vector2.new(0,0.5), Position=UDim2.new(0,16,0.5,0), ZIndex=252})
    launcherIco.Image.ZIndex = 252; launcherIco.Glyph.ZIndex = 252
    local launcherTitle = tx("TextLabel", {Text=title, TextSize=14, Font=Fonts[currentFont][3],
        Position=UDim2.fromOffset(48,0), Size=UDim2.new(1,-60,1,0),
        TextXAlignment=Enum.TextXAlignment.Left, ZIndex=252, Parent=launcher}, 3)
    launcherScale = mk("UIScale", {Scale=0, Parent=launcher})
    local launcherScale = launcherScale
    Window.Launcher = launcher

    local function showLauncher(on)
        if on then
            launcher.BackgroundTransparency = 0.05; launcherStroke.Transparency = 0.55
            launcher.Visible = true; launcherScale.Scale = 0.2
            play(launcherScale, 0.5, {Scale=1}, Enum.EasingStyle.Back, Enum.EasingDirection.Out)
        else
            play(launcherScale, 0.25, {Scale=0}, Enum.EasingStyle.Quint, Enum.EasingDirection.In)
            task.delay(0.28, function() launcher.Visible = false end)
        end
    end

    local show, hide
    launcher.Activated:Connect(function() show(true) end)
    -- draggable launcher with bounce
    makeDraggable({launcher}, launcher, {
        smoothing = 26,
        clamp = function(p)
            local v, s = viewport(), launcher.AbsoluteSize
            return Vector2.new(math.clamp(p.X, 4, math.max(4, v.X - s.X - 4)),
                               math.clamp(p.Y, 4, math.max(4, v.Y - s.Y - 4)))
        end,
    })

    -- Window Scale fits viewport
    local activeScale = 1
    local function fitScale()
        local v = viewport()
        local fit = math.min((v.X - 40) / baseW, (v.Y - 40) / baseH, 1)
        return math.max(fit, 0.5) * Window.Scale
    end
    local function applyScale(animated)
        activeScale = fitScale()
        if animated then play(uiScale, 0.3, {Scale=activeScale}) else uiScale.Scale = activeScale end
    end

    local closeToken = 0
    show = function(fromMorph)
        Window.Morphing = false; Window.Hidden = false; Window.Minimized = false
        applyScale(false); shell.Position = UDim2.fromScale(0.5, 0.5)
        closeToken = closeToken + 1
        shell.Visible = true
        if fromMorph and launcher.Visible then
            Window.Morphing = true
            play(launcher, 0.3, {BackgroundTransparency=1})
            play(launcherScale, 0.3, {Scale=0.15})
            shell.GroupTransparency = 1; uiScale.Scale = activeScale * 0.8
            play(uiScale, 0.5, {Scale=activeScale}, Enum.EasingStyle.Back)
            play(shell, 0.3, {GroupTransparency=0}, Enum.EasingStyle.Quart, Enum.EasingDirection.Out)
            task.delay(0.35, function() launcher.Visible = false; Window.Morphing = false end)
        else
            shell.GroupTransparency = 1; uiScale.Scale = activeScale * 0.85
            play(uiScale, 0.5, {Scale=activeScale}, Enum.EasingStyle.Elastic)
            play(shell, 0.3, {GroupTransparency=0}, Enum.EasingStyle.Quart, Enum.EasingDirection.Out)
            if Cactus.ShowLauncher then showLauncher(false) end
        end
        play(CactusBlur, 0.5, {Size=16})
    end

    hide = function(toMorph)
        Window.Morphing = false; Window.Hidden = true
        closeToken = closeToken + 1; local mine = closeToken
        if toMorph and Cactus.ShowLauncher then
            Window.Morphing = true
            play(shell, 0.3, {GroupTransparency=1}, Enum.EasingStyle.Quart, Enum.EasingDirection.In)
            play(uiScale, 0.3, {Scale=activeScale * 0.85}, Enum.EasingStyle.Quart, Enum.EasingDirection.In)
            task.delay(0.32, function()
                if mine ~= closeToken then return end
                shell.Visible = false
                showLauncher(true)
            end)
        else
            local tw = play(uiScale, 0.22, {Scale=activeScale * 0.9}, Enum.EasingStyle.Quint, Enum.EasingDirection.In)
            play(shell, 0.22, {GroupTransparency=1}, Enum.EasingStyle.Quint, Enum.EasingDirection.In)
            after(tw, function() if Window.Hidden and mine == closeToken then shell.Visible = false end end)
        end
        play(CactusBlur, 0.35, {Size=0})
    end

    Window.Show = function() show(false) end
    Window.Hide = function() hide(true) end
    function Window:Toggle()
        if Window.Morphing then return end
        if Window.Hidden then show(true) else hide(true) end
    end

    -- Close button asks to confirm and fully destroys
    closeBtn.Activated:Connect(function()
        local dlg = Cactus:Dialog({
            Title = "Are You Sure To Close The Script?",
            Content = "This will unload the entire UI. Any unsaved changes may be lost.",
            Buttons = {
                {Name="Cancel"},
                {Name="Close", Primary=true, Danger=true, Callback=function()
                    pcall(function() if Cactus.SaveConfig then Cactus:SaveProfile() end end)
                    Cactus:Destroy()
                end},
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

    -- Window drag (via header strip AND drag bar)
    makeDraggable({grabStrip, dragBar}, shell, {
        smoothing = 28,
        clamp = function(topLeft)
            local v = viewport(); local s = shell.AbsoluteSize
            return Vector2.new(math.clamp(topLeft.X, 4, math.max(4, v.X - s.X - 4)),
                               math.clamp(topLeft.Y, 4, math.max(4, v.Y - s.Y - 4)))
        end,
    })

    -- SEARCH (filters tabs)
    local function applyFilter()
        local q = (sText.Text or ""):lower()
        clearBtn.Visible = q ~= ""
        for _, t in ipairs(Window.Tabs) do
            local match = q == "" or t.Name:lower():find(q, 1, true)
            t.Button.Visible = match
        end
    end
    sText:GetPropertyChangedSignal("Text"):Connect(applyFilter)
    clearBtn.Activated:Connect(function() sText.Text = ""; applyFilter() end)

    -- Keyboard shortcut: Escape closes popup, but not the window
    keep(UserInputService.InputBegan:Connect(function(input, gpe)
        if gpe then return end
        if input.KeyCode == Enum.KeyCode.Escape and Window.Selected then
            -- clear focus
        end
    end))

    -- Popup (for context menus, etc. — kept for API compat)
    local Popup = {current = nil}
    local catcher = mk("TextButton", {Name="PopupCatcher", Size=UDim2.fromScale(1,1),
        BackgroundTransparency=1, Visible=false, ZIndex=60, Parent=Root})
    catcher.Activated:Connect(function() if Popup.current then Popup.close(Popup.current) end end)
    function Popup.close(cur, instant)
        cur = cur or Popup.current
        if not cur then return end
        Popup.current = nil; catcher.Visible = false
        if cur.follow then cur.follow:Disconnect() end
        if instant then cur.frame:Destroy(); return end
        play(cur.frame, 0.2, {Size=UDim2.fromOffset(cur.w, 0)}, Enum.EasingStyle.Quart, Enum.EasingDirection.In)
        for _, d in ipairs(cur.frame:GetDescendants()) do
            if d:IsA("UIStroke") then play(d, 0.2, {Transparency=1}, Enum.EasingStyle.Quart, Enum.EasingDirection.In) end
        end
        task.delay(0.3, function() if cur.frame.Parent then cur.frame:Destroy() end end)
    end

    -- Build parts
    Window._parts = {
        shell=shell, winCard=winCard, winClip=winClip, header=header, sidebar=sidebar, sideBg=sideBg,
        contentWrap=contentWrap, content=content, tabScroll=tabScroll, uiScale=uiScale,
        applyScale=applyScale, topH=topH, mobile=mobile, searchIndex=searchIndex,
        baseW=baseW, baseH=baseH, launcher=launcher, searchBox=searchBox, sText=sText,
        resizeCorner=resizeCorner, dragBar=dragBar, playerPill=playerPill,
    }

    if not Cactus.ShowLauncher then launcher.Visible = false end
    if not Cactus.ShowResize then resizeCorner.Visible = false end
    if not Cactus.ShowMinimize then minBtn.Visible = false end
    if not Cactus.ShowClose then closeBtn.Visible = false end
    if not Cactus.ShowSearch then searchBox.Visible = false end

    -- Re-apply scale on viewport change
    keep(workspace:GetPropertyChangedSignal("CurrentCamera"):Connect(function() applyScale(true) end))

    -- =========================================================
    -- TAB METHODS
    -- =========================================================
    function Window:SelectTab(target, instant) TabImpl.select(self, target, instant) end
    function Window:AddTab(tcfg)
        tcfg = tcfg or {}
        local name = tostring(tcfg.Name or "Tab")
        local pendingBuilder = type(tcfg.Builder) == "function" and tcfg.Builder or nil
        local tabBuilt = false
        local Tab = {Name=name, Sections={}, Window=Window}
        local index = #Window.Tabs + 1
        Tab.Index = index

        -- Bubble (iPhone-style pill)
        local bubbleHolder = mk("Frame", {Size=UDim2.new(1,0,0,mobile and 42 or 38),
            BackgroundTransparency=1, LayoutOrder=index, ZIndex=16, Parent=tabScroll})
        local btn = mk("TextButton", {Name="Tab_"..name, Size=UDim2.fromScale(1,1),
            BackgroundTransparency=1, ZIndex=17, Parent=bubbleHolder})
        Tab.Button = btn
        local bubble = mk("Frame", {Size=UDim2.fromScale(1,1), BackgroundColor3=Pal.Surface,
            BackgroundTransparency=0.55, ZIndex=17, Parent=btn})
        round(bubble, (mobile and 42 or 38)/2) -- full pill
        local bubbleStroke = outline(bubble, "Stroke", 1, 0.5)
        Tab.Bubble = bubble; Tab.BubbleStroke = bubbleStroke
        local ico = makeIcon(btn, tcfg.Icon or "chevron-right", 16, "Sub",
            {AnchorPoint=Vector2.new(0,0.5), Position=UDim2.new(0,14,0.5,0), ZIndex=18})
        ico.Image.ZIndex = 18; ico.Glyph.ZIndex = 18
        Tab.IconObj = ico
        local tabLabel = tx("TextLabel", {Text=name, TextSize=13,
            Position=UDim2.new(0,42,0,0), Size=UDim2.new(1,-52,1,0),
            TextXAlignment=Enum.TextXAlignment.Left, ZIndex=18, Parent=btn}, 3, "Sub")
        Tab.Label = tabLabel
        function Tab:SetIcon(id) ico.Set(id) end

        local page = mk("CanvasGroup", {Name="Page_"..name, Size=UDim2.fromScale(1,1),
            BackgroundTransparency=1, GroupTransparency=1, Visible=false, ZIndex=23, Parent=content})
        local scroll = mk("ScrollingFrame", {Name="Scroll", Size=UDim2.fromScale(1,1),
            BackgroundTransparency=1, ScrollBarThickness=4, ScrollBarImageTransparency=0.35,
            CanvasSize=UDim2.new(), AutomaticCanvasSize=Enum.AutomaticSize.Y,
            ScrollingDirection=Enum.ScrollingDirection.Y, ElasticBehavior=Enum.ElasticBehavior.Never, ZIndex=23, Parent=page})
        bind(scroll, "ScrollBarImageColor3", "Stroke")
        inset(scroll, 20, 20, 20, 20); stack(scroll, 12)
        Tab.Page, Tab.Scroll = page, scroll
        local scrollMemory = 0
        Tab.Remember = function() scrollMemory = scroll.CanvasPosition.Y end
        Tab.Restore = function() scroll.CanvasPosition = Vector2.new(0, scrollMemory) end
        Window.Tabs[index] = Tab

        btn.MouseEnter:Connect(function()
            if Window.Selected ~= Tab then
                play(bubble, 0.15, {BackgroundTransparency=0.4})
                ico.Color(Pal.Text)
            end
        end)
        btn.MouseLeave:Connect(function()
            if Window.Selected ~= Tab then
                play(bubble, 0.2, {BackgroundTransparency=0.55})
                ico.Color(Pal.Sub)
            end
        end)
        btn.InputBegan:Connect(function(i) if isPointer(i) then TabImpl.select(Window, Tab) end end)

        if #Window.Tabs == 1 then
            task.defer(function() task.wait(); TabImpl.select(Window, Tab, true) end)
        end

        local tabApi = ElementFactory(Window, Tab, scroll, nil)
        tabApi.Window = Window; tabApi.Tab = Tab

        -- Sections & sub-tabs
        function Tab:_EnsureBuilt()
            if tabBuilt then return end
            tabBuilt = true
            if pendingBuilder then pcall(pendingBuilder, tabApi) end
        end
        function tabApi:AddSubTab(subName) return tabApi:AddSection({Name=tostring(subName or "Tab")}) end
        function tabApi:AddSection(sc)
            sc = type(sc) == "table" and sc or {Name = sc}
            local secName = tostring(sc.Name or "Section")
            local holder = mk("Frame", {Name="Section_"..secName, Size=UDim2.new(1,0,0,0),
                AutomaticSize=Enum.AutomaticSize.Y, BackgroundTransparency=1,
                LayoutOrder=#Tab.Sections + 1, ZIndex=23, Parent=scroll})
            stack(holder, 8)
            local head = mk("TextButton", {Size=UDim2.new(1,0,0,mobile and 34 or 30),
                BackgroundTransparency=1, LayoutOrder=0, ZIndex=24, Parent=holder})
            local secLabel = tx("TextLabel", {Text=string.upper(secName), TextSize=12,
                Position=UDim2.fromOffset(4,0), Size=UDim2.new(1,-30,1,0),
                ZIndex=25, Parent=head}, 3, "Sub")
            local chev = makeIcon(head, "chevron-down", 14, "Sub",
                {AnchorPoint=Vector2.new(1,0.5), Position=UDim2.new(1,-4,0.5,0), ZIndex=25})
            chev.Image.ZIndex = 25; chev.Glyph.ZIndex = 25
            local bodyClip = mk("Frame", {Name="Body", Size=UDim2.new(1,0,0,0),
                AutomaticSize=Enum.AutomaticSize.Y, BackgroundTransparency=1, LayoutOrder=1,
                ZIndex=24, Parent=holder})
            stack(bodyClip, 8)
            local section = ElementFactory(Window, Tab, bodyClip, secName)
            section.Holder = holder
            Tab.Sections[#Tab.Sections+1] = section

            local collapsed = false; local fullSize = 0; local collapseTween
            local function setCollapsed(state)
                if collapsed == state then return end
                collapsed = state
                if collapseTween then collapseTween:Cancel() end
                if state then
                    fullSize = bodyClip.AbsoluteSize.Y / math.max(uiScale.Scale, 0.01)
                    bodyClip.AutomaticSize = Enum.AutomaticSize.None
                    bodyClip.ClipsDescendants = true
                    bodyClip.Size = UDim2.new(1, 0, 0, fullSize)
                    collapseTween = play(bodyClip, 0.32, {Size=UDim2.new(1, 0, 0, 0)},
                        Enum.EasingStyle.Quint, Enum.EasingDirection.InOut)
                    play(chev.Image, 0.25, {Rotation=-90}); play(chev.Glyph, 0.25, {Rotation=-90})
                else
                    play(chev.Image, 0.25, {Rotation=0}); play(chev.Glyph, 0.25, {Rotation=0})
                    local target = fullSize
                    bodyClip.Size = UDim2.new(1, 0, 0, 0)
                    bodyClip.AutomaticSize = Enum.AutomaticSize.Y
                    task.defer(function()
                        if collapsed then return end
                        local measured = bodyClip.AbsoluteSize.Y / math.max(uiScale.Scale, 0.01)
                        if measured > 0 then target = measured end
                        bodyClip.AutomaticSize = Enum.AutomaticSize.None
                        bodyClip.ClipsDescendants = true
                        collapseTween = play(bodyClip, 0.34, {Size=UDim2.new(1, 0, 0, target)},
                            Enum.EasingStyle.Quint, Enum.EasingDirection.InOut)
                        after(collapseTween, function()
                            if not collapsed then
                                bodyClip.AutomaticSize = Enum.AutomaticSize.Y
                                bodyClip.ClipsDescendants = false
                            end
                        end)
                    end)
                end
            end
            head.InputBegan:Connect(function(i)
                if not isPointer(i) then return end
                if sc.Collapsible == false then return end
                setCollapsed(not collapsed)
            end)
            head.MouseEnter:Connect(function() secLabel.TextColor3 = Pal.Text end)
            head.MouseLeave:Connect(function() secLabel.TextColor3 = Pal.Sub end)
            if sc.Collapsible == false then chev.Holder.Visible = false end
            if sc.Collapsed then task.defer(function() setCollapsed(true) end) end
            function section:SetName(n) secLabel.Text = string.upper(tostring(n)) end
            function section:Collapse(state) setCollapsed(state ~= false) end
            function section:IsCollapsed() return collapsed end
            return section
        end

        -- Wire tabs list to searchIndex
        searchIndex[#searchIndex+1] = Tab
        return tabApi
    end

    return Window
end

-- =========================================================
-- FLAG REGISTRATION
-- =========================================================
registerFlag = function(flag, ref)
    if not flag then return end
    if not flagRefs[flag] then flagOrder[#flagOrder+1] = flag end
    flagRefs[flag] = ref
end

-- =========================================================
-- HUD / WATERMARK exports
-- =========================================================
Cactus._fireAd = function()
    pcall(function()
        Cactus:MakeNotification({Name="CactusLib", Content="Enjoying the UI? Star us on GitHub!", Type="Info", Icon="cactus", Time=5})
    end)
end
Cactus._startAds = function()
    task.spawn(function() task.wait(1.5) Cactus._fireAd() end)
    task.spawn(function() while true do task.wait(Cactus.AdInterval or 600); Cactus._fireAd() end end)
end

return Cactus