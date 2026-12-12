local Rayfield = loadstring(game:HttpGet('https://sirius.menu/rayfield'))()

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local Lighting = game:GetService("Lighting")
local VirtualUser = game:GetService("VirtualUser")
local LocalPlayer = Players.LocalPlayer
local Camera = workspace.CurrentCamera

local vimOk, VirtualInputManager = pcall(function()
    return game:GetService("VirtualInputManager")
end)

-- ================= TRẠNG THÁI =================
local infStaminaEnabled = false
local staminaConns = {}

local espMonsters = false
local espGenerators = false
local espItems = false
local espPlayers = false
local espShowDistance = true

local autoIchor = false
local autoAllItems = false
local autoSkillcheck = false
local skillcheckCooldown = false
local instantInteract = false

local antiAfkEnabled = false

local origLighting = {
    Brightness = Lighting.Brightness,
    ClockTime = Lighting.ClockTime,
    FogEnd = Lighting.FogEnd,
    GlobalShadows = Lighting.GlobalShadows,
    Ambient = Lighting.Ambient
}

-- ================= HÀM HỖ TRỢ =================
local function getRoot()
    local char = LocalPlayer.Character
    return char and char:FindFirstChild("HumanoidRootPart")
end

-- ================= INF STAMINA (KHÔNG LOOP, KHÔNG LAG) =================
local function clearStaminaConns()
    for _, conn in ipairs(staminaConns) do
        if conn then conn:Disconnect() end
    end
    table.clear(staminaConns)
end

local function applyInfStaminaToTarget(container)
    if not container or not infStaminaEnabled then return end

    if container:GetAttribute("Stamina") ~= nil then
        container:SetAttribute("Stamina", math.huge)
        local attrConn = container:GetAttributeChangedSignal("Stamina"):Connect(function()
            if infStaminaEnabled and container:GetAttribute("Stamina") ~= math.huge then
                container:SetAttribute("Stamina", math.huge)
            end
        end)
        table.insert(staminaConns, attrConn)
    end

    for _, obj in ipairs(container:GetDescendants()) do
        if obj:IsA("NumberValue") or obj:IsA("IntValue") then
            if string.find(string.lower(obj.Name), "stamina") then
                local infVal = obj:IsA("NumberValue") and math.huge or 999999999
                obj.Value = infVal
                local valConn = obj.Changed:Connect(function(newVal)
                    if infStaminaEnabled and newVal ~= infVal then
                        obj.Value = infVal
                    end
                end)
                table.insert(staminaConns, valConn)
            end
        end
    end
end

local function enableInfStamina()
    clearStaminaConns()
    applyInfStaminaToTarget(LocalPlayer.Character)
    applyInfStaminaToTarget(LocalPlayer)
end

LocalPlayer.CharacterAdded:Connect(function(char)
    if infStaminaEnabled then
        task.wait(0.5)
        enableInfStamina()
    end
end)

-- ================= ESP + TÊN + KHOẢNG CÁCH =================
local function applyESP(target, tagName, fillColor, baseLabel)
    if not target or not target:IsA("Model") then return end

    if not target:FindFirstChild(tagName) then
        local hl = Instance.new("Highlight")
        hl.Name = tagName
        hl.FillColor = fillColor
        hl.OutlineColor = Color3.new(1, 1, 1)
        hl.FillTransparency = 0.5
        hl.OutlineTransparency = 0
        hl.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
        hl.Parent = target
    end

    local adornee = target.PrimaryPart or target:FindFirstChildWhichIsA("BasePart")
    if not adornee then return end

    local nameTag = tagName .. "_Name"
    local bb = target:FindFirstChild(nameTag)
    if not bb then
        bb = Instance.new("BillboardGui")
        bb.Name = nameTag
        bb.Adornee = adornee
        bb.Size = UDim2.new(0, 160, 0, 28)
        bb.StudsOffset = Vector3.new(0, 2.5, 0)
        bb.AlwaysOnTop = true
        bb.Parent = target

        local lbl = Instance.new("TextLabel")
        lbl.Name = "Label"
        lbl.Size = UDim2.new(1, 0, 1, 0)
        lbl.BackgroundTransparency = 1
        lbl.TextColor3 = fillColor
        lbl.TextStrokeTransparency = 0.2
        lbl.TextSize = 13
        lbl.Font = Enum.Font.GothamBold
        lbl.Parent = bb
    end

    local lbl = bb:FindFirstChild("Label")
    if lbl then
        local text = baseLabel or target.Name
        if espShowDistance then
            local root = getRoot()
            if root then
                local dist = math.floor((root.Position - adornee.Position).Magnitude)
                text = string.format("%s [%dm]", text, dist)
            end
        end
        lbl.Text = text
    end
end

local function clearESP(tagName)
    local nameTag = tagName .. "_Name"
    for _, obj in ipairs(workspace:GetDescendants()) do
        if (obj:IsA("Highlight") and obj.Name == tagName) or (obj:IsA("BillboardGui") and obj.Name == nameTag) then
            obj:Destroy()
        end
    end
end

local function clearAllESP()
    clearESP("DW_ESP_Monster")
    clearESP("DW_ESP_Generator")
    clearESP("DW_ESP_Item")
    clearESP("DW_ESP_Player")
end

-- ================= KIỂM TRA ĐỒ FAKE / RODGER & TƯƠNG TÁC =================
local function isFakeOrRodger(itemModel, prompt)
    local function hasBlockedWord(str)
        local s = string.lower(str or "")
        return string.find(s, "fake") ~= nil or string.find(s, "rodger") ~= nil
    end

    if hasBlockedWord(itemModel.Name) then
        return true
    end
    if prompt and (hasBlockedWord(prompt.ObjectText) or hasBlockedWord(prompt.ActionText)) then
        return true
    end
    for _, child in ipairs(itemModel:GetChildren()) do
        if hasBlockedWord(child.Name) then
            return true
        end
    end
    return false
end

local function triggerPrompt(prompt)
    if prompt and prompt:IsA("ProximityPrompt") and prompt.Enabled then
        if typeof(fireproximityprompt) == "function" then
            fireproximityprompt(prompt)
        end
    end
end

-- Anti-AFK
LocalPlayer.Idled:Connect(function()
    if antiAfkEnabled then
        pcall(function()
            VirtualUser:CaptureController()
            VirtualUser:ClickButton2(Vector2.new())
        end)
    end
end)

-- Vòng lặp ESP, Auto Nhặt (bỏ qua Fake/Rodger) & Instant Interact
task.spawn(function()
    while task.wait(0.4) do
        local currentRoom = workspace:FindFirstChild("CurrentRoom")
        if currentRoom then
            for _, room in ipairs(currentRoom:GetChildren()) do
                if room:IsA("Model") then
                    if espMonsters then
                        local monsters = room:FindFirstChild("Monsters")
                        if monsters then
                            for _, m in ipairs(monsters:GetChildren()) do
                                applyESP(m, "DW_ESP_Monster", Color3.fromRGB(255, 60, 60), m.Name)
                            end
                        end
                    end

                    if espGenerators then
                        local gens = room:FindFirstChild("Generators")
                        if gens then
                            for _, g in ipairs(gens:GetChildren()) do
                                applyESP(g, "DW_ESP_Generator", Color3.fromRGB(60, 255, 90), "Máy Ichor")
                            end
                        end
                    end

                    local items = room:FindFirstChild("Items")
                    if items then
                        for _, it in ipairs(items:GetChildren()) do
                            if espItems then
                                applyESP(it, "DW_ESP_Item", Color3.fromRGB(255, 220, 50), it.Name)
                            end

                            if autoAllItems or autoIchor then
                                local prompt = it:FindFirstChildOfClass("ProximityPrompt")
                                    or it:FindFirstChildWhichIsA("ProximityPrompt", true)

                                if not isFakeOrRodger(it, prompt) then
                                    local lowerName = string.lower(it.Name)
                                    local isIchor = string.find(lowerName, "ichor")
                                        or string.find(lowerName, "research")
                                        or string.find(lowerName, "capsule")

                                    if autoAllItems or (autoIchor and isIchor) then
                                        triggerPrompt(prompt)
                                    end
                                end
                            end
                        end
                    end
                end
            end
        end

        if espPlayers then
            for _, plr in ipairs(Players:GetPlayers()) do
                if plr ~= LocalPlayer and plr.Character then
                    applyESP(plr.Character, "DW_ESP_Player", Color3.fromRGB(80, 170, 255), plr.Name)
                end
            end
        end

        if instantInteract then
            for _, desc in ipairs(workspace:GetDescendants()) do
                if desc:IsA("ProximityPrompt") and desc.HoldDuration > 0 then
                    desc.HoldDuration = 0
                end
            end
        end
    end
end)

-- ================= AUTO SKILLCHECK (TỐI ƯU MOBILE + PC) =================
local function findSkillCheckElements(playerGui)
    for _, gui in ipairs(playerGui:GetChildren()) do
        if gui:IsA("ScreenGui") and gui.Enabled then
            for _, obj in ipairs(gui:GetDescendants()) do
                if obj:IsA("GuiObject") and obj.Visible and string.find(string.lower(obj.Name), "skillcheck") then
                    local marker, zone, tapBtn = nil, nil, nil
                    for _, sub in ipairs(obj:GetDescendants()) do
                        local n = string.lower(sub.Name)
                        if sub:IsA("GuiObject") then
                            if not marker and (string.find(n, "marker") or string.find(n, "needle") or string.find(n, "pointer") or string.find(n, "indicator")) then
                                marker = sub
                            elseif not zone and (string.find(n, "gold") or string.find(n, "target") or string.find(n, "success") or string.find(n, "zone") or string.find(n, "white")) then
                                zone = sub
                            end
                            if not tapBtn and (sub:IsA("TextButton") or sub:IsA("ImageButton")) and sub.Visible then
                                tapBtn = sub
                            end
                        end
                    end
                    if marker and zone then
                        return obj, marker, zone, tapBtn
                    end
                end
            end
        end
    end
    return nil
end

local function fireSkillCheckHit(scFrame, tapBtn)
    if tapBtn and typeof(firesignal) == "function" then
        pcall(function() firesignal(tapBtn.MouseButton1Click) end)
        pcall(function() firesignal(tapBtn.Activated) end)
    end

    if vimOk then
        local targetGui = tapBtn or scFrame
        local absPos = targetGui.AbsolutePosition
        local absSize = targetGui.AbsoluteSize
        local cx = absPos.X + (absSize.X / 2)
        local cy = absPos.Y + (absSize.Y / 2)

        pcall(function()
            VirtualInputManager:SendMouseButtonEvent(cx, cy, 0, true, game, 1)
            task.wait(0.03)
            VirtualInputManager:SendMouseButtonEvent(cx, cy, 0, false, game, 1)
        end)

        pcall(function()
            VirtualInputManager:SendKeyEvent(true, Enum.KeyCode.Space, false, game)
            task.wait(0.03)
            VirtualInputManager:SendKeyEvent(false, Enum.KeyCode.Space, false, game)
        end)
    end
end

RunService.RenderStepped:Connect(function()
    if not autoSkillcheck or skillcheckCooldown then return end
    local playerGui = LocalPlayer:FindFirstChild("PlayerGui")
    if not playerGui then return end

    local scFrame, marker, zone, tapBtn = findSkillCheckElements(playerGui)
    if scFrame and marker and zone then
        local mCenter = marker.AbsolutePosition.X + (marker.AbsoluteSize.X / 2)
        local zLeft = zone.AbsolutePosition.X
        local zRight = zLeft + zone.AbsoluteSize.X

        if mCenter >= zLeft and mCenter <= zRight then
            skillcheckCooldown = true
            task.spawn(function()
                fireSkillCheckHit(scFrame, tapBtn)
                task.wait(0.35)
                skillcheckCooldown = false
            end)
        end
    end
end)

-- ================= TÌM ĐỐI TƯỢNG ĐỂ TELEPORT =================
local function findNearestInFolder(folderName)
    local root = getRoot()
    local currentRoom = workspace:FindFirstChild("CurrentRoom")
    if not root or not currentRoom then return nil end

    local nearest, minDist = nil, math.huge
    for _, room in ipairs(currentRoom:GetChildren()) do
        local sub = room:FindFirstChild(folderName)
        if sub then
            for _, obj in ipairs(sub:GetChildren()) do
                local part = obj:IsA("Model") and (obj.PrimaryPart or obj:FindFirstChildWhichIsA("BasePart")) or obj
                if part and part:IsA("BasePart") then
                    local d = (root.Position - part.Position).Magnitude
                    if d < minDist then
                        minDist = d
                        nearest = part
                    end
                end
            end
        end
    end
    return nearest
end

local function findNearestRealResearch()
    local root = getRoot()
    local currentRoom = workspace:FindFirstChild("CurrentRoom")
    if not root or not currentRoom then return nil end

    local nearest, minDist = nil, math.huge
    for _, room in ipairs(currentRoom:GetChildren()) do
        local items = room:FindFirstChild("Items")
        if items then
            for _, obj in ipairs(items:GetChildren()) do
                local lowerName = string.lower(obj.Name)
                local isResearch = string.find(lowerName, "research") or string.find(lowerName, "capsule")
                if isResearch then
                    local prompt = obj:FindFirstChildOfClass("ProximityPrompt")
                        or obj:FindFirstChildWhichIsA("ProximityPrompt", true)
                    if not isFakeOrRodger(obj, prompt) then
                        local part = obj:IsA("Model") and (obj.PrimaryPart or obj:FindFirstChildWhichIsA("BasePart")) or obj
                        if part and part:IsA("BasePart") then
                            local d = (root.Position - part.Position).Magnitude
                            if d < minDist then
                                minDist = d
                                nearest = part
                            end
                        end
                    end
                end
            end
        end
    end
    return nearest
end

local function getOtherPlayerNames()
    local list = {}
    for _, plr in ipairs(Players:GetPlayers()) do
        if plr ~= LocalPlayer then
            table.insert(list, plr.Name)
        end
    end
    if #list == 0 then table.insert(list, "Không có ai") end
    return list
end

-- ================= GIAO DIỆN RAYFIELD (CRE: SiGMABOTG) =================
local Window = Rayfield:CreateWindow({
    Name = "SiGMABOTG | Dandy's World (Mobile)",
    LoadingTitle = "SiGMABOTG",
    LoadingSubtitle = "Cre: SiGMABOTG",
    ConfigurationSaving = {
        Enabled = false,
        FolderName = "SiGMABOTG",
        FileName = "SiGMABOTG_Mobile"
    }
})

-- 1. TAB ESP
local ESPTab = Window:CreateTab("ESP", nil)
ESPTab:CreateSection("Cre: SiGMABOTG")

ESPTab:CreateToggle({
    Name = "ESP Twisted + Tên (Đỏ)",
    CurrentValue = false,
    Flag = "DW_ESP_Monsters",
    Callback = function(Value)
        espMonsters = Value
        if not Value then clearESP("DW_ESP_Monster") end
    end,
})

ESPTab:CreateToggle({
    Name = "ESP Máy nạp Ichor (Xanh lá)",
    CurrentValue = false,
    Flag = "DW_ESP_Generators",
    Callback = function(Value)
        espGenerators = Value
        if not Value then clearESP("DW_ESP_Generator") end
    end,
})

ESPTab:CreateToggle({
    Name = "ESP Vật phẩm + Tên (Vàng)",
    CurrentValue = false,
    Flag = "DW_ESP_Items",
    Callback = function(Value)
        espItems = Value
        if not Value then clearESP("DW_ESP_Item") end
    end,
})

ESPTab:CreateToggle({
    Name = "ESP Người chơi + Tên (Xanh dương)",
    CurrentValue = false,
    Flag = "DW_ESP_Players",
    Callback = function(Value)
        espPlayers = Value
        if not Value then clearESP("DW_ESP_Player") end
    end,
})

ESPTab:CreateToggle({
    Name = "Hiện khoảng cách (Studs)",
    CurrentValue = true,
    Flag = "DW_ESP_Dist",
    Callback = function(Value)
        espShowDistance = Value
    end,
})

-- 2. TAB TỰ ĐỘNG
local AutoTab = Window:CreateTab("Tự động", nil)
AutoTab:CreateSection("Cre: SiGMABOTG")

AutoTab:CreateToggle({
    Name = "Inf Stamina (Thể lực vô cực)",
    CurrentValue = false,
    Flag = "DW_InfStamina",
    Callback = function(Value)
        infStaminaEnabled = Value
        if Value then
            enableInfStamina()
        else
            clearStaminaConns()
        end
    end,
})

AutoTab:CreateToggle({
    Name = "Auto Nhặt Bình Ichor (Bỏ qua Fake)",
    CurrentValue = false,
    Flag = "DW_AutoIchor",
    Callback = function(Value)
        autoIchor = Value
        if Value and typeof(fireproximityprompt) ~= "function" then
            Rayfield:Notify({
                Title = "SiGMABOTG",
                Content = "Executor không hỗ trợ fireproximityprompt!",
                Duration = 4
            })
        end
    end,
})

AutoTab:CreateToggle({
    Name = "Auto Nhặt Tất Cả Đồ (Bỏ qua Fake)",
    CurrentValue = false,
    Flag = "DW_AutoAllItems",
    Callback = function(Value)
        autoAllItems = Value
    end,
})

AutoTab:CreateToggle({
    Name = "Auto Skillcheck (Máy nạp Ichor)",
    CurrentValue = false,
    Flag = "DW_AutoSkillcheck",
    Callback = function(Value)
        autoSkillcheck = Value
    end,
})

AutoTab:CreateToggle({
    Name = "Tương tác nhanh (Instant Interact)",
    CurrentValue = false,
    Flag = "DW_InstantInteract",
    Callback = function(Value)
        instantInteract = Value
    end,
})

-- 3. TAB DỊCH CHUYỂN
local TPTab = Window:CreateTab("Dịch chuyển", nil)
TPTab:CreateSection("Cre: SiGMABOTG")
local selectedPlayer = nil

TPTab:CreateButton({
    Name = "TP tới Máy Ichor gần nhất",
    Callback = function()
        local root = getRoot()
        local target = findNearestInFolder("Generators")
        if root and target then
            root.CFrame = target.CFrame + Vector3.new(0, 3, 0)
        else
            Rayfield:Notify({ Title = "SiGMABOTG", Content = "Không tìm thấy máy Ichor!", Duration = 3 })
        end
    end,
})

TPTab:CreateButton({
    Name = "TP tới Research gần nhất (Bỏ qua Rodger)",
    Callback = function()
        local root = getRoot()
        local target = findNearestRealResearch()
        if root and target then
            root.CFrame = target.CFrame + Vector3.new(0, 3, 0)
        else
            Rayfield:Notify({ Title = "SiGMABOTG", Content = "Không tìm thấy Research thật!", Duration = 3 })
        end
    end,
})

TPTab:CreateButton({
    Name = "TP tới Vật phẩm gần nhất",
    Callback = function()
        local root = getRoot()
        local target = findNearestInFolder("Items")
        if root and target then
            root.CFrame = target.CFrame + Vector3.new(0, 3, 0)
        else
            Rayfield:Notify({ Title = "SiGMABOTG", Content = "Không tìm thấy vật phẩm!", Duration = 3 })
        end
    end,
})

TPTab:CreateButton({
    Name = "TP về Thang máy (Elevator)",
    Callback = function()
        local root = getRoot()
        local elev = workspace:FindFirstChild("Elevators", true) or workspace:FindFirstChild("Elevator", true)
        local part = elev and (elev:IsA("BasePart") and elev or elev:FindFirstChildWhichIsA("BasePart", true))
        if root and part then
            root.CFrame = part.CFrame + Vector3.new(0, 4, 0)
        else
            Rayfield:Notify({ Title = "SiGMABOTG", Content = "Không tìm thấy thang máy!", Duration = 3 })
        end
    end,
})

local PlayerDropdown = TPTab:CreateDropdown({
    Name = "Chọn người chơi",
    Options = getOtherPlayerNames(),
    CurrentOption = {getOtherPlayerNames()[1]},
    MultipleOptions = false,
    Flag = "DW_TP_PlayerSelect",
    Callback = function(Option)
        selectedPlayer = type(Option) == "table" and Option[1] or Option
    end,
})

TPTab:CreateButton({
    Name = "TP tới người chơi đã chọn",
    Callback = function()
        local root = getRoot()
        local targetPlr = selectedPlayer and Players:FindFirstChild(selectedPlayer)
        local targetRoot = targetPlr and targetPlr.Character and targetPlr.Character:FindFirstChild("HumanoidRootPart")
        if root and targetRoot then
            root.CFrame = targetRoot.CFrame + Vector3.new(0, 3, 0)
        else
            Rayfield:Notify({ Title = "SiGMABOTG", Content = "Không tìm thấy vị trí người chơi!", Duration = 3 })
        end
    end,
})

Players.PlayerAdded:Connect(function()
    pcall(function() PlayerDropdown:Refresh(getOtherPlayerNames(), true) end)
end)
Players.PlayerRemoving:Connect(function()
    pcall(function() PlayerDropdown:Refresh(getOtherPlayerNames(), true) end)
end)

-- 4. TAB TIỆN ÍCH
local MiscTab = Window:CreateTab("Tiện ích", nil)
MiscTab:CreateSection("Cre: SiGMABOTG")

MiscTab:CreateToggle({
    Name = "Fullbright (Sáng bản đồ)",
    CurrentValue = false,
    Flag = "DW_Fullbright",
    Callback = function(Value)
        if Value then
            Lighting.Brightness = 2
            Lighting.ClockTime = 14
            Lighting.GlobalShadows = false
            Lighting.Ambient = Color3.fromRGB(178, 178, 178)
        else
            Lighting.Brightness = origLighting.Brightness
            Lighting.ClockTime = origLighting.ClockTime
            Lighting.GlobalShadows = origLighting.GlobalShadows
            Lighting.Ambient = origLighting.Ambient
        end
    end,
})

MiscTab:CreateToggle({
    Name = "Xóa sương mù (No Fog)",
    CurrentValue = false,
    Flag = "DW_NoFog",
    Callback = function(Value)
        Lighting.FogEnd = Value and 100000 or origLighting.FogEnd
    end,
})

MiscTab:CreateSlider({
    Name = "Góc nhìn Camera (FOV)",
    Range = {70, 120},
    Increment = 1,
    Suffix = "°",
    CurrentValue = 70,
    Flag = "DW_FOV",
    Callback = function(Value)
        Camera.FieldOfView = Value
    end,
})

MiscTab:CreateToggle({
    Name = "Anti-AFK (Chống kick treo máy)",
    CurrentValue = false,
    Flag = "DW_AntiAFK",
    Callback = function(Value)
        antiAfkEnabled = Value
    end,
})

MiscTab:CreateButton({
    Name = "Đóng & Dọn sạch Menu (Unload)",
    Callback = function()
        infStaminaEnabled = false
        clearStaminaConns()
        espMonsters, espGenerators, espItems, espPlayers = false, false, false, false
        autoIchor, autoAllItems, autoSkillcheck, instantInteract = false, false, false, false
        clearAllESP()
        Camera.FieldOfView = 70
        Lighting.Brightness = origLighting.Brightness
        Lighting.ClockTime = origLighting.ClockTime
        Lighting.FogEnd = origLighting.FogEnd
        Lighting.GlobalShadows = origLighting.GlobalShadows
        Lighting.Ambient = origLighting.Ambient
        Rayfield:Destroy()
    end,
})

Rayfield:Notify({
    Title = "SiGMABOTG",
    Content = "Bản Mobile đã sẵn sàng! (Cre: SiGMABOTG)",
    Duration = 5
})