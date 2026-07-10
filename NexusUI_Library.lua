
            local KeybindText = Create("TextLabel", {
                Name = "Text",
                Size = UDim2.new(1, -80, 1, 0),
                Position = UDim2.new(0, 12, 0, 0),
                BackgroundTransparency = 1,
                Text = keybindText,
                TextColor3 = currentTheme.Text,
                TextSize = 12,
                Font = NexusUI.Config.Font,
                TextXAlignment = Enum.TextXAlignment.Left,
                Parent = KeybindFrame,
            })

            local KeyDisplay = Create("TextButton", {
                Name = "Key",
                Size = UDim2.new(0, 60, 0, 24),
                Position = UDim2.new(1, -68, 0.5, -12),
                BackgroundColor3 = currentTheme.Tertiary,
                Text = defaultKey.Name,
                TextColor3 = currentTheme.Text,
                TextSize = 10,
                Font = NexusUI.Config.FontBold,
                Parent = KeybindFrame,
            })

            local KeyDisplayCorner = Create("UICorner", {
                CornerRadius = UDim.new(0, 4),
                Parent = KeyDisplay,
            })

            local currentKey = defaultKey
            local isListening = false

            KeyDisplay.MouseButton1Click:Connect(function()
                isListening = true
                KeyDisplay.Text = "..."
                KeyDisplay.BackgroundColor3 = currentTheme.Accent
            end)

            UserInputService.InputBegan:Connect(function(input, gameProcessed)
                if isListening and input.UserInputType == Enum.UserInputType.Keyboard then
                    isListening = false
                    currentKey = input.KeyCode
                    KeyDisplay.Text = input.KeyCode.Name
                    KeyDisplay.BackgroundColor3 = currentTheme.Tertiary
                    SafeCall(callback, input.KeyCode)
                elseif input.KeyCode == currentKey and not gameProcessed then
                    SafeCall(callback, currentKey)
                end
            end)

            local KeybindObj = {
                Frame = KeybindFrame,
                Key = currentKey,
                Set = function(self, key)
                    currentKey = key
                    KeyDisplay.Text = key.Name
                end,
            }

            function KeybindObj:UpdateTheme(newTheme)
                KeybindFrame.BackgroundColor3 = newTheme.Secondary
                KeybindText.TextColor3 = newTheme.Text
                KeyDisplay.BackgroundColor3 = newTheme.Tertiary
                KeyDisplay.TextColor3 = newTheme.Text
            end

            table.insert(self.Elements, KeybindObj)
            return KeybindObj
        end

        -- ═══════════════════════════════════════════════════════════════════════════════
        -- COMPONENT: Color Picker
        -- ═══════════════════════════════════════════════════════════════════════════════
        function Tab:CreateColorPicker(colorConfig)
            colorConfig = colorConfig or {}
            local colorText = colorConfig.Text or "Color"
            local defaultColor = colorConfig.Default or Color3.fromRGB(255, 0, 0)
            local callback = colorConfig.Callback or function() end
            local section = colorConfig.Section

            local parent = section and section.Content or self.Content

            local ColorFrame = Create("Frame", {
                Name = colorText .. "Color",
                Size = UDim2.new(1, 0, 0, 34),
                BackgroundColor3 = currentTheme.Secondary,
                BorderSizePixel = 0,
                Parent = parent,
            })

            local ColorCorner = Create("UICorner", {
                CornerRadius = UDim.new(0, 6),
                Parent = ColorFrame,
            })

            local ColorText = Create("TextLabel", {
                Name = "Text",
                Size = UDim2.new(1, -60, 1, 0),
                Position = UDim2.new(0, 12, 0, 0),
                BackgroundTransparency = 1,
                Text = colorText,
                TextColor3 = currentTheme.Text,
                TextSize = 12,
                Font = NexusUI.Config.Font,
                TextXAlignment = Enum.TextXAlignment.Left,
                Parent = ColorFrame,
            })

            local ColorPreview = Create("Frame", {
                Name = "Preview",
                Size = UDim2.new(0, 36, 0, 22),
                Position = UDim2.new(1, -48, 0.5, -11),
                BackgroundColor3 = defaultColor,
                BorderSizePixel = 0,
                Parent = ColorFrame,
            })

            local PreviewCorner = Create("UICorner", {
                CornerRadius = UDim.new(0, 4),
                Parent = ColorPreview,
            })

            local ColorClick = Create("TextButton", {
                Name = "Click",
                Size = UDim2.new(1, 0, 1, 0),
                BackgroundTransparency = 1,
                Text = "",
                Parent = ColorFrame,
            })

            local currentColor = defaultColor

            ColorClick.MouseButton1Click:Connect(function()
                -- Simple color picker dialog
                local ColorDialog = Create("Frame", {
                    Name = "ColorDialog",
                    Size = UDim2.new(0, 200, 0, 150),
                    Position = UDim2.new(0.5, -100, 0.5, -75),
                    BackgroundColor3 = currentTheme.Background,
                    BorderSizePixel = 0,
                    Parent = ScreenGui,
                })

                local DialogCorner = Create("UICorner", {
                    CornerRadius = UDim.new(0, 8),
                    Parent = ColorDialog,
                })

                local DialogTitle = Create("TextLabel", {
                    Size = UDim2.new(1, 0, 0, 24),
                    BackgroundTransparency = 1,
                    Text = "Pick a Color",
                    TextColor3 = currentTheme.Text,
                    TextSize = 13,
                    Font = NexusUI.Config.FontBold,
                    Parent = ColorDialog,
                })

                local colors = {
                    Color3.fromRGB(255, 0, 0), Color3.fromRGB(255, 128, 0), Color3.fromRGB(255, 255, 0),
                    Color3.fromRGB(128, 255, 0), Color3.fromRGB(0, 255, 0), Color3.fromRGB(0, 255, 128),
                    Color3.fromRGB(0, 255, 255), Color3.fromRGB(0, 128, 255), Color3.fromRGB(0, 0, 255),
                    Color3.fromRGB(128, 0, 255), Color3.fromRGB(255, 0, 255), Color3.fromRGB(255, 0, 128),
                }

                for i, color in ipairs(colors) do
                    local row = math.floor((i - 1) / 4)
                    local col = (i - 1) % 4
                    local ColorBtn = Create("TextButton", {
                        Size = UDim2.new(0, 40, 0, 30),
                        Position = UDim2.new(0, 10 + col * 46, 0, 30 + row * 36),
                        BackgroundColor3 = color,
                        Text = "",
                        Parent = ColorDialog,
                    })

                    local BtnCorner = Create("UICorner", {
                        CornerRadius = UDim.new(0, 4),
                        Parent = ColorBtn,
                    })

                    ColorBtn.MouseButton1Click:Connect(function()
                        currentColor = color
                        ColorPreview.BackgroundColor3 = color
                        SafeCall(callback, color)
                        ColorDialog:Destroy()
                    end)
                end

                local CloseBtn = Create("TextButton", {
                    Size = UDim2.new(0, 60, 0, 24),
                    Position = UDim2.new(0.5, -30, 1, -32),
                    BackgroundColor3 = currentTheme.Accent,
                    Text = "Close",
                    TextColor3 = Color3.fromRGB(255, 255, 255),
                    TextSize = 11,
                    Font = NexusUI.Config.FontBold,
                    Parent = ColorDialog,
                })

                local CloseCorner = Create("UICorner", {
                    CornerRadius = UDim.new(0, 4),
                    Parent = CloseBtn,
                })

                CloseBtn.MouseButton1Click:Connect(function()
                    ColorDialog:Destroy()
                end)
            end)

            local ColorObj = {
                Frame = ColorFrame,
                Value = currentColor,
                Set = function(self, color)
                    currentColor = color
                    ColorPreview.BackgroundColor3 = color
                    SafeCall(callback, color)
                end,
            }

            function ColorObj:UpdateTheme(newTheme)
                ColorFrame.BackgroundColor3 = newTheme.Secondary
                ColorText.TextColor3 = newTheme.Text
            end

            table.insert(self.Elements, ColorObj)
            return ColorObj
        end

        -- ═══════════════════════════════════════════════════════════════════════════════
        -- COMPONENT: Label
        -- ═══════════════════════════════════════════════════════════════════════════════
        function Tab:CreateLabel(labelConfig)
            labelConfig = labelConfig or {}
            local labelText = labelConfig.Text or "Label"
            local labelColor = labelConfig.Color or currentTheme.Text
            local section = labelConfig.Section

            local parent = section and section.Content or self.Content

            local LabelFrame = Create("Frame", {
                Name = "Label",
                Size = UDim2.new(1, 0, 0, 20),
                BackgroundTransparency = 1,
                Parent = parent,
            })

            local LabelText = Create("TextLabel", {
                Name = "Text",
                Size = UDim2.new(1, 0, 1, 0),
                BackgroundTransparency = 1,
                Text = labelText,
                TextColor3 = labelColor,
                TextSize = 12,
                Font = NexusUI.Config.Font,
                TextXAlignment = Enum.TextXAlignment.Left,
                TextWrapped = true,
                Parent = LabelFrame,
            })

            local LabelObj = {
                Frame = LabelFrame,
                Text = LabelText,
                Set = function(self, text)
                    LabelText.Text = text
                end,
            }

            function LabelObj:UpdateTheme(newTheme)
                if labelColor == currentTheme.Text then
                    LabelText.TextColor3 = newTheme.Text
                end
            end

            table.insert(self.Elements, LabelObj)
            return LabelObj
        end

        -- ═══════════════════════════════════════════════════════════════════════════════
        -- COMPONENT: Paragraph
        -- ═══════════════════════════════════════════════════════════════════════════════
        function Tab:CreateParagraph(paragraphConfig)
            paragraphConfig = paragraphConfig or {}
            local title = paragraphConfig.Title or "Title"
            local content = paragraphConfig.Content or "Content here..."
            local section = paragraphConfig.Section

            local parent = section and section.Content or self.Content

            local ParagraphFrame = Create("Frame", {
                Name = "Paragraph",
                Size = UDim2.new(1, 0, 0, 60),
                BackgroundColor3 = currentTheme.Secondary,
                BorderSizePixel = 0,
                AutomaticSize = Enum.AutomaticSize.Y,
                Parent = parent,
            })

            local ParagraphCorner = Create("UICorner", {
                CornerRadius = UDim.new(0, 6),
                Parent = ParagraphFrame,
            })

            local ParagraphTitle = Create("TextLabel", {
                Name = "Title",
                Size = UDim2.new(1, -16, 0, 18),
                Position = UDim2.new(0, 8, 0, 6),
                BackgroundTransparency = 1,
                Text = title,
                TextColor3 = currentTheme.Text,
                TextSize = 12,
                Font = NexusUI.Config.FontBold,
                TextXAlignment = Enum.TextXAlignment.Left,
                Parent = ParagraphFrame,
            })

            local ParagraphContent = Create("TextLabel", {
                Name = "Content",
                Size = UDim2.new(1, -16, 0, 0),
                Position = UDim2.new(0, 8, 0, 26),
                BackgroundTransparency = 1,
                Text = content,
                TextColor3 = currentTheme.TextDim,
                TextSize = 11,
                Font = NexusUI.Config.Font,
                TextXAlignment = Enum.TextXAlignment.Left,
                TextWrapped = true,
                AutomaticSize = Enum.AutomaticSize.Y,
                Parent = ParagraphFrame,
            })

            local ParagraphObj = {
                Frame = ParagraphFrame,
                Title = ParagraphTitle,
                Content = ParagraphContent,
                SetTitle = function(self, text)
                    ParagraphTitle.Text = text
                end,
                SetContent = function(self, text)
                    ParagraphContent.Text = text
                end,
            }

            function ParagraphObj:UpdateTheme(newTheme)
                ParagraphFrame.BackgroundColor3 = newTheme.Secondary
                ParagraphTitle.TextColor3 = newTheme.Text
                ParagraphContent.TextColor3 = newTheme.TextDim
            end

            table.insert(self.Elements, ParagraphObj)
            return ParagraphObj
        end

        -- ═══════════════════════════════════════════════════════════════════════════════
        -- COMPONENT: Notification
        -- ═══════════════════════════════════════════════════════════════════════════════
        function Tab:CreateNotification(notificationConfig)
            notificationConfig = notificationConfig or {}
            local notifTitle = notificationConfig.Title or "Notification"
            local notifContent = notificationConfig.Content or ""
            local notifDuration = notificationConfig.Duration or 3
            local notifType = notificationConfig.Type or "Info" -- Info, Success, Warning, Error

            local notifColor = currentTheme.Info
            if notifType == "Success" then notifColor = currentTheme.Success
            elseif notifType == "Warning" then notifColor = currentTheme.Warning
            elseif notifType == "Error" then notifColor = currentTheme.Error end

            local NotifFrame = Create("Frame", {
                Name = "Notification",
                Size = UDim2.new(0, 260, 0, 70),
                Position = UDim2.new(1, -270, 1, -80),
                BackgroundColor3 = currentTheme.Secondary,
                BorderSizePixel = 0,
                Parent = ScreenGui,
            })

            local NotifCorner = Create("UICorner", {
                CornerRadius = UDim.new(0, 8),
                Parent = NotifFrame,
            })

            local NotifBar = Create("Frame", {
                Name = "Bar",
                Size = UDim2.new(0, 4, 1, 0),
                BackgroundColor3 = notifColor,
                BorderSizePixel = 0,
                Parent = NotifFrame,
            })

            local NotifBarCorner = Create("UICorner", {
                CornerRadius = UDim.new(0, 8),
                Parent = NotifBar,
            })

            local NotifTitle = Create("TextLabel", {
                Name = "Title",
                Size = UDim2.new(1, -20, 0, 18),
                Position = UDim2.new(0, 12, 0, 6),
                BackgroundTransparency = 1,
                Text = notifTitle,
                TextColor3 = currentTheme.Text,
                TextSize = 12,
                Font = NexusUI.Config.FontBold,
                TextXAlignment = Enum.TextXAlignment.Left,
                Parent = NotifFrame,
            })

            local NotifContent = Create("TextLabel", {
                Name = "Content",
                Size = UDim2.new(1, -20, 0, 0),
                Position = UDim2.new(0, 12, 0, 26),
                BackgroundTransparency = 1,
                Text = notifContent,
                TextColor3 = currentTheme.TextDim,
                TextSize = 11,
                Font = NexusUI.Config.Font,
                TextXAlignment = Enum.TextXAlignment.Left,
                TextWrapped = true,
                AutomaticSize = Enum.AutomaticSize.Y,
                Parent = NotifFrame,
            })

            -- Animate in
            NotifFrame.Position = UDim2.new(1, 0, 1, -80)
            Tween(NotifFrame, {Position = UDim2.new(1, -270, 1, -80)}, 0.3)

            task.delay(notifDuration, function()
                Tween(NotifFrame, {Position = UDim2.new(1, 0, 1, -80)}, 0.3, nil, nil, function()
                    NotifFrame:Destroy()
                end)
            end)

            return NotifFrame
        end

        -- ═══════════════════════════════════════════════════════════════════════════════
        -- COMPONENT: Progress Bar
        -- ═══════════════════════════════════════════════════════════════════════════════
        function Tab:CreateProgress(progressConfig)
            progressConfig = progressConfig or {}
            local progressText = progressConfig.Text or "Progress"
            local progressValue = progressConfig.Value or 0
            local section = progressConfig.Section

            local parent = section and section.Content or self.Content

            local ProgressFrame = Create("Frame", {
                Name = progressText .. "Progress",
                Size = UDim2.new(1, 0, 0, 40),
                BackgroundColor3 = currentTheme.Secondary,
                BorderSizePixel = 0,
                Parent = parent,
            })

            local ProgressCorner = Create("UICorner", {
                CornerRadius = UDim.new(0, 6),
                Parent = ProgressFrame,
            })

            local ProgressLabel = Create("TextLabel", {
                Name = "Label",
                Size = UDim2.new(1, -16, 0, 16),
                Position = UDim2.new(0, 8, 0, 4),
                BackgroundTransparency = 1,
                Text = progressText,
                TextColor3 = currentTheme.Text,
                TextSize = 11,
                Font = NexusUI.Config.Font,
                TextXAlignment = Enum.TextXAlignment.Left,
                Parent = ProgressFrame,
            })

            local ProgressValueText = Create("TextLabel", {
                Name = "ValueText",
                Size = UDim2.new(0, 40, 0, 16),
                Position = UDim2.new(1, -48, 0, 4),
                BackgroundTransparency = 1,
                Text = tostring(progressValue) .. "%",
                TextColor3 = currentTheme.Accent,
                TextSize = 11,
                Font = NexusUI.Config.FontBold,
                TextXAlignment = Enum.TextXAlignment.Right,
                Parent = ProgressFrame,
            })

            local ProgressBackground = Create("Frame", {
                Name = "Background",
                Size = UDim2.new(1, -16, 0, 8),
                Position = UDim2.new(0, 8, 0, 26),
                BackgroundColor3 = currentTheme.Tertiary,
                BorderSizePixel = 0,
                Parent = ProgressFrame,
            })

            local ProgressBgCorner = Create("UICorner", {
                CornerRadius = UDim.new(1, 0),
                Parent = ProgressBackground,
            })

            local ProgressFill = Create("Frame", {
                Name = "Fill",
                Size = UDim2.new(progressValue / 100, 0, 1, 0),
                BackgroundColor3 = currentTheme.Accent,
                BorderSizePixel = 0,
                Parent = ProgressBackground,
            })

            local ProgressFillCorner = Create("UICorner", {
                CornerRadius = UDim.new(1, 0),
                Parent = ProgressFill,
            })

            local ProgressObj = {
                Frame = ProgressFrame,
                Value = progressValue,
                Set = function(self, value)
                    value = math.clamp(value, 0, 100)
                    ProgressValueText.Text = tostring(math.floor(value)) .. "%"
                    Tween(ProgressFill, {Size = UDim2.new(value / 100, 0, 1, 0)}, 0.3)
                end,
            }

            function ProgressObj:UpdateTheme(newTheme)
                ProgressFrame.BackgroundColor3 = newTheme.Secondary
                ProgressLabel.TextColor3 = newTheme.Text
                ProgressValueText.TextColor3 = newTheme.Accent
                ProgressBackground.BackgroundColor3 = newTheme.Tertiary
                ProgressFill.BackgroundColor3 = newTheme.Accent
            end

            table.insert(self.Elements, ProgressObj)
            return ProgressObj
        end

        -- ═══════════════════════════════════════════════════════════════════════════════
        -- COMPONENT: Divider
        -- ═══════════════════════════════════════════════════════════════════════════════
        function Tab:CreateDivider(dividerConfig)
            dividerConfig = dividerConfig or {}
            local section = dividerConfig.Section

            local parent = section and section.Content or self.Content

            local DividerFrame = Create("Frame", {
                Name = "Divider",
                Size = UDim2.new(1, 0, 0, 1),
                BackgroundColor3 = currentTheme.Border,
                BorderSizePixel = 0,
                Parent = parent,
            })

            local DividerObj = {
                Frame = DividerFrame,
            }

            function DividerObj:UpdateTheme(newTheme)
                DividerFrame.BackgroundColor3 = newTheme.Border
            end

            table.insert(self.Elements, DividerObj)
            return DividerObj
        end

        -- ═══════════════════════════════════════════════════════════════════════════════
        -- COMPONENT: Image
        -- ═══════════════════════════════════════════════════════════════════════════════
        function Tab:CreateImage(imageConfig)
            imageConfig = imageConfig or {}
            local imageId = imageConfig.Image or ""
            local imageSize = imageConfig.Size or UDim2.new(1, 0, 0, 100)
            local section = imageConfig.Section

            local parent = section and section.Content or self.Content

            local ImageFrame = Create("Frame", {
                Name = "ImageFrame",
                Size = imageSize,
                BackgroundColor3 = currentTheme.Tertiary,
                BorderSizePixel = 0,
                Parent = parent,
            })

            local ImageCorner = Create("UICorner", {
                CornerRadius = UDim.new(0, 6),
                Parent = ImageFrame,
            })

            local ImageLabel = Create("ImageLabel", {
                Name = "Image",
                Size = UDim2.new(1, -8, 1, -8),
                Position = UDim2.new(0, 4, 0, 4),
                BackgroundTransparency = 1,
                Image = imageId,
                ScaleType = Enum.ScaleType.Fit,
                Parent = ImageFrame,
            })

            local ImageObj = {
                Frame = ImageFrame,
                Image = ImageLabel,
                SetImage = function(self, id)
                    ImageLabel.Image = id
                end,
            }

            function ImageObj:UpdateTheme(newTheme)
                ImageFrame.BackgroundColor3 = newTheme.Tertiary
            end

            table.insert(self.Elements, ImageObj)
            return ImageObj
        end

        -- ═══════════════════════════════════════════════════════════════════════════════
        -- COMPONENT: Spacer
        -- ═══════════════════════════════════════════════════════════════════════════════
        function Tab:CreateSpacer(spacerConfig)
            spacerConfig = spacerConfig or {}
            local height = spacerConfig.Height or 10
            local section = spacerConfig.Section

            local parent = section and section.Content or self.Content

            local SpacerFrame = Create("Frame", {
                Name = "Spacer",
                Size = UDim2.new(1, 0, 0, height),
                BackgroundTransparency = 1,
                Parent = parent,
            })

            return SpacerFrame
        end

        -- ═══════════════════════════════════════════════════════════════════════════════
        -- COMPONENT: List
        -- ═══════════════════════════════════════════════════════════════════════════════
        function Tab:CreateList(listConfig)
            listConfig = listConfig or {}
            local listTitle = listConfig.Title or "List"
            local items = listConfig.Items or {}
            local callback = listConfig.Callback or function() end
            local section = listConfig.Section

            local parent = section and section.Content or self.Content

            local ListFrame = Create("Frame", {
                Name = listTitle .. "List",
                Size = UDim2.new(1, 0, 0, 120),
                BackgroundColor3 = currentTheme.Secondary,
                BorderSizePixel = 0,
                Parent = parent,
            })

            local ListCorner = Create("UICorner", {
                CornerRadius = UDim.new(0, 6),
                Parent = ListFrame,
            })

            local ListTitle = Create("TextLabel", {
                Name = "Title",
                Size = UDim2.new(1, -16, 0, 20),
                Position = UDim2.new(0, 8, 0, 4),
                BackgroundTransparency = 1,
                Text = listTitle,
                TextColor3 = currentTheme.Text,
                TextSize = 12,
                Font = NexusUI.Config.FontBold,
                TextXAlignment = Enum.TextXAlignment.Left,
                Parent = ListFrame,
            })

            local ListScroll = Create("ScrollingFrame", {
                Name = "Scroll",
                Size = UDim2.new(1, -8, 1, -28),
                Position = UDim2.new(0, 4, 0, 24),
                BackgroundTransparency = 1,
                ScrollBarThickness = 2,
                ScrollBarImageColor3 = currentTheme.Accent,
                CanvasSize = UDim2.new(0, 0, 0, 0),
                AutomaticCanvasSize = Enum.AutomaticSize.Y,
                Parent = ListFrame,
            })

            local ListLayout = Create("UIListLayout", {
                Padding = UDim.new(0, 2),
                Parent = ListScroll,
            })

            local ListObj = {
                Frame = ListFrame,
                Items = {},
                AddItem = function(self, itemText)
                    local ItemBtn = Create("TextButton", {
                        Size = UDim2.new(1, -4, 0, 26),
                        Position = UDim2.new(0, 2, 0, 0),
                        BackgroundColor3 = currentTheme.Tertiary,
                        Text = itemText,
                        TextColor3 = currentTheme.Text,
                        TextSize = 11,
                        Font = NexusUI.Config.Font,
                        Parent = ListScroll,
                    })

                    local ItemCorner = Create("UICorner", {
                        CornerRadius = UDim.new(0, 4),
                        Parent = ItemBtn,
                    })

                    ItemBtn.MouseButton1Click:Connect(function()
                        SafeCall(callback, itemText)
                    end)

                    ItemBtn.MouseEnter:Connect(function()
                        Tween(ItemBtn, {BackgroundColor3 = currentTheme.Accent}, 0.15)
                        Tween(ItemBtn, {TextColor3 = Color3.fromRGB(255,255,255)}, 0.15)
                    end)

                    ItemBtn.MouseLeave:Connect(function()
                        Tween(ItemBtn, {BackgroundColor3 = currentTheme.Tertiary}, 0.15)
                        Tween(ItemBtn, {TextColor3 = currentTheme.Text}, 0.15)
                    end)

                    table.insert(self.Items, ItemBtn)
                    return ItemBtn
                end,
                Clear = function(self)
                    for _, item in ipairs(self.Items) do
                        item:Destroy()
                    end
                    self.Items = {}
                end,
            }

            for _, item in ipairs(items) do
                ListObj:AddItem(item)
            end

            function ListObj:UpdateTheme(newTheme)
                ListFrame.BackgroundColor3 = newTheme.Secondary
                ListTitle.TextColor3 = newTheme.Text
                ListScroll.ScrollBarImageColor3 = newTheme.Accent
                for _, item in ipairs(self.Items) do
                    item.BackgroundColor3 = newTheme.Tertiary
                    item.TextColor3 = newTheme.Text
                end
            end

            table.insert(self.Elements, ListObj)
            return ListObj
        end

        -- ═══════════════════════════════════════════════════════════════════════════════
        -- COMPONENT: Theme Selector (Premium)
        -- ═══════════════════════════════════════════════════════════════════════════════
        function Tab:CreateThemeSelector(themeConfig)
            themeConfig = themeConfig or {}
            local section = themeConfig.Section

            -- Check premium
            if not NexusUI.KeySystem:IsPremium() then
                return self:CreateLabel({
                    Text = "🔒 Theme Customizer (Premium Only)",
                    Color = currentTheme.Warning,
                    Section = section,
                })
            end

            local parent = section and section.Content or self.Content

            local ThemeFrame = Create("Frame", {
                Name = "ThemeSelector",
                Size = UDim2.new(1, 0, 0, 80),
                BackgroundColor3 = currentTheme.Secondary,
                BorderSizePixel = 0,
                Parent = parent,
            })

            local ThemeCorner = Create("UICorner", {
                CornerRadius = UDim.new(0, 6),
                Parent = ThemeFrame,
            })

            local ThemeTitle = Create("TextLabel", {
                Name = "Title",
                Size = UDim2.new(1, -16, 0, 20),
                Position = UDim2.new(0, 8, 0, 4),
                BackgroundTransparency = 1,
                Text = "🎨 Theme Selector",
                TextColor3 = currentTheme.Text,
                TextSize = 12,
                Font = NexusUI.Config.FontBold,
                TextXAlignment = Enum.TextXAlignment.Left,
                Parent = ThemeFrame,
            })

            local ThemeScroll = Create("ScrollingFrame", {
                Name = "Scroll",
                Size = UDim2.new(1, -8, 1, -28),
                Position = UDim2.new(0, 4, 0, 24),
                BackgroundTransparency = 1,
                ScrollBarThickness = 2,
                ScrollBarImageColor3 = currentTheme.Accent,
                CanvasSize = UDim2.new(0, 0, 0, 0),
                AutomaticCanvasSize = Enum.AutomaticSize.X,
                ScrollingDirection = Enum.ScrollingDirection.X,
                Parent = ThemeFrame,
            })

            local ThemeLayout = Create("UIListLayout", {
                Padding = UDim.new(0, 6),
                FillDirection = Enum.FillDirection.Horizontal,
                Parent = ThemeScroll,
            })

            for themeName, themeData in pairs(NexusUI.Themes) do
                local ThemeBtn = Create("TextButton", {
                    Size = UDim2.new(0, 70, 0, 40),
                    BackgroundColor3 = themeData.Accent,
                    Text = themeName,
                    TextColor3 = Color3.fromRGB(255, 255, 255),
                    TextSize = 10,
                    Font = NexusUI.Config.FontBold,
                    Parent = ThemeScroll,
                })

                local ThemeBtnCorner = Create("UICorner", {
                    CornerRadius = UDim.new(0, 6),
                    Parent = ThemeBtn,
                })

                ThemeBtn.MouseButton1Click:Connect(function()
                    Window:SetTheme(themeName)
                end)
            end

            local ThemeObj = {
                Frame = ThemeFrame,
            }

            function ThemeObj:UpdateTheme(newTheme)
                ThemeFrame.BackgroundColor3 = newTheme.Secondary
                ThemeTitle.TextColor3 = newTheme.Text
                ThemeScroll.ScrollBarImageColor3 = newTheme.Accent
            end

            table.insert(self.Elements, ThemeObj)
            return ThemeObj
        end

        -- ═══════════════════════════════════════════════════════════════════════════════
        -- COMPONENT: Multi-Toggle (Premium)
        -- ═══════════════════════════════════════════════════════════════════════════════
        function Tab:CreateMultiToggle(multiConfig)
            multiConfig = multiConfig or {}
            local multiText = multiConfig.Text or "Multi Toggle"
            local options = multiConfig.Options or {}
            local callback = multiConfig.Callback or function() end
            local section = multiConfig.Section

            local parent = section and section.Content or self.Content

            local MultiFrame = Create("Frame", {
                Name = multiText .. "Multi",
                Size = UDim2.new(1, 0, 0, 30 + (#options * 28)),
                BackgroundColor3 = currentTheme.Secondary,
                BorderSizePixel = 0,
                Parent = parent,
            })

            local MultiCorner = Create("UICorner", {
                CornerRadius = UDim.new(0, 6),
                Parent = MultiFrame,
            })

            local MultiTitle = Create("TextLabel", {
                Name = "Title",
                Size = UDim2.new(1, -16, 0, 20),
                Position = UDim2.new(0, 8, 0, 4),
                BackgroundTransparency = 1,
                Text = multiText,
                TextColor3 = currentTheme.Text,
                TextSize = 12,
                Font = NexusUI.Config.FontBold,
                TextXAlignment = Enum.TextXAlignment.Left,
                Parent = MultiFrame,
            })

            local selectedOptions = {}
            local optionButtons = {}

            for i, option in ipairs(options) do
                local OptionBtn = Create("TextButton", {
                    Name = option,
                    Size = UDim2.new(1, -16, 0, 24),
                    Position = UDim2.new(0, 8, 0, 24 + (i - 1) * 26),
                    BackgroundColor3 = currentTheme.Tertiary,
                    Text = "  " .. option,
                    TextColor3 = currentTheme.TextDim,
                    TextSize = 11,
                    Font = NexusUI.Config.Font,
                    TextXAlignment = Enum.TextXAlignment.Left,
                    Parent = MultiFrame,
                })

                local OptionCorner = Create("UICorner", {
                    CornerRadius = UDim.new(0, 4),
                    Parent = OptionBtn,
                })

                local CheckMark = Create("TextLabel", {
                    Name = "Check",
                    Size = UDim2.new(0, 20, 1, 0),
                    Position = UDim2.new(1, -24, 0, 0),
                    BackgroundTransparency = 1,
                    Text = "✓",
                    TextColor3 = currentTheme.Accent,
                    TextSize = 14,
                    Font = NexusUI.Config.FontBold,
                    Visible = false,
                    Parent = OptionBtn,
                })

                OptionBtn.MouseButton1Click:Connect(function()
                    if selectedOptions[option] then
                        selectedOptions[option] = nil
                        CheckMark.Visible = false
                        Tween(OptionBtn, {BackgroundColor3 = currentTheme.Tertiary}, 0.15)
                        Tween(OptionBtn, {TextColor3 = currentTheme.TextDim}, 0.15)
                    else
                        selectedOptions[option] = true
                        CheckMark.Visible = true
                        Tween(OptionBtn, {BackgroundColor3 = currentTheme.Accent}, 0.15)
                        Tween(OptionBtn, {TextColor3 = Color3.fromRGB(255,255,255)}, 0.15)
                    end
                    SafeCall(callback, selectedOptions)
                end)

                table.insert(optionButtons, OptionBtn)
            end

            local MultiObj = {
                Frame = MultiFrame,
                Selected = selectedOptions,
                Set = function(self, selections)
                    selectedOptions = selections
                    for _, btn in ipairs(optionButtons) do
                        local optName = btn.Name
                        local check = btn:FindFirstChild("Check")
                        if selectedOptions[optName] then
                            check.Visible = true
                            btn.BackgroundColor3 = currentTheme.Accent
                            btn.TextColor3 = Color3.fromRGB(255,255,255)
                        else
                            check.Visible = false
                            btn.BackgroundColor3 = currentTheme.Tertiary
                            btn.TextColor3 = currentTheme.TextDim
                        end
                    end
                end,
            }

            function MultiObj:UpdateTheme(newTheme)
                MultiFrame.BackgroundColor3 = newTheme.Secondary
                MultiTitle.TextColor3 = newTheme.Text
                for _, btn in ipairs(optionButtons) do
                    local optName = btn.Name
                    if selectedOptions[optName] then
                        btn.BackgroundColor3 = newTheme.Accent
                    else
                        btn.BackgroundColor3 = newTheme.Tertiary
                    end
                    btn.TextColor3 = selectedOptions[optName] and Color3.fromRGB(255,255,255) or newTheme.TextDim
                end
            end

            table.insert(self.Elements, MultiObj)
            return MultiObj
        end

        -- Select first tab by default
        if #self.Tabs == 0 then
            Tab:Select()
        end

        table.insert(self.Tabs, Tab)
        return Tab
    end

    -- ═══════════════════════════════════════════════════════════════════════════════
    -- KEY SYSTEM UI
    -- ═══════════════════════════════════════════════════════════════════════════════
    function Window:ShowKeySystem(keyConfig)
        keyConfig = keyConfig or {}
        local keyCallback = keyConfig.Callback or function() end

        -- Hide main frame initially
        MainFrame.Visible = false

        local KeyFrame = Create("Frame", {
            Name = "KeySystem",
            Size = UDim2.new(0, 320, 0, 220),
            Position = UDim2.new(0.5, -160, 0.5, -110),
            BackgroundColor3 = currentTheme.Background,
            BorderSizePixel = 0,
            Parent = ScreenGui,
        })

        local KeyCorner = Create("UICorner", {
            CornerRadius = UDim.new(0, 10),
            Parent = KeyFrame,
        })

        local KeyShadow = Create("ImageLabel", {
            AnchorPoint = Vector2.new(0.5, 0.5),
            Position = UDim2.new(0.5, 0, 0.5, 4),
            Size = UDim2.new(1, 24, 1, 24),
            BackgroundTransparency = 1,
            Image = "rbxassetid://1316045217",
            ImageColor3 = Color3.fromRGB(0, 0, 0),
            ImageTransparency = 0.6,
            ScaleType = Enum.ScaleType.Slice,
            SliceCenter = Rect.new(10, 10, 118, 118),
            ZIndex = -1,
            Parent = KeyFrame,
        })

        local KeyTitle = Create("TextLabel", {
            Name = "Title",
            Size = UDim2.new(1, 0, 0, 30),
            Position = UDim2.new(0, 0, 0, 12),
            BackgroundTransparency = 1,
            Text = "🔐 Key Authentication",
            TextColor3 = currentTheme.Text,
            TextSize = 16,
            Font = NexusUI.Config.FontBold,
            Parent = KeyFrame,
        })

        local KeySubtitle = Create("TextLabel", {
            Name = "Subtitle",
            Size = UDim2.new(1, -20, 0, 16),
            Position = UDim2.new(0, 10, 0, 42),
            BackgroundTransparency = 1,
            Text = "Enter your access key to continue",
            TextColor3 = currentTheme.TextDim,
            TextSize = 11,
            Font = NexusUI.Config.Font,
            Parent = KeyFrame,
        })

        local KeyInput = Create("TextBox", {
            Name = "Input",
            Size = UDim2.new(1, -24, 0, 36),
            Position = UDim2.new(0, 12, 0, 68),
            BackgroundColor3 = currentTheme.Secondary,
            Text = "",
            PlaceholderText = "Enter key here...",
            TextColor3 = currentTheme.Text,
            PlaceholderColor3 = currentTheme.TextDark,
            TextSize = 13,
            Font = NexusUI.Config.Font,
            Parent = KeyFrame,
        })

        local KeyInputCorner = Create("UICorner", {
            CornerRadius = UDim.new(0, 6),
            Parent = KeyInput,
        })

        local StatusLabel = Create("TextLabel", {
            Name = "Status",
            Size = UDim2.new(1, -20, 0, 16),
            Position = UDim2.new(0, 10, 0, 110),
            BackgroundTransparency = 1,
            Text = "",
            TextColor3 = currentTheme.Error,
            TextSize = 10,
            Font = NexusUI.Config.Font,
            Parent = KeyFrame,
        })

        local SubmitBtn = Create("TextButton", {
            Name = "Submit",
            Size = UDim2.new(1, -24, 0, 36),
            Position = UDim2.new(0, 12, 0, 132),
            BackgroundColor3 = currentTheme.Accent,
            Text = "Submit Key",
            TextColor3 = Color3.fromRGB(255, 255, 255),
            TextSize = 13,
            Font = NexusUI.Config.FontBold,
            Parent = KeyFrame,
        })

        local SubmitCorner = Create("UICorner", {
            CornerRadius = UDim.new(0, 6),
            Parent = SubmitBtn,
        })

        local FreeKeyLabel = Create("TextLabel", {
            Name = "FreeKey",
            Size = UDim2.new(1, -20, 0, 14),
            Position = UDim2.new(0, 10, 0, 174),
            BackgroundTransparency = 1,
            Text = "Free: NEXUS-FREE-2024 | Premium: NEXUS-PREMIUM-VIP",
            TextColor3 = currentTheme.TextDark,
            TextSize = 9,
            Font = NexusUI.Config.Font,
            Parent = KeyFrame,
        })

        SubmitBtn.MouseButton1Click:Connect(function()
            local key = KeyInput.Text
            local valid, keyType = NexusUI.KeySystem:ValidateKey(key)

            if valid then
                StatusLabel.TextColor3 = currentTheme.Success
                StatusLabel.Text = "✓ Key validated! Loading..."

                Tween(KeyFrame, {Size = UDim2.new(0, 0, 0, 0)}, 0.3, nil, nil, function()
                    KeyFrame:Destroy()
                    MainFrame.Visible = true
                    MainFrame.Size = UDim2.new(0, 0, 0, 0)
                    Tween(MainFrame, {Size = UDim2.new(0, NexusUI.Config.GUIWidth, 0, NexusUI.Config.GUIHeight)}, 0.4)

                    -- Update key badge
                    KeyBadge.Text = keyType
                    if keyType == "Premium" then
                        KeyBadge.BackgroundColor3 = currentTheme.Success
                    end

                    SafeCall(keyCallback, keyType)
                end)
            else
                StatusLabel.TextColor3 = currentTheme.Error
                StatusLabel.Text = "✗ Invalid key. Please try again."
                Tween(KeyFrame, {Position = UDim2.new(0.5, -155, 0.5, -110)}, 0.05, nil, nil, function()
                    Tween(KeyFrame, {Position = UDim2.new(0.5, -160, 0.5, -110)}, 0.05, nil, nil, function()
                        Tween(KeyFrame, {Position = UDim2.new(0.5, -165, 0.5, -110)}, 0.05, nil, nil, function()
                            Tween(KeyFrame, {Position = UDim2.new(0.5, -160, 0.5, -110)}, 0.05)
                        end)
                    end)
                end)
            end
        end)

        -- Animate in
        KeyFrame.Size = UDim2.new(0, 0, 0, 0)
        Tween(KeyFrame, {Size = UDim2.new(0, 320, 0, 220)}, 0.4)
    end

    -- ═══════════════════════════════════════════════════════════════════════════════
    -- NOTIFICATION SYSTEM
    -- ═══════════════════════════════════════════════════════════════════════════════
    function Window:Notify(notifyConfig)
        notifyConfig = notifyConfig or {}
        local title = notifyConfig.Title or "Notification"
        local content = notifyConfig.Content or ""
        local duration = notifyConfig.Duration or 3
        local notifType = notifyConfig.Type or "Info"

        local notifColor = currentTheme.Info
        if notifType == "Success" then notifColor = currentTheme.Success
        elseif notifType == "Warning" then notifColor = currentTheme.Warning
        elseif notifType == "Error" then notifColor = currentTheme.Error end

        local NotifFrame = Create("Frame", {
            Name = "Notification",
            Size = UDim2.new(0, 260, 0, 70),
            Position = UDim2.new(1, 0, 1, -80),
            BackgroundColor3 = currentTheme.Secondary,
            BorderSizePixel = 0,
            Parent = ScreenGui,
        })

        local NotifCorner = Create("UICorner", {
            CornerRadius = UDim.new(0, 8),
            Parent = NotifFrame,
        })

        local NotifBar = Create("Frame", {
            Name = "Bar",
            Size = UDim2.new(0, 4, 1, 0),
            BackgroundColor3 = notifColor,
            BorderSizePixel = 0,
            Parent = NotifFrame,
        })

        local NotifTitle = Create("TextLabel", {
            Name = "Title",
            Size = UDim2.new(1, -20, 0, 18),
            Position = UDim2.new(0, 12, 0, 6),
            BackgroundTransparency = 1,
            Text = title,
            TextColor3 = currentTheme.Text,
            TextSize = 12,
            Font = NexusUI.Config.FontBold,
            TextXAlignment = Enum.TextXAlignment.Left,
            Parent = NotifFrame,
        })

        local NotifContent = Create("TextLabel", {
            Name = "Content",
            Size = UDim2.new(1, -20, 0, 0),
            Position = UDim2.new(0, 12, 0, 26),
            BackgroundTransparency = 1,
            Text = content,
            TextColor3 = currentTheme.TextDim,
            TextSize = 11,
            Font = NexusUI.Config.Font,
            TextXAlignment = Enum.TextXAlignment.Left,
            TextWrapped = true,
            AutomaticSize = Enum.AutomaticSize.Y,
            Parent = NotifFrame,
        })

        -- Animate in
        Tween(NotifFrame, {Position = UDim2.new(1, -270, 1, -80)}, 0.3)

        task.delay(duration, function()
            Tween(NotifFrame, {Position = UDim2.new(1, 0, 1, -80)}, 0.3, nil, nil, function()
                NotifFrame:Destroy()
            end)
        end)
    end

    -- ═══════════════════════════════════════════════════════════════════════════════
    -- DESTROY
    -- ═══════════════════════════════════════════════════════════════════════════════
    function Window:Destroy()
        Tween(MainFrame, {Size = UDim2.new(0, 0, 0, 0)}, 0.2, nil, nil, function()
            ScreenGui:Destroy()
        end)
    end

    -- ═══════════════════════════════════════════════════════════════════════════════
    -- ANIMATED ENTRANCE
    -- ═══════════════════════════════════════════════════════════════════════════════
    MainFrame.Size = UDim2.new(0, 0, 0, 0)
    Tween(MainFrame, {Size = UDim2.new(0, self.Config.GUIWidth, 0, self.Config.GUIHeight)}, 0.5)

    return Window
end

-- ═══════════════════════════════════════════════════════════════════════════════
-- EXAMPLE USAGE / DEMO
-- ═══════════════════════════════════════════════════════════════════════════════

--[[
local Nexus = loadstring(game:HttpGet("YOUR_URL_HERE"))()

-- Create Window
local Window = Nexus:CreateWindow({
    Title = "Nexus Hub",
    Theme = "Dark",
    Executor = "Synapse X",
})

-- Show Key System
Window:ShowKeySystem({
    Callback = function(keyType)
        print("Authenticated with: " .. keyType)
    end
})

-- Create Tabs
local MainTab = Window:CreateTab({Name = "Main", Icon = ""})
local PlayerTab = Window:CreateTab({Name = "Player", Icon = ""})
local VisualTab = Window:CreateTab({Name = "Visual", Icon = ""})
local SettingsTab = Window:CreateTab({Name = "Settings", Icon = ""})

-- Main Tab Components
local MainSection = MainTab:CreateSection({Name = "Main Features"})

MainTab:CreateButton({
    Text = "Infinite Jump",
    Section = MainSection,
    Callback = function()
        print("Infinite Jump Enabled!")
    end
})

MainTab:CreateToggle({
    Text = "Auto Farm",
    Default = false,
    Section = MainSection,
    Callback = function(value)
        print("Auto Farm: " .. tostring(value))
    end
})

MainTab:CreateSlider({
    Text = "WalkSpeed",
    Min = 16,
    Max = 500,
    Default = 16,
    Increment = 1,
    Suffix = " studs/s",
    Section = MainSection,
    Callback = function(value)
        print("Speed: " .. value)
    end
})

MainTab:CreateDropdown({
    Text = "Teleport",
    Options = {"Spawn", "Shop", "Boss", "Secret"},
    Default = "Spawn",
    Section = MainSection,
    Callback = function(value)
        print("Teleport to: " .. value)
    end
})

-- Player Tab
local PlayerSection = PlayerTab:CreateSection({Name = "Player Mods"})

PlayerTab:CreateInput({
    Text = "Player Name",
    Placeholder = "Enter player name...",
    Section = PlayerSection,
    Callback = function(text)
        print("Target: " .. text)
    end
})

PlayerTab:CreateKeybind({
    Text = "Fly Keybind",
    Default = Enum.KeyCode.F,
    Section = PlayerSection,
    Callback = function(key)
        print("Fly toggled with: " .. key.Name)
    end
})

PlayerTab:CreateColorPicker({
    Text = "ESP Color",
    Default = Color3.fromRGB(255, 0, 0),
    Section = PlayerSection,
    Callback = function(color)
        print("ESP Color: " .. tostring(color))
    end
})

-- Settings Tab
local ThemeSection = SettingsTab:CreateSection({Name = "Customization"})

SettingsTab:CreateThemeSelector({
    Section = ThemeSection,
})

SettingsTab:CreateToggle({
    Text = "Show Watermark",
    Default = true,
    Section = ThemeSection,
    Callback = function(value)
        print("Watermark: " .. tostring(value))
    end
})

SettingsTab:CreateMultiToggle({
    Text = "Notifications",
    Options = {"Success", "Warning", "Error", "Info"},
    Section = ThemeSection,
    Callback = function(selected)
        print("Selected notifications:")
        for k, v in pairs(selected) do
            print("  " .. k)
        end
    end
})

-- Show notification
Window:Notify({
    Title = "Welcome!",
    Content = "Nexus UI loaded successfully!",
    Duration = 3,
    Type = "Success"
})
--]]

return NexusUI
