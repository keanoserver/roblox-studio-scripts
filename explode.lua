local button = script.Parent
local click = Instance.new("ClickDetector", button)

click.MouseClick:Connect(function(player)
	local character = player.Character
	local root = character and character:FindFirstChild("HumanoidRootPart")
	local humanoid = character and character:FindFirstChildOfClass("Humanoid")
	if not root or not humanoid or humanoid.Health <= 0 then return end

	local explosion = Instance.new("Explosion")
	explosion.Position = root.Position
	explosion.BlastRadius = 5
	explosion.BlastPressure = 500000
	explosion.Parent = workspace

	humanoid.Health = 0
end)
