local tool = script.Parent
local fire = tool:WaitForChild("Fire")

local DAMAGE = 25
local RANGE = 300
local COOLDOWN = 0.25

local lastShot = -math.huge

fire.OnServerEvent:Connect(function(player, targetPosition)
    local character = player.Character
    if not character or tool.Parent ~= character then
        return
    end

    local head = character:FindFirstChild("Head")
    local shooter = character:FindFirstChildOfClass("Humanoid")
    if not head or not shooter or shooter.Health <= 0 then
        return
    end

    if typeof(targetPosition) ~= "Vector3" then
        return
    end

    local direction = targetPosition - head.Position
    local distance = direction.Magnitude
    if not (distance > 0 and distance < math.huge) then
        return
    end

    local now = os.clock()
    if now - lastShot < COOLDOWN then
        return
    end
    lastShot = now

    local params = RaycastParams.new()
    params.FilterType = Enum.RaycastFilterType.Exclude
    params.FilterDescendantsInstances = {character}

    local hit = workspace:Raycast(head.Position, direction.Unit * RANGE, params)
    if not hit then
        return
    end

    local model = hit.Instance:FindFirstAncestorOfClass("Model")
    local humanoid = model and model:FindFirstChildOfClass("Humanoid")
    if humanoid then
        humanoid:TakeDamage(DAMAGE)
    end
end)
