-- 🔥 SUPREME MM2 VALUES MOBILE V2.3 🔥
-- Delta Mobile

local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local RunService = game:GetService("RunService")
local UIS = game:GetService("UserInputService")

local player = Players.LocalPlayer


local gui = Instance.new("ScreenGui")
gui.Name = "SupremeMM2"
gui.ResetOnSpawn = false
gui.DisplayOrder = 999999
gui.Parent = player.PlayerGui


local frame = Instance.new("Frame")
frame.Size = UDim2.new(0,400,0,520)
frame.Position = UDim2.new(.5,-200,.2,0)
frame.BackgroundColor3 = Color3.fromRGB(15,10,25)
frame.BackgroundTransparency = .15
frame.Parent = gui


Instance.new("UICorner",frame).CornerRadius =
UDim.new(0,25)


local stroke = Instance.new("UIStroke",frame)
stroke.Thickness = 3


local grad = Instance.new("UIGradient",frame)
grad.Color = ColorSequence.new{
ColorSequenceKeypoint.new(0,Color3.fromRGB(80,0,150)),
ColorSequenceKeypoint.new(1,Color3.fromRGB(10,10,20))
}



local title = Instance.new("TextLabel",frame)
title.Size = UDim2.new(1,0,0,70)
title.BackgroundTransparency = 1
title.Text="🔥 SUPREME MM2 VALUES 🔥"
title.Font=Enum.Font.GothamBold
title.TextScaled=true



-- радуга
local h=0
RunService.RenderStepped:Connect(function(dt)
h=(h+dt*.3)%1
local c=Color3.fromHSV(h,1,1)
stroke.Color=c
title.TextColor3=c
end)



-- закрытая иконка

local ICON_ID="rbxassetid://YOUR_ICON"

local icon=Instance.new("ImageButton",gui)
icon.Size=UDim2.new(0,75,0,75)
icon.Position=UDim2.new(1,-90,1,-110)
icon.Image=ICON_ID
icon.Visible=false
icon.BackgroundTransparency=1



local close=Instance.new("TextButton",frame)
close.Size=UDim2.new(0,45,0,45)
close.Position=UDim2.new(1,-55,0,10)
close.Text="✕"
close.TextScaled=true
close.BackgroundTransparency=1



close.Activated:Connect(function()

TweenService:Create(
frame,
TweenInfo.new(.35,Enum.EasingStyle.Back,Enum.EasingDirection.In),
{
Size=UDim2.new(0,0,0,0),
Position=UDim2.new(1,0,1,0)
}
):Play()

task.wait(.35)

frame.Visible=false
icon.Visible=true

end)



icon.Activated:Connect(function()

icon.Visible=false
frame.Visible=true
frame.Size=UDim2.new(0,0,0,0)

TweenService:Create(
frame,
TweenInfo.new(.35),
{Size=UDim2.new(0,400,0,520)}
):Play()

end)




-- поиск

local search=Instance.new("TextBox",frame)
search.Size=UDim2.new(1,-30,0,50)
search.Position=UDim2.new(0,15,0,85)
search.PlaceholderText="🔎 Поиск..."
search.TextColor3=Color3.new(1,1,1)
search.BackgroundColor3=Color3.fromRGB(40,0,70)
search.TextSize=20

Instance.new("UICorner",search)



local scroll=Instance.new("ScrollingFrame",frame)
scroll.Size=UDim2.new(1,-30,1,-160)
scroll.Position=UDim2.new(0,15,0,145)
scroll.BackgroundTransparency=1
scroll.AutomaticCanvasSize=Enum.AutomaticSize.Y



local layout=Instance.new("UIListLayout",scroll)
layout.Padding=UDim.new(0,8)



-- ВАЛЮТЫ (добавляй ниже)

local data={

{name="Chroma Traveler Gun",v=220000,t="🌈 CHROMA"},
{name="Chroma Evergun",v=76000,t="🌈 CHROMA"},
{name="Chroma Evergreen",v=60000,t="🌈 CHROMA"},

{name="Gingerscope",v=17250,t="🔱 GODLY"},
{name="Traveler Gun",v=6200,t="🔱 GODLY"},
{name="Sunrise",v=1075,t="🔱 GODLY"},
{name="Snowcannon",v=725,t="🔱 GODLY"},
{name="Rainbow Gun",v=400,t="🔱 GODLY"},

{name="Eternal",v=8,t="🔱 GODLY"},
{name="Ice Dragon",v=7,t="🔱 GODLY"},
{name="Boneblade",v=7,t="🔱 GODLY"}

}




local buttons={}


for _,i in pairs(data) do

local b=Instance.new("TextButton",scroll)
b.Size=UDim2.new(1,0,0,65)
b.BackgroundColor3=Color3.fromRGB(50,0,90)
b.Text=i.t.."\n"..i.name.."\n💎 "..i.v
b.TextColor3=Color3.new(1,1,1)
b.TextSize=18
b.Font=Enum.Font.GothamBold


Instance.new("UICorner",b)



b.Activated:Connect(function()

if setclipboard then
setclipboard(i.name.." → "..i.v)
end

end)


table.insert(buttons,{
btn=b,
name=i.name:lower()
})

end




search:GetPropertyChangedSignal("Text"):Connect(function()

local txt=search.Text:lower()

for _,b in pairs(buttons) do

b.btn.Visible =
txt=="" or b.name:find(txt)

end

end)




-- MOBILE DRAG

local drag=false
local start
local pos


title.InputBegan:Connect(function(i)

if i.UserInputType==Enum.UserInputType.Touch then

drag=true
start=i.Position
pos=frame.Position

end

end)


UIS.InputChanged:Connect(function(i)

if drag then

local d=i.Position-start

frame.Position=
UDim2.new(
pos.X.Scale,
pos.X.Offset+d.X,
pos.Y.Scale,
pos.Y.Offset+d.Y
)

end

end)


UIS.InputEnded:Connect(function(i)

if i.UserInputType==Enum.UserInputType.Touch then
drag=false
end

end)


print("SUPREME MM2 LOADED")
