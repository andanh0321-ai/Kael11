local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local LocalPlayer = Players.LocalPlayer

local ScreenGui = Instance.new("ScreenGui", LocalPlayer.PlayerGui)
local ToggleBtn = Instance.new("TextButton", ScreenGui)

ToggleBtn.Size = UDim2.new(0, 180, 0, 50)
ToggleBtn.Position = UDim2.new(0.05, 0, 0.4, 0)
ToggleBtn.Text = "SUPER KILL: OFF"
ToggleBtn.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
ToggleBtn.TextColor3 = Color3.new(1, 1, 1)
ToggleBtn.BorderSizePixel = 0

local active = false
local range = 5000 

ToggleBtn.MouseButton1Click:Connect(function()
	active = not active
	ToggleBtn.Text = active and "SUPER KILL: ON" or "SUPER KILL: OFF"
	ToggleBtn.BackgroundColor3 = active and Color3.fromRGB(0, 170, 255) or Color3.fromRGB(40, 40, 40)
end)

RunService.Heartbeat:Connect(function()
	if not active or not LocalPlayer.Character or not LocalPlayer.Character:FindFirstChild("HumanoidRootPart") then return end
	
	local myPos = LocalPlayer.Character.HumanoidRootPart.Position
	
	for _, obj in pairs(workspace:GetDescendants()) do
		if obj:IsA("Humanoid") and obj.Health > 0 then
			local model = obj.Parent
			if model:IsA("Model") and model ~= LocalPlayer.Character then
				if not Players:GetPlayerFromCharacter(model) then
					local root = model:FindFirstChild("HumanoidRootPart") or model:FindFirstChild("Torso") or model:FindFirstChild("Head")
					
					if root and root:IsA("BasePart") then
						local dist = (myPos - root.Position).Magnitude
						if dist <= range then
							obj.Health = 0
							obj:ChangeState(Enum.HumanoidStateType.Dead)
							obj.MaxHealth = 0
							
							for _, part in pairs(model:GetDescendants()) do
								if part:IsA("BasePart") then
									part:BreakJoints()
									part.CanCollide = false
									part.CanTouch = false
									part.Transparency = 1
									part.Position = part.Position - Vector3.new(0, 100, 0)
								elseif part:IsA("Script") or part:IsA("LocalScript") then
									part.Disabled = true
								end
							end
						end
					end
				end
			end
		end
	end
end)