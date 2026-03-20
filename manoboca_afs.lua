-- ============================================================
--   🔥 MANOBOCA — Anime Fighters Simulator HARDCORE
--   ✅ Auto Redeem TODOS os Códigos (instantâneo, sem delay)
--   ✅ Auto Farm Hardcore (teleport + collect + anti-afk)
--   ✅ Painel completo e bem estruturado
--   📅 Atualizado: Março 2026
-- ============================================================

-- ============================================================
-- [1] SERVICES & VARIÁVEIS
-- ============================================================
local Players         = game:GetService("Players")
local RS              = game:GetService("ReplicatedStorage")
local RunService      = game:GetService("RunService")
local TweenService    = game:GetService("TweenService")
local UserInputService= game:GetService("UserInputService")
local StarterGui      = game:GetService("StarterGui")
local Workspace       = game:GetService("Workspace")

local LocalPlayer  = Players.LocalPlayer
local PlayerGui    = LocalPlayer:WaitForChild("PlayerGui")

local function getChar()  return LocalPlayer.Character end
local function getHRP()
    local c = getChar()
    return c and c:FindFirstChild("HumanoidRootPart")
end
local function getHum()
    local c = getChar()
    return c and c:FindFirstChildOfClass("Humanoid")
end

-- ============================================================
-- [2] ESTADO GLOBAL
-- ============================================================
local State = {
    autoFarm     = false,
    autoCollect  = false,
    redeemRunning= false,
    kills        = 0,
    codesOk      = 0,
    codesFail    = 0,
}

-- ============================================================
-- [3] LISTA COMPLETA DE CÓDIGOS (Wiki + Beebom + Pockettactics)
-- ============================================================
local TODOS_CODIGOS = {
    -- 🟢 ATIVOS — Wiki AFS (Março 2026)
    "YOUTUBEBACK!!",
    "AFSXSOON!!",
    "Bundles!",
    "BPxEVENT!",
    "Magus!",
    "InkFix",
    "UPDATE73!!",
    "Sowwy4Deway",
    "SpecialTreat:3",
    "AnniPart2",
    "AnniversaryFinallyHere",
    "ApologiesForDelaysD:",
    "Happy3Years<3",
    "Update71!",

    -- 🟢 ATIVOS — Beebom (16 Mar 2026)
    "JJKUPD",
    "CULLINGGAMES",
    "NEWUPDATE",
    "VALENTINEUPD",
    "NEWDIVINE",
    "LOVE",

    -- 🟢 ATIVOS — PocketTactics (4 Mar 2026)
    "BERSEKUPD",
    "AFSUPD",
    "NEXTUPD_SOON",
    "NEWUPD",
    "HappyNewYear!",
    "AFSX_2026",
    "AFS_CHRISTMAS",
    "HAPPY_HOLIDAYS",
    "AFSX_SOON",
    "SorryForDelay",
    "IncubatorBuffs",
    "GoldenWind",
    "ThisIsRequiem",
    "MajorBugFix",
    "IncubatorIsBack",
    "PainInvasion",
    "DokjaIsHere",
    "newdivinesoon!",
    "NEWDIVINE!",
    "GACHIAKUTA!",
    "CLEANERSHIDEOUT!",
    "PhantomsHideout!",
    "World72!",
    "PhantomTroupe",
    "WORLD71!",
    "AFSXOTW!",
    "SakamotoDays!",
    "AssassinsPark!",

    -- 🟡 POSSÍVEIS (tenta mesmo que expirados)
    "Upd70!",
    "ChallengerArrival!",
    "SorryQuest!",
    "Sorry4maintenance!",
    "Upd69!",
    "upd68!",
    "oopsiewhoopsie",
    "upd67!",
    "Calebsbday!",
    "update66!",
    "x7weekend!",
    "oopsiedaisies!",
    "update65!",
    "update64!",
    "fixedsorry!",
    "update63!",
    "LoyalsBStudio",
    "WinterEvent",
    "CreationAnniversary",
    "AFS2024!",
    "AFSComeback?",
    "PreEasterEggs!",
    "GoHUpdate!",
    "JoinLoyals!",
    "LoyalsCode!",
    "UPDATE58!",
    "PASSIVELUCK!",
    "Update58!",
    "Update57!",
    "BossStudioLoyals",
    "20KWEUP!",
    "KoroFightersSim!",
    "VALENTINE",
    "Special15K",
    "BirthdayBoss19",
    "HappyChristmas!",
    "DelayApology",
    "Update51",
    "SuperApology",
    "DelayUPD51",
    "NEWYEAR2026",
    "OPM_UPDATE",
    "SUMMERTOKENFIX!",
    "FIREFORCE!",
    "WEEKLYUPDATES?",
    "AFSCOMEBACK!",
    "SUMMEREVENT!",
    "BOSSSTUDIOSUMMER!",
    "SECRETSUMMERCODE!",
    "Youtubeisback!",
    "LagFixed!",
    "LAGFIXED!",
    "PRISMATICS!",
    "BBxEVENT!",
    "AFSX_SOON",
    "AFSUpd50",
    "SorryForBugs",
    "2DaMoon",
    "CastlevaniaHype",
    "Update49",
    "HAPPYHALLOWEEN",
    "DelayedHalloween",
    "1MILLIONLIKES!",
    "SorryUpdate46!",
    "UPDATE45!",
    "SorryForDelay!!!",
    "Update44Released",
    "Update44!",
    "QOLPatch",
    "DungeonCDRESET",
    "Update41",
    "ResetDungeonCD",
    "BlastOff2023",
    "BuffPatch",
    "Update40!",
    "Summer2023!",
    "InfiniteBalance",
    "INFINITYpatch",
    "UPD37!",
    "DungeonRecovery",
    "100KPlayers",
    "BrazilOnTOP",
    "KingIsBack",
    "25kPlayers!",
    "AFSComeback",
    "BillionVisits",
    "TheAbyss",
    "Insane1Million",
    "WorldAtWar",
    "SummerEvent2",
    "SummerEvent",
    "SoulAcademy",
    "Thanks900k",
}

-- Remove duplicatas (case-insensitive)
do
    local seen, clean = {}, {}
    for _, v in ipairs(TODOS_CODIGOS) do
        if not seen[v:lower()] then
            seen[v:lower()] = true
            table.insert(clean, v)
        end
    end
    TODOS_CODIGOS = clean
end

-- ============================================================
-- [4] UTILITÁRIOS
-- ============================================================
local function tween(obj, props, t)
    TweenService:Create(obj, TweenInfo.new(t or 0.18, Enum.EasingStyle.Quad), props):Play()
end

local function makeCorner(parent, radius)
    local c = Instance.new("UICorner", parent)
    c.CornerRadius = UDim.new(0, radius or 8)
    return c
end

local function makeStroke(parent, color, thick)
    local s = Instance.new("UIStroke", parent)
    s.Color = color or Color3.fromRGB(255,255,255)
    s.Thickness = thick or 1.5
    s.Transparency = 0.6
    return s
end

local function makePadding(parent, px)
    local p = Instance.new("UIPadding", parent)
    p.PaddingLeft   = UDim.new(0, px)
    p.PaddingRight  = UDim.new(0, px)
    p.PaddingTop    = UDim.new(0, px)
    p.PaddingBottom = UDim.new(0, px)
end

-- ============================================================
-- [5] CONSTRUÇÃO DO PAINEL MANOBOCA
-- ============================================================
-- Destrói instâncias antigas
if PlayerGui:FindFirstChild("ManoBocaGUI") then
    PlayerGui:FindFirstChild("ManoBocaGUI"):Destroy()
end

local GUI = Instance.new("ScreenGui")
GUI.Name            = "ManoBocaGUI"
GUI.ResetOnSpawn    = false
GUI.ZIndexBehavior  = Enum.ZIndexBehavior.Sibling
GUI.Parent          = PlayerGui

-- ── Janela principal ──────────────────────────────────────
local Main = Instance.new("Frame")
Main.Name              = "Main"
Main.Size              = UDim2.new(0, 320, 0, 440)
Main.Position          = UDim2.new(0.5, -160, 0.5, -220)
Main.BackgroundColor3  = Color3.fromRGB(12, 12, 20)
Main.BorderSizePixel   = 0
Main.ClipsDescendants  = true
Main.Parent            = GUI
makeCorner(Main, 14)
makeStroke(Main, Color3.fromRGB(255, 100, 0), 2)

-- Gradiente de fundo sutil
local grad = Instance.new("UIGradient", Main)
grad.Rotation = 135
grad.Color    = ColorSequence.new({
    ColorSequenceKeypoint.new(0,   Color3.fromRGB(18, 18, 32)),
    ColorSequenceKeypoint.new(1,   Color3.fromRGB(10, 10, 18)),
})

-- ── Header ────────────────────────────────────────────────
local Header = Instance.new("Frame")
Header.Name             = "Header"
Header.Size             = UDim2.new(1, 0, 0, 52)
Header.BackgroundColor3 = Color3.fromRGB(20, 20, 35)
Header.BorderSizePixel  = 0
Header.Parent           = Main
makeCorner(Header, 14)

local headerGrad = Instance.new("UIGradient", Header)
headerGrad.Rotation = 90
headerGrad.Color    = ColorSequence.new({
    ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 120, 0)),
    ColorSequenceKeypoint.new(1, Color3.fromRGB(180, 50, 180)),
})
headerGrad.Transparency = NumberSequence.new({
    NumberSequenceKeypoint.new(0, 0.55),
    NumberSequenceKeypoint.new(1, 0.55),
})

-- Título ManoBoca
local Title = Instance.new("TextLabel")
Title.Name              = "Title"
Title.Size              = UDim2.new(1, -100, 1, 0)
Title.Position          = UDim2.new(0, 14, 0, 0)
Title.BackgroundTransparency = 1
Title.TextColor3        = Color3.fromRGB(255, 255, 255)
Title.TextSize          = 22
Title.Font              = Enum.Font.GothamBold
Title.Text              = "🔥 ManoBoca"
Title.TextXAlignment    = Enum.TextXAlignment.Left
Title.Parent            = Header

-- Sub-título
local SubTitle = Instance.new("TextLabel")
SubTitle.Size              = UDim2.new(1, -100, 0, 14)
SubTitle.Position          = UDim2.new(0, 14, 1, -16)
SubTitle.BackgroundTransparency = 1
SubTitle.TextColor3        = Color3.fromRGB(255, 160, 60)
SubTitle.TextSize          = 11
SubTitle.Font              = Enum.Font.Gotham
SubTitle.Text              = "Anime Fighters Simulator — HARDCORE"
SubTitle.TextXAlignment    = Enum.TextXAlignment.Left
SubTitle.Parent            = Header

-- Botão fechar
local BtnClose = Instance.new("TextButton")
BtnClose.Name              = "Close"
BtnClose.Size              = UDim2.new(0, 28, 0, 28)
BtnClose.Position          = UDim2.new(1, -36, 0.5, -14)
BtnClose.BackgroundColor3  = Color3.fromRGB(200, 50, 50)
BtnClose.TextColor3        = Color3.fromRGB(255,255,255)
BtnClose.TextSize          = 16
BtnClose.Font              = Enum.Font.GothamBold
BtnClose.Text              = "✕"
BtnClose.BorderSizePixel   = 0
BtnClose.Parent            = Header
makeCorner(BtnClose, 6)
BtnClose.MouseButton1Click:Connect(function() GUI:Destroy() end)

-- Botão minimizar
local BtnMin = Instance.new("TextButton")
BtnMin.Name              = "Minimize"
BtnMin.Size              = UDim2.new(0, 28, 0, 28)
BtnMin.Position          = UDim2.new(1, -70, 0.5, -14)
BtnMin.BackgroundColor3  = Color3.fromRGB(60, 60, 90)
BtnMin.TextColor3        = Color3.fromRGB(255,255,255)
BtnMin.TextSize          = 18
BtnMin.Font              = Enum.Font.GothamBold
BtnMin.Text              = "─"
BtnMin.BorderSizePixel   = 0
BtnMin.Parent            = Header
makeCorner(BtnMin, 6)

local minimized = false
BtnMin.MouseButton1Click:Connect(function()
    minimized = not minimized
    if minimized then
        tween(Main, {Size = UDim2.new(0, 320, 0, 52)}, 0.25)
        BtnMin.Text = "□"
    else
        tween(Main, {Size = UDim2.new(0, 320, 0, 440)}, 0.25)
        BtnMin.Text = "─"
    end
end)

-- ── Drag (arrastar painel) ────────────────────────────────
do
    local dragging, dragInput, dragStart, startPos
    Header.InputBegan:Connect(function(inp)
        if inp.UserInputType == Enum.UserInputType.MouseButton1 or
           inp.UserInputType == Enum.UserInputType.Touch then
            dragging  = true
            dragStart = inp.Position
            startPos  = Main.Position
            inp.Changed:Connect(function()
                if inp.UserInputState == Enum.UserInputState.End then dragging = false end
            end)
        end
    end)
    Header.InputChanged:Connect(function(inp)
        if inp.UserInputType == Enum.UserInputType.MouseMovement or
           inp.UserInputType == Enum.UserInputType.Touch then
            dragInput = inp
        end
    end)
    UserInputService.InputChanged:Connect(function(inp)
        if inp == dragInput and dragging then
            local delta = inp.Position - dragStart
            Main.Position = UDim2.new(
                startPos.X.Scale, startPos.X.Offset + delta.X,
                startPos.Y.Scale, startPos.Y.Offset + delta.Y
            )
        end
    end)
end

-- ── Área de conteúdo (Scroll) ────────────────────────────
local Content = Instance.new("ScrollingFrame")
Content.Name                    = "Content"
Content.Size                    = UDim2.new(1, 0, 1, -52)
Content.Position                = UDim2.new(0, 0, 0, 52)
Content.BackgroundTransparency  = 1
Content.ScrollBarThickness      = 3
Content.ScrollBarImageColor3    = Color3.fromRGB(255, 120, 0)
Content.CanvasSize              = UDim2.new(0, 0, 0, 0)
Content.AutomaticCanvasSize     = Enum.AutomaticSize.Y
Content.Parent                  = Main

local Layout = Instance.new("UIListLayout", Content)
Layout.SortOrder        = Enum.SortOrder.LayoutOrder
Layout.Padding          = UDim.new(0, 8)
Layout.HorizontalAlignment = Enum.HorizontalAlignment.Center

makePadding(Content, 10)

-- ── Helper: criar seção ────────────────────────────────────
local function criarSecao(titulo, layoutOrder)
    local sec = Instance.new("Frame")
    sec.Name              = titulo:gsub("%s","")
    sec.Size              = UDim2.new(1, 0, 0, 0)
    sec.AutomaticSize     = Enum.AutomaticSize.Y
    sec.BackgroundColor3  = Color3.fromRGB(20, 20, 32)
    sec.BorderSizePixel   = 0
    sec.LayoutOrder       = layoutOrder
    sec.Parent            = Content
    makeCorner(sec, 10)
    makeStroke(sec, Color3.fromRGB(255, 100, 0), 1)

    local lyt = Instance.new("UIListLayout", sec)
    lyt.SortOrder   = Enum.SortOrder.LayoutOrder
    lyt.Padding     = UDim.new(0, 6)
    makePadding(sec, 10)

    local hdr = Instance.new("TextLabel")
    hdr.Size              = UDim2.new(1, 0, 0, 20)
    hdr.BackgroundTransparency = 1
    hdr.TextColor3        = Color3.fromRGB(255, 160, 60)
    hdr.TextSize          = 13
    hdr.Font              = Enum.Font.GothamBold
    hdr.Text              = "▸ " .. titulo
    hdr.TextXAlignment    = Enum.TextXAlignment.Left
    hdr.LayoutOrder       = 0
    hdr.Parent            = sec
    return sec
end

-- ── Helper: label de status ────────────────────────────────
local function criarLabel(parent, texto, layoutOrder)
    local l = Instance.new("TextLabel")
    l.Size              = UDim2.new(1, 0, 0, 18)
    l.BackgroundTransparency = 1
    l.TextColor3        = Color3.fromRGB(180, 180, 200)
    l.TextSize          = 12
    l.Font              = Enum.Font.Gotham
    l.Text              = texto
    l.TextXAlignment    = Enum.TextXAlignment.Left
    l.LayoutOrder       = layoutOrder or 99
    l.Parent            = parent
    return l
end

-- ── Helper: botão toggle ───────────────────────────────────
local function criarToggle(parent, texto, layoutOrder, callback)
    local btn = Instance.new("TextButton")
    btn.Name              = texto:gsub("%s","")
    btn.Size              = UDim2.new(1, 0, 0, 34)
    btn.BackgroundColor3  = Color3.fromRGB(30, 30, 50)
    btn.TextColor3        = Color3.fromRGB(220, 220, 220)
    btn.TextSize          = 13
    btn.Font              = Enum.Font.GothamBold
    btn.Text              = "⬜  " .. texto .. " — OFF"
    btn.TextXAlignment    = Enum.TextXAlignment.Left
    btn.BorderSizePixel   = 0
    btn.LayoutOrder       = layoutOrder
    btn.Parent            = parent
    makeCorner(btn, 7)
    makeStroke(btn, Color3.fromRGB(255, 100, 0), 1)
    makePadding(btn, 8)

    local ativo = false
    btn.MouseButton1Click:Connect(function()
        ativo = not ativo
        if ativo then
            tween(btn, {BackgroundColor3 = Color3.fromRGB(20, 100, 40)})
            btn.Text = "✅  " .. texto .. " — ON"
            btn.TextColor3 = Color3.fromRGB(100, 255, 120)
        else
            tween(btn, {BackgroundColor3 = Color3.fromRGB(30, 30, 50)})
            btn.Text = "⬜  " .. texto .. " — OFF"
            btn.TextColor3 = Color3.fromRGB(220, 220, 220)
        end
        if callback then callback(ativo) end
    end)
    return btn, function() return ativo end
end

-- ── Helper: botão de ação ──────────────────────────────────
local function criarBotao(parent, texto, cor, layoutOrder, callback)
    local btn = Instance.new("TextButton")
    btn.Name              = texto:gsub("%s",""):sub(1,20)
    btn.Size              = UDim2.new(1, 0, 0, 36)
    btn.BackgroundColor3  = cor or Color3.fromRGB(200, 80, 20)
    btn.TextColor3        = Color3.fromRGB(255, 255, 255)
    btn.TextSize          = 13
    btn.Font              = Enum.Font.GothamBold
    btn.Text              = texto
    btn.BorderSizePixel   = 0
    btn.LayoutOrder       = layoutOrder
    btn.Parent            = parent
    makeCorner(btn, 7)
    btn.MouseButton1Click:Connect(function()
        if callback then callback() end
    end)
    return btn
end

-- ── Divisor ────────────────────────────────────────────────
local function criarDivisor(parent, layoutOrder)
    local d = Instance.new("Frame")
    d.Size              = UDim2.new(1, 0, 0, 1)
    d.BackgroundColor3  = Color3.fromRGB(60, 60, 80)
    d.BorderSizePixel   = 0
    d.LayoutOrder       = layoutOrder
    d.Parent            = parent
    return d
end

-- ============================================================
-- [6] SEÇÃO: AUTO REDEEM
-- ============================================================
local secRedeem = criarSecao("🎁 Auto Redeem", 1)

local lblCodesTotal = criarLabel(secRedeem,
    "📋 Total de códigos: " .. #TODOS_CODIGOS, 1)

local lblRedeemStatus = criarLabel(secRedeem,
    "⏳ Status: Aguardando...", 2)

local lblRedeemCount = criarLabel(secRedeem,
    "✅ Enviados: 0   ❌ Falhas: 0", 3)

criarDivisor(secRedeem, 4)

-- ============================================================
-- [7] LÓGICA DE AUTO REDEEM
-- ============================================================

-- Tenta via RemoteEvent/RemoteFunction
local function tentarRemote(codigo)
    local keywords = {
        "code","redeem","promo","coupon",
        "reward","gift","claim","activate","voucher"
    }
    for _, v in ipairs(RS:GetDescendants()) do
        if v:IsA("RemoteEvent") or v:IsA("RemoteFunction") then
            local nome = v.Name:lower()
            for _, kw in ipairs(keywords) do
                if nome:find(kw) then
                    local ok = pcall(function()
                        if v:IsA("RemoteFunction") then
                            v:InvokeServer(codigo)
                        else
                            v:FireServer(codigo)
                        end
                    end)
                    if ok then return true end
                end
            end
        end
    end
    return false
end

-- Tenta via GUI (TextBox + botão)
local function tentarGUI(codigo)
    local guiKW  = {"code","promo","redeem","coupon","reward","enter"}
    local btnKW  = {"submit","redeem","claim","confirm","enter","apply",">","ok","enviar","resgatar"}

    for _, sg in ipairs(PlayerGui:GetChildren()) do
        for _, tb in ipairs(sg:GetDescendants()) do
            if tb:IsA("TextBox") then
                local n  = tb.Name:lower()
                local ph = (tb.PlaceholderText or ""):lower()
                local match = false
                for _, kw in ipairs(guiKW) do
                    if n:find(kw) or ph:find(kw) then match = true; break end
                end
                if match then
                    tb:CaptureFocus()
                    tb.Text = codigo
                    task.wait(0.05)
                    -- Busca botão próximo
                    local function procurarBtn(obj, nivel)
                        if nivel > 4 then return false end
                        for _, b in ipairs(obj:GetDescendants()) do
                            if b:IsA("TextButton") or b:IsA("ImageButton") then
                                local bn  = b.Name:lower()
                                local bt  = (b:IsA("TextButton") and b.Text:lower()) or ""
                                for _, bk in ipairs(btnKW) do
                                    if bn:find(bk) or bt:find(bk) then
                                        pcall(function() b.MouseButton1Click:Fire() end)
                                        return true
                                    end
                                end
                            end
                        end
                        if obj.Parent then
                            return procurarBtn(obj.Parent, nivel+1)
                        end
                        return false
                    end
                    if procurarBtn(tb.Parent, 0) then return true end
                end
            end
        end
    end
    return false
end

-- Tenta abrir o menu de códigos (ícone Twitter/Code)
local function abrirMenuCodigos()
    local openKW = {"code","twitter","promo","redeem","gift","coupon"}
    for _, sg in ipairs(PlayerGui:GetChildren()) do
        for _, v in ipairs(sg:GetDescendants()) do
            if v:IsA("ImageButton") or v:IsA("TextButton") then
                local n = v.Name:lower()
                for _, kw in ipairs(openKW) do
                    if n:find(kw) then
                        pcall(function() v.MouseButton1Click:Fire() end)
                        task.wait(0.3)
                        return true
                    end
                end
            end
        end
    end
    return false
end

-- EXECUTOR PRINCIPAL DE REDEEM (sem delay entre códigos)
local function executarAutoRedeem()
    if State.redeemRunning then return end
    State.redeemRunning = true
    State.codesOk   = 0
    State.codesFail = 0

    lblRedeemStatus.Text = "🔓 Abrindo menu de códigos..."
    abrirMenuCodigos()
    task.wait(0.5)

    lblRedeemStatus.Text = "⚡ Resgatando TODOS os " .. #TODOS_CODIGOS .. " códigos..."

    for i, codigo in ipairs(TODOS_CODIGOS) do
        lblRedeemStatus.Text = string.format(
            "🔑 [%d/%d] %s", i, #TODOS_CODIGOS, codigo
        )

        local feito = tentarRemote(codigo)
        if not feito then
            feito = tentarGUI(codigo)
        end

        if feito then
            State.codesOk = State.codesOk + 1
        else
            State.codesFail = State.codesFail + 1
        end

        lblRedeemCount.Text = string.format(
            "✅ Enviados: %d   ❌ Falhas: %d", State.codesOk, State.codesFail
        )
        -- SEM task.wait — instantâneo
    end

    lblRedeemStatus.Text = string.format(
        "🏁 Concluído! ✅%d enviados | ❌%d falhas", State.codesOk, State.codesFail
    )
    State.redeemRunning = false
end

criarBotao(secRedeem, "⚡ RESGATAR TODOS OS CÓDIGOS", Color3.fromRGB(200, 80, 10), 5, function()
    task.spawn(executarAutoRedeem)
end)

-- ============================================================
-- [8] SEÇÃO: AUTO FARM HARDCORE
-- ============================================================
local secFarm = criarSecao("⚔️ Auto Farm HARDCORE", 2)

local lblFarmStatus  = criarLabel(secFarm, "🟥 Farm: Desativado", 1)
local lblKills       = criarLabel(secFarm, "💀 Kills: 0", 2)
local lblEnemy       = criarLabel(secFarm, "🎯 Alvo: —", 3)

criarDivisor(secFarm, 4)

local lblCollect = criarLabel(secFarm, "🔵 Auto Collect: OFF", 5)

criarDivisor(secFarm, 6)

-- ============================================================
-- [9] LÓGICA DO AUTO FARM
-- ============================================================

-- Busca inimigo mais próximo vivo
local IGNORE_NAMES = {
    "baseplate","spawner","portal","npc_idle",
    "dummy","training","shop","lobby"
}
local function isEnemy(model)
    if model == LocalPlayer.Character then return false end
    local hum = model:FindFirstChildOfClass("Humanoid")
    if not hum or hum.Health <= 0 then return false end
    local hrp = model:FindFirstChild("HumanoidRootPart")
    if not hrp then return false end
    -- Ignora NPCs amigáveis pelo nome
    local n = model.Name:lower()
    for _, ig in ipairs(IGNORE_NAMES) do
        if n:find(ig) then return false end
    end
    -- Deve ter alguma vida máxima razoável (inimigos > 10 HP)
    if hum.MaxHealth < 10 then return false end
    return true
end

local function getNearestEnemy()
    local myHRP = getHRP()
    if not myHRP then return nil end

    local nearest, minDist = nil, math.huge
    for _, obj in ipairs(Workspace:GetDescendants()) do
        if obj:IsA("Model") and isEnemy(obj) then
            local hrp = obj:FindFirstChild("HumanoidRootPart")
            if hrp then
                local dist = (hrp.Position - myHRP.Position).Magnitude
                if dist < minDist then
                    minDist = dist
                    nearest = obj
                end
            end
        end
    end
    return nearest
end

-- Teleporta para o inimigo (fica 4 studs na frente)
local function teleportarParaInimigo(enemy)
    local myHRP = getHRP()
    if not myHRP then return end
    local hrp = enemy:FindFirstChild("HumanoidRootPart")
    if not hrp then return end
    myHRP.CFrame = hrp.CFrame * CFrame.new(0, 0, 4)
end

-- Coleta itens (orbs, tokens) no chão
local function coletarItens()
    local myHRP = getHRP()
    if not myHRP then return end
    local collectKW = {"orb","token","shard","drop","pickup","coin","gem","frag","fruit"}
    for _, obj in ipairs(Workspace:GetDescendants()) do
        if (obj:IsA("BasePart") or obj:IsA("Model")) then
            local n = obj.Name:lower()
            for _, kw in ipairs(collectKW) do
                if n:find(kw) then
                    local p = obj:IsA("Model") and obj:FindFirstChild("HumanoidRootPart") or obj
                    if p and (p.Position - myHRP.Position).Magnitude < 80 then
                        myHRP.CFrame = CFrame.new(p.Position + Vector3.new(0, 3, 0))
                    end
                    break
                end
            end
        end
    end
end

-- Anti-AFK (movimento aleatório mínimo)
local afkTimer = 0
local function antiAFK(dt)
    afkTimer = afkTimer + dt
    if afkTimer >= 60 then
        afkTimer = 0
        local myHRP = getHRP()
        if myHRP then
            local r = Vector3.new(math.random(-2,2), 0, math.random(-2,2))
            myHRP.CFrame = myHRP.CFrame + r
        end
    end
end

-- ============================================================
-- [10] TOGGLES DE FARM
-- ============================================================
criarToggle(secFarm, "⚔️ Auto Farm", 7, function(ativo)
    State.autoFarm = ativo
    lblFarmStatus.Text = ativo and "🟢 Farm: ATIVO" or "🟥 Farm: Desativado"
    if ativo then
        lblFarmStatus.TextColor3 = Color3.fromRGB(80, 255, 120)
    else
        lblFarmStatus.TextColor3 = Color3.fromRGB(180, 80, 80)
        lblEnemy.Text = "🎯 Alvo: —"
    end
end)

criarToggle(secFarm, "💎 Auto Collect", 8, function(ativo)
    State.autoCollect = ativo
    lblCollect.Text = ativo and "🔵 Auto Collect: ON" or "🔵 Auto Collect: OFF"
end)

-- ============================================================
-- [11] SEÇÃO: FERRAMENTAS EXTRAS
-- ============================================================
local secExtra = criarSecao("⚙️ Ferramentas", 3)

criarToggle(secExtra, "🛡️ Anti-AFK", 1, function(ativo)
    State.antiAFK = ativo
end)

criarBotao(secExtra, "🔄 Atualizar Personagem", Color3.fromRGB(40, 80, 160), 2, function()
    LocalPlayer:LoadCharacter()
end)

criarBotao(secExtra, "🗺️ Detectar Remotes", Color3.fromRGB(60, 40, 120), 3, function()
    local lista = {}
    for _, v in ipairs(RS:GetDescendants()) do
        if v:IsA("RemoteEvent") or v:IsA("RemoteFunction") then
            table.insert(lista, v.ClassName .. ": " .. v:GetFullName())
        end
    end
    print("=== REMOTES AFS (" .. #lista .. ") ===")
    for _, s in ipairs(lista) do print(s) end
    lblFarmStatus.Text = "📋 " .. #lista .. " remotes no console"
end)

-- ============================================================
-- [12] SEÇÃO: INFORMAÇÕES
-- ============================================================
local secInfo = criarSecao("ℹ️ Informações", 4)

criarLabel(secInfo, "📦 Script: ManoBoca v1.0", 1)
criarLabel(secInfo, "🎮 Jogo: Anime Fighters Simulator", 2)
criarLabel(secInfo, "🔥 Modo: HARDCORE", 3)
criarLabel(secInfo, "📅 Build: Março 2026", 4)
criarLabel(secInfo, "📋 Códigos carregados: " .. #TODOS_CODIGOS, 5)

-- ============================================================
-- [13] LOOP PRINCIPAL (RunService)
-- ============================================================
local farmConnection
farmConnection = RunService.Heartbeat:Connect(function(dt)
    -- Auto Farm
    if State.autoFarm then
        local enemy = getNearestEnemy()
        if enemy then
            lblEnemy.Text = "🎯 Alvo: " .. enemy.Name
            local hrp = enemy:FindFirstChild("HumanoidRootPart")
            local myHRP = getHRP()
            if hrp and myHRP then
                local dist = (hrp.Position - myHRP.Position).Magnitude
                -- Teleporta se longe demais (> 20 studs)
                if dist > 20 then
                    teleportarParaInimigo(enemy)
                end
            end
            -- Conta kill quando inimigo morre
            local hum = enemy:FindFirstChildOfClass("Humanoid")
            if hum and hum.Health <= 0 then
                State.kills = State.kills + 1
                lblKills.Text = "💀 Kills: " .. State.kills
                lblEnemy.Text = "🎯 Procurando novo alvo..."
            end
        else
            lblEnemy.Text = "🎯 Nenhum inimigo perto"
        end
    end

    -- Auto Collect
    if State.autoCollect then
        coletarItens()
    end

    -- Anti-AFK
    if State.antiAFK then
        antiAFK(dt)
    end
end)

-- ============================================================
-- [14] LIMPEZA AO DESTRUIR GUI
-- ============================================================
GUI.Destroying:Connect(function()
    if farmConnection then farmConnection:Disconnect() end
    State.autoFarm    = false
    State.autoCollect = false
end)

-- ============================================================
-- [15] MENSAGEM INICIAL NO CONSOLE
-- ============================================================
print("╔══════════════════════════════════════╗")
print("║   🔥 MANOBOCA — AFS HARDCORE         ║")
print("║   ✅ " .. #TODOS_CODIGOS .. " códigos carregados               ║")
print("║   ⚔️  Auto Farm pronto                ║")
print("║   📅 Março 2026                       ║")
print("╚══════════════════════════════════════╝")

-- Notificação de inicio
pcall(function()
    StarterGui:SetCore("SendNotification", {
        Title    = "🔥 ManoBoca",
        Text     = "Script carregado! " .. #TODOS_CODIGOS .. " códigos prontos.",
        Duration = 5,
    })
end)
