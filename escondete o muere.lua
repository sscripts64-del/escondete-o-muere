-- LocalScript

local Players = game:GetService("Players")
local player = Players.LocalPlayer

-- GUI
local gui = Instance.new("ScreenGui")
gui.Parent = player:WaitForChild("PlayerGui")

-- Frame principal
local frame = Instance.new("Frame")
frame.Size = UDim2.new(0, 300, 0, 350)
frame.Position = UDim2.new(0, 50, 0, 50)
frame.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
frame.Parent = gui

-- Botón ESP
local espBtn = Instance.new("TextButton")
espBtn.Size = UDim2.new(1, -20, 0, 40)
espBtn.Position = UDim2.new(0, 10, 0, 10)
espBtn.Text = "ESP Jugadores"
espBtn.Parent = frame

-- Botón Teleport
local tpBtn = Instance.new("TextButton")
tpBtn.Size = UDim2.new(1, -20, 0, 40)
tpBtn.Position = UDim2.new(0, 10, 0, 60)
tpBtn.Text = "Teletransportar a jugador"
tpBtn.Parent = frame

-- Lista de jugadores
local listFrame = Instance.new("Frame")
listFrame.Size = UDim2.new(1, -20, 0, 160)
listFrame.Position = UDim2.new(0, 10, 0, 110)
listFrame.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
listFrame.Visible = false
listFrame.Parent = frame

local uiList = Instance.new("UIListLayout", listFrame)

-- Botón Listo
local listoBtn = Instance.new("TextButton")
listoBtn.Size = UDim2.new(1, -20, 0, 40)
listoBtn.Position = UDim2.new(0, 10, 0, 280)
listoBtn.Text = "Listo"
listoBtn.Visible = false
listoBtn.Parent = frame

local selectedPlayer = nil

-- Función para actualizar lista
local function actualizarLista()
	for _, v in pairs(listFrame:GetChildren()) do
		if v:IsA("TextButton") then
			v:Destroy()
		end
	end

	for _, plr in pairs(Players:GetPlayers()) do
		if plr ~= player then
			local btn = Instance.new("TextButton")
			btn.Size = UDim2.new(1, 0, 0, 30)
			btn.Text = plr.Name
			btn.Parent = listFrame

			btn.MouseButton1Click:Connect(function()
				selectedPlayer = plr
				listoBtn.Visible = true
			end)
		end
	end
end

-- Abrir lista
tpBtn.MouseButton1Click:Connect(function()
	listFrame.Visible = not listFrame.Visible
	actualizarLista()
end)

-- Teletransportar
listoBtn.MouseButton1Click:Connect(function()
	if selectedPlayer and selectedPlayer.Character and selectedPlayer.Character:FindFirstChild("HumanoidRootPart") then
		player.Character:MoveTo(
			selectedPlayer.Character.HumanoidRootPart.Position + Vector3.new(0, 0, -3)
		)
	end
end) -- ===== ESP JUGADORES =====

local espActivado = false
local highlights = {}

local function crearESP(plr)
	if plr == player then return end

	if plr.Character then
		local highlight = Instance.new("Highlight")
		highlight.Name = "ESP"
		highlight.FillColor = Color3.fromRGB(255, 0, 0)
		highlight.OutlineColor = Color3.fromRGB(255, 255, 255)
		highlight.FillTransparency = 0.5
		highlight.OutlineTransparency = 0
		highlight.Parent = plr.Character

		highlights[plr] = highlight
	end
end

local function quitarESP()
	for _, h in pairs(highlights) do
		if h then h:Destroy() end
	end
	highlights = {}
end

-- Activar / desactivar con botón
espBtn.MouseButton1Click:Connect(function()
	espActivado = not espActivado

	if espActivado then
		espBtn.Text = "ESP Activado"
		for _, plr in pairs(Players:GetPlayers()) do
			crearESP(plr)
		end
	else
		espBtn.Text = "ESP Jugadores"
		quitarESP()
	end
end)

-- Cuando reaparecen jugadores
Players.PlayerAdded:Connect(function(plr)
	plr.CharacterAdded:Connect(function()
		if espActivado then
			wait(1)
			crearESP(plr)
		end
	end)
end)

