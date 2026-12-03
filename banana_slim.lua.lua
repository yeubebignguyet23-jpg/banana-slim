-- Banana Cat Hub Slim — loadstring wrapper (Cách 2)
-- Dán nguyên khối vào executor. Không cần host, không cần internet.

local BANANA_SLIM_SOURCE = [==[
if getgenv().__BC_SLIM_LOADED then return getgenv().__BC_SLIM_RESULT end
getgenv().__BC_SLIM_LOADED = true

repeat task.wait() until game:IsLoaded() and game.Players.LocalPlayer
repeat task.wait() until game.Players.LocalPlayer:FindFirstChild("DataLoaded")

local Players = game:GetService("Players")
local RS = game:GetService("ReplicatedStorage")
local HttpService = game:GetService("HttpService")
local TweenService = game:GetService("TweenService")
local lp = Players.LocalPlayer
local CommF = RS:WaitForChild("Remotes"):WaitForChild("CommF_")

local FOLDER = "BananaCatSlim"
local SAVE_FILE = FOLDER .. "/" .. lp.Name .. "-config.json"
local Settings = {}

local function SaveSettings(key, val)
    if val ~= nil then Settings[key] = val end
    if not isfolder(FOLDER) then makefolder(FOLDER) end
    pcall(writefile, SAVE_FILE, HttpService:JSONEncode(Settings))
end

pcall(function()
    if not isfolder(FOLDER) then makefolder(FOLDER) end
    if isfile(SAVE_FILE) then
        Settings = HttpService:JSONDecode(readfile(SAVE_FILE)) or {}
    end
end)
getgenv().Settings = Settings

local function getParent()
    if gethui then
        local ok, ui = pcall(gethui)
        if ok and ui then return ui end
    end
    local ok, core = pcall(function() return game:GetService("CoreGui") end)
    if ok and core then return core end
    return lp:WaitForChild("PlayerGui")
end

local parent = getParent()
local old = parent:FindFirstChild("BananaCatSlimUI")
if old then old:Destroy() end

local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "BananaCatSlimUI"
ScreenGui.ResetOnSpawn = false
ScreenGui.IgnoreGuiInset = true
ScreenGui.DisplayOrder = 999
ScreenGui.Parent = parent

local Main = Instance.new("Frame")
Main.Size = UDim2.new(0, 520, 0, 420)
Main.Position = UDim2.new(0.5, -260, 0.5, -210)
Main.BackgroundColor3 = Color3.fromRGB(14, 16, 24)
Main.BorderSizePixel = 0
Main.Active = true
Main.Draggable = true
Main.Parent = ScreenGui
Instance.new("UICorner", Main).CornerRadius = UDim.new(0, 12)

local Stroke = Instance.new("UIStroke", Main)
Stroke.Color = Color3.fromRGB(0, 140, 220)
Stroke.Thickness = 1.5
Stroke.Transparency = 0.3

local TitleBar = Instance.new("Frame")
TitleBar.Size = UDim2.new(1, 0, 0, 38)
TitleBar.BackgroundColor3 = Color3.fromRGB(8, 10, 16)
TitleBar.BorderSizePixel = 0
TitleBar.Parent = Main
Instance.new("UICorner", TitleBar).CornerRadius = UDim.new(0, 12)

local Title = Instance.new("TextLabel")
Title.Size = UDim2.new(1, -100, 1, 0)
Title.Position = UDim2.new(0, 14, 0, 0)
Title.BackgroundTransparency = 1
Title.Text = "Banana Cat Hub — Slim"
Title.TextColor3 = Color3.fromRGB(230, 235, 245)
Title.Font = Enum.Font.GothamBold
Title.TextSize = 14
Title.TextXAlignment = Enum.TextXAlignment.Left
Title.Parent = TitleBar

local Close = Instance.new("TextButton")
Close.Size = UDim2.new(0, 26, 0, 26)
Close.Position = UDim2.new(1, -34, 0, 6)
Close.BackgroundColor3 = Color3.fromRGB(40, 14, 18)
Close.Text = "X"
Close.TextColor3 = Color3.fromRGB(255, 90, 110)
Close.Font = Enum.Font.GothamBold
Close.TextSize = 11
Close.BorderSizePixel = 0
Close.Parent = TitleBar
Instance.new("UICorner", Close).CornerRadius = UDim.new(0, 6)
Close.MouseButton1Click:Connect(function() ScreenGui:Destroy() end)

local Content = Instance.new("Frame")
Content.Size = UDim2.new(1, -16, 1, -54)
Content.Position = UDim2.new(0, 8, 0, 46)
Content.BackgroundTransparency = 1
Content.Parent = Main

local Scroll = Instance.new("ScrollingFrame")
Scroll.Size = UDim2.new(1, 0, 1, 0)
Scroll.BackgroundTransparency = 1
Scroll.BorderSizePixel = 0
Scroll.ScrollBarThickness = 3
Scroll.ScrollBarImageColor3 = Color3.fromRGB(0, 140, 220)
Scroll.CanvasSize = UDim2.new(0, 0, 0, 0)
Scroll.Parent = Content

local ListLayout = Instance.new("UIListLayout", Scroll)
ListLayout.Padding = UDim.new(0, 6)
ListLayout.SortOrder = Enum.SortOrder.LayoutOrder

local Pad = Instance.new("UIPadding", Scroll)
Pad.PaddingLeft = UDim.new(0, 8)
Pad.PaddingRight = UDim.new(0, 8)
Pad.PaddingTop = UDim.new(0, 8)
Pad.PaddingBottom = UDim.new(0, 8)

local orderCounter = 0
local function nextOrder() orderCounter = orderCounter + 1 return orderCounter end

local function makeSection(titleText)
    local sec = Instance.new("Frame")
    sec.Size = UDim2.new(1, -8, 0, 28)
    sec.BackgroundColor3 = Color3.fromRGB(20, 24, 36)
    sec.BorderSizePixel = 0
    sec.LayoutOrder = nextOrder()
    sec.Parent = Scroll
    Instance.new("UICorner", sec).CornerRadius = UDim.new(0, 6)
    local lbl = Instance.new("TextLabel")
    lbl.Size = UDim2.new(1, -16, 1, 0)
    lbl.Position = UDim2.new(0, 10, 0, 0)
    lbl.BackgroundTransparency = 1
    lbl.Text = titleText
    lbl.TextColor3 = Color3.fromRGB(0, 180, 255)
    lbl.Font = Enum.Font.GothamBold
    lbl.TextSize = 12
    lbl.TextXAlignment = Enum.TextXAlignment.Left
    lbl.Parent = sec
end

local function makeButton(titleText, callback)
    local btn = Instance.new("TextButton")
    btn.Size = UDim2.new(1, -8, 0, 32)
    btn.BackgroundColor3 = Color3.fromRGB(22, 28, 42)
    btn.BorderSizePixel = 0
    btn.Text = titleText
    btn.TextColor3 = Color3.fromRGB(220, 228, 240)
    btn.Font = Enum.Font.GothamMedium
    btn.TextSize = 12
    btn.TextXAlignment = Enum.TextXAlignment.Left
    btn.LayoutOrder = nextOrder()
    btn.Parent = Scroll
    Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 6)
    local pad = Instance.new("UIPadding", btn)
    pad.PaddingLeft = UDim.new(0, 12)
    btn.MouseEnter:Connect(function()
        TweenService:Create(btn, TweenInfo.new(0.15), {BackgroundColor3 = Color3.fromRGB(30, 40, 60)}):Play()
    end)
    btn.MouseLeave:Connect(function()
        TweenService:Create(btn, TweenInfo.new(0.15), {BackgroundColor3 = Color3.fromRGB(22, 28, 42)}):Play()
    end)
    btn.MouseButton1Click:Connect(callback)
    return btn
end

makeSection("Misc Shop")
local REDEEM_CODES = {
    "EASTEREXP","BANEXPLOIT","NOMOREHACKS","WildDares","BossBuild","GetPranked",
    "EARN_FRUITS","Sub2UncleKizaru","FIGHT4FRUIT","kittgaming","TRIPLEABUSE",
    "Sub2CaptainMaui","Sub2Fer999","Enyu_is_Pro","Magicbus","JCWK","Starcodeheo",
    "Bluxxy","SUB2GAMERROBOT_EXP1","Sub2NoobMaster123","Sub2Daigrock","Axiore",
    "TantaiGaming","StrawHatMaine","Sub2OfficialNoobie","TheGreatAce","SEATROLLIN",
    "24NOADMIN","ADMIN_TROLL","NEWTROLL","SECRET_ADMIN","staffbattle","NOEXPLOIT",
    "NOOB2ADMIN","CODESLIDE","fruitconcepts",
}

makeButton("Redeem Code (all)", function()
    for _, code in ipairs(REDEEM_CODES) do
        pcall(function() RS.Remotes.Redeem:InvokeServer(code) end)
        task.wait(0.15)
    end
end)

makeButton("Teleport Old World", function() CommF:InvokeServer("TravelMain") end)
makeButton("Teleport New World", function() CommF:InvokeServer("TravelDressrosa") end)
makeButton("Teleport Third Sea", function() CommF:InvokeServer("TravelZou") end)
makeButton("Buy Dual Flintlock", function() CommF:InvokeServer("BuyItem", "Dual Flintlock") end)
makeButton("Reroll Race", function() CommF:InvokeServer("BlackbeardReward", "Reroll", "2") end)
makeButton("Reset Stats", function()
    CommF:InvokeServer("BlackbeardReward", "Refund", "1")
    CommF:InvokeServer("BlackbeardReward", "Refund", "2")
end)
makeButton("Buy Race Cyborg", function() CommF:InvokeServer("CyborgTrainer", "Buy") end)
makeButton("Buy Race Ghoul", function()
    CommF:InvokeServer("Ectoplasm", "BuyCheck", 4)
    CommF:InvokeServer("Ectoplasm", "Change", 4)
end)

makeSection("Abilities Shop")
makeButton("Skyjump — $10,000 Beli", function() CommF:InvokeServer("BuyHaki", "Geppo") end)
makeButton("Buso Haki — $25,000 Beli", function() CommF:InvokeServer("BuyHaki", "Buso") end)
makeButton("Observation Haki — $750,000 Beli", function() CommF:InvokeServer("KenTalk", "Buy") end)
makeButton("Soru — $100,000 Beli", function() CommF:InvokeServer("BuyHaki", "Soru") end)

local result = { Main = Main, ScreenGui = ScreenGui, Settings = Settings, SaveSettings = SaveSettings }
getgenv().__BC_SLIM_RESULT = result
print("[Banana Cat Hub Slim] Loaded via loadstring wrapper.")
return result
]==]

local fn, err = loadstring(BANANA_SLIM_SOURCE)
if not fn then
    return warn("[Banana Slim] loadstring failed: " .. tostring(err))
end
return fn()