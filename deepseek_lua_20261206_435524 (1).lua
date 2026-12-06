--[[ CactusLib | v9.5 (Quality Overhaul - Fully Fixed) ]]

local UserInputService = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")
local RunService = game:GetService("RunService")
local Players = game:GetService("Players")
local HttpService = game:GetService("HttpService")
local Stats = game:GetService("Stats")
local TextService = game:GetService("TextService")
local Lighting = game:GetService("Lighting")

local LocalPlayer = Players.LocalPlayer
local env = (getgenv and getgenv()) or _G
if type(env.CactusLibInstance) == "table" and type(env.CactusLibInstance.Destroy) == "function" then
    pcall(env.CactusLibInstance.Destroy, env.CactusLibInstance)
end

local Cactus = {
    Version = "9.5.0", Windows = {}, IsMobile = UserInputService.TouchEnabled and not UserInputService.KeyboardEnabled, ShowLauncher = true
}
env.CactusLibInstance = Cactus

local conns = {}
local function keep(c) conns[#conns + 1] = c return c end

local CactusBlur = Instance.new("BlurEffect")
CactusBlur.Size = 0
CactusBlur.Parent = Lighting

local Themes = {
    Midnight = {Bg=Color3.fromRGB(12,12,14), Surface=Color3.fromRGB(24,24,27), Elevated=Color3.fromRGB(36,36,40), Stroke=Color3.fromRGB(54,54,60), Text=Color3.fromRGB(240,240,245), Sub=Color3.fromRGB(140,140,150), Accent=Color3.fromRGB(110,140,255), Accent2=Color3.fromRGB(176,120,255), WindowBg=Color3.fromRGB(14,14,18), Sidebar=Color3.fromRGB(20,20,22)},
    MacOS = {Bg=Color3.fromRGB(242,243,248), Surface=Color3.fromRGB(255,255,255), Elevated=Color3.fromRGB(245,246,250), Stroke=Color3.fromRGB(210,214,222), Text=Color3.fromRGB(24,26,34), Sub=Color3.fromRGB(120,124,138), Accent=Color3.fromRGB(94,132,245), Accent2=Color3.fromRGB(140,170,255), WindowBg=Color3.fromRGB(247,248,252), Sidebar=Color3.fromRGB(247,248,252)},
    Cactus = {Bg=Color3.fromRGB(20,26,22), Surface=Color3.fromRGB(30,40,32), Elevated=Color3.fromRGB(42,56,44), Stroke=Color3.fromRGB(58,78,60), Text=Color3.fromRGB(243,248,241), Sub=Color3.fromRGB(151,173,153), Accent=Color3.fromRGB(88,200,120), Accent2=Color3.fromRGB(180,220,90), WindowBg=Color3.fromRGB(22,30,24), Sidebar=Color3.fromRGB(20,26,22)},
    Amoled = {Bg=Color3.fromRGB(0,0,0), Surface=Color3.fromRGB(12,12,14), Elevated=Color3.fromRGB(22,22,26), Stroke=Color3.fromRGB(38,38,46), Text=Color3.fromRGB(245,245,248), Sub=Color3.fromRGB(140,140,152), Accent=Color3.fromRGB(110,200,255), Accent2=Color3.fromRGB(170,140,255), WindowBg=Color3.fromRGB(0,0,0), Sidebar=Color3.fromRGB(0,0,0)},
}
local Pal = Themes.Midnight
local function loadPalette(name) local t = Themes[name] or Themes.Midnight for k, v in pairs(t) do Pal[k] = v end end

local Status = {Info=Color3.fromRGB(150,150,150), Success=Color3.fromRGB(78,214,140), Error=Color3.fromRGB(255,90,102)}
local Fonts = {Modern={Enum.Font.Gotham,Enum.Font.GothamMedium,Enum.Font.GothamBold}}
local currentFont = "Modern"
local animSpeed = 1
local currentScale = 1

local Root = Instance.new("ScreenGui")
Root.Name = "CactusLib"
Root.ResetOnSpawn = false
Root.IgnoreGuiInset = true
Root.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
Root.DisplayOrder = 9999
Root.Parent = LocalPlayer:WaitForChild("PlayerGui")

local function play(obj, dur, props, style)
    if not obj or not obj.Parent then return end
    local tw = TweenService:Create(obj, TweenInfo.new(dur / animSpeed, style or Enum.EasingStyle.Quint, Enum.EasingDirection.Out), props)
    tw:Play() return tw
end
local function mk(class, props) local i = Instance.new(class) for k,v in pairs(props) do i[k]=v end if i:IsA("GuiObject") then i.BorderSizePixel=0 end if i:IsA("TextButton") then i.Text="" i.AutoButtonColor=false end return i end
local function round(p,r) mk("UICorner",{CornerRadius=UDim.new(0,r),Parent=p}) end
local function outline(p,c,t,tr) local s=mk("UIStroke",{Thickness=t,Transparency=tr,ApplyStrokeMode=Enum.ApplyStrokeMode.Border,Color=c,Parent=p}) return s end
local function tx(class, props, weight, tone) local o = mk(class, props) o.BackgroundTransparency = 1 o.Font = Fonts[currentFont][weight or 2] o.TextSize = 13 o.Text = props.Text or "" o.TextColor3 = Pal[tone] or Pal.Text return o end
local function inset(p,t,r,b,l) mk("UIPadding",{PaddingTop=UDim.new(0,t),PaddingRight=UDim.new(0,r),PaddingBottom=UDim.new(0,b),PaddingLeft=UDim.new(0,l),Parent=p}) end
local function stack(p,gap,dir) mk("UIListLayout",{SortOrder=Enum.SortOrder.LayoutOrder,Padding=UDim.new(0,gap),FillDirection=dir or Enum.FillDirection.Vertical,Parent=p}) end

local IconMap = {}
pcall(function()
    local raw = game:HttpGet("https://raw.githubusercontent.com/evoincorp/lucideblox/master/src/modules/util/icons.json")
    local decoded = HttpService:JSONDecode(raw)
    for name, val in pairs(decoded.icons or decoded) do
        if type(val) == "table" and val[1] then
            IconMap[name] = { id = val[1], w = val[2][1], h = val[2][2], x = val[3][1], y = val[3][2] }
        elseif type(val) == "string" then IconMap[name] = { url = val } end
    end
end)
local function makeIcon(parent, name, size, color, props)
    local f = mk("Frame", props or {}) f.Size = UDim2.fromOffset(size,size) f.BackgroundTransparency = 1 f.Parent = parent
    local i = mk("ImageLabel", {Size=UDim2.fromScale(1,1),BackgroundTransparency=1,Parent=f})
    if IconMap[name] then
        if IconMap[name].id then
            i.Image = "rbxassetid://"..IconMap[name].id
            i.ImageRectSize = Vector2.new(IconMap[name].w, IconMap[name].h)
            i.ImageRectOffset = Vector2.new(IconMap[name].x, IconMap[name].y)
        else i.Image = IconMap[name].url end
    else i.Image = "rbxassetid://72356031828033" end
    i.ImageColor3 = color or Pal.Text
    return i
end
local function isPointer(i) return i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch end

local function makeDraggable(handles, target, opts)
    opts = opts or {}
    local dragging, startPos, startInput = false, Vector2.zero, Vector2.zero
    for _, h in ipairs(handles) do
        h.InputBegan:Connect(function(i)
            if isPointer(i) then dragging = true startPos = target.Position startInput = Vector2.new(i.Position.X, i.Position.Y) end
        end)
    end
    keep(UserInputService.InputChanged:Connect(function(i)
        if not dragging then return end
        local isMouse = i.UserInputType == Enum.UserInputType.MouseMovement and UserInputService:IsMouseButtonPressed(Enum.MouseButton1)
        if isMouse or i.UserInputType == Enum.UserInputType.Touch then
            local delta = Vector2.new(i.Position.X, i.Position.Y) - startInput
            local newPos = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y)
            if opts.clamp then
                local cx = math.clamp(newPos.X.Offset, 0, Root.AbsoluteSize.X - target.AbsoluteSize.X)
                local cy = math.clamp(newPos.Y.Offset, 0, Root.AbsoluteSize.Y - target.AbsoluteSize.Y)
                newPos = UDim2.fromOffset(cx, cy)
            end
            target.Position = newPos
            if opts.onMove then opts.onMove() end
        end
    end))
    keep(UserInputService.InputEnded:Connect(function(i) if isPointer(i) then dragging = false end end))
end

local Notes = {active = {}, queue = {}}
local noteLayer = mk("Frame", {Size=UDim2.fromScale(1,1),BackgroundTransparency=1,Parent=Root})

local function layoutNotes()
    for idx, n in ipairs(Notes.active) do
        local sc = math.max(0.7, 1 - (idx-1)*0.05)
        n.scale.Scale = sc
        local yPos = 16 + (idx-1)*12
        play(n.frame, 0.3, {Position = UDim2.new(1, -16, 0, yPos), Size = UDim2.fromOffset(300, n.height)}, Enum.EasingStyle.Quart)
    end
end

function Cactus:MakeNotification(cfg)
    local w = 300
    local frame = mk("CanvasGroup", {AnchorPoint=Vector2.new(1,0), Position=UDim2.new(1,120,0,16), Size=UDim2.fromOffset(w,64), BackgroundColor3=Pal.Surface, BackgroundTransparency=0.05, GroupTransparency=1, Parent=noteLayer})
    round(frame, 10) outline(frame, Pal.Stroke, 1, 0.4)
    local scale = mk("UIScale", {Scale=0.85, Parent=frame})
    
    -- Icon on side centered
    local iw = mk("Frame", {Position=UDim2.new(0,14,0.5,0), AnchorPoint=Vector2.new(0,0.5), Size=UDim2.fromOffset(24,24), BackgroundTransparency=1, Parent=frame})
    makeIcon(iw, cfg.Icon or "bell", 20, Status[cfg.Type] or Pal.Accent, {Size=UDim2.fromScale(1,1)})
    
    -- Text next to icon
    local th = mk("Frame", {Position=UDim2.fromOffset(50,0), AnchorPoint=Vector2.new(0,0.5), Size=UDim2.new(1,-64,0,0), AutomaticSize=Enum.AutomaticSize.Y, BackgroundTransparency=1, Parent=frame})
    stack(th, 2)
    tx("TextLabel", {Text=tostring(cfg.Name or "Notification"), Size=UDim2.new(1,0,0,16), TextXAlignment=Enum.TextXAlignment.Left, Parent=th}, 3)
    tx("TextLabel", {Text=tostring(cfg.Content or ""), Size=UDim2.new(1,0,0,0), AutomaticSize=Enum.AutomaticSize.Y, TextWrapped=true, TextXAlignment=Enum.TextXAlignment.Left, Parent=th}, 1, "Sub")
    
    local n = {frame=frame, scale=scale, height=64}
    table.insert(Notes.active, 1, n)
    
    task.defer(function()
        play(frame, 0.4, {GroupTransparency=0}, Enum.EasingStyle.Quart)
        layoutNotes()
    end)
    
    task.delay(tonumber(cfg.Time) or 4, function()
        if not frame.Parent then return end
        -- Entire frame fades out at once
        play(frame, 0.3, {GroupTransparency=1}, Enum.EasingStyle.Quart)
        play(frame, 0.3, {Position=UDim2.new(1,120,0,frame.Position.Y.Offset)}, Enum.EasingStyle.Quart)
        task.delay(0.3, function()
            frame:Destroy()
            for i, v in ipairs(Notes.active) do if v.frame == frame then table.remove(Notes.active, i) break end end
            layoutNotes()
        end)
    end)
end

function Cactus:Dialog(cfg)
    local layer = mk("TextButton", {Size=UDim2.fromScale(1,1), BackgroundColor3=Color3.new(), BackgroundTransparency=0.5, Parent=Root})
    local box = mk("Frame", {AnchorPoint=Vector2.new(0.5,0.5), Position=UDim2.fromScale(0.5,0.5), Size=UDim2.fromOffset(300,140), BackgroundColor3=Pal.Surface, Parent=layer})
    round(box, 10) outline(box, Pal.Stroke, 1, 0.2)
    tx("TextLabel", {Text=tostring(cfg.Title), TextSize=16, Position=UDim2.fromOffset(20,20), Size=UDim2.new(1,-40,0,20), Parent=box}, 3)
    tx("TextLabel", {Text=tostring(cfg.Content), TextSize=13, Position=UDim2.fromOffset(20,45), Size=UDim2.new(1,-40,0,40), TextWrapped=true, Parent=box}, 1, "Sub")
    
    local btnRow = mk("Frame", {Position=UDim2.new(0,20,1,-50), Size=UDim2.new(1,-40,0,30), BackgroundTransparency=1, Parent=box})
    stack(btnRow, 10, Enum.FillDirection.Horizontal)
    for _, b in ipairs(cfg.Buttons) do
        local btn = tx("TextButton", {Text=tostring(b.Name), Size=UDim2.new(0.5,-5,1,0), BackgroundTransparency=0, BackgroundColor3=b.Danger and Status.Error or (b.Primary and Pal.Accent or Pal.Elevated), TextXAlignment=Enum.TextXAlignment.Center, Parent=btnRow}, 3)
        round(btn, 6)
        btn.Activated:Connect(function() layer:Destroy() if b.Callback then b.Callback() end end)
    end
end

function Cactus:MakeWindow(cfg)
    cfg = cfg or {}
    local mobile = Cactus.IsMobile
    local baseW, baseH = cfg.Width or (mobile and 540 or 700), cfg.Height or (mobile and 360 or 480)
    local topH, sideW = mobile and 46 or 50, mobile and 160 or 200
    
    local Window = {Tabs={}, Hidden=true}
    Cactus.Windows[#Cactus.Windows+1] = Window
    
    local shell = mk("CanvasGroup", {AnchorPoint=Vector2.new(0.5,0.5), Position=UDim2.fromScale(0.5,0.5), Size=UDim2.fromOffset(baseW,baseH), BackgroundTransparency=1, GroupTransparency=1, Parent=Root})
    local card = mk("CanvasGroup", {Size=UDim2.fromScale(1,1), BackgroundColor3=Pal.WindowBg, BackgroundTransparency=0.15, Parent=shell})
    round(card, 12) outline(card, Pal.Stroke, 1, 0.4)
    local clip = mk("Frame", {Size=UDim2.fromScale(1,1), BackgroundTransparency=1, ClipsDescendants=true, Parent=card})
    round(clip, 12)
    
    local header = mk("Frame", {Size=UDim2.new(1,0,0,topH), BackgroundTransparency=1, Parent=clip})
    local grab = mk("TextButton", {Size=UDim2.fromScale(1,1), BackgroundTransparency=1, Parent=header})
    tx("TextLabel", {Text=tostring(cfg.Name or "CactusLib"), TextSize=14, Position=UDim2.fromOffset(20,0), Size=UDim2.new(1,-100,1,0), Parent=header}, 3)
    
    local minBtn = mk("TextButton", {AnchorPoint=Vector2.new(1,0.5), Position=UDim2.new(1,-46,0.5,0), Size=UDim2.fromOffset(26,26), BackgroundTransparency=1, Parent=header})
    makeIcon(minBtn, "minus", 16, Pal.Sub, {AnchorPoint=Vector2.new(0.5,0.5), Position=UDim2.fromScale(0.5,0.5)})
    local closeBtn = mk("TextButton", {AnchorPoint=Vector2.new(1,0.5), Position=UDim2.new(1,-16,0.5,0), Size=UDim2.fromOffset(26,26), BackgroundTransparency=1, Parent=header})
    makeIcon(closeBtn, "x", 16, Pal.Sub, {AnchorPoint=Vector2.new(0.5,0.5), Position=UDim2.fromScale(0.5,0.5)})
    
    local sidebar = mk("Frame", {Position=UDim2.fromOffset(0,topH), Size=UDim2.new(0,sideW,1,-topH), BackgroundTransparency=1, Parent=clip})
    local sideBg = mk("Frame", {Size=UDim2.fromScale(1,1), BackgroundColor3=Pal.Sidebar, BackgroundTransparency=0.5, Parent=sidebar})
    
    local searchBox = mk("Frame", {Position=UDim2.fromOffset(12,12), Size=UDim2.new(1,-24,0,34), BackgroundColor3=Pal.Bg, BackgroundTransparency=0.4, Parent=sidebar})
    round(searchBox, 8)
    makeIcon(searchBox, "search", 14, Pal.Sub, {AnchorPoint=Vector2.new(0,0.5), Position=UDim2.new(0,10,0.5,0)})
    local sText = tx("TextBox", {PlaceholderText="Search...", Position=UDim2.fromOffset(32,0), Size=UDim2.new(1,-42,1,0), Parent=searchBox}, 1, "Sub")
    
    local tabScroll = mk("ScrollingFrame", {Position=UDim2.fromOffset(10,56), Size=UDim2.new(1,-20,1,-116), BackgroundTransparency=1, ScrollBarThickness=0, CanvasSize=UDim2.new(), AutomaticCanvasSize=Enum.AutomaticSize.Y, Parent=sidebar})
    stack(tabScroll, 4)
    
    -- Player Pill (lighter)
    local pill = mk("TextButton", {Size=UDim2.new(1,-16,0,50), Position=UDim2.new(0,8,1,-58), BackgroundColor3=Pal.Elevated, BackgroundTransparency=0.3, Parent=sidebar})
    round(pill, 8) outline(pill, Pal.Stroke, 1, 0.4)
    local av = mk("ImageLabel", {AnchorPoint=Vector2.new(0,0.5), Position=UDim2.new(0,8,0.5,0), Size=UDim2.fromOffset(34,34), BackgroundColor3=Pal.Surface, Parent=pill})
    round(av, 8)
    pcall(function() av.Image = Players:GetUserThumbnailAsync(LocalPlayer.UserId, Enum.ThumbnailType.HeadShot, Enum.ThumbnailSize.Size150x150) end)
    tx("TextLabel", {Text=LocalPlayer.DisplayName, TextSize=12, Position=UDim2.fromOffset(50,8), Size=UDim2.new(1,-60,0,16), Parent=pill}, 3)
    tx("TextLabel", {Text="@"..LocalPlayer.Name, TextSize=10, Position=UDim2.fromOffset(50,24), Size=UDim2.new(1,-60,0,14), Parent=pill}, 1, "Sub")
    
    local contentWrap = mk("Frame", {Position=UDim2.fromOffset(sideW, topH), Size=UDim2.new(1,-sideW,1,-topH), BackgroundTransparency=1, ClipsDescendants=true, Parent=clip})
    local content = mk("Frame", {Size=UDim2.fromScale(1,1), BackgroundTransparency=1, ClipsDescendants=true, Parent=contentWrap})
    
    -- External Resize + Drag bar
    local dragBar = mk("TextButton", {AnchorPoint=Vector2.new(0.5,0), Size=UDim2.fromOffset(120,18), BackgroundColor3=Pal.Surface, BackgroundTransparency=0.4, Parent=Root, Visible=false})
    round(dragBar, 9)
    local resize = mk("TextButton", {AnchorPoint=Vector2.new(0,0), Size=UDim2.fromOffset(24,24), BackgroundTransparency=1, Parent=Root, Visible=false})
    local rg = mk("Frame", {Size=UDim2.fromScale(1,1), BackgroundColor3=Pal.Surface, BackgroundTransparency=0.3, Parent=resize})
    round(rg, 12) makeIcon(rg, "chevron-right", 12, Pal.Sub, {AnchorPoint=Vector2.new(0.5,0.5), Position=UDim2.fromScale(0.5,0.5), Rotation=45})
    
    local function updateHandles()
        if Window.Hidden then dragBar.Visible=false resize.Visible=false return end
        local pos, sz = shell.AbsolutePosition, shell.AbsoluteSize
        dragBar.Position = UDim2.new(0, pos.X + sz.X/2, 0, pos.Y + sz.Y + 6) dragBar.Visible = true
        resize.Position = UDim2.fromOffset(pos.X + sz.X - 8, pos.Y + sz.Y - 8) resize.Visible = true
    end
    
    local resizing = false
    resize.InputBegan:Connect(function(i) if isPointer(i) then resizing=true end end)
    keep(UserInputService.InputChanged:Connect(function(i)
        if not resizing then return end
        local isM = i.UserInputType == Enum.UserInputType.MouseMovement and UserInputService:IsMouseButtonPressed(Enum.MouseButton1)
        if isM or i.UserInputType == Enum.UserInputType.Touch then
            local nw, nh = math.max(300, i.Position.X - shell.AbsolutePosition.X), math.max(200, i.Position.Y - shell.AbsolutePosition.Y)
            card.Size = UDim2.fromOffset(nw, nh) updateHandles()
        end
    end))
    keep(UserInputService.InputEnded:Connect(function(i) if isPointer(i) then resizing=false end end))
    
    makeDraggable({grab, dragBar}, shell, {onMove = updateHandles, clamp = function(p) return Vector2.new(math.clamp(p.X,0,Root.AbsoluteSize.X-shell.AbsoluteSize.X), math.clamp(p.Y,0,Root.AbsoluteSize.Y-shell.AbsoluteSize.Y)) end})
    
    -- Launcher
    local launcher = mk("TextButton", {AnchorPoint=Vector2.new(0.5,0), Position=UDim2.new(0.5,0,0,16), Size=UDim2.fromOffset(180,46), BackgroundColor3=Pal.Surface, BackgroundTransparency=0.15, Visible=false, Parent=Root})
    round(launcher, 14) makeIcon(launcher, "cactus", 20, Pal.Accent, {AnchorPoint=Vector2.new(0,0.5), Position=UDim2.new(0,14,0.5,0)})
    tx("TextLabel", {Text=tostring(cfg.Name or "CactusLib"), TextSize=13, Position=UDim2.fromOffset(40,0), Size=UDim2.new(1,-50,1,0), Parent=launcher}, 3)
    makeDraggable({launcher}, launcher)
    
    Window.Show = function()
        Window.Hidden = false shell.Visible = true launcher.Visible = false
        play(shell, 0.4, {GroupTransparency=0}, Enum.EasingStyle.Quart)
        play(CactusBlur, 0.4, {Size=16})
        task.delay(0.4, updateHandles)
    end
    Window.Hide = function()
        Window.Hidden = true dragBar.Visible = false resize.Visible = false
        play(shell, 0.3, {GroupTransparency=1}, Enum.EasingStyle.Quart)
        play(CactusBlur, 0.3, {Size=0})
        task.delay(0.3, function() shell.Visible = false launcher.Visible = true end)
    end
    
    closeBtn.Activated:Connect(function()
        Cactus:Dialog({Title="Close", Content="Are you sure you want to close the script?", Buttons={
            {Name="Cancel"}, {Name="Close", Primary=true, Danger=true, Callback=function() Root:Destroy() CactusBlur:Destroy() end}
        }})
    end)
    minBtn.Activated:Connect(Window.Hide)
    launcher.Activated:Connect(Window.Show)
    
    Window.SelectTab = function(self, t)
        if self.Selected == t then return end self.Selected = t
        for _, tab in ipairs(self.Tabs) do
            tab.Page.Visible = (tab == t)
            tab.IconObj.ImageColor3 = (tab == t) and Pal.Accent or Pal.Sub
            tab.Label.TextColor3 = (tab == t) and Pal.Text or Pal.Sub
            tab.Button.BackgroundTransparency = (tab == t) and 0.5 or 1
        end
    end
    
    sText:GetPropertyChangedSignal("Text"):Connect(function()
        local q = string.lower(sText.Text)
        for _, t in ipairs(Window.Tabs) do t.Button.Visible = (q=="" or string.find(string.lower(t.Name), q, 1, true)) end
    end)
    
    Window._parts = {tabScroll=tabScroll, content=content}
    task.defer(Window.Show)
    return Window
end

function Cactus:MakeTab(W, tcfg)
    local T = {Name=tcfg.Name, Window=W, Sections={}}
    T.Index = #W.Tabs+1
    T.Button = mk("TextButton", {Size=UDim2.new(1,0,0,36), BackgroundTransparency=1, LayoutOrder=T.Index, Parent=W._parts.tabScroll})
    round(T.Button, 6)
    T.IconObj = makeIcon(T.Button, tcfg.Icon or "circle", 16, Pal.Sub, {AnchorPoint=Vector2.new(0,0.5), Position=UDim2.new(0,10,0.5,0)})
    T.Label = tx("TextLabel", {Text=T.Name, TextSize=13, Position=UDim2.new(0,34,0,0), Size=UDim2.new(1,0,1,0), Parent=T.Button}, 2)
    T.Page = mk("CanvasGroup", {Size=UDim2.fromScale(1,1), BackgroundTransparency=1, Visible=false, Parent=W._parts.content})
    T.Scroll = mk("ScrollingFrame", {Size=UDim2.fromScale(1,1), BackgroundTransparency=1, ScrollBarThickness=4, CanvasSize=UDim2.new(), AutomaticCanvasSize=Enum.AutomaticSize.Y, Parent=T.Page})
    inset(T.Scroll, 20,20,20,20) stack(T.Scroll, 12)
    
    W.Tabs[T.Index] = T
    T.Button.Activated:Connect(function() W:SelectTab(T) end)
    if T.Index == 1 then task.defer(function() W:SelectTab(T) end) end
    
    local E = {}
    local mobile = Cactus.IsMobile
    local rowH = mobile and 48 or 44
    
    function E:AddSection(s)
        local f = mk("Frame", {Size=UDim2.new(1,0,0,0), AutomaticSize=Enum.AutomaticSize.Y, BackgroundTransparency=1, LayoutOrder=#T.Sections+1, Parent=T.Scroll})
        stack(f, 8) tx("TextLabel", {Text=string.upper(tostring(s.Name)), TextSize=12, Size=UDim2.new(1,0,0,24), Parent=f}, 3, "Sub")
        local b = mk("Frame", {Size=UDim2.new(1,0,0,0), AutomaticSize=Enum.AutomaticSize.Y, BackgroundTransparency=1, Parent=f})
        stack(b, 8) table.insert(T.Sections, f)
        return E
    end
    
    local function makeCard(h) local c=mk("TextButton",{Size=UDim2.new(1,0,0,h or rowH),BackgroundColor3=Pal.Surface,BackgroundTransparency=0.15,Parent=T.Scroll}) round(c,8) return c end
    
    function E:AddToggle(o)
        local c = makeCard() tx("TextLabel", {Text=tostring(o.Name), TextSize=13, Position=UDim2.fromOffset(16,0), Size=UDim2.new(1,-80,1,0), Parent=c}, 2)
        local p = mk("Frame", {AnchorPoint=Vector2.new(1,0.5), Position=UDim2.new(1,-14,0.5,0), Size=UDim2.fromOffset(40,22), BackgroundColor3=Pal.Elevated, Parent=c}) round(p,11)
        local th = mk("Frame", {AnchorPoint=Vector2.new(0,0.5), Position=UDim2.new(0,3,0.5,0), Size=UDim2.fromOffset(16,16), BackgroundColor3=Color3.new(1,1,1), Parent=p}) round(th,8)
        local v = o.Default == true
        local function ref() play(p,0.2,{BackgroundColor3=v and Pal.Accent or Pal.Elevated}) play(th,0.2,{Position=v and UDim2.new(1,-19,0.5,0) or UDim2.new(0,3,0.5,0)}) end
        c.Activated:Connect(function() v=not v ref() if o.Callback then task.spawn(o.Callback,v) end end) ref()
    end
    
    function E:AddButton(o)
        local c = makeCard() tx("TextLabel", {Text=tostring(o.Name), TextSize=13, Size=UDim2.fromScale(1,1), TextXAlignment=Enum.TextXAlignment.Center, Parent=c}, 3)
        c.Activated:Connect(function() if o.Callback then task.spawn(o.Callback) end end)
    end
    
    function E:AddDropdown(o)
        local c = makeCard() local h = mk("TextButton", {Size=UDim2.new(1,0,0,rowH), BackgroundTransparency=1, Parent=c})
        tx("TextLabel", {Text=tostring(o.Name), TextSize=13, Position=UDim2.fromOffset(16,0), Size=UDim2.new(0.5,0,1,0), Parent=h}, 2)
        local vl = tx("TextLabel", {Text=tostring(o.Default or "None"), TextSize=12, AnchorPoint=Vector2.new(1,0.5), Position=UDim2.new(1,-36,0.5,0), Size=UDim2.new(0.5,-46,1,0), TextXAlignment=Enum.TextXAlignment.Right, Parent=h}, 1, "Sub")
        makeIcon(h, "chevron-down", 14, Pal.Sub, {AnchorPoint=Vector2.new(1,0.5), Position=UDim2.new(1,-14,0.5,0)})
        local lf = mk("Frame", {Position=UDim2.fromOffset(8,rowH+4), Size=UDim2.new(1,-16,0,0), BackgroundTransparency=1, ClipsDescendants=true, Parent=c})
        local si = tx("TextBox", {PlaceholderText="Search...", Size=UDim2.new(1,0,0,28), BackgroundColor3=Pal.Elevated, TextSize=12, Parent=lf}) round(si,6)
        local list = mk("ScrollingFrame", {Position=UDim2.fromOffset(0,34), Size=UDim2.new(1,0,0,150), BackgroundTransparency=1, CanvasSize=UDim2.new(), AutomaticCanvasSize=Enum.AutomaticSize.Y, Parent=lf})
        stack(list, 2)
        local open, rows = false, {}
        local function rebuild(f)
            for _,r in pairs(rows) do r:Destroy() end rows={}
            for _,v in ipairs(o.Options) do
                if not f or f=="" or string.find(string.lower(v), string.lower(f), 1, true) then
                    local b = mk("TextButton", {Size=UDim2.new(1,0,0,30), BackgroundTransparency=1, Parent=list}) round(b,6)
                    tx("TextLabel", {Text=tostring(v), TextSize=12, Position=UDim2.fromOffset(8,0), Size=UDim2.fromScale(1,1), Parent=b}, 1)
                    b.Activated:Connect(function() vl.Text=tostring(v) open=false play(c,0.2,{Size=UDim2.new(1,0,0,rowH)}) play(lf,0.2,{Size=UDim2.new(1,-16,0,0)}) if o.Callback then task.spawn(o.Callback,v) end end)
                    table.insert(rows, b)
                end
            end
        end
        h.Activated:Connect(function()
            open = not open if open then rebuild("") si.Text="" end
            play(c,0.28,{Size=UDim2.new(1,0,0,open and (rowH+200) or rowH)}, Enum.EasingStyle.Quart)
            play(lf,0.28,{Size=UDim2.new(1,-16,0,open and 188 or 0)}, Enum.EasingStyle.Quart)
        end)
        si:GetPropertyChangedSignal("Text"):Connect(function() rebuild(si.Text) end)
    end
    
    function E:AddSlider(o)
        local c = makeCard(mobile and 62 or 58) tx("TextLabel", {Text=tostring(o.Name), TextSize=13, Position=UDim2.fromOffset(16,8), Size=UDim2.new(0.6,0,0,22), Parent=c}, 2)
        local vl = tx("TextBox", {Text=tostring(o.Default or o.Min or 0), TextSize=12, AnchorPoint=Vector2.new(1,0), Position=UDim2.new(1,-16,0,8), Size=UDim2.new(0.4,0,0,22), TextXAlignment=Enum.TextXAlignment.Right, Parent=c}, 3)
        local rail = mk("TextButton", {Position=UDim2.new(0,16,1,-20), Size=UDim2.new(1,-32,0,10), BackgroundColor3=Pal.Elevated, Parent=c}) round(rail,4)
        local fill = mk("Frame", {Size=UDim2.new(0,0,1,0), BackgroundColor3=Pal.Accent, Parent=rail}) round(fill,4)
        local val, min, max = tonumber(o.Default) or tonumber(o.Min) or 0, tonumber(o.Min) or 0, tonumber(o.Max) or 100
        local function draw() local fr=math.clamp((val-min)/(max-min),0,1) fill.Size=UDim2.new(fr,0,1,0) vl.Text=tostring(math.floor(val+0.5)) end
        local drag = false
        rail.InputBegan:Connect(function(i) if isPointer(i) then drag=true end end)
        keep(UserInputService.InputChanged:Connect(function(i) if not drag then return end local rel=(i.Position.X-rail.AbsolutePosition.X)/math.max(rail.AbsoluteSize.X,1) val=math.clamp(min+(max-min)*rel,min,max) draw() end))
        keep(UserInputService.InputEnded:Connect(function(i) if isPointer(i) then drag=false if o.Callback then task.spawn(o.Callback,val) end end end))
        draw()
    end
    
    return E
end

--[[ Example Usage:
local Window = Cactus:MakeWindow({ Name = "My Script", Theme = "Midnight" })
local Tab = Cactus:MakeTab(Window, { Name = "Main", Icon = "home" })
Tab:AddSection({ Name = "General" })
Tab:AddToggle({ Name = "Auto Farm", Default = false, Callback = function(v) print(v) end })
]]
return Cactus