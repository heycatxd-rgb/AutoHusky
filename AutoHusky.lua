-- AUTO HUSKY 🐶
-- Visual Husky Detector

local Players = game:GetService("Players")
local CoreGui = game:GetService("CoreGui")
local Workspace = game:GetService("Workspace")

local player = Players.LocalPlayer

-- Crear interfaz
local gui = Instance.new("ScreenGui")
gui.Name = "AutoHusky"
gui.ResetOnSpawn = false

local success = pcall(function()
    gui.Parent = CoreGui
end)

if not success then
    gui.Parent = player:WaitForChild("PlayerGui")
end

-- Botón
local button = Instance.new("TextButton")
button.Size = UDim2.new(0, 190, 0, 50)
button.Position = UDim2.new(0.5, -95, 0.7, 0)
button.BackgroundColor3 = Color3.fromRGB(20, 35, 65)
button.TextColor3 = Color3.new(1, 1, 1)
button.TextSize = 16
button.Font = Enum.Font.GothamBold
button.Text = "🐶 AUTO HUSKY: OFF"
button.Parent = gui

local corner = Instance.new("UICorner")
corner.CornerRadius = UDim.new(0, 12)
corner.Parent = button

local searching = false

button.MouseButton1Click:Connect(function()

    searching = not searching

    if searching then
        button.Text = "🔎 BUSCANDO HUSKY..."
        button.BackgroundColor3 = Color3.fromRGB(25, 100, 65)

        task.spawn(function()

            while searching do

                local found = false

                for _, obj in ipairs(Workspace:GetDescendants()) do

                    if obj.Name:lower() == "husky" then

                        found = true
                        searching = false

                        button.Text = "🐶 ¡HUSKY ENCONTRADO!"
                        button.BackgroundColor3 =
                            Color3.fromRGB(30, 150, 75)

                        print("🐶 HUSKY ENCONTRADO")

                        local part = obj:IsA("BasePart")
                            and obj
                            or obj:FindFirstChildWhichIsA(
                                "BasePart", true
                            )

                        if part then
                            print("Ubicación:", part.Position)
                        end

                        break
                    end
                end

                if not found then
                    task.wait(3)
                end

            end
        end)

    else
        button.Text = "🐶 AUTO HUSKY: OFF"
