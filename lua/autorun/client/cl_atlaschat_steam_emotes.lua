atlaschat = atlaschat or {}
atlaschat._steamEmotesRegistered = atlaschat._steamEmotesRegistered or false

local function registerSteamEmotes()
    if atlaschat._steamEmotesRegistered then return true end
    if not atlaschat.expression or not atlaschat.expression.New then return false end

    local emotes = {
        [":steamhappy:"] = { file = "steamhappy", fallback = "icon16/emoticon_happy.png" },
        [":steamsad:"] = { file = "steamsad", fallback = "icon16/emoticon_unhappy.png" },
        [":steam:"] = { file = "steam", fallback = "icon16/world.png" },
        [":gmod:"] = { file = "gmod", fallback = "games/16/garrysmod.png" }
    }

    local function resolveImagePath(name, fallback)
        local pngFsPath = "materials/expressionimg/" .. name .. ".png"
        if file.Exists(pngFsPath, "GAME") then
            return "expressionimg/" .. name .. ".png"
        end
        return fallback
    end

    for token, cfg in pairs(emotes) do
        local imagePath = resolveImagePath(cfg.file, cfg.fallback)
        local expression = atlaschat.expression.New(token, token)
        expression.image = true
        expression.noPattern = true
        expression.cleanName = token

        function expression:Execute(base)
            local image = base:Add("DImage")
            image:SetImage(imagePath)
            image:SetSize(24, 24)
            image:SetToolTip(token)
            image:SetMouseInputEnabled(true)
            image.toolTip = token
            function image:OnCopiedText()
                return self.toolTip
            end
            return image
        end

        function expression:GetExample(base)
            return self.text, self:Execute(base)
        end
    end

    atlaschat._steamEmotesRegistered = true
    return true
end

timer.Create("AtlasChatSteamEmotes_Register", 0.25, 0, function()
    if registerSteamEmotes() then
        timer.Remove("AtlasChatSteamEmotes_Register")
    end
end)

hook.Add("InitPostEntity", "AtlasChatSteamEmotes_RegisterNow", function()
    registerSteamEmotes()
end)
