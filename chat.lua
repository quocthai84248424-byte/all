-- How do you feel?
-- I wish you always be happy!
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local Player = Players.LocalPlayer
local PlayerGui = Player:WaitForChild("PlayerGui")

local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "SimpleChatUI"
ScreenGui.Parent = PlayerGui

local MainFrame = Instance.new("Frame")
MainFrame.Size = UDim2.new(0, 300, 0, 120)
MainFrame.Position = UDim2.new(0.5, -150, 0.5, -60)
MainFrame.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
MainFrame.BorderSizePixel = 0
MainFrame.Parent = ScreenGui

local UICorner = Instance.new("UICorner")
UICorner.Parent = MainFrame

local TextBox = Instance.new("TextBox")
TextBox.Size = UDim2.new(0, 260, 0, 40)
TextBox.Position = UDim2.new(0.5, -130, 0, 15)
TextBox.BackgroundColor3 = Color3.fromRGB(60, 60, 60)
TextBox.Text = ""
TextBox.PlaceholderText = "Enter your text...."
TextBox.TextColor3 = Color3.fromRGB(255, 255, 255)
TextBox.TextSize = 16
TextBox.Parent = MainFrame

local CancelButton = Instance.new("TextButton")
CancelButton.Size = UDim2.new(0, 100, 0, 35)
CancelButton.Position = UDim2.new(0, 35, 0, 70)
CancelButton.BackgroundColor3 = Color3.fromRGB(180, 50, 50)
CancelButton.Text = "cancel"
CancelButton.TextColor3 = Color3.fromRGB(255, 255, 255)
CancelButton.Parent = MainFrame

local SendButton = Instance.new("TextButton")
SendButton.Size = UDim2.new(0, 100, 0, 35)
SendButton.Position = UDim2.new(0, 165, 0, 70)
SendButton.BackgroundColor3 = Color3.fromRGB(50, 180, 50)
SendButton.Text = "send"
SendButton.TextColor3 = Color3.fromRGB(255, 255, 255)
SendButton.Parent = MainFrame

local function FireChat(msg)
    if msg ~= "" then
        local Event = ReplicatedStorage:FindFirstChild("SayMessageRequest", true)
        if Event then
            Event:FireServer(msg, "All")
        end
    end
end

SendButton.MouseButton1Click:Connect(function()
    FireChat(TextBox.Text)
    TextBox.Text = ""
end)

CancelButton.MouseButton1Click:Connect(function()
    TextBox.Text = ""
end)

TextBox.FocusLost:Connect(function(enter)
    if enter then
        FireChat(TextBox.Text)
        TextBox.Text = ""
    end
end)

