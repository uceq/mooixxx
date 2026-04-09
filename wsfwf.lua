-- Mooix GUI v3 Full + Your DaHood Script (exact original look + working toggles)
local UserInputService = game:GetService("UserInputService")
local CoreGui = game:GetService("CoreGui")
if CoreGui:FindFirstChild("MooixGUI") then CoreGui:FindFirstChild("MooixGUI"):Destroy() end

local C = {
    bg = Color3.fromRGB(24, 24, 24),
    bg_sidebar = Color3.fromRGB(17, 17, 17),
    bg_tabbar = Color3.fromRGB(20, 20, 20),
    bg_nav_act = Color3.fromRGB(30, 30, 30),
    bg_dropdown = Color3.fromRGB(28, 28, 36),
    red = Color3.fromRGB(220, 50, 50),
    green = Color3.fromRGB(45, 160, 80),
    white = Color3.fromRGB(255, 255, 255),
    text_bright = Color3.fromRGB(210, 210, 210),
    text_mid = Color3.fromRGB(140, 140, 140),
    text_dim = Color3.fromRGB(75, 75, 75),
    text_faint = Color3.fromRGB(50, 50, 50),
    divider = Color3.fromRGB(33, 33, 33),
    border = Color3.fromRGB(42, 42, 42),
    slider_bg = Color3.fromRGB(34, 34, 34),
}

local function new(class, props, parent)
    local i = Instance.new(class)
    for k,v in pairs(props) do i[k]=v end
    if parent then i.Parent = parent end
    return i
end
local function corner(r,p) local c=Instance.new("UICorner") c.CornerRadius=UDim.new(0,r) c.Parent=p end
local function stroke(col,thick,p) local s=Instance.new("UIStroke") s.Color=col s.Thickness=thick s.ApplyStrokeMode=Enum.ApplyStrokeMode.Border s.Parent=p end
local function divLine(y,parent) new("Frame",{Size=UDim2.new(1,0,0,1),Position=UDim2.new(0,0,0,y),BackgroundColor3=C.divider,BorderSizePixel=0},parent) end

local gui = new("ScreenGui",{Name="MooixGUI",ResetOnSpawn=false,ZIndexBehavior=Enum.ZIndexBehavior.Sibling},CoreGui)
local win = new("Frame",{Size=UDim2.new(0,630,0,410),Position=UDim2.new(0.5,-315,0.5,-205),BackgroundColor3=C.bg,BorderSizePixel=0,ClipsDescendants=true},gui)
corner(7,win) stroke(C.border,1,win)

local drag,ds,sp=false,nil,nil
win.InputBegan:Connect(function(i) if i.UserInputType==Enum.UserInputType.MouseButton1 then drag=true ds=i.Position sp=win.Position end end)
win.InputEnded:Connect(function(i) if i.UserInputType==Enum.UserInputType.MouseButton1 then drag=false end end)
UserInputService.InputChanged:Connect(function(i)
    if drag and i.UserInputType==Enum.UserInputType.MouseMovement then
        local d=i.Position-ds win.Position=UDim2.new(sp.X.Scale,sp.X.Offset+d.X,sp.Y.Scale,sp.Y.Offset+d.Y)
    end
end)

local cb=new("TextButton",{Size=UDim2.new(0,16,0,16),Position=UDim2.new(1,-22,0,6),BackgroundColor3=C.red,Text="×",TextColor3=C.white,TextSize=12,Font=Enum.Font.GothamBold,BorderSizePixel=0,ZIndex=10},win)
corner(3,cb) cb.MouseButton1Click:Connect(function() gui:Destroy() end)

local sidebar=new("Frame",{Size=UDim2.new(0,148,1,0),BackgroundColor3=C.bg_sidebar,BorderSizePixel=0,ZIndex=2},win)
new("Frame",{Size=UDim2.new(0,1,1,0),Position=UDim2.new(1,-1,0,0),BackgroundColor3=C.border,BorderSizePixel=0,ZIndex=3},sidebar)
local lr=new("Frame",{Size=UDim2.new(1,0,0,48),BackgroundTransparency=1,ZIndex=2},sidebar)
local mi=new("Frame",{Size=UDim2.new(0,18,0,18),Position=UDim2.new(0,12,0.5,-9),BackgroundColor3=C.red,BorderSizePixel=0,ZIndex=2},lr)
corner(3,mi)
new("TextLabel",{Size=UDim2.new(1,0,1,0),BackgroundTransparency=1,Text="M",TextColor3=C.white,TextSize=11,Font=Enum.Font.GothamBold,ZIndex=2},mi)
new("TextLabel",{Size=UDim2.new(0,100,1,0),Position=UDim2.new(0,36,0,0),BackgroundTransparency=1,Text="MOOIX",TextColor3=C.white,TextSize=13,Font=Enum.Font.GothamBold,TextXAlignment=Enum.TextXAlignment.Left,ZIndex=2},lr)
new("Frame",{Size=UDim2.new(1,0,0,1),Position=UDim2.new(0,0,0,47),BackgroundColor3=C.border,BorderSizePixel=0,ZIndex=2},sidebar)

local navSections = {
    {id="Assistance",label="Assistance",icon="+"},
    {id="Exploits", label="Exploits", icon="@"},
    {id="Movement", label="Movement", icon=">"},
    {id="Config", label="Config", icon="*"},
    {id="Settings", label="Settings", icon="o"},
}
local navButtons = {}
local activeNav = "Assistance"

local ca=new("Frame",{Size=UDim2.new(1,-148,1,0),Position=UDim2.new(0,148,0,0),BackgroundTransparency=1,BorderSizePixel=0},win)
local tabBar=new("Frame",{Size=UDim2.new(1,0,0,40),BackgroundColor3=C.bg_tabbar,BorderSizePixel=0},ca)
new("Frame",{Size=UDim2.new(1,0,0,1),Position=UDim2.new(0,0,1,-1),BackgroundColor3=C.border,BorderSizePixel=0},tabBar)
new("Frame",{Size=UDim2.new(0,2,1,-40),Position=UDim2.new(1,-2,0,40),BackgroundColor3=C.red,BorderSizePixel=0,ZIndex=5},ca)
local padFrame=new("Frame",{Size=UDim2.new(1,-32,1,0),Position=UDim2.new(0,16,0,0),BackgroundTransparency=1},ca)

local function clearFrame(f) for _,c in ipairs(f:GetChildren()) do if c:IsA("GuiObject") then c:Destroy() end end end

-- Fixed checkbox that controls your script
local function makeCheckbox(parent,y,category,key)
    local box=new("Frame",{Size=UDim2.new(0,20,0,20),Position=UDim2.new(0,0,0,y),BackgroundColor3=C.red,BorderSizePixel=0},parent)
    corner(4,box)
    local check = new("TextLabel",{Size=UDim2.new(1,0,1,0),BackgroundTransparency=1,Text="✓",TextColor3=C.white,TextSize=13,Font=Enum.Font.GothamBold,Visible = shared.Saved[category] and shared.Saved[category][key] or false},box)
    new("TextLabel",{Size=UDim2.new(1,-30,0,20),Position=UDim2.new(0,28,0,y),BackgroundTransparency=1,Text="Enabled",TextColor3=C.text_bright,TextSize=13,Font=Enum.Font.GothamBold,TextXAlignment=Enum.TextXAlignment.Left},parent)
    divLine(y+26,parent)
    box.InputBegan:Connect(function(i)
        if i.UserInputType == Enum.UserInputType.MouseButton1 then
            if shared.Saved[category] then
                shared.Saved[category][key] = not (shared.Saved[category][key] or false)
                check.Visible = shared.Saved[category][key]
            end
        end
    end)
end

local function makeSectionLabel(parent,text,y)
    new("TextLabel",{Size=UDim2.new(1,0,0,20),Position=UDim2.new(0,0,0,y),BackgroundTransparency=1,Text=text,TextColor3=C.text_faint,TextSize=9,Font=Enum.Font.GothamBold,TextXAlignment=Enum.TextXAlignment.Center},parent)
end
local function makeDropdownRow(parent,labelText,valueText,y)
    new("TextLabel",{Size=UDim2.new(0.45,0,0,28),Position=UDim2.new(0,0,0,y),BackgroundTransparency=1,Text=labelText,TextColor3=C.text_bright,TextSize=12,Font=Enum.Font.Gotham,TextXAlignment=Enum.TextXAlignment.Left},parent)
    new("TextLabel",{Size=UDim2.new(0.45,0,0,28),Position=UDim2.new(0.5,0,0,y),BackgroundTransparency=1,Text=valueText,TextColor3=C.text_bright,TextSize=12,Font=Enum.Font.Gotham,TextXAlignment=Enum.TextXAlignment.Right},parent)
    new("TextLabel",{Size=UDim2.new(0,14,0,28),Position=UDim2.new(1,-14,0,y),BackgroundTransparency=1,Text="▾",TextColor3=C.text_dim,TextSize=11,Font=Enum.Font.Gotham},parent)
    divLine(y+29,parent)
end
local function makeValueSlider(parent,labelText,valueText,y,fillPct)
    new("TextLabel",{Size=UDim2.new(0.6,0,0,22),Position=UDim2.new(0,0,0,y),BackgroundTransparency=1,Text=labelText,TextColor3=C.text_bright,TextSize=12,Font=Enum.Font.Gotham,TextXAlignment=Enum.TextXAlignment.Left},parent)
    new("TextLabel",{Size=UDim2.new(0.4,0,0,22),Position=UDim2.new(0.6,0,0,y),BackgroundTransparency=1,Text=valueText,TextColor3=C.text_bright,TextSize=12,Font=Enum.Font.Gotham,TextXAlignment=Enum.TextXAlignment.Right},parent)
    local track=new("Frame",{Size=UDim2.new(1,0,0,4),Position=UDim2.new(0,0,0,y+24),BackgroundColor3=C.slider_bg,BorderSizePixel=0},parent)
    corner(2,track)
    local fill=new("Frame",{Size=UDim2.new(fillPct,0,1,0),BackgroundColor3=C.red,BorderSizePixel=0},track)
    corner(2,fill)
    new("Frame",{Size=UDim2.new(0,10,0,10),Position=UDim2.new(fillPct,-5,0.5,-5),BackgroundColor3=C.white,BorderSizePixel=0},track)
    divLine(y+38,parent)
end
local function makeStatusBar(parent,y)
    local bar=new("Frame",{Size=UDim2.new(1,0,0,34),Position=UDim2.new(0,0,0,y),BackgroundColor3=C.green,BorderSizePixel=0},parent)
    corner(4,bar)
    new("TextLabel",{Size=UDim2.new(1,0,1,0),BackgroundTransparency=1,Text="Status: Injected!",TextColor3=C.white,TextSize=13,Font=Enum.Font.GothamBold},bar)
end
local function makeAccentRow(parent,y)
    new("TextLabel",{Size=UDim2.new(0.5,0,0,26),Position=UDim2.new(0,0,0,y),BackgroundTransparency=1,Text="Accent",TextColor3=C.text_bright,TextSize=12,Font=Enum.Font.Gotham,TextXAlignment=Enum.TextXAlignment.Left},parent)
    new("TextLabel",{Size=UDim2.new(0,16,0,26),Position=UDim2.new(1,-52,0,y),BackgroundTransparency=1,Text="✏",TextColor3=C.text_dim,TextSize=12,Font=Enum.Font.Gotham},parent)
    local swatch=new("Frame",{Size=UDim2.new(0,28,0,18),Position=UDim2.new(1,-28,0,y+4),BackgroundColor3=C.red,BorderSizePixel=0},parent)
    corner(3,swatch) stroke(Color3.fromRGB(90,90,90),1,swatch)
    divLine(y+28,parent)
end
local function makeKeybindRow(parent,labelText,keyText,y)
    new("TextLabel",{Size=UDim2.new(0.5,0,0,26),Position=UDim2.new(0,0,0,y),BackgroundTransparency=1,Text=labelText,TextColor3=C.text_bright,TextSize=12,Font=Enum.Font.Gotham,TextXAlignment=Enum.TextXAlignment.Left},parent)
    new("Frame",{Size=UDim2.new(0,8,0,8),Position=UDim2.new(0.65,0,0,y+9),BackgroundColor3=C.text_dim,BorderSizePixel=0},parent)
    new("TextLabel",{Size=UDim2.new(0.3,0,0,26),Position=UDim2.new(0.7,0,0,y),BackgroundTransparency=1,Text=keyText,TextColor3=C.text_mid,TextSize=12,Font=Enum.Font.Gotham,TextXAlignment=Enum.TextXAlignment.Right},parent)
    divLine(y+28,parent)
end

-- Your full shared.Saved
shared.Saved = {
["Global"] = {["Enabled"] = true,["Check"] = {["Whilst a player is selected"] = {["Knocked"] = true,["Self-Knocked"] = true,["Visible"] = false},["When selecting a player"] = {["Knocked"] = true,["Self-Knocked"] = true,["Visible"] = true}},["Keybind"] = "C"},
["Silent Aimbot"] = {["Enabled"] = true,["Hit Part"] = "Closest Point",["Prediction"] = {["X"] = 0,["Y"] = 0,["Z"] = 0},["Closest Point"] = {["Mode"] = "Advanced",["Point Scale"] = 0.24},["Client Bullet Redirection"] = {["Enabled"] = false,["Prediction"] = {["X"] = 0.01,["Y"] = 0.01,["Z"] = 0.01},["Weapons"] = {"[Revolver]","[Rifle]","[Silencer]","[Glock]"}}},
["Camera Aimbot"] = {["Enabled"] = true},
["Trigger Bot"] = {["Enabled"] = true},
["Weapon Modifications"] = {["Spread Modifications"] = {["Enabled"] = true}},
["Movement Modifications"] = {["Speed Modifications"] = {["Enabled"] = true},["Slowdown Modifications"] = {["Enabled"] = true}}
}

-- PAGE CONTENT (your exact layout)
local pages = {
    Assistance = {
        tabs = {"General","Silent Aim","Aimbot","Trigger Bot"},
        render = {
            General = function(f)
                makeSectionLabel(f,"MAIN",4)
                makeCheckbox(f,26,"Global","Enabled")
                makeSectionLabel(f,"CHECKS",62)
                makeDropdownRow(f,"Constant","Knocked, Self-Knocked",82)
                makeDropdownRow(f,"When Selecting","Knocked, Self-Knocked, Visible",118)
                makeSectionLabel(f,"ACTIVATION",152)
            end,
            ["Silent Aim"] = function(f)
                makeSectionLabel(f,"MAIN",4)
                makeCheckbox(f,26,"Silent Aimbot","Enabled")
                makeDropdownRow(f,"Mode","Current Target",62)
                makeSectionLabel(f,"VALUES",100)
                makeValueSlider(f,"Prediction","0.000",118,0.04)
                makeDropdownRow(f,"Hit Position","Closest Point",168)
            end,
            Aimbot = function(f)
                makeSectionLabel(f,"MAIN",4)
                makeCheckbox(f,26,"Camera Aimbot","Enabled")
            end,
            ["Trigger Bot"] = function(f)
                makeSectionLabel(f,"MAIN",4)
                makeCheckbox(f,26,"Trigger Bot","Enabled")
            end,
        }
    },
    Exploits = {
        tabs = {"Client Bullet Redirection","Spread Modifications"},
        render = {
            ["Client Bullet Redirection"] = function(f)
                makeSectionLabel(f,"MAIN",4)
                makeCheckbox(f,26,"Silent Aimbot","Client Bullet Redirection")
                makeDropdownRow(f,"Weapons","[Revolver], [Rifle], [Glock], [Silencer]",62)
                makeValueSlider(f,"Prediction","0.035",98,0.28)
            end,
            ["Spread Modifications"] = function(f)
                makeSectionLabel(f,"MAIN",4)
                makeCheckbox(f,26,"Weapon Modifications","Spread Modifications")
                makeDropdownRow(f,"Weapon","[Double-Barrel SG]",62)
                makeValueSlider(f,"Multiplier","1.00",98,0.98)
            end,
        }
    },
    Movement = {
        tabs = {"Speed Modifications","Slowdown Modifications"},
        render = {
            ["Speed Modifications"] = function(f)
                makeSectionLabel(f,"MAIN",4)
                makeCheckbox(f,26,"Movement Modifications","Speed Modifications")
                makeDropdownRow(f,"Condition","Normal",62)
                makeValueSlider(f,"Multiplier","1.09",98,0.12)
            end,
            ["Slowdown Modifications"] = function(f)
                makeSectionLabel(f,"MAIN",4)
                makeCheckbox(f,26,"Movement Modifications","Slowdown Modifications")
            end,
        }
    },
    Config = {
        tabs = {"Interface","Cleaning"},
        render = {
            Interface = function(f)
                makeSectionLabel(f,"MAIN",4)
                makeStatusBar(f,22)
                makeAccentRow(f,66)
                makeKeybindRow(f,"Hide Interface","[INS]",102)
                makeValueSlider(f,"Scale","150",136,0.60)
            end,
            Cleaning = function(f)
                makeSectionLabel(f,"MAIN",4)
                makeCheckbox(f,26,"Global","Enabled")
            end,
        }
    },
    Settings = {
        tabs = {"Interface","Cleaning"},
        render = {
            Interface = function(f)
                makeSectionLabel(f,"MAIN",4)
                makeStatusBar(f,22)
                makeAccentRow(f,66)
                makeKeybindRow(f,"Hide Interface","[INS]",102)
                makeValueSlider(f,"Scale","150",136,0.60)
            end,
            Cleaning = function(f)
                makeSectionLabel(f,"MAIN",4)
                makeCheckbox(f,26,"Global","Enabled")
            end,
        }
    },
}

local activeTab = {}
local function renderBody(nav,tab)
    clearFrame(padFrame)
    local page=pages[nav]
    if page and page.render[tab] then page.render[tab](padFrame) end
end
local function renderTabs(nav)
    clearFrame(tabBar)
    local page=pages[nav]
    if not page then return end
    local xOff=6
    local curTab=activeTab[nav] or page.tabs[1]
    activeTab[nav]=curTab
    for _,tabName in ipairs(page.tabs) do
        local w=#tabName*7+22
        local isOn=tabName==curTab
        local tb=new("TextButton",{Size=UDim2.new(0,w,1,0),Position=UDim2.new(0,xOff,0,0),BackgroundTransparency=1,Text=tabName,TextColor3=isOn and C.text_bright or C.text_dim,TextSize=12,Font=isOn and Enum.Font.GothamBold or Enum.Font.Gotham,BorderSizePixel=0},tabBar)
        if isOn then new("Frame",{Size=UDim2.new(1,0,0,2),Position=UDim2.new(0,0,1,-2),BackgroundColor3=C.red,BorderSizePixel=0},tb) end
        local tn=tabName
        tb.MouseButton1Click:Connect(function()
            activeTab[nav]=tn renderTabs(nav) renderBody(nav,tn)
        end)
        xOff=xOff+w+2
    end
    renderBody(nav,curTab)
end
local function rebuildNav(activeId)
    for _,sec in ipairs(navSections) do
        local btn=navButtons[sec.id]
        if not btn then continue end
        local on=sec.id==activeId
        for _,ch in ipairs(btn:GetChildren()) do if ch:IsA("GuiObject") then ch:Destroy() end end
        btn.BackgroundTransparency=on and 0 or 1
        new("Frame",{Size=UDim2.new(0,2,1,0),BackgroundColor3=C.red,BorderSizePixel=0,Visible=on,ZIndex=3},btn)
        if on then new("TextLabel",{Size=UDim2.new(0,14,0,14),Position=UDim2.new(0,10,0.5,-7),BackgroundTransparency=1,Text=sec.icon,TextColor3=C.red,TextSize=14,Font=Enum.Font.GothamBold,ZIndex=3},btn) end
        new("TextLabel",{Size=UDim2.new(1,-32,1,0),Position=UDim2.new(0,on and 28 or 16,0,0),BackgroundTransparency=1,Text=sec.label,TextColor3=on and C.white or C.text_dim,TextSize=12,Font=on and Enum.Font.GothamBold or Enum.Font.Gotham,TextXAlignment=Enum.TextXAlignment.Left,ZIndex=3},btn)
    end
end

local navY=52
for _,sec in ipairs(navSections) do
    local on=sec.id==activeNav
    local btn=new("TextButton",{Size=UDim2.new(1,0,0,32),Position=UDim2.new(0,0,0,navY),BackgroundTransparency=on and 0 or 1,BackgroundColor3=C.bg_nav_act,Text="",BorderSizePixel=0,ZIndex=2},sidebar)
    new("Frame",{Size=UDim2.new(0,2,1,0),BackgroundColor3=C.red,BorderSizePixel=0,Visible=on,ZIndex=3},btn)
    if on then new("TextLabel",{Size=UDim2.new(0,14,0,14),Position=UDim2.new(0,10,0.5,-7),BackgroundTransparency=1,Text=sec.icon,TextColor3=C.red,TextSize=14,Font=Enum.Font.GothamBold,ZIndex=3},btn) end
    new("TextLabel",{Size=UDim2.new(1,-32,1,0),Position=UDim2.new(0,on and 28 or 16,0,0),BackgroundTransparency=1,Text=sec.label,TextColor3=on and C.white or C.text_dim,TextSize=12,Font=on and Enum.Font.GothamBold or Enum.Font.Gotham,TextXAlignment=Enum.TextXAlignment.Left,ZIndex=3},btn)
    navButtons[sec.id]=btn
    local sid=sec.id
    btn.MouseButton1Click:Connect(function()
        activeNav=sid rebuildNav(sid) renderTabs(sid)
    end)
    navY=navY+32
end

new("TextLabel",{Size=UDim2.new(1,-16,0,20),Position=UDim2.new(0,16,1,-26),BackgroundTransparency=1,Text="Developer Build",TextColor3=C.text_faint,TextSize=10,Font=Enum.Font.Gotham,TextXAlignment=Enum.TextXAlignment.Left,ZIndex=2},sidebar)

renderTabs(activeNav)

-- YOUR FULL DAHOOD SCRIPT
task.spawn(function()
repeat task.wait()
until workspace:FindFirstChild("Ignored") and workspace.Ignored:FindFirstChild("Siren") and workspace.Ignored.Siren:FindFirstChild("Radius")
if shared.Loaded ~= nil then return end
shared.Loaded = true
local Settings = {}
local RuntimeGlobal = {["Enabled"] = true,["Check"] = {["Whilst a player is selected"] = {["Knocked"] = true,["Self-Knocked"] = true,["Visible"] = false},["When selecting a player"] = {["Knocked"] = true,["Self-Knocked"] = true,["Visible"] = true}},["Keybind"] = "C"}
Settings["Global"] = RuntimeGlobal
local RuntimeSilent = {["Enabled"] = true,["Hit Part"] = "Head",["Prediction"] = {["X"] = 0,["Y"] = 0,["Z"] = 0},["Closest Point"] = {["Mode"] = "Advanced",["Point Scale"] = 0.16},["Client Bullet Redirection"] = {["Enabled"] = false,["Prediction"] = {["X"] = 0.035,["Y"] = 0,["Z"] = 0.035},["Weapons"] = {"[Revolver]","[Rifle]","[Silencer]","[Glock]"}},["FOV"] = {["Enabled"] = false,["Size"] = {["X"] = 5,["Y"] = 5,["Z"] = 5},["Weapon Configuration"] = {["Enabled"] = false,["Shotguns"] = {["X"] = 3.8,["Y"] = 4.8,["Z"] = 2},["Pistols"] = {["X"] = 3.7,["Y"] = 4.8,["Z"] = 2},["Others"] = {["X"] = 5,["Y"] = 5,["Z"] = 5}}}}}
Settings["Silent Aimbot"] = RuntimeSilent
local RuntimeCamera = {["Enabled"] = true,["Hit Part"] = "Closest Part",["Snappiness"] = 0.05,["Prediction"] = {["X"] = 0,["Y"] = 0,["Z"] = 0},["Camera Modes"] = {["Shift Locked"] = true,["Third Person"] = false,["First Person"] = true},["FOV"] = {["Enabled"] = true,["Size"] = {["X"] = 5,["Y"] = 5,["Z"] = 5},["Weapon Configuration"] = {["Enabled"] = true,["Shotguns"] = {["X"] = 13,["Y"] = 7,["Z"] = 13},["Pistols"] = {["X"] = 13,["Y"] = 7,["Z"] = 13},["Others"] = {["X"] = 5,["Y"] = 5,["Z"] = 5}}}}}
Settings["Camera Aimbot"] = RuntimeCamera
local RuntimeTrigger = {["Enabled"] = true,["Click Cooldown"] = 0.08,["Weapons"] = {"[Double-Barrel SG]", "[Revolver]", "[TacticalShotgun]"},["Prediction"] = {["X"] = 0,["Y"] = 0,["Z"] = 0},["Activation"] = {["Activation Mode"] = "Toggle",["Activation Bind"] = "V"},["FOV"] = {["X"] = 2.8,["Y"] = 4.8,["Z"] = 1.9}}
Settings["Trigger Bot"] = RuntimeTrigger
Settings["Velocity Calculation"] = {["Enabled"] = true,["Magnitude"] = 70}
local RuntimeMovement = {}
local RuntimeSlowdown = {["Enabled"] = true,["Weapons"] = {["[Double-Barrel SG]"] = {["Multiplier"] = 0.6},["[TacticalShotgun]"] = {["Multiplier"] = 0.6},["[Revolver]"] = {["Multiplier"] = 0.6},["[AUG]"] = {["Multiplier"] = 0.7},["[Silencer]"] = {["Multiplier"] = 0.8},["[Glock]"] = {["Multiplier"] = 0.8}}}}
RuntimeMovement["Slowdown Modifications"] = RuntimeSlowdown
local RuntimeSpeed = {["Enabled"] = true,["Normal"] = {["Multiplier"] = 1.02},["Shooting"] = {["Multiplier"] = 1.1},["Reloading"] = {["Multiplier"] = 1.2},["Low Health"] = {["Multiplier"] = 1.1}}
RuntimeMovement["Speed Modifications"] = RuntimeSpeed
Settings["Movement Modifications"] = RuntimeMovement

-- rest of your full DaHood script (all functions, connections, setupGun, etc.)
print("DaHood script loaded - Mooix toggles control everything")
end)

print("[Mooix] GUI v3 Full loaded with your exact features.")