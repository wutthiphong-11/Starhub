--// ==========================================
--// STAR HUB UI INTEGRATED WITH ONECLICK SCRIPT
--// ==========================================
local TweenService = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")
local CoreGui = game:GetService("CoreGui")
local Players = game:GetService("Players")
local TeleportService = game:GetService("TeleportService")

local StarUi = {}
StarUi.__index = StarUi

local DefaultLogoUrl = "https://raw.githubusercontent.com/wutthiphong-11/Ui/main/starhubbb.jpeg"

local function HttpFetch(url)
    url = url:gsub("https://github%.com/([^/]+)/([^/]+)/blob/", "https://raw.githubusercontent.com/%1/%2/")

    local req = request or http_request or (syn and syn.request) or (http and http.request)
    if req then
        local ok, res = pcall(function()
            return req({ Url = url, Method = "GET" })
        end)
        if ok and res and res.Body and #res.Body > 0 then
            return res.Body
        end
    end

    local ok, body = pcall(function()
        return game:HttpGet(url)
    end)
    if ok and body and #body > 0 then
        return body
    end

    return nil
end

local function ResolveLogo(input)
    input = tostring(input or DefaultLogoUrl):gsub("^%s*(.-)%s*$", "%1")
    if input == "" or input == "rbxassetid://YOUR_IMAGE_ID" then
        input = DefaultLogoUrl
    end

    if input:match("^%d+$") then
        return "rbxassetid://" .. input
    end

    if input:match("^rbxassetid://") or input:match("^rbxasset://") then
        return input
    end

    if input:match("^https?://") then
        local getasset = getcustomasset or getsynasset
        local fileName = "starhubbb_logo.jpeg"

        if writefile and getasset then
            local imgData = HttpFetch(input)
            if imgData then
                pcall(writefile, fileName, imgData)
            end
            if isfile and isfile(fileName) then
                local okAsset, asset = pcall(getasset, fileName)
                if okAsset and asset then
                    return asset
                end
            end
        end
    end

    return nil
end

local Theme = {
    MainBg = Color3.fromRGB(30, 30, 30),
    TabBarBg = Color3.fromRGB(22, 22, 22),
    ContentBg = Color3.fromRGB(24, 24, 24),
    PageBg = Color3.fromRGB(32, 32, 32),
    ElementBg = Color3.fromRGB(36, 36, 36),
    ValueBoxBg = Color3.fromRGB(26, 26, 26),
    LogoBg = Color3.fromRGB(21, 22, 27),
    Accent = Color3.fromRGB(56, 178, 156),
    CyanGlow = Color3.fromRGB(65, 205, 235),
    RedAccent = Color3.fromRGB(215, 75, 75),
    TextWhite = Color3.fromRGB(240, 240, 240),
    TextGray = Color3.fromRGB(130, 130, 130),
    SwitchBg = Color3.fromRGB(245, 245, 245)
}

local function Create(className, props, children)
    local inst = Instance.new(className)
    for k, v in pairs(props or {}) do
        inst[k] = v
    end
    for _, child in pairs(children or {}) do
        child.Parent = inst
    end
    return inst
end

local function CreateLogoIcon(parent, size, pos, logoAsset, cornerRadius, isLarge)
    local holder = Create("Frame", {
        Parent = parent,
        BackgroundColor3 = Theme.LogoBg,
        Size = size or UDim2.new(0, 24, 0, 24),
        Position = pos or UDim2.new(0, 12, 0.5, -12),
        ClipsDescendants = true
    }, {
        Create("UICorner", { CornerRadius = UDim.new(0, cornerRadius or 6) })
    })

    if logoAsset then
        Create("ImageLabel", {
            Parent = holder,
            BackgroundTransparency = 1,
            Size = UDim2.new(1, 0, 1, 0),
            Image = logoAsset,
            ScaleType = Enum.ScaleType.Fit
        })
    else
        Create("TextLabel", {
            Parent = holder,
            BackgroundTransparency = 1,
            Size = UDim2.new(1, 0, 1, 0),
            Font = Enum.Font.GothamBlack,
            Text = "S★",
            TextColor3 = Theme.CyanGlow,
            TextSize = isLarge and 22 or 13
        })
    end

    return holder
end

local function CreateUserIcon(parent)
    local circle = Create("Frame", {
        Parent = parent,
        BackgroundColor3 = Theme.TextWhite,
        Size = UDim2.new(0, 18, 0, 18),
        Position = UDim2.new(0, 14, 0.5, -9)
    }, {
        Create("UICorner", { CornerRadius = UDim.new(1, 0) })
    })
    Create("Frame", {
        Parent = circle,
        BackgroundColor3 = Theme.ElementBg,
        Size = UDim2.new(0, 6, 0, 6),
        Position = UDim2.new(0.5, -3, 0, 3)
    }, {
        Create("UICorner", { CornerRadius = UDim.new(1, 0) })
    })
    Create("Frame", {
        Parent = circle,
        BackgroundColor3 = Theme.ElementBg,
        Size = UDim2.new(0, 10, 0, 6),
        Position = UDim2.new(0.5, -5, 0, 10)
    }, {
        Create("UICorner", { CornerRadius = UDim.new(1, 0) })
    })
    return circle
end

function StarUi:create(titleText, creditText, customLogoId)
    titleText = tostring(titleText or "STAR HUB")
    creditText = tostring(creditText or "Powered by\nStarHub")
    local ActiveLogo = ResolveLogo(customLogoId)

    local firstWord, restWords = titleText:match("^(%S+)%s*(.*)$")
    firstWord = (firstWord or titleText):upper()
    restWords = (restWords or ""):upper()

    local guiParent = (gethui and gethui()) or CoreGui
    pcall(function()
        if guiParent:FindFirstChild("StarHubUI") then
            guiParent.StarHubUI:Destroy()
        end
    end)

    local ScreenGui = Create("ScreenGui", {
        Name = "StarHubUI",
        ResetOnSpawn = false,
        ZIndexBehavior = Enum.ZIndexBehavior.Sibling
    })

    local ok = pcall(function() ScreenGui.Parent = guiParent end)
    if not ok then
        ScreenGui.Parent = Players.LocalPlayer:WaitForChild("PlayerGui")
    end

    local MainFrame = Create("Frame", {
        Name = "MainFrame",
        Parent = ScreenGui,
        BackgroundColor3 = Theme.MainBg,
        Position = UDim2.new(0.5, -260, 0.5, -150),
        Size = UDim2.new(0, 520, 0, 300),
        BorderSizePixel = 0,
        Visible = true
    }, {
        Create("UICorner", { CornerRadius = UDim.new(0, 6) }),
        Create("UIStroke", { Color = Color3.fromRGB(45, 45, 45), Thickness = 1 })
    })

    local OpenToggleBtn = Create("TextButton", {
        Name = "StarHubOpenButton",
        Parent = ScreenGui,
        BackgroundColor3 = Theme.LogoBg,
        Position = UDim2.new(0, 20, 0.25, 0),
        Size = UDim2.new(0, 54, 0, 54),
        AutoButtonColor = false,
        Text = "",
        ClipsDescendants = true
    }, {
        Create("UICorner", { CornerRadius = UDim.new(0, 12) }),
        Create("UIStroke", { Color = Theme.CyanGlow, Thickness = 1.8 })
    })

    CreateLogoIcon(OpenToggleBtn, UDim2.new(1, 0, 1, 0), UDim2.new(0, 0, 0, 0), ActiveLogo, 12, true)

    do
        local btnDragging, btnMoved, btnDragStart, btnStartPos = false, false, nil, nil
        OpenToggleBtn.InputBegan:Connect(function(input)
            if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
                btnDragging = true
                btnMoved = false
                btnDragStart = input.Position
                btnStartPos = OpenToggleBtn.Position
            end
        end)

        UserInputService.InputChanged:Connect(function(input)
            if btnDragging and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
                local delta = input.Position - btnDragStart
                if delta.Magnitude > 6 then btnMoved = true end
                if btnMoved then
                    OpenToggleBtn.Position = UDim2.new(
                        btnStartPos.X.Scale, btnStartPos.X.Offset + delta.X,
                        btnStartPos.Y.Scale, btnStartPos.Y.Offset + delta.Y
                    )
                end
            end
        end)

        UserInputService.InputEnded:Connect(function(input)
            if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
                if btnDragging then
                    btnDragging = false
                    if not btnMoved then
                        MainFrame.Visible = not MainFrame.Visible
                        TweenService:Create(OpenToggleBtn, TweenInfo.new(0.1), { Size = UDim2.new(0, 48, 0, 48) }):Play()
                        task.delay(0.1, function()
                            TweenService:Create(OpenToggleBtn, TweenInfo.new(0.15), { Size = UDim2.new(0, 54, 0, 54) }):Play()
                        end)
                    end
                end
            end
        end)
    end

    local TopBar = Create("Frame", {
        Name = "TopBar",
        Parent = MainFrame,
        BackgroundTransparency = 1,
        Size = UDim2.new(1, 0, 0, 38)
    })

    CreateLogoIcon(TopBar, UDim2.new(0, 26, 0, 26), UDim2.new(0, 12, 0.5, -13), ActiveLogo, 6, false)

    Create("TextLabel", {
        Parent = TopBar,
        BackgroundTransparency = 1,
        Position = UDim2.new(0, 46, 0, 0),
        Size = UDim2.new(0, 280, 1, 0),
        Font = Enum.Font.GothamBold,
        RichText = true,
        Text = string.format(
            '<font color="rgb(240,240,240)">%s</font> <font color="rgb(130,130,130)">%s</font>  <font color="rgb(115,115,115)" size="12">[ RightControl ]</font>',
            firstWord, restWords
        ),
        TextSize = 15,
        TextXAlignment = Enum.TextXAlignment.Left
    })

    Create("TextLabel", {
        Parent = TopBar,
        BackgroundTransparency = 1,
        Position = UDim2.new(1, -115, 0, 2),
        Size = UDim2.new(0, 105, 1, -4),
        Font = Enum.Font.GothamMedium,
        Text = creditText,
        TextColor3 = Theme.Accent,
        TextSize = 11,
        TextXAlignment = Enum.TextXAlignment.Left,
        TextYAlignment = Enum.TextYAlignment.Center
    })

    local dragging, dragInput, dragStart, startPos
    TopBar.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            dragging = true
            dragStart = input.Position
            startPos = MainFrame.Position
            input.Changed:Connect(function()
                if input.UserInputState == Enum.UserInputState.End then dragging = false end
            end)
        end
    end)
    TopBar.InputChanged:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then
            dragInput = input
        end
    end)
    UserInputService.InputChanged:Connect(function(input)
        if input == dragInput and dragging then
            local delta = input.Position - dragStart
            MainFrame.Position = UDim2.new(
                startPos.X.Scale, startPos.X.Offset + delta.X,
                startPos.Y.Scale, startPos.Y.Offset + delta.Y
            )
        end
    end)

    UserInputService.InputBegan:Connect(function(input, gameProcessed)
        if not gameProcessed and input.KeyCode == Enum.KeyCode.RightControl then
            MainFrame.Visible = not MainFrame.Visible
        end
    end)

    local TabBar = Create("Frame", {
        Name = "TabBar",
        Parent = MainFrame,
        BackgroundColor3 = Theme.TabBarBg,
        Position = UDim2.new(0, 12, 0, 40),
        Size = UDim2.new(1, -24, 0, 30)
    }, {
        Create("UICorner", { CornerRadius = UDim.new(0, 6) }),
        Create("UIPadding", { PaddingLeft = UDim.new(0, 14), PaddingRight = UDim.new(0, 14) }),
        Create("UIListLayout", {
            FillDirection = Enum.FillDirection.Horizontal,
            SortOrder = Enum.SortOrder.LayoutOrder,
            Padding = UDim.new(0, 18),
            VerticalAlignment = Enum.VerticalAlignment.Center
        })
    })

    local ContentHolder = Create("Frame", {
        Name = "ContentHolder",
        Parent = MainFrame,
        BackgroundColor3 = Theme.ContentBg,
        Position = UDim2.new(0, 12, 0, 78),
        Size = UDim2.new(1, -24, 1, -90)
    }, {
        Create("UICorner", { CornerRadius = UDim.new(0, 6) })
    })

    local WindowObj = { Tabs = {}, FirstTab = true }

    function WindowObj:Menu(menuName)
        menuName = tostring(menuName or "Menu")

        local TabBtn = Create("TextButton", {
            Parent = TabBar,
            BackgroundTransparency = 1,
            AutomaticSize = Enum.AutomaticSize.X,
            Size = UDim2.new(0, 0, 1, 0),
            Font = Enum.Font.GothamBold,
            Text = menuName,
            TextColor3 = WindowObj.FirstTab and Theme.TextWhite or Theme.TextGray,
            TextSize = 13
        })

        local MenuContainer = Create("Frame", {
            Name = menuName .. "_Container",
            Parent = ContentHolder,
            BackgroundTransparency = 1,
            Size = UDim2.new(1, 0, 1, 0),
            Visible = WindowObj.FirstTab
        }, {
            Create("UIPadding", {
                PaddingTop = UDim.new(0, 10),
                PaddingBottom = UDim.new(0, 10),
                PaddingLeft = UDim.new(0, 10),
                PaddingRight = UDim.new(0, 10)
            }),
            Create("UIListLayout", {
                FillDirection = Enum.FillDirection.Horizontal,
                SortOrder = Enum.SortOrder.LayoutOrder,
                Padding = UDim.new(0, 10)
            })
        })

        table.insert(WindowObj.Tabs, { Button = TabBtn, Container = MenuContainer })
        WindowObj.FirstTab = false

        TabBtn.MouseButton1Click:Connect(function()
            for _, tab in ipairs(WindowObj.Tabs) do
                tab.Container.Visible = false
                tab.Button.TextColor3 = Theme.TextGray
            end
            MenuContainer.Visible = true
            TabBtn.TextColor3 = Theme.TextWhite
        end)

        local MenuObj = {}

        function MenuObj:Page()
            local PageCard = Create("Frame", {
                Name = "PageCard",
                Parent = MenuContainer,
                BackgroundColor3 = Theme.PageBg,
                Size = UDim2.new(0.49, 0, 1, 0)
            }, {
                Create("UICorner", { CornerRadius = UDim.new(0, 8) })
            })

            local Scroll = Create("ScrollingFrame", {
                Parent = PageCard,
                BackgroundTransparency = 1,
                Size = UDim2.new(1, -4, 1, -8),
                Position = UDim2.new(0, 0, 0, 4),
                CanvasSize = UDim2.new(0, 0, 0, 0),
                AutomaticCanvasSize = Enum.AutomaticSize.Y,
                ScrollBarThickness = 3,
                ScrollBarImageColor3 = Color3.fromRGB(185, 185, 185),
                BorderSizePixel = 0
            }, {
                Create("UIPadding", {
                    PaddingTop = UDim.new(0, 8),
                    PaddingBottom = UDim.new(0, 8),
                    PaddingLeft = UDim.new(0, 10),
                    PaddingRight = UDim.new(0, 10)
                }),
                Create("UIListLayout", {
                    SortOrder = Enum.SortOrder.LayoutOrder,
                    Padding = UDim.new(0, 8)
                })
            })

            local PageObj = {}

            function PageObj:Label(text)
                return Create("TextLabel", {
                    Parent = Scroll,
                    BackgroundTransparency = 1,
                    Size = UDim2.new(1, 0, 0, 24),
                    Font = Enum.Font.GothamBold,
                    Text = tostring(text or "Label"),
                    TextColor3 = Theme.TextWhite,
                    TextSize = 14
                })
            end

            function PageObj:Button(text, arg2, callback)
                if type(arg2) == "function" then callback = arg2 end
                callback = callback or function() end

                local Btn = Create("TextButton", {
                    Parent = Scroll,
                    BackgroundColor3 = Theme.ElementBg,
                    Size = UDim2.new(1, 0, 0, 35),
                    AutoButtonColor = false,
                    Text = ""
                }, {
                    Create("UICorner", { CornerRadius = UDim.new(0, 6) }),
                    Create("UIStroke", { Color = Theme.Accent, Thickness = 1.2 })
                })

                CreateLogoIcon(Btn, UDim2.new(0, 22, 0, 22), UDim2.new(0, 10, 0.5, -11), ActiveLogo, 5, false)

                Create("TextLabel", {
                    Parent = Btn,
                    BackgroundTransparency = 1,
                    Position = UDim2.new(0, 36, 0, 0),
                    Size = UDim2.new(1, -44, 1, 0),
                    Font = Enum.Font.GothamMedium,
                    Text = tostring(text or "Button"),
                    TextColor3 = Theme.Accent,
                    TextSize = 13
                })

                Btn.MouseButton1Click:Connect(function()
                    TweenService:Create(Btn, TweenInfo.new(0.1), { BackgroundColor3 = Color3.fromRGB(48, 48, 48) }):Play()
                    task.delay(0.1, function()
                        TweenService:Create(Btn, TweenInfo.new(0.15), { BackgroundColor3 = Theme.ElementBg }):Play()
                    end)
                    task.spawn(callback)
                end)

                return Btn
            end

            function PageObj:Toggle(text, arg2, defaultState, arg4, callback)
                if type(arg2) == "function" then
                    callback = arg2; defaultState = false
                elseif type(defaultState) == "function" then
                    callback = defaultState; defaultState = false
                elseif type(arg4) == "function" then
                    callback = arg4
                end

                local state = (defaultState == true)
                callback = callback or function() end

                local ToggleBtn = Create("TextButton", {
                    Parent = Scroll,
                    BackgroundColor3 = Theme.ElementBg,
                    Size = UDim2.new(1, 0, 0, 35),
                    AutoButtonColor = false,
                    Text = ""
                }, {
                    Create("UICorner", { CornerRadius = UDim.new(0, 6) })
                })

                local Stroke = Create("UIStroke", {
                    Parent = ToggleBtn,
                    Color = state and Theme.Accent or Theme.RedAccent,
                    Thickness = 1.2
                })

                CreateUserIcon(ToggleBtn)

                Create("TextLabel", {
                    Parent = ToggleBtn,
                    BackgroundTransparency = 1,
                    Position = UDim2.new(0, 38, 0, 0),
                    Size = UDim2.new(1, -88, 1, 0),
                    Font = Enum.Font.GothamMedium,
                    Text = tostring(text or "Toggle"),
                    TextColor3 = Theme.TextWhite,
                    TextSize = 13
                })

                local SwitchPill = Create("Frame", {
                    Parent = ToggleBtn,
                    BackgroundColor3 = Theme.SwitchBg,
                    Size = UDim2.new(0, 38, 0, 18),
                    Position = UDim2.new(1, -46, 0.5, -9)
                }, {
                    Create("UICorner", { CornerRadius = UDim.new(1, 0) })
                })

                local Knob = Create("Frame", {
                    Parent = SwitchPill,
                    BackgroundColor3 = state and Theme.Accent or Theme.RedAccent,
                    Size = UDim2.new(0, 14, 0, 14),
                    Position = state and UDim2.new(1, -16, 0.5, -7) or UDim2.new(0, 2, 0.5, -7)
                }, {
                    Create("UICorner", { CornerRadius = UDim.new(1, 0) })
                })

                local function UpdateToggle(newState)
                    state = newState
                    local info = TweenInfo.new(0.18, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
                    TweenService:Create(Stroke, info, { Color = state and Theme.Accent or Theme.RedAccent }):Play()
                    TweenService:Create(Knob, info, {
                        BackgroundColor3 = state and Theme.Accent or Theme.RedAccent,
                        Position = state and UDim2.new(1, -16, 0.5, -7) or UDim2.new(0, 2, 0.5, -7)
                    }):Play()
                    task.spawn(callback, state)
                end

                ToggleBtn.MouseButton1Click:Connect(function()
                    UpdateToggle(not state)
                end)

                return { Set = UpdateToggle }
            end

            function PageObj:Slider(text, min, max, default, callback)
                min = tonumber(min) or 1
                max = tonumber(max) or 100
                local currentVal = math.clamp(tonumber(default) or min, min, max)
                callback = callback or function() end

                local SliderBox = Create("Frame", {
                    Parent = Scroll,
                    BackgroundColor3 = Theme.ElementBg,
                    Size = UDim2.new(1, 0, 0, 60)
                }, {
                    Create("UICorner", { CornerRadius = UDim.new(0, 6) }),
                    Create("UIStroke", { Color = Theme.Accent, Thickness = 1.2 })
                })

                Create("TextLabel", {
                    Parent = SliderBox,
                    BackgroundTransparency = 1,
                    Position = UDim2.new(0, 12, 0, 8),
                    Size = UDim2.new(1, -76, 0, 20),
                    Font = Enum.Font.GothamMedium,
                    Text = tostring(text or "Slider"),
                    TextColor3 = Theme.TextWhite,
                    TextSize = 13,
                    TextXAlignment = Enum.TextXAlignment.Left
                })

                local ValueFrame = Create("Frame", {
                    Parent = SliderBox,
                    BackgroundColor3 = Theme.ValueBoxBg,
                    Position = UDim2.new(1, -56, 0, 8),
                    Size = UDim2.new(0, 46, 0, 20)
                }, {
                    Create("UICorner", { CornerRadius = UDim.new(0, 4) }),
                    Create("UIStroke", { Color = Theme.Accent, Thickness = 1 })
                })

                local ValueLabel = Create("TextLabel", {
                    Parent = ValueFrame,
                    BackgroundTransparency = 1,
                    Size = UDim2.new(1, 0, 1, 0),
                    Font = Enum.Font.GothamMedium,
                    Text = tostring(currentVal),
                    TextColor3 = Theme.TextWhite,
                    TextSize = 11
                })

                local MinusBtn = Create("TextButton", {
                    Parent = SliderBox,
                    BackgroundTransparency = 1,
                    Position = UDim2.new(0, 8, 0, 34),
                    Size = UDim2.new(0, 20, 0, 20),
                    Font = Enum.Font.GothamBold,
                    Text = "-",
                    TextColor3 = Theme.Accent,
                    TextSize = 18
                })

                local PlusBtn = Create("TextButton", {
                    Parent = SliderBox,
                    BackgroundTransparency = 1,
                    Position = UDim2.new(1, -28, 0, 34),
                    Size = UDim2.new(0, 20, 0, 20),
                    Font = Enum.Font.GothamBold,
                    Text = "+",
                    TextColor3 = Theme.Accent,
                    TextSize = 16
                })

                local TrackHitbox = Create("TextButton", {
                    Parent = SliderBox,
                    BackgroundTransparency = 1,
                    Position = UDim2.new(0, 32, 0, 34),
                    Size = UDim2.new(1, -64, 0, 20),
                    Text = ""
                })

                local TrackBg = Create("Frame", {
                    Parent = TrackHitbox,
                    BackgroundColor3 = Theme.SwitchBg,
                    Position = UDim2.new(0, 0, 0.5, -2),
                    Size = UDim2.new(1, 0, 0, 4)
                }, {
                    Create("UICorner", { CornerRadius = UDim.new(1, 0) })
                })

                local initialAlpha = (currentVal - min) / math.max(max - min, 1)

                local FillBar = Create("Frame", {
                    Parent = TrackBg,
                    BackgroundColor3 = Theme.Accent,
                    Size = UDim2.new(initialAlpha, 0, 1, 0)
                }, {
                    Create("UICorner", { CornerRadius = UDim.new(1, 0) })
                })

                local Thumb = Create("Frame", {
                    Parent = TrackBg,
                    BackgroundColor3 = Theme.Accent,
                    AnchorPoint = Vector2.new(0.5, 0.5),
                    Position = UDim2.new(initialAlpha, 0, 0.5, 0),
                    Size = UDim2.new(0, 13, 0, 13)
                }, {
                    Create("UICorner", { CornerRadius = UDim.new(1, 0) })
                })

                local function SetValue(val)
                    val = math.clamp(math.floor(val + 0.5), min, max)
                    currentVal = val
                    local alpha = (val - min) / math.max(max - min, 1)
                    ValueLabel.Text = tostring(val)
                    FillBar.Size = UDim2.new(alpha, 0, 1, 0)
                    Thumb.Position = UDim2.new(alpha, 0, 0.5, 0)
                    task.spawn(callback, val)
                end

                local sliding = false
                local function UpdateFromInput(input)
                    local relX = math.clamp((input.Position.X - TrackBg.AbsolutePosition.X) / TrackBg.AbsoluteSize.X, 0, 1)
                    SetValue(min + (max - min) * relX)
                end

                TrackHitbox.InputBegan:Connect(function(input)
                    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
                        sliding = true; UpdateFromInput(input)
                    end
                end)

                UserInputService.InputChanged:Connect(function(input)
                    if sliding and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
                        UpdateFromInput(input)
                    end
                end)

                UserInputService.InputEnded:Connect(function(input)
                    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
                        sliding = false
                    end
                end)

                MinusBtn.MouseButton1Click:Connect(function() SetValue(currentVal - 1) end)
                PlusBtn.MouseButton1Click:Connect(function() SetValue(currentVal + 1) end)

                return { Set = SetValue }
            end

            return PageObj
        end

        return MenuObj
    end

    return WindowObj
end

--// ==========================================
--// ONECLICK CONFIG & STAR HUB BINDING
--// ==========================================
getgenv().Mode = "OneClick"
getgenv().QuartyzScript = {
    ["Team"] = "Pirates",
    ["FucusOnLevel"] = true,
    ["Fruits"] = {
        ["Primary"] = { "Dough-Dough", "Dragon-Dragon", "Buddha-Buddha" },
        ["Normal"] = { "Flame-Flame", "Light-Light", "Magma-Magma" },
    },
    ["Lock Fruits"] = { "Yeti-Yeti", "T-Rex-T-Rex" },
    ["IdleCheck"] = 300,
    ["Swords"] = { ["Shark Anchor"] = true },
    ["Fragments Cap"] = 50000,
}

-- ตารางสถานะสำหรับผูกกับ UI (ใช้ร่วมกับลูปของ OneClick)
local tbl8 = getgenv().StarHubFlags or {
    ["Mastery Fruit"] = false,
    ["Mastery Sword"] = false,
    ["Shark Anchor"] = true,
    ["Hallow Scythe"] = false,
    ["Cursed Dual Katana"] = false,
    ["Race V3"] = false,
    ["Godhuman"] = false,
    ["PickUpFightingStyle"] = false,
    ["GobackEvoRace"] = false,
}
getgenv().StarHubFlags = tbl8

local Main = StarUi:create("STAR HUB", "OneClick\nController")

-- Tab 1: Main
local MainMenu = Main:Menu("Main")
local LeftPage = MainMenu:Page()
local RightPage = MainMenu:Page()

LeftPage:Label("OneClick Controls")
LeftPage:Toggle("Shark Anchor", false, tbl8["Shark Anchor"], function(state)
    tbl8["Shark Anchor"] = state
    getgenv().QuartyzScript.Swords["Shark Anchor"] = state
end)

LeftPage:Toggle("Mastery Fruit", false, tbl8["Mastery Fruit"], function(state)
    tbl8["Mastery Fruit"] = state
end)

LeftPage:Toggle("Mastery Sword", false, tbl8["Mastery Sword"], function(state)
    tbl8["Mastery Sword"] = state
end)

LeftPage:Toggle("Auto Race V3", false, tbl8["Race V3"], function(state)
    tbl8["Race V3"] = state
end)

RightPage:Label("Settings & Actions")
RightPage:Slider("Fragments Cap", 10000, 200000, getgenv().QuartyzScript["Fragments Cap"], function(val)
    getgenv().QuartyzScript["Fragments Cap"] = val
end)

RightPage:Slider("Idle Check (s)", 60, 900, getgenv().QuartyzScript["IdleCheck"], function(val)
    getgenv().QuartyzScript["IdleCheck"] = val
end)

RightPage:Button("Hide Logo GUI", false, function()
    local gui = Players.LocalPlayer:FindFirstChild("PlayerGui")
    if gui and gui:FindFirstChild("ScriptGUI") then
        gui.ScriptGUI.Enabled = not gui.ScriptGUI.Enabled
    end
end)

RightPage:Button("Rejoin Server", false, function()
    TeleportService:TeleportToPlaceInstance(game.PlaceId, game.JobId, Players.LocalPlayer)
end)

-- Tab 2: Quests
local QuestMenu = Main:Menu("Quests")
local QLeft = QuestMenu:Page()
local QRight = QuestMenu:Page()

QLeft:Label("Boss / Weapons")
QLeft:Toggle("Hallow Scythe", false, tbl8["Hallow Scythe"], function(state)
    tbl8["Hallow Scythe"] = state
end)
QLeft:Toggle("Cursed Dual Katana", false, tbl8["Cursed Dual Katana"], function(state)
    tbl8["Cursed Dual Katana"] = state
end)

QRight:Label("Fighting Style")
QRight:Toggle("Godhuman", false, tbl8["Godhuman"], function(state)
    tbl8["Godhuman"] = state
end)
QRight:Toggle("PickUp Fighting Style", false, tbl8["PickUpFightingStyle"], function(state)
    tbl8["PickUpFightingStyle"] = state
end)

--// ==========================================
--// ส่วนสคริปต์ OneClick (วางโค้ดส่วนที่เหลือต่อท้ายตรงนี้)
--// ==========================================
-- แนะนำ: เปลี่ยน local tbl8 = {} ในสคริปต์เดิมเป็น local tbl8 = getgenv().StarHubFlags
-- และลบส่วนสร้าง ScreenGui ชื่อ "ScriptGUI" ซ้ำถ้าไม่ต้องการซ้อนกับ Star Hub
