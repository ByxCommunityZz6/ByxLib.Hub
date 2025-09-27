--// Kavo UI Library - Corrected and Completed Version
--// Original by federal, corrected by Manus

local Kavo = {}
local Utility = {}
local Objects = {}

local tween = game:GetService("TweenService")
local input = game:GetService("UserInputService")
local run = game:GetService("RunService")
local http = game:GetService("HttpService")

--================================================================================--
--// UTILITY FUNCTIONS
--================================================================================--

function Kavo:DraggingEnabled(frame, parent)
    parent = parent or frame
    local dragging, dragInput, mousePos, framePos

    frame.InputBegan:Connect(function(inputObj)
        if inputObj.UserInputType == Enum.UserInputType.MouseButton1 then
            dragging = true
            mousePos = inputObj.Position
            framePos = parent.Position
            
            inputObj.Changed:Connect(function()
                if inputObj.UserInputState == Enum.UserInputState.End then
                    dragging = false
                end
            end)
        end
    end)

    frame.InputChanged:Connect(function(inputObj)
        if inputObj.UserInputType == Enum.UserInputType.MouseMovement then
            dragInput = inputObj
        end
    end)

    input.InputChanged:Connect(function(inputObj)
        if inputObj == dragInput and dragging then
            local delta = inputObj.Position - mousePos
            parent.Position = UDim2.new(framePos.X.Scale, framePos.X.Offset + delta.X, framePos.Y.Scale, framePos.Y.Offset + delta.Y)
        end
    end)
end

function Utility:TweenObject(obj, properties, duration, ...)
    tween:Create(obj, TweenInfo.new(duration, ...), properties):Play()
end

--================================================================================--
--// THEMES & SETTINGS
--================================================================================--

local themes = {
    SchemeColor = Color3.fromRGB(74, 99, 135),
    Background = Color3.fromRGB(36, 37, 43),
    Header = Color3.fromRGB(28, 29, 34),
    TextColor = Color3.fromRGB(255, 255, 255),
    ElementColor = Color3.fromRGB(32, 32, 38)
}

local themeStyles = {
    DarkTheme = { SchemeColor = Color3.fromRGB(64, 64, 64), Background = Color3.fromRGB(0, 0, 0), Header = Color3.fromRGB(0, 0, 0), TextColor = Color3.fromRGB(255, 255, 255), ElementColor = Color3.fromRGB(20, 20, 20) },
    LightTheme = { SchemeColor = Color3.fromRGB(150, 150, 150), Background = Color3.fromRGB(255, 255, 255), Header = Color3.fromRGB(200, 200, 200), TextColor = Color3.fromRGB(0, 0, 0), ElementColor = Color3.fromRGB(224, 224, 224) },
    BloodTheme = { SchemeColor = Color3.fromRGB(227, 27, 27), Background = Color3.fromRGB(10, 10, 10), Header = Color3.fromRGB(5, 5, 5), TextColor = Color3.fromRGB(255, 255, 255), ElementColor = Color3.fromRGB(20, 20, 20) },
    GrapeTheme = { SchemeColor = Color3.fromRGB(166, 71, 214), Background = Color3.fromRGB(64, 50, 71), Header = Color3.fromRGB(36, 28, 41), TextColor = Color3.fromRGB(255, 255, 255), ElementColor = Color3.fromRGB(74, 58, 84) },
    Ocean = { SchemeColor = Color3.fromRGB(86, 76, 251), Background = Color3.fromRGB(26, 32, 58), Header = Color3.fromRGB(38, 45, 71), TextColor = Color3.fromRGB(200, 200, 200), ElementColor = Color3.fromRGB(38, 45, 71) },
    Midnight = { SchemeColor = Color3.fromRGB(26, 189, 158), Background = Color3.fromRGB(44, 62, 82), Header = Color3.fromRGB(57, 81, 105), TextColor = Color3.fromRGB(255, 255, 255), ElementColor = Color3.fromRGB(52, 74, 95) },
    Sentinel = { SchemeColor = Color3.fromRGB(230, 35, 69), Background = Color3.fromRGB(32, 32, 32), Header = Color3.fromRGB(24, 24, 24), TextColor = Color3.fromRGB(119, 209, 138), ElementColor = Color3.fromRGB(24, 24, 24) },
    Synapse = { SchemeColor = Color3.fromRGB(46, 48, 43), Background = Color3.fromRGB(13, 15, 12), Header = Color3.fromRGB(36, 38, 35), TextColor = Color3.fromRGB(152, 99, 53), ElementColor = Color3.fromRGB(24, 24, 24) },
    Serpent = { SchemeColor = Color3.fromRGB(0, 166, 58), Background = Color3.fromRGB(31, 41, 43), Header = Color3.fromRGB(22, 29, 31), TextColor = Color3.fromRGB(255, 255, 255), ElementColor = Color3.fromRGB(22, 29, 31) }
}

local Settings = {}
local ConfigName = "KavoConfig.json"

pcall(function()
    if isfile and isfile(ConfigName) then
        local success, data = pcall(function() return http:JSONDecode(readfile(ConfigName)) end)
        if success and type(data) == "table" then
            Settings = data
        end
    else
        writefile(ConfigName, http:JSONEncode({}))
    end
end)

local LibName = "KavoLib_" .. tostring(math.random(1000, 9999))

function Kavo:ToggleUI()
    if game.CoreGui:FindFirstChild(LibName) then
        game.CoreGui[LibName].Enabled = not game.CoreGui[LibName].Enabled
    end
end

--================================================================================--
--// LIBRARY CREATION
--================================================================================--

function Kavo.CreateLib(kavName, themeName)
    local currentTheme = themes
    if type(themeName) == "string" and themeStyles[themeName] then
        currentTheme = themeStyles[themeName]
    elseif type(themeName) == "table" then
        currentTheme = themeName
    end

    if game.CoreGui:FindFirstChild(LibName) then
        game.CoreGui[LibName]:Destroy()
    end

    local ScreenGui = Instance.new("ScreenGui", game.CoreGui)
    ScreenGui.Name = LibName
    ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
    ScreenGui.ResetOnSpawn = false

    local Main = Instance.new("Frame", ScreenGui)
    Main.Name = "Main"
    Main.BackgroundColor3 = currentTheme.Background
    Main.ClipsDescendants = true
    Main.Position = UDim2.new(0.5, -262, 0.5, -159)
    Main.Size = UDim2.new(0, 525, 0, 318)
    Instance.new("UICorner", Main).CornerRadius = UDim.new(0, 4)

    local MainHeader = Instance.new("Frame", Main)
    MainHeader.Name = "MainHeader"
    MainHeader.BackgroundColor3 = currentTheme.Header
    MainHeader.Size = UDim2.new(1, 0, 0, 29)
    Instance.new("UICorner", MainHeader).CornerRadius = UDim.new(0, 4)
    
    local coverup = Instance.new("Frame", MainHeader)
    coverup.Name = "coverup"
    coverup.BackgroundColor3 = currentTheme.Header
    coverup.BorderSizePixel = 0
    coverup.Position = UDim2.new(0, 0, 0.75, 0)
    coverup.Size = UDim2.new(1, 0, 0, 7)

    local title = Instance.new("TextLabel", MainHeader)
    title.Name = "title"
    title.BackgroundTransparency = 1
    title.Position = UDim2.new(0.017, 0, 0, 0)
    title.Size = UDim2.new(0.8, 0, 1, 0)
    title.Font = Enum.Font.Gotham
    title.Text = kavName or "Library"
    title.TextColor3 = currentTheme.TextColor
    title.TextSize = 16
    title.TextXAlignment = Enum.TextXAlignment.Left

    local close = Instance.new("ImageButton", MainHeader)
    close.Name = "close"
    close.BackgroundTransparency = 1
    close.Position = UDim2.new(1, -26, 0.5, -10.5)
    close.Size = UDim2.new(0, 21, 0, 21)
    close.Image = "rbxassetid://3926305904"
    close.ImageRectOffset = Vector2.new(284, 4)
    close.ImageRectSize = Vector2.new(24, 24)
    close.MouseButton1Click:Connect(function()
        Utility:TweenObject(Main, 0.2, {Size = UDim2.new(), Position = Main.Position + UDim2.fromOffset(Main.AbsoluteSize.X / 2, Main.AbsoluteSize.Y / 2)})
        task.wait(0.2)
        ScreenGui:Destroy()
    end)

    Kavo:DraggingEnabled(MainHeader, Main)

    local MainSide = Instance.new("Frame", Main)
    MainSide.Name = "MainSide"
    MainSide.BackgroundColor3 = currentTheme.Header
    MainSide.Position = UDim2.new(0, 0, 0.091, 0)
    MainSide.Size = UDim2.new(0, 149, 1, -29)
    Instance.new("UICorner", MainSide).CornerRadius = UDim.new(0, 4)
    
    local coverup_2 = Instance.new("Frame", MainSide)
    coverup_2.Name = "coverup"
    coverup_2.BackgroundColor3 = currentTheme.Header
    coverup_2.BorderSizePixel = 0
    coverup_2.Position = UDim2.new(1, -7, 0, 0)
    coverup_2.Size = UDim2.new(0, 7, 1, 0)

    local tabFrames = Instance.new("Frame", MainSide)
    tabFrames.Name = "tabFrames"
    tabFrames.BackgroundTransparency = 1
    tabFrames.Position = UDim2.new(0.043, 0, 0, 0)
    tabFrames.Size = UDim2.new(0, 135, 1, 0)
    local tabListing = Instance.new("UIListLayout", tabFrames)
    tabListing.SortOrder = Enum.SortOrder.LayoutOrder

    local pages = Instance.new("Frame", Main)
    pages.Name = "pages"
    pages.BackgroundTransparency = 1
    pages.Position = UDim2.new(0.283, 0, 0.091, 0)
    pages.Size = UDim2.new(0, 376, 1, -62)
    
    local PagesFolder = Instance.new("Folder", pages)
    PagesFolder.Name = "Pages"

    local infoContainer = Instance.new("Frame", Main)
    infoContainer.Name = "infoContainer"
    infoContainer.BackgroundTransparency = 1
    infoContainer.ClipsDescendants = true
    infoContainer.Position = UDim2.new(0.283, 0, 1, -33)
    infoContainer.Size = UDim2.new(0, 376, 0, 33)

    local blurFrame = Instance.new("Frame", pages)
    blurFrame.Name = "blurFrame"
    blurFrame.BackgroundColor3 = Color3.new(0, 0, 0)
    blurFrame.BackgroundTransparency = 1
    blurFrame.BorderSizePixel = 0
    blurFrame.Size = UDim2.new(1, 0, 1, 0)
    blurFrame.ZIndex = 999

    local LibFunctions = {}
    local Tabs = {}
    local firstTab = true

    function LibFunctions:ChangeColor(prop, color)
        currentTheme[prop] = color
    end

    function LibFunctions:NewTab(tabName)
        local Tab = {}
        local page = Instance.new("ScrollingFrame", PagesFolder)
        page.Name = tabName
        page.Active = true
        page.BackgroundColor3 = currentTheme.Background
        page.BorderSizePixel = 0
        page.Size = UDim2.new(1, 0, 1, 0)
        page.ScrollBarThickness = 4
        page.Visible = false
        local pageListing = Instance.new("UIListLayout", page)
        pageListing.Padding = UDim.new(0, 5)
        pageListing.SortOrder = Enum.SortOrder.LayoutOrder

        local function UpdateCanvasSize()
            page.CanvasSize = UDim2.new(0, 0, 0, pageListing.AbsoluteContentSize.Y)
        end
        page.ChildAdded:Connect(UpdateCanvasSize)
        page.ChildRemoved:Connect(UpdateCanvasSize)

        local tabButton = Instance.new("TextButton", tabFrames)
        tabButton.Name = tabName .. "Button"
        tabButton.BackgroundColor3 = currentTheme.SchemeColor
        tabButton.Size = UDim2.new(1, 0, 0, 28)
        tabButton.AutoButtonColor = false
        tabButton.Font = Enum.Font.Gotham
        tabButton.Text = tabName
        tabButton.TextColor3 = currentTheme.TextColor
        tabButton.TextSize = 14
        Instance.new("UICorner", tabButton).CornerRadius = UDim.new(0, 5)

        if firstTab then
            firstTab = false
            page.Visible = true
            tabButton.BackgroundTransparency = 0
        else
            tabButton.BackgroundTransparency = 1
        end

        tabButton.MouseButton1Click:Connect(function()
            for _, child in ipairs(PagesFolder:GetChildren()) do
                child.Visible = false
            end
            page.Visible = true
            for _, btn in ipairs(tabFrames:GetChildren()) do
                if btn:IsA("TextButton") then
                    Utility:TweenObject(btn, 0.2, {BackgroundTransparency = 1})
                end
            end
            Utility:TweenObject(tabButton, 0.2, {BackgroundTransparency = 0})
            UpdateCanvasSize()
        end)

        function Tab:NewSection(secName, hidden)
            local Section = {}
            local sectionFrame = Instance.new("Frame", page)
            sectionFrame.Name = secName
            sectionFrame.BackgroundTransparency = 1
            sectionFrame.Size = UDim2.new(1, 0, 0, 0) -- Auto-size
            sectionFrame.AutomaticSize = Enum.AutomaticSize.Y
            local sectionListLayout = Instance.new("UIListLayout", sectionFrame)
            sectionListLayout.Padding = UDim.new(0, 5)
            sectionListLayout.SortOrder = Enum.SortOrder.LayoutOrder

            local sectionHead = Instance.new("Frame", sectionFrame)
            sectionHead.Name = "sectionHead"
            sectionHead.BackgroundColor3 = currentTheme.SchemeColor
            sectionHead.Size = UDim2.new(1, 0, 0, 33)
            sectionHead.Visible = not hidden
            Instance.new("UICorner", sectionHead).CornerRadius = UDim.new(0, 4)

            local sectionNameLabel = Instance.new("TextLabel", sectionHead)
            sectionNameLabel.Name = "sectionName"
            sectionNameLabel.BackgroundTransparency = 1
            sectionNameLabel.Position = UDim2.new(0.02, 0, 0, 0)
            sectionNameLabel.Size = UDim2.new(0.96, 0, 1, 0)
            sectionNameLabel.Font = Enum.Font.Gotham
            sectionNameLabel.Text = secName
            sectionNameLabel.TextColor3 = currentTheme.TextColor
            sectionNameLabel.TextSize = 14
            sectionNameLabel.TextXAlignment = Enum.TextXAlignment.Left

            local sectionInners = Instance.new("Frame", sectionFrame)
            sectionInners.Name = "sectionInners"
            sectionInners.BackgroundTransparency = 1
            sectionInners.Size = UDim2.new(1, 0, 0, 0) -- Auto-size
            sectionInners.AutomaticSize = Enum.AutomaticSize.Y
            local sectionElListing = Instance.new("UIListLayout", sectionInners)
            sectionElListing.Padding = UDim.new(0, 3)
            sectionElListing.SortOrder = Enum.SortOrder.LayoutOrder

            function Section:NewButton(bname, tip, callback)
                local Button = {}
                callback = callback or function() end

                local buttonElement = Instance.new("TextButton", sectionInners)
                buttonElement.Name = bname
                buttonElement.BackgroundColor3 = currentTheme.ElementColor
                buttonElement.Size = UDim2.new(1, 0, 0, 33)
                buttonElement.AutoButtonColor = false
                buttonElement.Text = ""
                Instance.new("UICorner", buttonElement).CornerRadius = UDim.new(0, 4)

                local btnInfo = Instance.new("TextLabel", buttonElement)
                btnInfo.Name = "btnInfo"
                btnInfo.BackgroundTransparency = 1
                btnInfo.Position = UDim2.new(0.09, 0, 0, 0)
                btnInfo.Size = UDim2.new(0.8, 0, 1, 0)
                btnInfo.Font = Enum.Font.GothamSemibold
                btnInfo.Text = bname
                btnInfo.TextColor3 = currentTheme.TextColor
                btnInfo.TextSize = 14
                btnInfo.TextXAlignment = Enum.TextXAlignment.Left
                
                local touch = Instance.new("ImageLabel", buttonElement)
                touch.Name = "touch"
                touch.BackgroundTransparency = 1
                touch.Position = UDim2.new(0.02, 0, 0.5, -10.5)
                touch.Size = UDim2.new(0, 21, 0, 21)
                touch.Image = "rbxassetid://3926305904"
                touch.ImageColor3 = currentTheme.SchemeColor
                touch.ImageRectOffset = Vector2.new(84, 204)
                touch.ImageRectSize = Vector2.new(36, 36)

                buttonElement.MouseButton1Click:Connect(callback)
                
                return Button
            end
            
            function Section:NewToggle(tname, nTip, callback)
                local Toggle = {}
                callback = callback or function() end
                local toggled = false

                local toggleElement = Instance.new("TextButton", sectionInners)
                toggleElement.Name = tname
                toggleElement.BackgroundColor3 = currentTheme.ElementColor
                toggleElement.Size = UDim2.new(1, 0, 0, 33)
                toggleElement.AutoButtonColor = false
                toggleElement.Text = ""
                Instance.new("UICorner", toggleElement).CornerRadius = UDim.new(0, 4)

                local togName = Instance.new("TextLabel", toggleElement)
                togName.Name = "togName"
                togName.BackgroundTransparency = 1
                togName.Position = UDim2.new(0.09, 0, 0, 0)
                togName.Size = UDim2.new(0.8, 0, 1, 0)
                togName.Font = Enum.Font.GothamSemibold
                togName.Text = tname
                togName.TextColor3 = currentTheme.TextColor
                togName.TextSize = 14
                togName.TextXAlignment = Enum.TextXAlignment.Left

                local toggleEnabled = Instance.new("ImageLabel", toggleElement)
                toggleEnabled.Name = "toggleEnabled"
                toggleEnabled.BackgroundTransparency = 1
                toggleEnabled.Position = UDim2.new(0.02, 0, 0.5, -10.5)
                toggleEnabled.Size = UDim2.new(0, 21, 0, 21)
                toggleEnabled.Image = "rbxassetid://3926309567"
                toggleEnabled.ImageColor3 = currentTheme.SchemeColor
                toggleEnabled.ImageRectOffset = Vector2.new(784, 420)
                toggleEnabled.ImageRectSize = Vector2.new(48, 48)
                toggleEnabled.ImageTransparency = 1

                local toggleDisabled = Instance.new("ImageLabel", toggleElement)
                toggleDisabled.Name = "toggleDisabled"
                toggleDisabled.BackgroundTransparency = 1
                toggleDisabled.Position = UDim2.new(0.02, 0, 0.5, -10.5)
                toggleDisabled.Size = UDim2.new(0, 21, 0, 21)
                toggleDisabled.Image = "rbxassetid://3926309567"
                toggleDisabled.ImageColor3 = currentTheme.SchemeColor
                toggleDisabled.ImageRectOffset = Vector2.new(628, 420)
                toggleDisabled.ImageRectSize = Vector2.new(48, 48)

                toggleElement.MouseButton1Click:Connect(function()
                    toggled = not toggled
                    Utility:TweenObject(toggleEnabled, 0.1, {ImageTransparency = toggled and 0 or 1})
                    callback(toggled)
                end)
                
                return Toggle
            end

            function Section:NewTextBox(tname, tTip, callback)
                local TextBoxFunc = {}
                callback = callback or function() end

                local textboxElement = Instance.new("Frame", sectionInners)
                textboxElement.Name = tname
                textboxElement.BackgroundColor3 = currentTheme.ElementColor
                textboxElement.Size = UDim2.new(1, 0, 0, 33)
                Instance.new("UICorner", textboxElement).CornerRadius = UDim.new(0, 4)

                local togName = Instance.new("TextLabel", textboxElement)
                togName.Name = "togName"
                togName.BackgroundTransparency = 1
                togName.Position = UDim2.new(0.09, 0, 0, 0)
                togName.Size = UDim2.new(0.4, 0, 1, 0)
                togName.Font = Enum.Font.GothamSemibold
                togName.Text = tname
                togName.TextColor3 = currentTheme.TextColor
                togName.TextSize = 14
                togName.TextXAlignment = Enum.TextXAlignment.Left

                local write = Instance.new("ImageLabel", textboxElement)
                write.Name = "write"
                write.BackgroundTransparency = 1
                write.Position = UDim2.new(0.02, 0, 0.5, -10.5)
                write.Size = UDim2.new(0, 21, 0, 21)
                write.Image = "rbxassetid://3926305904"
                write.ImageColor3 = currentTheme.SchemeColor
                write.ImageRectOffset = Vector2.new(324, 604)
                write.ImageRectSize = Vector2.new(36, 36)

                local TextBox = Instance.new("TextBox", textboxElement)
                TextBox.BackgroundColor3 = Color3.fromRGB(currentTheme.ElementColor.r * 255 - 6, currentTheme.ElementColor.g * 255 - 6, currentTheme.ElementColor.b * 255 - 7)
                TextBox.BorderSizePixel = 0
                TextBox.Position = UDim2.new(0.5, 0, 0.5, -9)
                TextBox.Size = UDim2.new(0.45, 0, 0, 18)
                TextBox.ClearTextOnFocus = false
                TextBox.Font = Enum.Font.Gotham
                TextBox.PlaceholderText = "Type here!"
                TextBox.TextColor3 = currentTheme.SchemeColor
                TextBox.TextSize = 12
                Instance.new("UICorner", TextBox).CornerRadius = UDim.new(0, 4)

                TextBox.FocusLost:Connect(function(enterPressed)
                    if enterPressed then
                        callback(TextBox.Text)
                    end
                end)
                
                return TextBoxFunc
            end

            return Section
        end
        
        return Tab
    end

    return LibFunctions
end

return Kavo
