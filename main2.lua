local Players = game:GetService("Players")
local StarterGui = game:GetService("StarterGui")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local localPlayer = Players.LocalPlayer

-- 01_server가 없는 게임에서는 아무 알림도 띄우지 않고 종료
local serverEvent = ReplicatedStorage:FindFirstChild("01_server")

if not serverEvent then
    return false
end

local args = {"cmd", "-rs"}
serverEvent:FireServer(unpack(args))

local hasReset = false
local isChecked = false
local connection

connection = localPlayer.CharacterAdded:Connect(function(newCharacter)
    hasReset = true
    isChecked = true

    pcall(function()
        StarterGui:SetCore("SendNotification", {
            Title = "NOTE",
            Text = "checked,Loading...",
            Duration = 5
        })
    end)

    if connection then
        connection:Disconnect()
        connection = nil
    end
end)

task.delay(1, function()
    if not hasReset then
        isChecked = true

        pcall(function()
            StarterGui:SetCore("SendNotification", {
                Title = "NOTE",
                Text = "Your account cant use cmds!",
                Duration = 5
            })
        end)

        task.wait(0.1)

        pcall(function()
            StarterGui:SetCore("SendNotification", {
                Title = "NOTE",
                Text = "Join game group to use script! group link copied!",
                Duration = 5
            })

            task.wait(1)

            setclipboard("https://www.roblox.com/communities/34901800/The-Local-Maze")
        end)

        if connection then
            connection:Disconnect()
            connection = nil
        end
    end
end)

while not isChecked do
    task.wait()
end

return hasReset
