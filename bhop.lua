local player = game.Players.LocalPlayer
local character = player.Character
local collider
local camera
local input
local collider
local playerGrounded
local playerVelocity
local jumping
local moveInputSum
local dt = 1/60
local partYRatio
local partZRatio
local cameraYaw
local cameraLook
local movementPosition
local movementVelocity
local gravityForce

local airAccelerate = 10000
local airMaxSpeed = 5
local groundAccelerate = 250
local groundMaxVelocity = 20
local friction = 10
local playerTorsoToGround
local movementStickDistance
local jumpVelocity = 52.5
local movementPositionForce
local movementVelocityForce
local maxMovementPitch
local rayYLength
local movementPositionD
local movementPositionP
local movementVelocityP
local gravity = 0.8
-- Gui to Lua
-- Version: 3.2

-- Instances:

local Speed_Demon = Instance.new("ScreenGui")
local Frame = Instance.new("Frame")
local UIGradient = Instance.new("UIGradient")
local TextLabel = Instance.new("TextLabel")
local Friction = Instance.new("TextBox")
local TextLabel_2 = Instance.new("TextLabel")
local TextLabel_3 = Instance.new("TextLabel")
local GMaxVel = Instance.new("TextBox")
local TextLabel_4 = Instance.new("TextLabel")
local GAccel = Instance.new("TextBox")
local TextLabel_5 = Instance.new("TextLabel")
local Air_Accel = Instance.new("TextBox")
local TextLabel_6 = Instance.new("TextLabel")
local Air_MaxVel = Instance.new("TextBox")
local Gravity = Instance.new("TextBox")
local TextLabel_7 = Instance.new("TextLabel")
local JumpVel = Instance.new("TextBox")
local TextLabel_8 = Instance.new("TextLabel")

--Properties:

Speed_Demon.Name = "Speed_Demon"
Speed_Demon.Parent = game.Players.LocalPlayer.PlayerGui
Speed_Demon.ZIndexBehavior = Enum.ZIndexBehavior.Sibling

Frame.Parent = Speed_Demon
Frame.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
Frame.BackgroundTransparency = 0.550
Frame.BorderColor3 = Color3.fromRGB(0, 0, 0)
Frame.BorderSizePixel = 0
Frame.Position = UDim2.new(0.562865496, 0, 0.607638896, 0)
Frame.Size = UDim2.new(0, 258, 0, 196)

UIGradient.Color = ColorSequence.new{ColorSequenceKeypoint.new(0.00, Color3.fromRGB(255, 255, 255)), ColorSequenceKeypoint.new(0.26, Color3.fromRGB(206, 255, 218)), ColorSequenceKeypoint.new(1.00, Color3.fromRGB(139, 255, 168))}
UIGradient.Offset = Vector2.new(0.5, 0)
UIGradient.Rotation = 61
UIGradient.Parent = Frame

TextLabel.Parent = Frame
TextLabel.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
TextLabel.BackgroundTransparency = 1.000
TextLabel.BorderColor3 = Color3.fromRGB(0, 0, 0)
TextLabel.BorderSizePixel = 0
TextLabel.Size = UDim2.new(0, 258, 0, 50)
TextLabel.Font = Enum.Font.SourceSans
TextLabel.Text = "Speed Demon GUI"
TextLabel.TextColor3 = Color3.fromRGB(0, 0, 0)
TextLabel.TextScaled = true
TextLabel.TextSize = 14.000
TextLabel.TextWrapped = true

Friction.Name = "Friction"
Friction.Parent = Frame
Friction.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
Friction.BackgroundTransparency = 0.900
Friction.BorderColor3 = Color3.fromRGB(0, 0, 0)
Friction.BorderSizePixel = 0
Friction.Position = UDim2.new(0.209302321, 154, 0.352040827, 0)
Friction.Size = UDim2.new(0, 40, 0, 24)
Friction.Font = Enum.Font.SourceSans
Friction.Text = "10"
Friction.TextColor3 = Color3.fromRGB(0, 0, 0)
Friction.TextScaled = true
Friction.TextSize = 14.000
Friction.TextWrapped = true

TextLabel_2.Parent = Frame
TextLabel_2.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
TextLabel_2.BackgroundTransparency = 1.000
TextLabel_2.BorderColor3 = Color3.fromRGB(0, 0, 0)
TextLabel_2.BorderSizePixel = 0
TextLabel_2.Position = UDim2.new(0.0348837227, 0, 0.336734682, 26)
TextLabel_2.Size = UDim2.new(0, 45, 0, 31)
TextLabel_2.Font = Enum.Font.SourceSans
TextLabel_2.Text = "A-Mspeed:"
TextLabel_2.TextColor3 = Color3.fromRGB(0, 0, 0)
TextLabel_2.TextScaled = true
TextLabel_2.TextSize = 14.000
TextLabel_2.TextWrapped = true

TextLabel_3.Parent = Frame
TextLabel_3.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
TextLabel_3.BackgroundTransparency = 1.000
TextLabel_3.BorderColor3 = Color3.fromRGB(0, 0, 0)
TextLabel_3.BorderSizePixel = 0
TextLabel_3.Position = UDim2.new(0.0348837227, 0, 0.336734682, 52)
TextLabel_3.Size = UDim2.new(0, 45, 0, 31)
TextLabel_3.Font = Enum.Font.SourceSans
TextLabel_3.Text = "G-Accel"
TextLabel_3.TextColor3 = Color3.fromRGB(0, 0, 0)
TextLabel_3.TextScaled = true
TextLabel_3.TextSize = 14.000
TextLabel_3.TextWrapped = true

GMaxVel.Name = "GMaxVel"
GMaxVel.Parent = Frame
GMaxVel.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
GMaxVel.BackgroundTransparency = 0.900
GMaxVel.BorderColor3 = Color3.fromRGB(0, 0, 0)
GMaxVel.BorderSizePixel = 0
GMaxVel.Position = UDim2.new(0.209302321, 0, 0.352040827, 78)
GMaxVel.Size = UDim2.new(0, 40, 0, 24)
GMaxVel.Font = Enum.Font.SourceSans
GMaxVel.Text = "20"
GMaxVel.TextColor3 = Color3.fromRGB(0, 0, 0)
GMaxVel.TextScaled = true
GMaxVel.TextSize = 14.000
GMaxVel.TextWrapped = true

TextLabel_4.Parent = Frame
TextLabel_4.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
TextLabel_4.BackgroundTransparency = 1.000
TextLabel_4.BorderColor3 = Color3.fromRGB(0, 0, 0)
TextLabel_4.BorderSizePixel = 0
TextLabel_4.Position = UDim2.new(0.0348837227, 0, 0.336734682, 0)
TextLabel_4.Size = UDim2.new(0, 45, 0, 31)
TextLabel_4.Font = Enum.Font.SourceSans
TextLabel_4.Text = "A-Accel"
TextLabel_4.TextColor3 = Color3.fromRGB(0, 0, 0)
TextLabel_4.TextScaled = true
TextLabel_4.TextSize = 14.000
TextLabel_4.TextWrapped = true

GAccel.Name = "GAccel"
GAccel.Parent = Frame
GAccel.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
GAccel.BackgroundTransparency = 0.900
GAccel.BorderColor3 = Color3.fromRGB(0, 0, 0)
GAccel.BorderSizePixel = 0
GAccel.Position = UDim2.new(0.209302321, 0, 0.352040827, 52)
GAccel.Size = UDim2.new(0, 40, 0, 24)
GAccel.Font = Enum.Font.SourceSans
GAccel.Text = "250"
GAccel.TextColor3 = Color3.fromRGB(0, 0, 0)
GAccel.TextScaled = true
GAccel.TextSize = 14.000
GAccel.TextWrapped = true

TextLabel_5.Parent = Frame
TextLabel_5.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
TextLabel_5.BackgroundTransparency = 1.000
TextLabel_5.BorderColor3 = Color3.fromRGB(0, 0, 0)
TextLabel_5.BorderSizePixel = 0
TextLabel_5.Position = UDim2.new(0.0348837227, 0, 0.336734682, 78)
TextLabel_5.Size = UDim2.new(0, 45, 0, 31)
TextLabel_5.Font = Enum.Font.SourceSans
TextLabel_5.Text = "G-MaxVel:"
TextLabel_5.TextColor3 = Color3.fromRGB(0, 0, 0)
TextLabel_5.TextScaled = true
TextLabel_5.TextSize = 14.000
TextLabel_5.TextWrapped = true

Air_Accel.Name = "Air_Accel"
Air_Accel.Parent = Frame
Air_Accel.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
Air_Accel.BackgroundTransparency = 0.900
Air_Accel.BorderColor3 = Color3.fromRGB(0, 0, 0)
Air_Accel.BorderSizePixel = 0
Air_Accel.Position = UDim2.new(0.209302321, 0, 0.352040827, 0)
Air_Accel.Size = UDim2.new(0, 40, 0, 24)
Air_Accel.Font = Enum.Font.SourceSans
Air_Accel.Text = "10000"
Air_Accel.TextColor3 = Color3.fromRGB(0, 0, 0)
Air_Accel.TextScaled = true
Air_Accel.TextSize = 14.000
Air_Accel.TextWrapped = true

TextLabel_6.Parent = Frame
TextLabel_6.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
TextLabel_6.BackgroundTransparency = 1.000
TextLabel_6.BorderColor3 = Color3.fromRGB(0, 0, 0)
TextLabel_6.BorderSizePixel = 0
TextLabel_6.Position = UDim2.new(0.0348837227, 154, 0.336734682, 0)
TextLabel_6.Size = UDim2.new(0, 45, 0, 31)
TextLabel_6.Font = Enum.Font.SourceSans
TextLabel_6.Text = "Friction:"
TextLabel_6.TextColor3 = Color3.fromRGB(0, 0, 0)
TextLabel_6.TextScaled = true
TextLabel_6.TextSize = 14.000
TextLabel_6.TextWrapped = true

Air_MaxVel.Name = "Air_MaxVel"
Air_MaxVel.Parent = Frame
Air_MaxVel.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
Air_MaxVel.BackgroundTransparency = 0.900
Air_MaxVel.BorderColor3 = Color3.fromRGB(0, 0, 0)
Air_MaxVel.BorderSizePixel = 0
Air_MaxVel.Position = UDim2.new(0.209302321, 0, 0.352040827, 26)
Air_MaxVel.Size = UDim2.new(0, 40, 0, 24)
Air_MaxVel.Font = Enum.Font.SourceSans
Air_MaxVel.Text = "5"
Air_MaxVel.TextColor3 = Color3.fromRGB(0, 0, 0)
Air_MaxVel.TextScaled = true
Air_MaxVel.TextSize = 14.000
Air_MaxVel.TextWrapped = true

Gravity.Name = "Gravity"
Gravity.Parent = Frame
Gravity.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
Gravity.BackgroundTransparency = 0.900
Gravity.BorderColor3 = Color3.fromRGB(0, 0, 0)
Gravity.BorderSizePixel = 0
Gravity.Position = UDim2.new(0.209302321, 154, 0.352040827, 52)
Gravity.Size = UDim2.new(0, 40, 0, 24)
Gravity.Font = Enum.Font.SourceSans
Gravity.Text = "0.8"
Gravity.TextColor3 = Color3.fromRGB(0, 0, 0)
Gravity.TextScaled = true
Gravity.TextSize = 14.000
Gravity.TextWrapped = true

TextLabel_7.Parent = Frame
TextLabel_7.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
TextLabel_7.BackgroundTransparency = 1.000
TextLabel_7.BorderColor3 = Color3.fromRGB(0, 0, 0)
TextLabel_7.BorderSizePixel = 0
TextLabel_7.Position = UDim2.new(0.0348837227, 154, 0.336734682, 52)
TextLabel_7.Size = UDim2.new(0, 45, 0, 31)
TextLabel_7.Font = Enum.Font.SourceSans
TextLabel_7.Text = "Grav:"
TextLabel_7.TextColor3 = Color3.fromRGB(0, 0, 0)
TextLabel_7.TextScaled = true
TextLabel_7.TextSize = 14.000
TextLabel_7.TextWrapped = true

JumpVel.Name = "JumpVel"
JumpVel.Parent = Frame
JumpVel.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
JumpVel.BackgroundTransparency = 0.900
JumpVel.BorderColor3 = Color3.fromRGB(0, 0, 0)
JumpVel.BorderSizePixel = 0
JumpVel.Position = UDim2.new(0.209302321, 154, 0.352040827, 26)
JumpVel.Size = UDim2.new(0, 40, 0, 24)
JumpVel.Font = Enum.Font.SourceSans
JumpVel.Text = "52.5"
JumpVel.TextColor3 = Color3.fromRGB(0, 0, 0)
JumpVel.TextScaled = true
JumpVel.TextSize = 14.000
JumpVel.TextWrapped = true

TextLabel_8.Parent = Frame
TextLabel_8.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
TextLabel_8.BackgroundTransparency = 1.000
TextLabel_8.BorderColor3 = Color3.fromRGB(0, 0, 0)
TextLabel_8.BorderSizePixel = 0
TextLabel_8.Position = UDim2.new(0.0348837227, 154, 0.336734682, 26)
TextLabel_8.Size = UDim2.new(0, 45, 0, 31)
TextLabel_8.Font = Enum.Font.SourceSans
TextLabel_8.Text = "JumpVel:"
TextLabel_8.TextColor3 = Color3.fromRGB(0, 0, 0)
TextLabel_8.TextScaled = true
TextLabel_8.TextSize = 14.000
TextLabel_8.TextWrapped = true
local ben = game.Players.LocalPlayer.PlayerGui:WaitForChild("Speed_Demon")
print(ben)
local function ch(thething)
	print("yo ", thething)
	task.spawn(function()
		if tonumber(ben.Frame.Air_Accel.Text) == nil or not tonumber(ben.Frame.Air_Accel.Text) then
			airAccelerate = 10000
		else
			airAccelerate = tonumber(ben.Frame.Air_Accel.Text)
		end
	end)
	task.spawn(function()
		if tonumber(ben.Frame.Air_MaxVel.Text) == nil or not tonumber(ben.Frame.Air_MaxVel.Text) then
			airMaxSpeed = 5
		else
			airMaxSpeed = tonumber(ben.Frame.Air_MaxVel.Text)
		end
	end)
	task.spawn(function()
		if tonumber(ben.Frame.Friction.Text) == nil or not tonumber(ben.Frame.Friction.Text) then
			friction = 10
		else
			friction = tonumber(ben.Frame.Friction.Text)
		end
	end)
	task.spawn(function()
		if tonumber(ben.Frame.GAccel.Text) == nil or not tonumber(ben.Frame.GAccel.Text) then
			groundAccelerate = 250
		else
			groundAccelerate = tonumber(ben.Frame.GAccel.Text)
		end
	end)
	task.spawn(function()
		if tonumber(ben.Frame.GMaxVel.Text) == nil or not tonumber(ben.Frame.GMaxVel.Text) then
			groundMaxVelocity = 20
		else
			groundMaxVelocity = tonumber(ben.Frame.GMaxVel.Text)
		end
	end)
	task.spawn(function()
		if tonumber(ben.Frame.Gravity.Text) == nil or not tonumber(ben.Frame.Gravity.Text) then
			gravity = 0.8
		else
			gravity = tonumber(ben.Frame.Gravity.Text)
		end
	end)
	task.spawn(function()
		if tonumber(ben.Frame.JumpVel.Text) == nil or not tonumber(ben.Frame.JumpVel.Text) then
			jumpVelocity = 52.5
		else
			jumpVelocity = tonumber(ben.Frame.JumpVel.Text)
		end
	end)
end
ch("Air_Accel")
ben.Frame.Air_Accel:GetPropertyChangedSignal("Text"):Connect(function(p)	
	print("s")
	wait(.1)
	ch("Air_Accel")
end)
ben.Frame.Air_MaxVel:GetPropertyChangedSignal("Text"):Connect(function(p)	
	wait(.1)
	ch("Air_MaxVel")
end)
ben.Frame.Friction:GetPropertyChangedSignal("Text"):Connect(function(p)	
	wait(.1)
	ch("Friction")
end)
ben.Frame.GAccel:GetPropertyChangedSignal("Text"):Connect(function(p)	
	wait(.1)
	ch("GAccel")
end)
ben.Frame.GMaxVel:GetPropertyChangedSignal("Text"):Connect(function(p)	
	wait(.1)
	ch("GMaxVel")
end)
ben.Frame.Gravity:GetPropertyChangedSignal("Text"):Connect(function(p)	
	wait(.1)
	ch("Gravity")
end)
ben.Frame.JumpVel:GetPropertyChangedSignal("Text"):Connect(function(p)	
	wait(.1)
	ch("JumpVel")
end)

function init(Player, Camera, Input)
	player = Player
	character = player.Character
	collider = character.HumanoidRootPart
	camera = Camera
	input = Input
	playerVelocity = 0
	playerGrounded = false
	moveInputSum = {
		["forward"] = 0,
		["side"] 	= 0 --left is positive
	}

	playerTorsoToGround 	= 3
	movementStickDistance 	= 0.5
	movementPositionForce	= 400000
	movementVelocityForce	= 300000
	maxMovementPitch		= 0.6
	rayYLength				= playerTorsoToGround + movementStickDistance
	movementPositionD		= 125
	movementPositionP		= 14000
	movementVelocityP		= 1500

end

function initBodyMovers()
	movementPosition = Instance.new("BodyPosition")
	movementPosition.Name = "movementPosition"
	movementPosition.D = movementPositionD
	movementPosition.P = movementPositionP
	movementPosition.MaxForce = Vector3.new(0, 0, 0)
	movementPosition.Position = Vector3.new()
	movementPosition.Parent = collider

	movementVelocity = Instance.new("BodyVelocity")
	movementVelocity.Name = "movementVelocity"
	movementVelocity.P = movementVelocityP
	movementVelocity.MaxForce = Vector3.new(0, 0, 0)
	movementVelocity.Velocity = Vector3.new()
	movementVelocity.Parent = collider

	gravityForce = Instance.new("BodyForce")
	gravityForce.Name = "gravityForce"
	gravityForce.Force = Vector3.new(0, (1 - gravity) * 196.2, 0) * getCharacterMass()
	gravityForce.Parent = collider
end


function update(deltaTime)
	dt = deltaTime
	updateMoveInputSum()
	cameraYaw = getYaw()
	cameraLook = cameraYaw.LookVector
	if cameraLook == nil then
		return
	end
	local hitPart, hitPosition, hitNormal, yRatio, zRatio = findCollisionRay()
	partYRatio = yRatio
	partZRatio = zRatio

	playerGrounded = hitPart ~= nil and true or false
	playerVelocity = collider.Velocity - Vector3.new(0, collider.Velocity.y, 0)
	if playerGrounded and (input["Space"] or jumping) then
		jumping = true
	else
		jumping = false
	end

	setCharacterRotation()
	if jumping then
		jump()
	elseif playerGrounded then
		run(hitPosition)
	else
		air()		
	end

end

function updateMoveInputSum()
	moveInputSum["forward"] = input["W"] == true and 1 or 0
	moveInputSum["forward"] = input["S"] == true and moveInputSum["forward"] - 1 or moveInputSum["forward"]
	moveInputSum["side"] = input["A"] == true and 1 or 0
	moveInputSum["side"] = input["D"] == true and moveInputSum["side"] - 1 or moveInputSum["side"]
end

function findCollisionRay()
	local hrp = character.HumanoidRootPart
	local torsoCFrame = hrp.CFrame

	local params = RaycastParams.new()
	params.FilterType = Enum.RaycastFilterType.Blacklist
	params.FilterDescendantsInstances = { character }
	params.IgnoreWater = true

	local offsets = {
		Vector3.new(0, 0, 0),
		Vector3.new(-0.8, 0, 0),
		Vector3.new(0.8, 0, 0),
		Vector3.new(0, 0, 0.8),
		Vector3.new(0, 0, -0.8)
	}

	local rayReturns = {}

	for _, offset in ipairs(offsets) do
		local origin = (torsoCFrame * CFrame.new(offset)).Position
		local direction = Vector3.new(0, -rayYLength, 0)

		local result = workspace:Raycast(origin, direction, params)

		if result then
			table.insert(rayReturns, {
				result.Instance,
				result.Position,
				result.Normal
			})
		else
			-- guaranteed safe fallback
			table.insert(rayReturns, {
				nil,
				Vector3.new(0, -3000000, 0),
				Vector3.new(0, 1, 0)
			})
		end
	end

	table.sort(rayReturns, function(a, b)
		return a[2].Y > b[2].Y
	end)

	local i = 1
	local yRatio, zRatio = getPartYRatio(rayReturns[i][3])

	while magnitude2D(yRatio, zRatio) > maxMovementPitch and i < #rayReturns do
		i += 1
		yRatio, zRatio = getPartYRatio(rayReturns[i][3])
	end

	return rayReturns[i][1], rayReturns[i][2], rayReturns[i][3], yRatio, zRatio
end



function setCharacterRotation()
	local rotationLook = collider.Position + camera.CoordinateFrame.lookVector
	collider.CFrame = CFrame.new(collider.Position, Vector3.new(rotationLook.x, collider.Position.y, rotationLook.z))
	collider.RotVelocity = Vector3.new()
end

function jump()
	collider.Velocity = Vector3.new(collider.Velocity.x, jumpVelocity, collider.Velocity.z)
	air()
end

function air()
	movementPosition.maxForce = Vector3.new()
	movementVelocity.velocity = getMovementVelocity(collider.Velocity, airAccelerate, airMaxSpeed)
	movementVelocity.maxForce = getMovementVelocityAirForce()
end

function run(hitPosition)
	local playerSpeed = collider.Velocity.magnitude
	local mVelocity = collider.Velocity

	if playerSpeed ~= 0 then
		local drop = playerSpeed * friction * dt;
		mVelocity = mVelocity * math.max(playerSpeed - drop, 0) / playerSpeed;
	end

	movementPosition.position = hitPosition + Vector3.new(0,playerTorsoToGround,0)
	movementPosition.maxForce = Vector3.new(0,movementPositionForce,0)
	movementVelocity.velocity = getMovementVelocity(mVelocity, groundAccelerate, groundMaxVelocity)
	local VelocityForce = getMovementVelocityForce()
	movementVelocity.maxForce = VelocityForce
	movementVelocity.P = movementVelocityP
end
local function bombAxes(v, a)
	return v - v * a
end
function getMovementVelocity(prevVelocity, accelerate, maxVelocity)
	local accelForward = cameraLook * moveInputSum["forward"]
	local accelSide = (cameraYaw * CFrame.Angles(0,math.rad(90),0)).lookVector * moveInputSum["side"];
	local accelDir = (accelForward+accelSide).unit;
	if moveInputSum["forward"] == 0 and moveInputSum["side"] == 0 then --avoids divide 0 errors
		accelDir = Vector3.new(0,0,0);
	end

	local projVel =  prevVelocity:Dot(accelDir);
	local accelVel = accelerate * dt;

	if (projVel + accelVel > maxVelocity) then
		accelVel = math.max(maxVelocity - projVel, 0);
	end
	pcall(function()
		game.Players.LocalPlayer.PlayerGui.ScreenGui.TextLabel.Text = bombAxes((prevVelocity + accelDir * accelVel), Vector3.new(0, 1, 0)).Magnitude
	end)
	return prevVelocity + accelDir * accelVel;
end

function getMovementVelocityForce()

	return Vector3.new(movementVelocityForce,0,movementVelocityForce)
end

function getMovementVelocityAirForce()
	local accelForward = cameraLook * moveInputSum["forward"];
	local accelSide = (cameraYaw * CFrame.Angles(0,math.rad(90),0)).lookVector * moveInputSum["side"]
	local accelDir = (accelForward+accelSide).unit
	if moveInputSum["forward"] == 0 and moveInputSum["side"] == 0 then
		accelDir = Vector3.new(0,0,0);
	end

	local xp = math.abs(accelDir.x)
	local zp = math.abs(accelDir.z)

	return Vector3.new(movementVelocityForce*xp,0,movementVelocityForce*zp)
end

function getPartYRatio(normal)
	local partYawVector = Vector3.new(-normal.x, 0, -normal.z)
	if partYawVector.magnitude == 0 then
		return 0,0
	else
		local partPitch = math.atan2(partYawVector.magnitude,normal.y)/(math.pi/2)
		local vector = Vector3.new(cameraLook.x, 0, cameraLook.z)*partPitch
		return vector:Dot(partYawVector), -partYawVector:Cross(vector).y
	end	
end

function getYaw()
	return camera.CFrame * CFrame.Angles(-getPitch(), 0, 0)
end


function getPitch()
	return math.pi/2 - math.acos(
		camera.CFrame.LookVector:Dot(Vector3.new(0,1,0))
	)
end



function getCharacterMass()
	return character.HumanoidRootPart:GetMass() + character.Head:GetMass()
end

function magnitude2D(x,z)
	return math.sqrt(x*x+z*z)
end
local inputKeys = {
	["W"] = false,
	["S"] = false,
	["A"] = false,
	["D"] = false,
	["Space"] = false,
	["LMB"] = false,
	["RMB"] = false
}
local plr = game:GetService("Players").LocalPlayer
local camera = workspace.CurrentCamera
local UserInputService = game:GetService("UserInputService")
function onInput(input, gameProcessedEvent)
	local inputState
	--print(input.KeyCode)
	if input.UserInputState == Enum.UserInputState.Begin then
		inputState = true
	elseif input.UserInputState == Enum.UserInputState.End then
		inputState = false
	else
		return
	end 

	if input.UserInputType == Enum.UserInputType.Keyboard then
		local key = input.KeyCode.Name
		if inputKeys[key] ~= nil then
			inputKeys[key] = inputState
		end
	elseif input.UserInputType == Enum.UserInputType.MouseButton1 then --LMB down
		inputKeys.LMB = inputState
	elseif input.UserInputType == Enum.UserInputType.MouseButton2 then --RMB down
		inputKeys.RMB = inputState
	end
end
function main()
	local a = plr.Character:FindFirstChildOfClass("Humanoid") or plr.Character:WaitForChild("Humanoid");
	a.PlatformStand = true
	--init movement
	init(plr, camera, inputKeys);
	initBodyMovers();

	--connect input
	UserInputService.InputBegan:connect(onInput);
	UserInputService.InputEnded:connect(onInput);
	--connect updateloop
	game:GetService("RunService"):BindToRenderStep("updateLoop", 1, updateLoop);

	--rip
end

local prevUpdateTime = nil
local updateDT = 1/60

function setDeltaTime() --seconds
	local UpdateTime = tick() 
	if prevUpdateTime ~= nil then
		updateDT = (UpdateTime - prevUpdateTime)
	else
		updateDT = 1/60
	end
	prevUpdateTime = UpdateTime
end
function updateLoop()
	setDeltaTime();
	update(updateDT);
end
main()
