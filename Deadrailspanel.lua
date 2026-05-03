local Players=game:GetService("Players")
local RunService=game:GetService("RunService")
local Lighting=game:GetService("Lighting")

local plr=Players.LocalPlayer

pcall(function()
	if plr.PlayerGui:FindFirstChild("MiniDeadRailsPanel") then
		plr.PlayerGui.MiniDeadRailsPanel:Destroy()
	end
end)

local gui=Instance.new("ScreenGui",plr.PlayerGui)
gui.Name="MiniDeadRailsPanel"
gui.ResetOnSpawn=false

local main=Instance.new("Frame",gui)
main.Size=UDim2.new(0,300,0,180)
main.Position=UDim2.new(0.03,0,0.05,0)
main.BackgroundColor3=Color3.fromRGB(15,15,15)
main.BorderSizePixel=0
main.Active=true
main.Draggable=true
Instance.new("UICorner",main).CornerRadius=UDim.new(0,6)

local grid=Instance.new("UIGridLayout",main)
grid.CellSize=UDim2.new(0,92,0,52)
grid.CellPadding=UDim2.new(0,6,0,6)
grid.FillDirectionMaxCells=3

local function makeBox(name)
	local f=Instance.new("Frame",main)
	f.BackgroundColor3=Color3.fromRGB(0,0,0)
	f.BorderSizePixel=0
	Instance.new("UICorner",f).CornerRadius=UDim.new(0,4)

	local t=Instance.new("TextLabel",f)
	t.Size=UDim2.new(1,0,0,16)
	t.BackgroundTransparency=1
	t.Text=name
	t.Font=Enum.Font.SourceSans
	t.TextSize=12
	t.TextColor3=Color3.fromRGB(170,170,170)

	local v=Instance.new("TextLabel",f)
	v.Position=UDim2.new(0,0,0,16)
	v.Size=UDim2.new(1,0,1,-16)
	v.BackgroundTransparency=1
	v.Text="--"
	v.Font=Enum.Font.SourceSansBold
	v.TextSize=17
	v.TextColor3=Color3.fromRGB(255,255,255)

	return v
end

local hora=makeBox("Hora")
local speed=makeBox("Speed")
local money=makeBox("Money")
local tesla=makeBox("Tesla")
local fort=makeBox("Fort")
local castle=makeBox("Castle")
local oil=makeBox("Oil")
local sterling=makeBox("Sterling")
local unicorn=makeBox("Unicorn")

local function getTrain()
	for _,v in pairs(workspace:GetDescendants()) do
		if v:IsA("Model") and v.Name:lower():find("train") then
			return v
		end
	end
end

local function getPlace(n)
	for _,v in pairs(workspace:GetDescendants()) do
		if v:IsA("Model") and v.Name:lower():find(n:lower()) then
			return v
		end
	end
end

local function getMoney()
	local ls=plr:FindFirstChild("leaderstats")
	if ls then
		for _,v in pairs(ls:GetChildren()) do
			if v.Name:lower():find("money") or v.Name:lower():find("cash") then
				return v.Value
			end
		end
	end
	return 0
end

local function dist(a,b)
	if not a or not b or not a.PrimaryPart then return "--" end
	local p=b.PrimaryPart or b:FindFirstChildWhichIsA("BasePart",true)
	if not p then return "--" end
	return math.floor((a.PrimaryPart.Position-p.Position).Magnitude)
end

RunService.RenderStepped:Connect(function()
	local train=getTrain()
	if not train or not train.PrimaryPart then return end

	local ct=Lighting.ClockTime
	local h=math.floor(ct)
	local m=math.floor((ct-h)*60)
	local ap=h>=12 and "PM" or "AM"
	if h==0 then h=12 elseif h>12 then h=h-12 end

	hora.Text=string.format("%02d:%02d %s",h,m,ap)
	speed.Text=tostring(math.floor(train.PrimaryPart.AssemblyLinearVelocity.Magnitude))
	money.Text="$"..getMoney()

	tesla.Text=dist(train,getPlace("Tesla Lab"))
	fort.Text=dist(train,getPlace("Fort Constitution"))
	castle.Text=dist(train,getPlace("Castle"))
	oil.Text=dist(train,getPlace("Oil Refinery"))
	sterling.Text=dist(train,getPlace("Sterling"))
	unicorn.Text=dist(train,getPlace("Unicorn"))
end)
