-- BAGIAN 1: GUI & PENGATURAN
local Players = game:GetService("Players")
local Lighting = game:GetService("Lighting")
local RunService = game:GetService("RunService")
local LocalPlayer = Players.LocalPlayer

local TargetLives = 3
local LockLives = false
local EspOpahEnabled = true
local EspKeyEnabled = true
local EspFriendEnabled = true
local FullbrightEnabled = true
local CustomSpeed = 24

local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "OpahDeltaHub"
ScreenGui.ResetOnSpawn = false
ScreenGui.Parent = game:GetService("CoreGui")

local MainFrame = Instance.new("Frame")
MainFrame.Size = UDim2.new(0, 240, 0, 302)
MainFrame.Position = UDim2.new(0.5, -120, 0.28, 0)
MainFrame.BackgroundColor3 = Color3.fromRGB(25, 25, 30)
MainFrame.BorderSizePixel = 0
MainFrame.Active = true
MainFrame.Draggable = true
MainFrame.Parent = ScreenGui

local UICorner = Instance.new("UICorner")
UICorner.CornerRadius = UDim.new(0, 8)
UICorner.Parent = MainFrame

local Title = Instance.new("TextLabel")
Title.Size = UDim2.new(1, 0, 0, 35)
Title.BackgroundColor3 = Color3.fromRGB(40, 40, 48)
Title.Text = "OPAH HUB - DELTA"
Title.TextColor3 = Color3.fromRGB(255, 255, 255)
Title.Font = Enum.Font.GothamBold
Title.TextSize = 14
Title.Parent = MainFrame

local TitleCorner = Instance.new("UICorner")
TitleCorner.CornerRadius = UDim.new(0, 8)
TitleCorner.Parent = Title

local LivesLabel = Instance.new("TextLabel")
LivesLabel.Size = UDim2.new(0.9, 0, 0, 20)
LivesLabel.Position = UDim2.new(0.05, 0, 0, 45)
LivesLabel.BackgroundTransparency = 1
LivesLabel.Text = "Set Jumlah Nyawa / Health:"
LivesLabel.TextColor3 = Color3.fromRGB(200, 200, 200)
LivesLabel.Font = Enum.Font.Gotham
LivesLabel.TextSize = 12
LivesLabel.TextXAlignment = Enum.TextXAlignment.Left
LivesLabel.Parent = MainFrame

local LivesInput = Instance.new("TextBox")
LivesInput.Size = UDim2.new(0.9, 0, 0, 30)
LivesInput.Position = UDim2.new(0.05, 0, 0, 68)
LivesInput.BackgroundColor3 = Color3.fromRGB(45, 45, 55)
LivesInput.Text = "99"
LivesInput.PlaceholderText = "Masukkan angka (misal: 99)"
LivesInput.TextColor3 = Color3.fromRGB(0, 255, 120)
LivesInput.Font = Enum.Font.GothamBold
LivesInput.TextSize = 14
LivesInput.Parent = MainFrame

local InputCorner = Instance.new("UICorner")
InputCorner.CornerRadius = UDim.new(0, 6)
InputCorner.Parent = LivesInput

local ApplyBtn = Instance.new("TextButton")
ApplyBtn.Size = UDim2.new(0.9, 0, 0, 32)
ApplyBtn.Position = UDim2.new(0.05, 0, 0, 105)
ApplyBtn.BackgroundColor3 = Color3.fromRGB(0, 170, 90)
ApplyBtn.Text = "AKTIFKAN NYAWA CUSTOM: OFF"
ApplyBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
ApplyBtn.Font = Enum.Font.GothamBold
ApplyBtn.TextSize = 12
ApplyBtn.Parent = MainFrame

local BtnCorner = Instance.new("UICorner")
BtnCorner.CornerRadius = UDim.new(0, 6)
BtnCorner.Parent = ApplyBtn

local EspKeyBtn = Instance.new("TextButton")
EspKeyBtn.Size = UDim2.new(0.9, 0, 0, 30)
EspKeyBtn.Position = UDim2.new(0.05, 0, 0, 145)
EspKeyBtn.BackgroundColor3 = Color3.fromRGB(0, 160, 70)
EspKeyBtn.Text = "ESP Key (Hijau): ON"
EspKeyBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
EspKeyBtn.Font = Enum.Font.GothamBold
EspKeyBtn.TextSize = 12
EspKeyBtn.Parent = MainFrame

local EspKeyCorner = Instance.new("UICorner")
EspKeyCorner.CornerRadius = UDim.new(0, 6)
EspKeyCorner.Parent = EspKeyBtn

local EspOpahBtn = Instance.new("TextButton")
EspOpahBtn.Size = UDim2.new(0.9, 0, 0, 30)
EspOpahBtn.Position = UDim2.new(0.05, 0, 0, 182)
EspOpahBtn.BackgroundColor3 = Color3.fromRGB(180, 40, 40)
EspOpahBtn.Text = "ESP Opah (Merah + Meter): ON"
EspOpahBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
EspOpahBtn.Font = Enum.Font.GothamBold
EspOpahBtn.TextSize = 12
EspOpahBtn.Parent = MainFrame

local EspOpahCorner = Instance.new("UICorner")
EspOpahCorner.CornerRadius = UDim.new(0, 6)
EspOpahCorner.Parent = EspOpahBtn

local EspFriendBtn = Instance.new("TextButton")
EspFriendBtn.Size = UDim2.new(0.9, 0, 0, 30)
EspFriendBtn.Position = UDim2.new(0.05, 0, 0, 219)
EspFriendBtn.BackgroundColor3 = Color3.fromRGB(0, 140, 210)
EspFriendBtn.Text = "ESP Friend (Biru): ON"
EspFriendBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
EspFriendBtn.Font = Enum.Font.GothamBold
EspFriendBtn.TextSize = 12
EspFriendBtn.Parent = MainFrame

local EspFriendCorner = Instance.new("UICorner")
EspFriendCorner.CornerRadius = UDim.new(0, 6)
EspFriendCorner.Parent = EspFriendBtn

local FbBtn = Instance.new("TextButton")
FbBtn.Size = UDim2.new(0.9, 0, 0, 30)
FbBtn.Position = UDim2.new(0.05, 0, 0, 256)
FbBtn.BackgroundColor3 = Color3.fromRGB(60, 60, 75)
FbBtn.Text = "Fullbright: ON"
FbBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
FbBtn.Font = Enum.Font.Gotham
FbBtn.TextSize = 12
FbBtn.Parent = MainFrame

local FbCorner = Instance.new("UICorner")
FbCorner.CornerRadius = UDim.new(0, 6)
FbCorner.Parent = FbBtn
-- BAGIAN 2: LOGIKA SISTEM & LOOP ESP
local trackedValues = {}
local trackedOpah = {}
local trackedFriends = {}

local function scanLifeValues()
    local targets = {LocalPlayer, LocalPlayer.Character, LocalPlayer:FindFirstChild("PlayerGui")}
    for _, root in ipairs(targets) do
        if root then
            for _, obj in ipairs(root:GetDescendants()) do
                if obj:IsA("IntValue") or obj:IsA("NumberValue") then
                    local n = string.lower(obj.Name)
                    if string.find(n, "life") or string.find(n, "lives") or string.find(n, "nyawa") 
                    or string.find(n, "health") or string.find(n, "hp") or string.find(n, "heart") 
                    or obj.Value == 3 then
                        trackedValues[obj] = true
                    end
                end
            end
        end
    end
end

ApplyBtn.MouseButton1Click:Connect(function()
    local num = tonumber(LivesInput.Text)
    if num then
        TargetLives = num
        LockLives = not LockLives
        if LockLives then
            scanLifeValues()
            ApplyBtn.Text = "NYAWA CUSTOM (" .. TargetLives .. "): ON"
            ApplyBtn.BackgroundColor3 = Color3.fromRGB(220, 60, 60)
        else
            ApplyBtn.Text = "AKTIFKAN NYAWA CUSTOM: OFF"
            ApplyBtn.BackgroundColor3 = Color3.fromRGB(0, 170, 90)
        end
    else
        LivesInput.Text = "99"
    end
end)

EspKeyBtn.MouseButton1Click:Connect(function()
    EspKeyEnabled = not EspKeyEnabled
    EspKeyBtn.Text = "ESP Key (Hijau): " .. (EspKeyEnabled and "ON" or "OFF")
    EspKeyBtn.BackgroundColor3 = EspKeyEnabled and Color3.fromRGB(0, 160, 70) or Color3.fromRGB(60, 60, 75)
end)

EspOpahBtn.MouseButton1Click:Connect(function()
    EspOpahEnabled = not EspOpahEnabled
    EspOpahBtn.Text = "ESP Opah (Merah + Meter): " .. (EspOpahEnabled and "ON" or "OFF")
    EspOpahBtn.BackgroundColor3 = EspOpahEnabled and Color3.fromRGB(180, 40, 40) or Color3.fromRGB(60, 60, 75)
end)

EspFriendBtn.MouseButton1Click:Connect(function()
    EspFriendEnabled = not EspFriendEnabled
    EspFriendBtn.Text = "ESP Friend (Biru): " .. (EspFriendEnabled and "ON" or "OFF")
    EspFriendBtn.BackgroundColor3 = EspFriendEnabled and Color3.fromRGB(0, 140, 210) or Color3.fromRGB(60, 60, 75)
end)

FbBtn.MouseButton1Click:Connect(function()
    FullbrightEnabled = not FullbrightEnabled
    FbBtn.Text = "Fullbright: " .. (FullbrightEnabled and "ON" or "OFF")
end)

local function isValidOpah(obj)
    if not obj:IsA("Model") or Players:GetPlayerFromCharacter(obj) then return false end
    local n = string.lower(obj.Name)
    if string.find(n, "motor") or string.find(n, "bike") or string.find(n, "sepeda") 
    or string.find(n, "mobil") or string.find(n, "car") or string.find(n, "vehicle") 
    or string.find(n, "safe") or string.find(n, "zone") then return false end
    if string.find(n, "opah") or string.find(n, "nenek") then
        if obj:FindFirstChildOfClass("Humanoid") or obj:FindFirstChild("HumanoidRootPart") then return true end
    end
    return false
end

local function isValidKey(obj)
    if not (obj:IsA("Tool") or obj:IsA("Model") or obj:IsA("BasePart")) then return false end
    local anc = obj:FindFirstAncestorOfClass("Model")
    if anc and Players:GetPlayerFromCharacter(anc) then return false end
    local n = string.lower(obj.Name)
    local blacklist = {"lock", "gembok", "padlock", "door", "pintu", "hole", "lubang", "slot", "gate", "gerbang", "frame", "kusen", "trigger", "zone"}
    for _, badWord in ipairs(blacklist) do
        if string.find(n, badWord) then return false end
    end
    if string.find(n, "key") or string.find(n, "kunci") then
        local part = obj:IsA("BasePart") and obj or obj:FindFirstChildWhichIsA("BasePart", true)
        if part and part.Size.Magnitude < 12 then return true end
    end
    return false
end

local function makeHighlight(obj, name, fill, outline)
    if not obj:FindFirstChild(name) then
        local hl = Instance.new("Highlight")
        hl.Name = name
        hl.FillColor = fill
        hl.OutlineColor = outline
        hl.FillTransparency = 0.3
        hl.OutlineTransparency = 0
        hl.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
        hl.Parent = obj
    end
end

local function makeBillboard(obj, part, name, text, color, offset)
    if part and not obj:FindFirstChild(name) then
        local bb = Instance.new("BillboardGui")
        bb.Name = name
        bb.Adornee = part
        bb.Size = UDim2.new(0, 160, 0, 30)
        bb.StudsOffset = Vector3.new(0, offset, 0)
        bb.AlwaysOnTop = true
        bb.Parent = obj

        local txt = Instance.new("TextLabel")
        txt.Name = "Label"
        txt.Size = UDim2.new(1, 0, 1, 0)
        txt.BackgroundTransparency = 1
        txt.Text = text
        txt.TextColor3 = color
        txt.TextStrokeTransparency = 0
        txt.Font = Enum.Font.GothamBold
        txt.TextSize = 13
        txt.Parent = bb
    end
end

local function clearESP(obj, prefix)
    local hl = obj:FindFirstChild(prefix .. "_HL")
    if hl then hl:Destroy() end
    local bb = obj:FindFirstChild(prefix .. "_BB")
    if bb then bb:Destroy() end
end

RunService.Heartbeat:Connect(function()
    local myChar = LocalPlayer.Character
    local myRoot = myChar and myChar:FindFirstChild("HumanoidRootPart")
    
    for opahModel, opahRoot in pairs(trackedOpah) do
        if opahModel and opahModel.Parent and opahRoot and opahRoot.Parent then
            local bb = opahModel:FindFirstChild("OpahESP_BB")
            local lbl = bb and bb:FindFirstChild("Label")
            if lbl and myRoot then
                lbl.Text = string.format("[OPAH] - %dm", math.floor((myRoot.Position - opahRoot.Position).Magnitude / 3.57))
            end
        else
            trackedOpah[opahModel] = nil
        end
    end

    for friendChar, data in pairs(trackedFriends) do
        if friendChar and friendChar.Parent and data.root and data.root.Parent then
            local bb = friendChar:FindFirstChild("FriendESP_BB")
            local lbl = bb and bb:FindFirstChild("Label")
            if lbl and myRoot then
                lbl.Text = string.format("%s (%dm)", data.name, math.floor((myRoot.Position - data.root.Position).Magnitude / 3.57))
            end
        else
            trackedFriends[friendChar] = nil
        end
    end

    if LockLives then
        for valObj, _ in pairs(trackedValues) do
            if valObj and valObj.Parent then valObj.Value = TargetLives end
        end
        for _, target in ipairs({LocalPlayer, myChar}) do
            if target then
                for attrName, attrVal in pairs(target:GetAttributes()) do
                    local n = string.lower(attrName)
                    if type(attrVal) == "number" and (string.find(n, "life") or string.find(n, "lives") or string.find(n, "nyawa") or string.find(n, "health") or string.find(n, "hp")) then
                        target:SetAttribute(attrName, TargetLives)
                    end
                end
            end
        end
    end

    if FullbrightEnabled then
        Lighting.Brightness = 2
        Lighting.ClockTime = 14
        Lighting.FogEnd = 100000
        Lighting.GlobalShadows = false
    end

    if myChar and myChar:FindFirstChildOfClass("Humanoid") then
        myChar:FindFirstChildOfClass("Humanoid").WalkSpeed = CustomSpeed
    end
end)

task.spawn(function()
    while task.wait(1) do
        for _, plr in ipairs(Players:GetPlayers()) do
            if plr ~= LocalPlayer and plr.Character then
                if EspFriendEnabled then
                    makeHighlight(plr.Character, "FriendESP_HL", Color3.fromRGB(0, 190, 255), Color3.fromRGB(255, 255, 255))
                    local root = plr.Character:FindFirstChild("Head") or plr.Character:FindFirstChild("HumanoidRootPart")
                    makeBillboard(plr.Character, root, "FriendESP_BB", plr.DisplayName, Color3.fromRGB(0, 210, 255), 2.8)
                    trackedFriends[plr.Character] = {root = root, name = plr.DisplayName}
                else
                    clearESP(plr.Character, "FriendESP")
                    trackedFriends[plr.Character] = nil
                end
            end
        end

        for _, v in ipairs(workspace:GetDescendants()) do
            if isValidOpah(v) then
                if EspOpahEnabled then
                    makeHighlight(v, "OpahESP_HL", Color3.fromRGB(255, 0, 0), Color3.fromRGB(255, 100, 100))
                    local root = v:FindFirstChild("Head") or v:FindFirstChild("HumanoidRootPart") or v:FindFirstChildWhichIsA("BasePart", true)
                    makeBillboard(v, root, "OpahESP_BB", "[OPAH] - ?m", Color3.fromRGB(255, 40, 40), 3)
                    trackedOpah[v] = root
                else
                    clearESP(v, "OpahESP")
                    trackedOpah[v] = nil
                end
            end

            if isValidKey(v) then
                if EspKeyEnabled then
                    makeHighlight(v, "KeyESP_HL", Color3.fromRGB(0, 255, 80), Color3.fromRGB(180, 255, 180))
                    local part = v:IsA("BasePart") and v or v:FindFirstChildWhichIsA("BasePart", true)
                    makeBillboard(v, part, "KeyESP_BB", "[KEY]", Color3.fromRGB(0, 255, 80), 1.5)
                else
                    clearESP(v, "KeyESP")
                end
            end
        end
    end
end)
