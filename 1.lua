local M = {}

local GameplayData=require("GameLua.GameCore.Data.GameplayData")

local IsValid = function(obj) return obj and slua and slua.isValid and slua.isValid(obj) end
local FLinearColor = import("LinearColor")
local FVector2D = import("Vector2D")
local FSlateColor = import("SlateColor") or import("/Script/SlateCore.SlateColor")

local C = {
    navy         = FLinearColor(0.196, 0.145, 0.055, 1.00),
    navy2        = FLinearColor(0.243, 0.180, 0.070, 1.00),
    navy3        = FLinearColor(0.129, 0.095, 0.036, 1.00),
    navy4        = FLinearColor(0.082, 0.060, 0.022, 1.00),

    gold         = FLinearColor(1.000, 0.420, 0.290, 1.00),
    gold_hi      = FLinearColor(1.000, 0.575, 0.430, 1.00),
    gold_di      = FLinearColor(1.000, 0.420, 0.290, 0.85),

    text_grey    = FLinearColor(0.960, 0.885, 0.780, 1.0),
    gold_text    = FLinearColor(1.000, 0.870, 0.760, 1.0),
    white        = FLinearColor(1.000, 0.960, 0.900, 1.0),
    transparent  = FLinearColor(0, 0, 0, 0.01),
    opp_fallback = FLinearColor(100.0, 0.0, 0.0, 100.0),
    chams        = FLinearColor(0.25, 1.00, 0.45, 1.0),
    greenish     = FLinearColor(0.25, 1.00, 0.45, 1.0),
    redish       = FLinearColor(1.00, 0.34, 0.28, 1.0),
}

_noticeMsgCache = nil

_GetMsgBox = function()
    if _noticeMsgCache then return _noticeMsgCache end
    local ok, m = pcall(require, "client.slua.logic.common.logic_common_msg_box")
    if ok and type(m) == "table" then _noticeMsgCache = m end
    return _noticeMsgCache
end

_Notice = function(text)
    text = tostring(text or "")
    local done = false
    pcall(function()
        if type(ShowNotice) == "function" then
            ShowNotice(text)
            done = true
        end
    end)
    if done then return end
    pcall(function()
        local Msg = _GetMsgBox()
        if Msg and type(Msg.Show) == "function" then
            Msg.Show(1, "JINSHIFORYOU", text)
        end
    end)
end

_G.DJTEAM_Notice = _Notice

_G.DJTEAM = _G.DJTEAM or {
    IpadView         = false,
    IpadViewFOV      = 80,
    Antena           = false,

    LessRecoil       = false,
    NoSpreadBullet   = false,
    AimTarget        = 1,

    AimBot           = false,
    AimBotMode       = 1,

    VehColor         = false,
    VehColorOpposite = true,
    VehColorIndex    = 1,

    Chams            = false,
    ChamsOpposite    = true,
    ChamsColorIndex  = 1,

    ItemWallhack     = false,
    ItemWallAR       = 1,
    ItemWallSMG      = 3,
    ItemWallSniper   = 6,
    ItemWallShotgun  = 9,
    ItemWallPistol   = 4,
    ItemWallOther    = 10,

    TextureRenderStyle = false,
    TextureStyleIndex  = 1,

    GlowActive       = false,
    AutoHeadLock     = false,
    GalaxyBoost      = false,

    NAimEnable       = false,
    NAimBy           = 1,
    NAimTarget       = 2,
    NAimTrigger      = 1,
    NAimRadius       = true,
    NAimLine         = 120,
    NAimRange        = 100,
    NAimSmooth       = 3,
    NAimVis          = false,
    NAimIgnoreKnocked = true,
    NAimIgnoreBot    = false,
    NAimRecoil       = true,
    NAimShowFOV      = true,
}
_G.DJTEAM.IpadViewFOV = _G.DJTEAM.IpadViewFOV or 80
_G.DJTEAM.ChamsColorIndex = _G.DJTEAM.ChamsColorIndex or 1
_G.DJTEAM.ChamsOpposite = _G.DJTEAM.ChamsOpposite ~= false
_G.DJTEAM.VehColorIndex = _G.DJTEAM.VehColorIndex or 1
_G.DJTEAM.VehColorOpposite = _G.DJTEAM.VehColorOpposite ~= false
_G.DJTEAM.AimBotMode = _G.DJTEAM.AimBotMode or 1
_G.DJTEAM.ItemWallAR      = _G.DJTEAM.ItemWallAR or 1
_G.DJTEAM.ItemWallSMG     = _G.DJTEAM.ItemWallSMG or 3
_G.DJTEAM.ItemWallSniper  = _G.DJTEAM.ItemWallSniper or 6
_G.DJTEAM.ItemWallShotgun = _G.DJTEAM.ItemWallShotgun or 9
_G.DJTEAM.ItemWallPistol  = _G.DJTEAM.ItemWallPistol or 4
_G.DJTEAM.ItemWallOther   = _G.DJTEAM.ItemWallOther or 10
_G.DJTEAM.TextureStyleIndex = _G.DJTEAM.TextureStyleIndex or 1
_G.DJTEAM.GlowActive = _G.DJTEAM.GlowActive or false

_G.DJTEAM.NAimBy     = _G.DJTEAM.NAimBy or 1
_G.DJTEAM.NAimTarget = _G.DJTEAM.NAimTarget or 2
_G.DJTEAM.NAimTrigger = _G.DJTEAM.NAimTrigger or 1
_G.DJTEAM.NAimLine   = _G.DJTEAM.NAimLine or 120
_G.DJTEAM.NAimRange  = _G.DJTEAM.NAimRange or 100
_G.DJTEAM.NAimSmooth = _G.DJTEAM.NAimSmooth or 3

_G.LexusConfig = _G.LexusConfig or {
    DisableGrass = false,
    BlackSky     = false,
    NoTree       = false,
}

IPAD_FOV = { MIN = 60, MAX = 140, STEP = 5 }

_G.ChamsColors = _G.ChamsColors or {
    {Name="Original", Color=FLinearColor(0.25, 1.00, 0.45, 1.0), Opposite=FLinearColor(100.0, 0.0, 100.0, 100.0)},
    {Name="Red",      Color=FLinearColor(50.0, 0.0, 0.0, 10.0),  Opposite=FLinearColor(0.0, 100.0, 100.0, 100.0)},
    {Name="Green",    Color=FLinearColor(0.0, 50.0, 0.0, 10.0),  Opposite=FLinearColor(100.0, 0.0, 100.0, 100.0)},
    {Name="Blue",     Color=FLinearColor(0.0, 0.0, 50.0, 10.0),  Opposite=FLinearColor(100.0, 100.0, 0.0, 100.0)},
    {Name="Cyan",     Color=FLinearColor(0.0, 50.0, 50.0, 10.0), Opposite=FLinearColor(100.0, 0.0, 0.0, 100.0)},
    {Name="Magenta",  Color=FLinearColor(50.0, 0.0, 50.0, 10.0), Opposite=FLinearColor(0.0, 100.0, 0.0, 100.0)},
    {Name="Yellow",   Color=FLinearColor(50.0, 50.0, 0.0, 10.0), Opposite=FLinearColor(0.0, 0.0, 100.0, 100.0)},
    {Name="Orange",   Color=FLinearColor(50.0, 25.0, 0.0, 10.0), Opposite=FLinearColor(0.0, 50.0, 100.0, 100.0)},
    {Name="Purple",   Color=FLinearColor(25.0, 0.0, 50.0, 10.0), Opposite=FLinearColor(75.0, 100.0, 0.0, 100.0)},
    {Name="White",    Color=FLinearColor(50.0, 50.0, 50.0, 10.0), Opposite=FLinearColor(0.0, 0.0, 0.0, 100.0)},
}

ITEM_PALETTE = {
    {Name="Red",     Color=FLinearColor(60.0, 0.0, 0.0, 10.0)},
    {Name="Orange",  Color=FLinearColor(60.0, 25.0, 0.0, 10.0)},
    {Name="Yellow",  Color=FLinearColor(60.0, 60.0, 0.0, 10.0)},
    {Name="Lime",    Color=FLinearColor(25.0, 60.0, 0.0, 10.0)},
    {Name="Green",   Color=FLinearColor(0.0, 60.0, 0.0, 10.0)},
    {Name="Cyan",    Color=FLinearColor(0.0, 60.0, 60.0, 10.0)},
    {Name="Blue",    Color=FLinearColor(0.0, 0.0, 60.0, 10.0)},
    {Name="Purple",  Color=FLinearColor(40.0, 0.0, 60.0, 10.0)},
    {Name="Magenta", Color=FLinearColor(60.0, 0.0, 45.0, 10.0)},
    {Name="White",   Color=FLinearColor(60.0, 60.0, 60.0, 10.0)},
}

ITEM_GROUPS = {
    {key="ItemWallAR",      name="AR"},
    {key="ItemWallSMG",     name="SMG"},
    {key="ItemWallSniper",  name="Sniper"},
    {key="ItemWallShotgun", name="Shotgun"},
    {key="ItemWallPistol",  name="Pistol"},
    {key="ItemWallOther",   name="Other"},
}

_ItemGroupColor = function(group)
    local pal = ITEM_PALETTE
    local idx = tonumber(_G.DJTEAM["ItemWall" .. tostring(group or "Other")]) or 1
    local e = pal[idx] or pal[1]
    return e.Color
end

ItemDatabase = {
    [101001] = { name = "AKM", group = "AR" }, [101002] = { name = "M16A4", group = "AR" },
    [101003] = { name = "SCAR-L", group = "AR" }, [101004] = { name = "M416", group = "AR" },
    [101005] = { name = "Groza", group = "AR" }, [101006] = { name = "AUG", group = "AR" },
    [101007] = { name = "QBZ", group = "AR" }, [101008] = { name = "M762", group = "AR" },
    [101009] = { name = "Mk47 Mutant", group = "AR" }, [101010] = { name = "G36C", group = "AR" },
    [101011] = { name = "AC-VAL", group = "AR" }, [101012] = { name = "Honey Badger", group = "AR" },
    [101100] = { name = "FAMAS", group = "AR" }, [101101] = { name = "ASM Abakan AR", group = "AR" },
    [101102] = { name = "ACE32", group = "AR" },
    [102001] = { name = "UZI", group = "SMG" }, [102002] = { name = "UMP45", group = "SMG" },
    [102003] = { name = "Vector", group = "SMG" }, [102004] = { name = "Thompson SMG", group = "SMG" },
    [102005] = { name = "PP-19 Bizon", group = "SMG" }, [102007] = { name = "MP5K", group = "SMG" },
    [102008] = { name = "JS9", group = "SMG" }, [102105] = { name = "P90", group = "SMG" },
    [103001] = { name = "Kar98K", group = "Sniper" }, [103002] = { name = "M24", group = "Sniper" },
    [103003] = { name = "AWM", group = "Sniper" }, [103004] = { name = "SKS", group = "Sniper" },
    [103005] = { name = "VSS", group = "Sniper" }, [103006] = { name = "Mini14", group = "Sniper" },
    [103007] = { name = "Mk14", group = "Sniper" }, [103008] = { name = "Win94", group = "Sniper" },
    [103009] = { name = "SLR", group = "Sniper" }, [103010] = { name = "QBU", group = "Sniper" },
    [103011] = { name = "Mosin Nagant", group = "Sniper" }, [103012] = { name = "AMR", group = "Sniper" },
    [103100] = { name = "Mk12", group = "Sniper" }, [103101] = { name = "TR-2A Air Gun", group = "Sniper" },
    [103102] = { name = "DSR", group = "Sniper" }, [103103] = { name = "Sniper Rifle", group = "Sniper" },
    [103104] = { name = "Sniper Rifle", group = "Sniper" }, [103105] = { name = "SR", group = "Sniper" },
    [104001] = { name = "S686", group = "Shotgun" }, [104002] = { name = "S1897", group = "Shotgun" },
    [104003] = { name = "S12K", group = "Shotgun" }, [104004] = { name = "DBS", group = "Shotgun" },
    [104100] = { name = "SPAS-12", group = "Shotgun" }, [104101] = { name = "M1014", group = "Shotgun" },
    [104102] = { name = "NS2000", group = "Shotgun" },
    [105001] = { name = "M249", group = "Other" }, [105002] = { name = "DP-28", group = "Other" },
    [105003] = { name = "M134", group = "Other" }, [105004] = { name = "Flamethrower", group = "Other" },
    [105006] = { name = "M2 Fixed MG", group = "Other" }, [105007] = { name = "Gatling Fixed MG", group = "Other" },
    [105008] = { name = "Mounted Flamethrower", group = "Other" }, [105009] = { name = "M2 Mounted MG", group = "Other" },
    [105010] = { name = "MG3", group = "Other" }, [105101] = { name = "Gatling", group = "Other" },
    [105102] = { name = "Vehicle SG", group = "Other" }, [105103] = { name = "RPG", group = "Other" },
    [105104] = { name = "RPG", group = "Other" }, [105105] = { name = "PowPow MG", group = "Other" },
    [105106] = { name = "Tank Cannon", group = "Other" }, [105107] = { name = "Tank MG", group = "Other" },
    [105108] = { name = "Tank Flare Gun", group = "Other" }, [105115] = { name = "Lib Gatling MG", group = "Other" },
    [105116] = { name = "Lib Autocannon", group = "Other" }, [105117] = { name = "Jet Missile", group = "Other" },
    [105118] = { name = "Jet Autocannon", group = "Other" },
    [106001] = { name = "P92", group = "Pistol" }, [106002] = { name = "P1911", group = "Pistol" },
    [106003] = { name = "R1895", group = "Pistol" }, [106004] = { name = "P18C", group = "Pistol" },
    [106005] = { name = "R45", group = "Pistol" }, [106006] = { name = "Sawed-off", group = "Pistol" },
    [106007] = { name = "Flare Gun", group = "Pistol" }, [106008] = { name = "Skorpion", group = "Pistol" },
    [106009] = { name = "Flare Gun", group = "Pistol" }, [106010] = { name = "Desert Eagle", group = "Pistol" },
    [106011] = { name = "Dual MP7", group = "Pistol" }, [106012] = { name = "Welding Gun", group = "Pistol" },
    [106013] = { name = "Stun Gun", group = "Pistol" }, [106101] = { name = "Vehicle Flare", group = "Pistol" },
    [106103] = { name = "Flare Gun", group = "Pistol" }, [106106] = { name = "Flare (Empty)", group = "Pistol" },
    [106107] = { name = "Respawn Flare", group = "Pistol" }, [106203] = { name = "Magnet Gun", group = "Pistol" },
    [107001] = { name = "Crossbow", group = "Other" }, [107002] = { name = "RPG-7", group = "Other" },
    [107003] = { name = "Riot shield", group = "Other" }, [107004] = { name = "Combat Drone", group = "Other" },
    [107005] = { name = "Panzerfaust", group = "Other" }, [107006] = { name = "RPG-7", group = "Other" },
    [107007] = { name = "Tactical Crossbow", group = "Other" }, [107008] = { name = "Explosive Bow", group = "Other" },
    [107009] = { name = "Explosive Bow", group = "Other" }, [107010] = { name = "M79 Smoke Launcher", group = "Other" },
    [107019] = { name = "Atlas Gauntlet", group = "Other" }, [107020] = { name = "Explosive Crossbow", group = "Other" },
    [107021] = { name = "Mercury Hammer", group = "Other" }, [107022] = { name = "Fishbones Rocket", group = "Other" },
    [107031] = { name = "Summer Grenade Launcher", group = "Other" }, [107032] = { name = "Summer Bazooka", group = "Other" },
    [107033] = { name = "Summer MG", group = "Other" }, [107034] = { name = "Color Bazooka", group = "Other" },
    [107035] = { name = "Bubble MG", group = "Other" }, [107036] = { name = "Snowball Blaster", group = "Other" },
    [107037] = { name = "Water Orb Blaster", group = "Other" }, [107092] = { name = "MGL", group = "Other" },
    [107093] = { name = "M202 Quad RPG", group = "Other" }, [107094] = { name = "AT4-A Laser Missile", group = "Other" },
    [107095] = { name = "M202 Quad RPG", group = "Other" }, [107096] = { name = "M79 Sawed-off", group = "Other" },
    [107097] = { name = "M79", group = "Other" }, [107098] = { name = "MGL", group = "Other" },
    [107099] = { name = "M3E1-A", group = "Other" }, [107901] = { name = "Zombie Piercer", group = "Other" },
    [107903] = { name = "Mounted RPG", group = "Other" }, [107904] = { name = "Helicopter RPG", group = "Other" },
    [107911] = { name = "M3E1-B Missile", group = "Other" },
    [108001] = { name = "Machete", group = "Other" }, [108002] = { name = "Crowbar", group = "Other" },
    [108003] = { name = "Sickle", group = "Other" }, [108004] = { name = "Pan", group = "Other" },
    [108005] = { name = "Dagger", group = "Other" }, [108006] = { name = "Mutation Blade", group = "Other" },
    [108007] = { name = "Mutation Gauntlets", group = "Other" },
    [203001] = { name = "Red Dot Sight", group = "Other" }, [203002] = { name = "Holographic Sight", group = "Other" },
    [203003] = { name = "2x Scope", group = "Other" }, [203004] = { name = "4x Scope", group = "Other" },
    [203005] = { name = "8x Scope", group = "Other" }, [203014] = { name = "3x Scope", group = "Other" },
    [203015] = { name = "6x Scope", group = "Other" },
    [602001] = { name = "Stun Grenade", group = "Other" }, [602002] = { name = "Smoke Grenade", group = "Other" },
    [602003] = { name = "Molotov Cocktail", group = "Other" }, [602004] = { name = "Frag Grenade", group = "Other" }
}

CONFIG_PATH = {
    "/storage/emulated/0/Android/data/com.tencent.ig/files/DJTEAM_Config.lua",
    "/storage/emulated/0/Android/data/com.tencent.igfit/files/DJTEAM_Config.lua",
    "/storage/emulated/0/Android/data/com.pubg.krmobile/DJTEAM_Config.lua",
    "/storage/emulated/0/Android/data/com.rekoo.pubgm/files/DJTEAM_Config.lua",
    "/storage/emulated/0/Android/data/com.vng.pubgmobile/files/DJTEAM_Config.lua"
}
_configPath = nil

_serializeVal = function(v)
    local t = type(v)
    if t == "boolean" or t == "number" then return tostring(v)
    elseif t == "string" then return string.format("%q", v) end
    return "nil"
end

SaveConfig = function()
    if not io then return end
    pcall(function()
        local lines = { "local t = {MG={}, LX={}}" }
        for k, v in pairs(_G.DJTEAM) do
            if type(v) == "boolean" or type(v) == "number" or type(v) == "string" then
                table.insert(lines, string.format("t.MG[%q]=%s", k, _serializeVal(v)))
            end
        end
        for k, v in pairs(_G.LexusConfig) do
            if type(v) == "boolean" or type(v) == "number" or type(v) == "string" then
                table.insert(lines, string.format("t.LX[%q]=%s", k, _serializeVal(v)))
            end
        end
        table.insert(lines, "return t")
        local str = table.concat(lines, "\n")

        local paths = _configPath and { _configPath } or CONFIG_PATH
        for _, p in ipairs(paths) do
            local f = io.open(p, "w")
            if f then
                f:write(str)
                f:close()
                _configPath = p
                return
            end
        end
    end)
end

LoadConfig = function()
    if not io then return end
    pcall(function()
        local paths = _configPath and { _configPath } or CONFIG_PATH
        for _, p in ipairs(paths) do
            local f = io.open(p, "r")
            if f then
                local content = f:read("*a")
                f:close()
                if content and #content > 0 then
                    local loader = loadstring or load
                    local chunk = loader(content)
                    if chunk then
                        local ok, data = pcall(chunk)
                        if ok and type(data) == "table" then
                            if data.MG then for k, v in pairs(data.MG) do _G.DJTEAM[k] = v end end
                            if data.LX then for k, v in pairs(data.LX) do _G.LexusConfig[k] = v end end
                            _configPath = p
                            return
                        end
                    end
                end
            end
        end
    end)
end

LoadConfig()

-- Online license replaces the fixed offline trial window.
_G.DJTEAM_TRIAL_HOURS = 0
_G.DJTEAM_TRIAL_SECONDS = 0
_G.DJTEAM_TrialExpired = true
_G.DJTEAM_TrialRemain = 0
_G.DJTEAM_TrialNotified = false
_G.DJTEAM_TrialLabel = nil
_TrialRefresh = function()
    _G.DJTEAM_TrialExpired = (_G.JINSHI_LICENSE_OK ~= true)
end

_TrialFmt = function(sec)
    sec = math.max(0, math.floor(tonumber(sec) or 0))
    local h = math.floor(sec / 3600)
    local m = math.floor((sec % 3600) / 60)
    local s = sec % 60
    return string.format("%02d:%02d:%02d", h, m, s)
end

_TrialInit = function()
    _TrialRefresh()
end

_TrialLabelUpdate = function()
    local lbl = _G.DJTEAM_TrialLabel
    if not lbl or not slua.isValid(lbl) then return end
    _TrialRefresh()
    if _G.DJTEAM_TrialExpired then
        pcall(function() lbl:SetText("LICENSE REQUIRED") end)
        pcall(function()
            if FSlateColor then lbl:SetColorAndOpacity(FSlateColor(C.redish))
            else lbl:SetColorAndOpacity(C.redish) end
        end)
    else
        pcall(function() lbl:SetText("LICENSE VERIFIED") end)
    end
end

_G.DJTEAM_TrialEnforce = function(silent)
    _TrialRefresh()
    if not _G.DJTEAM_TrialExpired then return false end

    pcall(function()
        for key in pairs(FEATURE_HANDLERS or {}) do
            if _G.DJTEAM[key] then
                _G.DJTEAM[key] = false
                local h = FEATURE_HANDLERS[key]
                if h and h.disable then pcall(h.disable) end
                local ui = featureToggleUI and featureToggleUI[key]
                if ui then
                    if ui.text and slua.isValid(ui.text) then
                        pcall(function() ui.text:SetText("OFF") end)
                        pcall(function()
                            if FSlateColor then ui.text:SetColorAndOpacity(FSlateColor(C.white))
                            else ui.text:SetColorAndOpacity(C.white) end
                        end)
                    end
                    if ui.bg and slua.isValid(ui.bg) then
                        pcall(function() ui.bg:SetBrushColor(C.navy4) end)
                    end
                end
            end
        end
        if _G.LexusConfig then
            _G.LexusConfig.DisableGrass = false
            _G.LexusConfig.BlackSky     = false
            _G.LexusConfig.NoTree       = false
        end
        pcall(_G.NAimClearFOV)
        pcall(_G.NAimLockReset)
    end)

    if not silent and not _G.DJTEAM_TrialNotified then
        _G.DJTEAM_TrialNotified = true
        _Notice("[JINSHIFORYOU] LICENSE REQUIRED - ALL FEATURES DISABLED")
    end
    return true
end

_enemyCache = {}
ENEMY_CACHE_TTL = 0.03

_SCAN_CLASSES = {
    "STExtraPlayerCharacter",
    "ASTExtraPlayerCharacter",
    "STExtraSimpleCharacter",
    "ASTExtraSimpleCharacter",
    "STExtraPlayerCharacterBase",
    "ASTExtraPlayerCharacterBase",
}

_G.GetEnemyTargetsFromActors = function(radius)
    radius = radius or 200000

    local t = os.clock()
    local c = _enemyCache[radius]
    if c and c.list and (t - c.time) < ENEMY_CACHE_TTL then
        return c.list
    end

    local result = {}
    local seen = {}

    local player = GameplayData.GetPlayerCharacter()
    if not slua.isValid(player) then return result end

    local uPlayerController = player:GetPlayerControllerSafety()
    if not slua.isValid(uPlayerController) then return result end

    local myTeam = nil
    pcall(function() myTeam = player:GetTeamID() end)

    local function push(actor)
        if not slua.isValid(actor) then return end
        if actor == player then return end
        if seen[actor] then return end

        local alive = true
        pcall(function() if actor.IsAlive then alive = actor:IsAlive() end end)
        if alive == false then return end

        local team = nil
        pcall(function() if actor.GetTeamID then team = actor:GetTeamID() end end)
        if team == nil then pcall(function() team = actor.TeamID end) end
        if team ~= nil and myTeam ~= nil and team == myTeam then return end

        local dist = 0
        pcall(function() dist = player:GetDistanceTo(actor) end)
        if dist <= radius then
            seen[actor] = true
            result[#result + 1] = actor
        end
    end

    for _, cn in ipairs(_SCAN_CLASSES) do
        local cls = nil
        pcall(function() cls = import(cn) end)
        if cls then
            local Actors = nil
            pcall(function() Actors = Game:GetActorsByClass(cls) end)
            if Actors then
                local count = 0
                pcall(function() count = Actors:Num() or 0 end)
                for i = 0, count - 1 do
                    local a = nil
                    pcall(function() a = Actors:Get(i) end)
                    push(a)
                end
            end
        end
    end

    pcall(function()
        local pawns = Game:GetAllPlayerPawns()
        if pawns then
            for _, p in pairs(pawns) do push(p) end
        end
    end)

    _enemyCache[radius] = { time = os.clock(), list = result }
    return result
end

_G.SetFOV = function(value)
    local player = GameplayData.GetPlayerCharacter()
    if not slua.isValid(player) then return end
    local camera = player.ThirdPersonCameraComponent
    if not camera then return end
    camera:SetFieldOfView(value)
end

_G.DJTEAM_TexCmdAt = 0
_G._PP_V5Class = nil

_G.PP_Vec4 = function(x, y, z, w)
    local cls = _G._PP_V5Class
    if cls == nil then
        local ok, c = pcall(function() return import("Vector4") or import("/Script/CoreUObject.Vector4") end)
        if ok and c then cls = c else cls = false end
        _G._PP_V5Class = cls
    end
    if cls then
        local ok, v = pcall(cls, x, y, z, w or 1.0)
        if ok and v then return v end
    end
    return { X = x, Y = y, Z = z, W = w or 1.0 }
end

_G.GetCameras = function(player)
    local cams, seen = {}, {}
    if not slua.isValid(player) then return cams end
    local function add(c)
        if slua.isValid(c) and not seen[c] then
            seen[c] = true
            cams[#cams + 1] = c
        end
    end
    for _, n in ipairs({ "ThirdPersonCameraComponent", "FirstPersonCameraComponent",
                         "FollowCameraComponent", "CameraComponent", "TPPCameraComponent" }) do
        local c = nil
        pcall(function() c = player[n] end)
        add(c)
    end
    pcall(function()
        local cls = import("CameraComponent") or import("/Script/Engine.CameraComponent")
        if not cls then return end
        local comps = player:GetComponentsByClass(cls)
        if comps then
            for _, v in pairs(comps) do add(v) end
        end
    end)
    return cams
end

_G.TEXTURE_PP_FIELDS = {
    "ColorSaturation", "ColorContrast", "ColorGamma", "ColorGain", "ColorOffset",
    "ColorSaturationShadows", "ColorContrastShadows", "ColorGammaShadows", "ColorGainShadows", "ColorOffsetShadows",
    "ColorSaturationMidtones", "ColorContrastMidtones", "ColorGammaMidtones", "ColorGainMidtones", "ColorOffsetMidtones",
    "ColorSaturationHighlights", "ColorContrastHighlights", "ColorGammaHighlights", "ColorGainHighlights", "ColorOffsetHighlights",
    "SceneColorTint", "SceneFringeIntensity",
    "BloomIntensity", "BloomThreshold", "BloomSizeScale", "Bloom1Size",
    "VignetteIntensity", "GrainIntensity", "GrainJitter",
    "MotionBlurAmount", "MotionBlurMax", "MotionBlurPerObjectSize",
    "DepthOfFieldFocalDistance", "DepthOfFieldFstop", "DepthOfFieldDepthBlurAmount",
    "DepthOfFieldFarBlurSize", "DepthOfFieldNearBlurSize", "DepthOfFieldMaxBokehSize",
    "FilmSlope", "FilmToe", "FilmShoulder", "FilmBlackClip", "FilmWhiteClip",
    "FilmSaturation", "FilmContrast", "FilmDynamicRange",
    "AutoExposureBias", "AutoExposureMinBrightness", "AutoExposureMaxBrightness",
    "AutoExposureSpeedUp", "AutoExposureSpeedDown",
    "LensFlareIntensity", "AmbientOcclusionIntensity", "ScreenPercentage",
    "WhiteTemp", "WhiteTint",
}

_G.TEXTURE_RESET_CMDS = {
    { "r.PostProcessAAQuality", "3" },
    { "r.Tonemapper.Sharpen", "0.5" },
    { "r.Tonemapper.Quality", "5" },
    { "r.TonemapperFilm", "1" },
    { "r.MotionBlurQuality", "3" },
    { "r.DefaultFeature.MotionBlur", "1" },
    { "r.DefaultFeature.AntiAliasing", "2" },
    { "r.MSAACount", "4" },
    { "r.BloomQuality", "5" },
    { "r.DepthOfFieldQuality", "2" },
    { "r.EyeAdaptationQuality", "2" },
    { "r.AmbientOcclusionLevels", "3" },
    { "r.LightShaftQuality", "1" },
    { "r.LensFlareQuality", "2" },
    { "r.SceneColorFringeQuality", "1" },
    { "r.Upscale.Quality", "3" },
    { "r.ScreenPercentage", "100" },
    { "r.Streaming.MipBias", "0" },
    { "r.VolumetricFog", "1" },
    { "r.Fog", "1" },
    { "r.DetailMode", "2" },
    { "r.ShadowQuality", "5" },
    { "r.ViewDistanceScale", "1" },
}

_G.TEXTURE_STYLES = {
    {
        name = "SUPER REALISTIC",
        cmds = {
            { "r.PostProcessAAQuality", "6" },
            { "r.DefaultFeature.AntiAliasing", "2" },
            { "r.MSAACount", "8" },
            { "r.Tonemapper.Sharpen", "1.6" },
            { "r.Tonemapper.Quality", "5" },
            { "r.TonemapperFilm", "1" },
            { "r.Upscale.Quality", "5" },
            { "r.MotionBlurQuality", "4" },
            { "r.DefaultFeature.MotionBlur", "1" },
            { "r.ScreenPercentage", "110" },
            { "r.Streaming.MipBias", "-1" },
            { "r.DetailMode", "2" },
            { "r.ShadowQuality", "5" },
            { "r.ViewDistanceScale", "1.2" },
        },
        pp = {
            ColorContrast   = { 1.07, 1.07, 1.07, 1.0 },
            ColorSaturation = { 1.08, 1.08, 1.08, 1.0 },
            ColorGamma      = { 1.02, 1.02, 1.02, 1.0 },
            MotionBlurAmount = 0.35,
            MotionBlurMax    = 0.6,
            BloomIntensity   = 0.55,
            BloomThreshold   = 0.85,
            VignetteIntensity = 0.25,
            GrainIntensity   = 0.05,
            SceneFringeIntensity = 0.4,
            WhiteTemp        = 6400,
        },
    },
    {
        name = "SUPERSMOOTH",
        cmds = {
            { "r.PostProcessAAQuality", "2" },
            { "r.DefaultFeature.AntiAliasing", "1" },
            { "r.MotionBlurQuality", "0" },
            { "r.DefaultFeature.MotionBlur", "0" },
            { "r.BloomQuality", "0" },
            { "r.DepthOfFieldQuality", "0" },
            { "r.EyeAdaptationQuality", "0" },
            { "r.AmbientOcclusionLevels", "0" },
            { "r.LensFlareQuality", "0" },
            { "r.LightShaftQuality", "0" },
            { "r.SceneColorFringeQuality", "0" },
            { "r.Upscale.Quality", "1" },
            { "r.ScreenPercentage", "90" },
            { "r.Streaming.MipBias", "2" },
            { "r.DetailMode", "1" },
            { "r.ShadowQuality", "2" },
            { "r.VolumetricFog", "0" },
        },
        pp = {
            MotionBlurAmount = 0.0,
            BloomIntensity   = 0.0,
            VignetteIntensity = 0.0,
            GrainIntensity   = 0.0,
            AmbientOcclusionIntensity = 0.0,
            LensFlareIntensity = 0.0,
            ColorSaturation  = { 1.03, 1.03, 1.03, 1.0 },
            ColorContrast    = { 1.02, 1.02, 1.02, 1.0 },
            ColorGain        = { 1.02, 1.02, 1.02, 1.0 },
        },
    },
    {
        name = "NIGHT VISION",
        cmds = {
            { "r.TonemapperFilm", "0" },
            { "r.PostProcessAAQuality", "4" },
            { "r.BloomQuality", "3" },
            { "r.DepthOfFieldQuality", "0" },
            { "r.MotionBlurQuality", "0" },
            { "r.AmbientOcclusionLevels", "0" },
            { "r.SceneColorFringeQuality", "0" },
            { "r.EyeAdaptationQuality", "1" },
            { "r.ScreenPercentage", "100" },
        },
        pp = {
            SceneColorTint    = { 0.25, 1.00, 0.35, 1.0 },
            ColorGain         = { 0.30, 1.35, 0.40, 1.0 },
            ColorSaturation   = { 0.15, 0.15, 0.15, 1.0 },
            ColorContrast     = { 1.25, 1.25, 1.25, 1.0 },
            AutoExposureBias  = 2.2,
            AutoExposureMinBrightness = 1.0,
            AutoExposureMaxBrightness = 4.0,
            BloomIntensity    = 0.9,
            BloomThreshold    = 0.4,
            VignetteIntensity = 1.1,
            GrainIntensity    = 0.35,
            GrainJitter       = 0.6,
        },
    },
    {
        name = "MOVIE",
        cmds = {
            { "r.TonemapperFilm", "1" },
            { "r.Tonemapper.Quality", "5" },
            { "r.PostProcessAAQuality", "5" },
            { "r.BloomQuality", "5" },
            { "r.DepthOfFieldQuality", "3" },
            { "r.MotionBlurQuality", "3" },
            { "r.DefaultFeature.MotionBlur", "1" },
            { "r.SceneColorFringeQuality", "2" },
            { "r.ScreenPercentage", "100" },
        },
        pp = {
            FilmSlope        = 0.88,
            FilmToe          = 0.55,
            FilmShoulder     = 0.26,
            FilmBlackClip    = 0.0,
            FilmWhiteClip    = 0.04,
            FilmContrast     = 0.12,
            FilmSaturation   = 1.05,
            ColorSaturation  = { 1.05, 1.05, 1.08, 1.0 },
            ColorContrastShadows  = { 1.00, 0.98, 1.12, 1.0 },
            ColorGainHighlights   = { 1.10, 1.02, 0.90, 1.0 },
            VignetteIntensity = 1.3,
            BloomIntensity   = 0.7,
            BloomThreshold   = 0.6,
            GrainIntensity   = 0.12,
            GrainJitter      = 0.3,
            MotionBlurAmount = 0.5,
            MotionBlurMax    = 0.5,
            DepthOfFieldFocalDistance   = 4000,
            DepthOfFieldFstop           = 2.8,
            DepthOfFieldDepthBlurAmount = 0.6,
            DepthOfFieldFarBlurSize     = 6,
            AutoExposureBias = 0.2,
        },
    },
    {
        name = "SUPER GLOW",
        cmds = {
            { "r.TonemapperFilm", "0" },
            { "r.PostProcessAAQuality", "4" },
            { "r.Tonemapper.Sharpen", "2.4" },
            { "r.BloomQuality", "10" },
            { "r.DepthOfFieldQuality", "0" },
            { "r.MotionBlurQuality", "3" },
            { "r.AmbientOcclusionLevels", "1" },
            { "r.LightShaftQuality", "0" },
            { "r.SceneColorFringeQuality", "0" },
            { "r.Upscale.Quality", "5" },
        },
        pp = {
            ColorSaturation = { 1.45, 1.45, 1.45, 1.0 },
            ColorContrast   = { 1.18, 1.18, 1.18, 1.0 },
            ColorGamma      = { 1.05, 1.05, 1.05, 1.0 },
            ColorOffset     = { 0.02, 0.02, 0.02, 0.0 },
            BloomIntensity  = 3,
            BloomSizeScale  = 10,
            BloomThreshold  = 0.9,
            VignetteIntensity = 0.15,
            GrainIntensity  = 0.0,
        },
    },
    {
        name = "RED ONLY",
        cmds = {
            { "r.TonemapperFilm", "1" },
            { "r.PostProcessAAQuality", "4" },
            { "r.Tonemapper.Sharpen", "1.2" },
            { "r.BloomQuality", "3" },
            { "r.MotionBlurQuality", "2" },
            { "r.DepthOfFieldQuality", "0" },
            { "r.AmbientOcclusionLevels", "1" },
            { "r.SceneColorFringeQuality", "0" },
        },
        pp = {
            ColorGain       = { 1.55, 0.05, 0.05, 1.0 },
            ColorSaturation = { 1.00, 0.00, 0.00, 1.0 },
            ColorContrast   = { 1.15, 1.15, 1.15, 1.0 },
            ColorGamma      = { 0.95, 0.95, 0.95, 1.0 },
            BloomIntensity  = 0.8,
            BloomThreshold  = 0.4,
            VignetteIntensity = 0.9,
            GrainIntensity  = 0.08,
            AutoExposureBias = 0.3,
        },
    },
    {
        name = "ANIME VIVID",
        cmds = {
            { "r.TonemapperFilm", "0" },
            { "r.PostProcessAAQuality", "5" },
            { "r.Tonemapper.Sharpen", "2.0" },
            { "r.BloomQuality", "3" },
            { "r.DepthOfFieldQuality", "0" },
            { "r.MotionBlurQuality", "0" },
            { "r.AmbientOcclusionLevels", "0" },
            { "r.ScreenPercentage", "105" },
        },
        pp = {
            ColorSaturation = { 1.60, 1.60, 1.60, 1.0 },
            ColorContrast   = { 1.10, 1.10, 1.10, 1.0 },
            ColorGain       = { 1.08, 1.08, 1.08, 1.0 },
            ColorOffset     = { 0.03, 0.03, 0.03, 0.0 },
            SceneColorTint  = { 1.00, 1.00, 1.03, 1.0 },
            BloomIntensity  = 0.45,
            BloomThreshold  = 0.85,
            VignetteIntensity = 0.10,
            GrainIntensity  = 0.0,
        },
    },
    {
        name = "NOIR",
        cmds = {
            { "r.TonemapperFilm", "1" },
            { "r.PostProcessAAQuality", "5" },
            { "r.Tonemapper.Sharpen", "1.4" },
            { "r.BloomQuality", "2" },
            { "r.MotionBlurQuality", "2" },
            { "r.DepthOfFieldQuality", "0" },
            { "r.AmbientOcclusionLevels", "0" },
        },
        pp = {
            ColorSaturation = { 0.0, 0.0, 0.0, 1.0 },
            ColorContrast   = { 1.35, 1.35, 1.35, 1.0 },
            ColorGamma      = { 0.90, 0.90, 0.90, 1.0 },
            ColorGain       = { 1.10, 1.10, 1.12, 1.0 },
            VignetteIntensity = 1.5,
            GrainIntensity  = 0.45,
            GrainJitter     = 0.8,
            BloomIntensity  = 0.4,
            BloomThreshold  = 0.7,
        },
    },
    {
        name = "CYBERPUNK",
        cmds = {
            { "r.TonemapperFilm", "1" },
            { "r.PostProcessAAQuality", "5" },
            { "r.Tonemapper.Sharpen", "1.8" },
            { "r.BloomQuality", "5" },
            { "r.MotionBlurQuality", "2" },
            { "r.DepthOfFieldQuality", "2" },
            { "r.SceneColorFringeQuality", "2" },
            { "r.AmbientOcclusionLevels", "0" },
        },
        pp = {
            ColorSaturation = { 1.30, 1.30, 1.30, 1.0 },
            ColorContrast   = { 1.20, 1.20, 1.20, 1.0 },
            ColorGain       = { 1.02, 1.00, 1.08, 1.0 },
            ColorGainShadows    = { 0.85, 0.90, 1.35, 1.0 },
            ColorGainHighlights = { 1.30, 0.85, 1.25, 1.0 },
            BloomIntensity  = 1.3,
            BloomThreshold  = 0.35,
            SceneFringeIntensity = 2.2,
            VignetteIntensity = 0.9,
            GrainIntensity  = 0.10,
        },
    },
    {
        name = "SEPIA RETRO",
        cmds = {
            { "r.TonemapperFilm", "1" },
            { "r.PostProcessAAQuality", "4" },
            { "r.Tonemapper.Sharpen", "1.0" },
            { "r.BloomQuality", "2" },
            { "r.MotionBlurQuality", "0" },
            { "r.DepthOfFieldQuality", "0" },
        },
        pp = {
            ColorGain       = { 1.35, 1.02, 0.62, 1.0 },
            ColorSaturation = { 0.55, 0.55, 0.55, 1.0 },
            ColorContrast   = { 1.10, 1.10, 1.10, 1.0 },
            VignetteIntensity = 1.2,
            GrainIntensity  = 0.35,
            GrainJitter     = 0.5,
            BloomIntensity  = 0.3,
            WhiteTemp       = 5800,
        },
    },
    {
        name = "INFRARED",
        cmds = {
            { "r.TonemapperFilm", "0" },
            { "r.PostProcessAAQuality", "5" },
            { "r.Tonemapper.Sharpen", "1.6" },
            { "r.BloomQuality", "4" },
            { "r.DepthOfFieldQuality", "0" },
            { "r.MotionBlurQuality", "0" },
            { "r.AmbientOcclusionLevels", "0" },
        },
        pp = {
            ColorSaturation = { 0.20, 0.20, 0.20, 1.0 },
            ColorGain       = { 1.90, 0.55, 0.20, 1.0 },
            ColorContrast   = { 1.40, 1.40, 1.40, 1.0 },
            ColorGamma      = { 0.85, 0.85, 0.85, 1.0 },
            AutoExposureBias = 0.8,
            BloomIntensity  = 1.1,
            BloomThreshold  = 0.3,
            VignetteIntensity = 0.7,
            GrainIntensity  = 0.2,
        },
    },
    {
        name = "THERMAL BLUE",
        cmds = {
            { "r.TonemapperFilm", "0" },
            { "r.PostProcessAAQuality", "5" },
            { "r.Tonemapper.Sharpen", "1.6" },
            { "r.BloomQuality", "4" },
            { "r.DepthOfFieldQuality", "0" },
            { "r.MotionBlurQuality", "0" },
        },
        pp = {
            ColorSaturation = { 0.20, 0.20, 0.20, 1.0 },
            ColorGain       = { 0.25, 0.60, 1.90, 1.0 },
            ColorContrast   = { 1.35, 1.35, 1.35, 1.0 },
            AutoExposureBias = 1.0,
            BloomIntensity  = 1.0,
            BloomThreshold  = 0.3,
            VignetteIntensity = 0.8,
            GrainIntensity  = 0.2,
        },
    },
    {
        name = "DREAMY",
        cmds = {
            { "r.TonemapperFilm", "1" },
            { "r.PostProcessAAQuality", "5" },
            { "r.Tonemapper.Sharpen", "0.8" },
            { "r.BloomQuality", "5" },
            { "r.DepthOfFieldQuality", "3" },
            { "r.MotionBlurQuality", "1" },
            { "r.AmbientOcclusionLevels", "0" },
        },
        pp = {
            ColorSaturation = { 1.12, 1.12, 1.12, 1.0 },
            ColorContrast   = { 0.92, 0.92, 0.92, 1.0 },
            ColorGain       = { 1.05, 1.02, 1.06, 1.0 },
            BloomIntensity  = 1.5,
            BloomThreshold  = 0.25,
            BloomSizeScale  = 2.2,
            VignetteIntensity = 0.5,
            GrainIntensity  = 0.05,
            AutoExposureBias = 0.5,
            DepthOfFieldFocalDistance = 3000,
            DepthOfFieldFstop         = 1.8,
            DepthOfFieldFarBlurSize   = 9,
        },
    },
    {
        name = "XRAY CLEAN",
        cmds = {
            { "r.PostProcessAAQuality", "6" },
            { "r.MotionBlurQuality", "0" },
            { "r.DefaultFeature.MotionBlur", "0" },
            { "r.BloomQuality", "0" },
            { "r.DepthOfFieldQuality", "0" },
            { "r.AmbientOcclusionLevels", "0" },
            { "r.LensFlareQuality", "0" },
            { "r.LightShaftQuality", "0" },
            { "r.SceneColorFringeQuality", "0" },
            { "r.VolumetricFog", "0" },
            { "r.Fog", "0" },
            { "r.Tonemapper.Sharpen", "2.6" },
            { "r.Upscale.Quality", "5" },
            { "r.Streaming.MipBias", "-1" },
            { "r.ScreenPercentage", "100" },
        },
        pp = {
            MotionBlurAmount = 0.0,
            BloomIntensity   = 0.0,
            VignetteIntensity = 0.0,
            GrainIntensity   = 0.0,
            AmbientOcclusionIntensity = 0.0,
            ColorSaturation  = { 1.20, 1.20, 1.20, 1.0 },
            ColorContrast    = { 1.12, 1.12, 1.12, 1.0 },
        },
    },
    {
        name = "GOLDEN HOUR",
        cmds = {
            { "r.TonemapperFilm", "1" },
            { "r.PostProcessAAQuality", "5" },
            { "r.Tonemapper.Sharpen", "1.2" },
            { "r.BloomQuality", "4" },
            { "r.MotionBlurQuality", "1" },
        },
        pp = {
            ColorGain       = { 1.28, 1.05, 0.72, 1.0 },
            ColorSaturation = { 1.15, 1.15, 1.15, 1.0 },
            ColorContrast   = { 1.08, 1.08, 1.08, 1.0 },
            BloomIntensity  = 0.9,
            BloomThreshold  = 0.5,
            VignetteIntensity = 0.7,
            AutoExposureBias = 0.35,
            WhiteTemp       = 5600,
        },
    },
    {
        name = "PURPLE HAZE",
        cmds = {
            { "r.TonemapperFilm", "1" },
            { "r.PostProcessAAQuality", "5" },
            { "r.Tonemapper.Sharpen", "1.4" },
            { "r.BloomQuality", "4" },
            { "r.SceneColorFringeQuality", "2" },
        },
        pp = {
            ColorGain       = { 1.15, 0.85, 1.30, 1.0 },
            ColorSaturation = { 1.25, 1.25, 1.25, 1.0 },
            ColorContrast   = { 1.10, 1.10, 1.10, 1.0 },
            BloomIntensity  = 0.8,
            BloomThreshold  = 0.45,
            SceneFringeIntensity = 1.2,
            VignetteIntensity = 0.6,
        },
    },
}

_G.TextureStyleApplyToCam = function(cam, style)
    if not slua.isValid(cam) or not style then return end
    pcall(function()
        local pp = cam.PostProcessSettings
        if not pp then return end
        for _, f in ipairs(_G.TEXTURE_PP_FIELDS) do
            pcall(function() pp["bOverride_" .. f] = false end)
        end
        for f, v in pairs(style.pp or {}) do
            pcall(function()
                if type(v) == "table" then
                    pp[f] = _G.PP_Vec4(v[1], v[2], v[3], v[4] or 1.0)
                else
                    pp[f] = v
                end
                pp["bOverride_" .. f] = true
            end)
        end
        cam.PostProcessSettings = pp
        pcall(function() cam:SetPostProcessBlendWeight(1.0) end)
    end)
end

_G.TextureStyleApply = function()
    if not _G.DJTEAM.TextureRenderStyle then return end
    local style = _G.TEXTURE_STYLES[_G.DJTEAM.TextureStyleIndex or 1]
    if not style then return end

    local now = 0
    pcall(function() now = os.clock() end)
    if now - (_G.DJTEAM_TexCmdAt or 0) > 2.0 then
        _G.DJTEAM_TexCmdAt = now
        pcall(function()
            local gi = require("client.slua.logic.setting.logic_setting_graphics").GetGameInstance()
            if not gi or not gi.ExecuteCMD then return end
            for _, c in ipairs(style.cmds or {}) do
                pcall(function() gi:ExecuteCMD(c[1], c[2]) end)
            end
        end)
    end

    pcall(function()
        local player = GameplayData.GetPlayerCharacter()
        if not slua.isValid(player) then return end
        for _, cam in ipairs(_G.GetCameras(player)) do
            _G.TextureStyleApplyToCam(cam, style)
        end
    end)

    if _G.DJTEAM.GlowActive then pcall(_G.GlowActiveApply) end
end

_G.TextureStyleOff = function()
    pcall(function()
        local gi = require("client.slua.logic.setting.logic_setting_graphics").GetGameInstance()
        if not gi or not gi.ExecuteCMD then return end
        for _, c in ipairs(_G.TEXTURE_RESET_CMDS) do
            pcall(function() gi:ExecuteCMD(c[1], c[2]) end)
        end
    end)

    pcall(function()
        local player = GameplayData.GetPlayerCharacter()
        if not slua.isValid(player) then return end
        for _, cam in ipairs(_G.GetCameras(player)) do
            if slua.isValid(cam) then
                pcall(function()
                    local pp = cam.PostProcessSettings
                    if pp then
                        for _, f in ipairs(_G.TEXTURE_PP_FIELDS) do
                            pcall(function() pp["bOverride_" .. f] = false end)
                        end
                        cam.PostProcessSettings = pp
                    end
                    cam:SetPostProcessBlendWeight(1.0)
                end)
            end
        end
    end)
end

_G.ERenderQuality = {
    Default             = 0,
    VERYSMOOTH          = 1,
    SMOOTH              = 2,
    BALANCE             = 3,
    HIGHDEFINITION      = 4,
    HIGHDEFINITIONPLUS  = 5,
    ULTRAHIGHDEFINITION = 6,
    MAX                 = 7,
}

_G.GLOW_FROM_Q   = _G.ERenderQuality.VERYSMOOTH
_G.GLOW_TO_Q     = _G.ERenderQuality.HIGHDEFINITIONPLUS
_G.GLOW_FPS      = 120
_G.DJTEAM_GlowAt = 0
_G.DJTEAM_GlowQ  = nil

_G.GLOW_FPS_FIELDS = {
    "PUBGDeviceFPSDef",
    "PUBGDeviceFPSVerySmooth",
    "PUBGDeviceFPSLow",
    "PUBGDeviceFPSMid",
    "PUBGDeviceFPSHigh",
    "PUBGDeviceFPSHDR",
    "PUBGDeviceFPSUltralHigh",
    "PUBGDeviceFPSUltimateHigh",
    "PUBGDeviceFPSUltimateHighTA",
}

_G.STGI_OBJ = nil

_G.STGI_Get = function()
    local cached = _G.STGI_OBJ
    if cached and slua.isValid(cached) then return cached end
    _G.STGI_OBJ = nil

    local inst = nil
    local cls  = nil
    pcall(function() cls = import("STExtraGameInstance") end)

    if cls then
        pcall(function() inst = cls.GetInstance() end)
        if not slua.isValid(inst) then
            pcall(function()
                inst = UObject.FindObject(
                    cls, "STExtraGameInstance Transient.UAEGameEngine_1.STExtraGameInstance_1")
            end)
        end
        if not slua.isValid(inst) then
            pcall(function()
                local c2 = cls.StaticClass and cls.StaticClass() or nil
                if c2 then
                    inst = UObject.FindObject(
                        c2, "STExtraGameInstance Transient.UAEGameEngine_1.STExtraGameInstance_1")
                end
            end)
        end
    end

    if slua.isValid(inst) then
        _G.STGI_OBJ = inst
        return inst
    end
    return nil
end

_G.GlowApplySettings = function(on, setQuality)
    local inst = _G.STGI_Get()
    if not inst then return false end

    pcall(function()
        inst.LobbyRenderSwitch     = true
        inst.LobbyRenderSwitchHigh = true
    end)

    pcall(function()
        local s = inst.UserDetailSetting
        if not s then return end

        for _, f in ipairs(_G.GLOW_FPS_FIELDS) do
            pcall(function() s[f] = _G.GLOW_FPS end)
        end

        if setQuality then
            local q = on and _G.GLOW_TO_Q or _G.GLOW_FROM_Q
            pcall(function() s.DeviceMaxQualityLevel = q end)
            pcall(function() s.UserQualitySetting    = q end)
        end

        pcall(function() s.UserEnergySaving = 0 end)
        pcall(function() s.UserVulkanSetting = 1 end)
        pcall(function() s.IsSupportMSAA    = on and 1 or 0 end)
        pcall(function() s.UserMsaaSetting  = on and true or false end)
        pcall(function() s.UserShadowSetting = on and 1 or 0 end)
        pcall(function() s.UserShadowSwitch  = on and 1 or 0 end)
        pcall(function() s.UserHDRSetting    = on and 1 or 0 end)

        pcall(function() inst.UserDetailSetting = s end)
    end)

    pcall(function() if inst.OpenHDR then inst:OpenHDR(on and true or false) end end)
    pcall(function() if inst.SetUserSetingShadowQuality then inst:SetUserSetingShadowQuality(on and true or false) end end)
    pcall(function() if inst.SetUserSetingEnergySaving then inst:SetUserSetingEnergySaving(false) end end)
    pcall(function() if inst.SetUserVulkanSetting then inst:SetUserVulkanSetting(true) end end)

    return true
end

_G.GlowGetRenderQuality = function()
    local inst = _G.STGI_Get()
    if not inst then return nil end
    local q = nil
    pcall(function() q = inst:GetCurRenderQuality() end)
    if q == nil then pcall(function() q = inst:GetUserQualitySettingLevel() end) end
    if q == nil then pcall(function() q = inst.UserDetailSetting.UserQualitySetting end) end
    local ok, n = pcall(tonumber, q)
    if ok and type(n) == "number" then return n end
    return nil
end

_G.GlowQualityName = function(q)
    for k, v in pairs(_G.ERenderQuality) do
        if v == q then return k end
    end
    return "?"
end

_G.GLOW_HD_CMDS = {
    { "r.MobileHDR", "1" },
    { "r.MobileHDRTonemapper", "1" },
    { "r.MobileMSAA", "1" },
    { "r.MSAACount", "4" },
    { "r.ShadowQuality", "4" },
    { "r.TonemapperFilm", "1" },
    { "r.ScreenPercentage", "100" },
    { "sg.PostProcessQuality", "3" },
    { "sg.ShadowQuality", "3" },
}

_G.GLOW_VS_CMDS = {
    { "r.MobileHDR", "0" },
    { "r.MobileHDRTonemapper", "0" },
    { "r.MobileMSAA", "0" },
    { "r.ShadowQuality", "2" },
    { "r.ScreenPercentage", "90" },
    { "sg.PostProcessQuality", "0" },
    { "sg.ShadowQuality", "0" },
}

_G.GlowExecCMDS = function(list)
    pcall(function()
        local gi = require("client.slua.logic.setting.logic_setting_graphics").GetGameInstance()
        if not gi or not gi.ExecuteCMD then return end
        for _, c in ipairs(list or {}) do
            pcall(function() gi:ExecuteCMD(c[1], c[2]) end)
        end
    end)
end

_G.GlowActiveApply = function()
    if not _G.DJTEAM.GlowActive then return end
    pcall(function() SetFPS(_G.GLOW_FPS) end)

    local now = 0
    pcall(function() now = os.clock() end)
    if now - (_G.DJTEAM_GlowAt or 0) > 1.5 then
        _G.DJTEAM_GlowAt = now
        local cur = _G.GlowGetRenderQuality()

        if cur == nil or cur < _G.ERenderQuality.HIGHDEFINITION then
            local ok = _G.GlowApplySettings(true, true)
            if ok then
                _G.DJTEAM_GlowQ = _G.GLOW_TO_Q
            else
                _G.GlowExecCMDS(_G.GLOW_HD_CMDS)
            end
        else
            _G.DJTEAM_GlowQ = cur
            if not _G.GlowApplySettings(true, false) then
                _G.GlowExecCMDS(_G.GLOW_HD_CMDS)
            end
        end
    end
end

_G.GlowActiveOff = function()
    pcall(function() SetFPS(_G.GLOW_FPS) end)
    _G.DJTEAM_GlowAt = 0
    _G.DJTEAM_GlowQ  = nil

    local ok = _G.GlowApplySettings(false, true)
    if not ok then _G.GlowExecCMDS(_G.GLOW_VS_CMDS) end

    if _G.DJTEAM.TextureRenderStyle then
        _G.DJTEAM_TexCmdAt = 0
        pcall(_G.TextureStyleApply)
    end
end

SetFPS = function(value)
    local v = tonumber(value) or 120
    pcall(function()
        local inst = _G.STGI_Get and _G.STGI_Get()
        if not inst then return end
        local s = inst.UserDetailSetting
        if not s then return end
        for _, f in ipairs(_G.GLOW_FPS_FIELDS or {}) do
            pcall(function() s[f] = v end)
        end
        pcall(function() inst.UserDetailSetting = s end)
    end)
    pcall(function()
        local gi = require("client.slua.logic.setting.logic_setting_graphics").GetGameInstance()
        if not gi then return end
        for _, f in ipairs({ "r.PUBGDeviceFPSDef", "r.PUBGDeviceFPSVerySmooth",
                             "r.PUBGDeviceFPSLow", "r.PUBGDeviceFPSMid",
                             "r.PUBGDeviceFPSHigh", "r.PUBGDeviceFPSHDR",
                             "r.PUBGDeviceFPSUltralHigh", "r.PUBGDeviceFPSUltimateHigh",
                             "r.PUBGDeviceFPSUltimateHighTA" }) do
            pcall(function() gi:ExecuteCMD(f, tostring(v)) end)
        end
    end)
end

_dyeConsoleReady = false

_DyeSetupConsole = function()
    if _dyeConsoleReady then return end
    pcall(function()
        local KismetSystemLibrary = import("KismetSystemLibrary")
        local world = slua.getWorld()
        if not KismetSystemLibrary or not world then return end
        KismetSystemLibrary.ExecuteConsoleCommand(world, "r.EnableDrawDyeingColor 1")
        KismetSystemLibrary.ExecuteConsoleCommand(world, "r.CustomDepth 3")
        KismetSystemLibrary.ExecuteConsoleCommand(world, "r.IdeaOutline.Enable 1")
        KismetSystemLibrary.ExecuteConsoleCommand(world, "r.Highlight.Enable 1")
        _dyeConsoleReady = true
    end)
end

_DyeApplyMesh = function(mesh, visColor, occColor, thickness)
    if not slua.isValid(mesh) then return end
    pcall(function()
        mesh:SetDrawDyeing(true)
        mesh:SetDrawDyeingMode(1)
        mesh:SetVisibleDyeingColor(visColor)
        mesh:SetOccludedDyeingColor(occColor)
        mesh:SetDyeingColorFadeDistance(99999.0)
        mesh:SetDyeingColorMinMaxDistance(0.0, 99999.0)

        mesh:SetDrawHighlight(true)
        mesh:OverrideHighlightColor(visColor)
        mesh:SetHighlightCanBeOccluded(true)

        mesh:SetDrawIdeaOutline(true)
        mesh:SetIdeaOutlineNew(true)
        mesh:SetIdeaOutlineOcclusionHighlight(true)
        mesh:OverrideIdeaOutlineColor(visColor)
        mesh:SetIdeaOutlineOcclusionColor(occColor)
        mesh:OverrideIdeaOutlineThickness(thickness or 20.0)
        mesh:SetIdeaOverrideOutlineAndOcclusion(true)

        mesh:SetRenderCustomDepth(true)
        mesh:SetCustomDepthStencilValue(255)
    end)
end

_DyeClearMesh = function(mesh)
    if not slua.isValid(mesh) then return end
    pcall(function()
        mesh:SetDrawDyeing(false)
        mesh:SetDrawHighlight(false)
        mesh:SetDrawIdeaOutline(false)
        mesh:SetRenderCustomDepth(false)
    end)
end

_skelClass = nil
_GetSkelClass = function()
    if not _skelClass then pcall(function() _skelClass = import("SkeletalMeshComponent") end) end
    return _skelClass
end

_BcMeshList = function(target)
    local meshes = {}
    if slua.isValid(target.Mesh) then meshes[#meshes + 1] = target.Mesh end
    local cls = _GetSkelClass()
    if cls then
        pcall(function()
            local childs = target:GetComponentsByClass(cls)
            if childs then
                for _, v in pairs(childs) do
                    if slua.isValid(v) and v ~= target.Mesh then meshes[#meshes + 1] = v end
                end
            end
        end)
    end
    return meshes
end

_BcAllMeshes = function(target)
    local meshes = _BcMeshList(target)
    pcall(function()
        local w = nil
        if target.GetCurrentWeapon then w = target:GetCurrentWeapon() end
        if slua.isValid(w) and slua.isValid(w.Mesh) then meshes[#meshes + 1] = w.Mesh end
    end)
    return meshes
end

_DyeApplyEnemies = function(visCol, occCol)
    local player = GameplayData.GetPlayerCharacter()
    if not slua.isValid(player) then return end

    _DyeSetupConsole()

    local enemies = _G.GetEnemyTargetsFromActors(60000)
    if not enemies then return end

    local n = 0
    for _, target in pairs(enemies) do
        n = n + 1
        if n > 250 then break end
        if slua.isValid(target) and target ~= player then
            for _, mesh in ipairs(_BcAllMeshes(target)) do
                _DyeApplyMesh(mesh, visCol, occCol)
            end
        end
    end
end

_DyeClearEnemies = function()
    pcall(function()
        local enemies = _G.GetEnemyTargetsFromActors(200000)
        if not enemies then return end
        for _, t in pairs(enemies) do
            if slua.isValid(t) then
                for _, mesh in ipairs(_BcAllMeshes(t)) do
                    _DyeClearMesh(mesh)
                end
            end
        end
    end)
end

_GetChamsEntry = function()
    return _G.ChamsColors[_G.DJTEAM.ChamsColorIndex] or _G.ChamsColors[1]
end

_GetChamsColor = function()
    local entry = _GetChamsEntry()
    return entry and entry.Color or C.chams
end

_GetChamsOpposite = function()
    local entry = _GetChamsEntry()
    return (entry and entry.Opposite) or C.opp_fallback
end

_G.ChamsApply = function()
    if not _G.DJTEAM.Chams then return end
    local visCol = _GetChamsColor()
    local occCol = _G.DJTEAM.ChamsOpposite and _GetChamsOpposite() or visCol
    _DyeApplyEnemies(visCol, occCol)
end

_G.ChamsRecolor = function()
    if _G.DJTEAM.Chams then pcall(_G.ChamsApply) end
end

_G.ChamsDisable = function()
    pcall(_DyeClearEnemies)
end

_VEH_CLASSES = {
    "STExtraVehicleBase",
    "ASTExtraVehicleBase",
    "STExtraVehicle",
    "ASTExtraVehicle",
    "VehicleBase",
    "STExtraSimpleVehicle",
    "BattleVehicle",
}

_vehCache = { time = 0, list = {} }
VEH_CACHE_TTL = 0.05

_G.GetAllVehicles = function()
    local t = os.clock()
    if (t - (_vehCache.time or 0)) < VEH_CACHE_TTL then
        return _vehCache.list
    end

    local result, seen = {}, {}
    for _, cn in ipairs(_VEH_CLASSES) do
        local cls = nil
        pcall(function() cls = import(cn) end)
        if cls then
            local Actors = nil
            pcall(function() Actors = Game:GetActorsByClass(cls) end)
            if Actors then
                local count = 0
                pcall(function() count = Actors:Num() or 0 end)
                for i = 0, count - 1 do
                    local a = nil
                    pcall(function() a = Actors:Get(i) end)
                    if slua.isValid(a) and not seen[a] then
                        seen[a] = true
                        result[#result + 1] = a
                    end
                end
            end
        end
    end

    _vehCache.time = os.clock()
    _vehCache.list = result
    return result
end

_VehMeshes = function(veh)
    local meshes, seen = {}, {}
    local function add(m)
        if slua.isValid(m) and not seen[m] then
            seen[m] = true
            meshes[#meshes + 1] = m
        end
    end
    pcall(function() add(veh.Mesh) end)
    pcall(function() add(veh:GetMesh()) end)
    pcall(function()
        local cls = import("StaticMeshComponent")
        local comps = veh:GetComponentsByClass(cls)
        if comps then for _, v in pairs(comps) do add(v) end end
    end)
    pcall(function()
        local cls = import("SkeletalMeshComponent")
        local comps = veh:GetComponentsByClass(cls)
        if comps then for _, v in pairs(comps) do add(v) end end
    end)
    return meshes
end

_G.VehColorApply = function()
    if not _G.DJTEAM.VehColor then return end
    pcall(function()
        _DyeSetupConsole()
        local entry = _G.ChamsColors[_G.DJTEAM.VehColorIndex] or _G.ChamsColors[1]
        local visCol = entry and entry.Color or C.chams
        local occCol = _G.DJTEAM.VehColorOpposite and ((entry and entry.Opposite) or C.opp_fallback) or visCol
        for _, v in ipairs(_G.GetAllVehicles()) do
            for _, m in ipairs(_VehMeshes(v)) do
                _DyeApplyMesh(m, visCol, occCol)
            end
        end
    end)
end

_G.VehColorDisable = function()
    pcall(function()
        for _, v in ipairs(_G.GetAllVehicles()) do
            for _, m in ipairs(_VehMeshes(v)) do
                _DyeClearMesh(m)
            end
        end
    end)
end

_PICKUP_CLASSES = {
    "PickUpWrapperActor",
    "STPickupWrapperActor",
    "STExtraPickUpWrapperActor",
    "PickupWrapperActor",
}

_itemDyeCache = {}

_PickupMeshes = function(a)
    local meshes, seen = {}, {}
    local function add(m)
        if slua.isValid(m) and not seen[m] then
            seen[m] = true
            meshes[#meshes + 1] = m
        end
    end
    pcall(function() add(a.Mesh) end)
    pcall(function() add(a.StaticMeshComponent) end)
    pcall(function() add(a.SkeletalMeshComponent) end)
    pcall(function()
        local cls = import("StaticMeshComponent")
        local comps = a:GetComponentsByClass(cls)
        if comps then for _, v in pairs(comps) do add(v) end end
    end)
    pcall(function()
        local cls = import("SkeletalMeshComponent")
        local comps = a:GetComponentsByClass(cls)
        if comps then for _, v in pairs(comps) do add(v) end end
    end)
    return meshes
end

_G.GetPickupItemID = function(a)
    if not slua.isValid(a) then return nil end
    local id = nil
    pcall(function() if a.GetItemID then id = a:GetItemID() end end)
    if not id then pcall(function() if a.GetPickupDefineID then id = a:GetPickupDefineID() end end) end
    if not id then pcall(function() if a.GetDefineID then id = a:GetDefineID() end end) end
    if not id then pcall(function() id = a.ItemID end) end
    if not id then pcall(function() id = a.ItemId end) end
    if not id then pcall(function() id = a.DefineID end) end
    if not id then pcall(function() id = a.PickupDefineID end) end
    if not id then pcall(function() id = a.ItemDefineID end) end
    if not id then pcall(function() id = a.PickUpDefineID end) end
    if type(id) == "table" then
        id = id.TypeSpecificID or id.ItemID or id.ID or id.Value
    end
    if id ~= nil then
        id = math.floor(tonumber(id) or 0)
        if id <= 0 then id = nil end
    end
    return id
end

_G.GetAllPickups = function()
    local result, seen = {}, {}
    for _, cn in ipairs(_PICKUP_CLASSES) do
        local cls = nil
        pcall(function() cls = import(cn) end)
        if cls then
            local Actors = nil
            pcall(function() Actors = Game:GetActorsByClass(cls) end)
            if Actors then
                local count = 0
                pcall(function() count = Actors:Num() or 0 end)
                for i = 0, count - 1 do
                    local a = nil
                    pcall(function() a = Actors:Get(i) end)
                    if slua.isValid(a) and not seen[a] then
                        seen[a] = true
                        result[#result + 1] = a
                    end
                end
            end
        end
    end
    return result
end

_G.ItemWallhackApply = function()
    if not _G.DJTEAM.ItemWallhack then return end
    pcall(function()
        _DyeSetupConsole()
        for _, a in ipairs(_G.GetAllPickups()) do
            local id = _G.GetPickupItemID(a)
            local entry = id and ItemDatabase[id]
            if entry then
                local visCol = _ItemGroupColor(entry.group)
                if _itemDyeCache[a] ~= id then
                    _itemDyeCache[a] = id
                    for _, m in ipairs(_PickupMeshes(a)) do
                        _DyeApplyMesh(m, visCol, visCol)
                    end
                end
            end
        end
    end)
end

_G.ItemWallhackOff = function()
    pcall(function()
        for _, a in ipairs(_G.GetAllPickups()) do
            for _, m in ipairs(_PickupMeshes(a)) do
                _DyeClearMesh(m)
            end
        end
    end)
    _itemDyeCache = {}
end

function _G.Anthena(self)
    pcall(function()
        local player = GameplayData.GetPlayerCharacter()
        if not slua.isValid(player) then return end
        if self == player then return end
        if self.TeamID and player.TeamID and self.TeamID == player.TeamID then return end

        local mesh = self.Mesh
        if slua.isValid(mesh) then
            mesh.bHiddenInGame = false
            pcall(function() mesh:SetHiddenInGame(false) end)
        end

        local capsule = self.MeshBoundCapsuleComonent
        if not slua.isValid(capsule) then capsule = self.CapsuleComponent end
        if not slua.isValid(capsule) then return end

        pcall(function() capsule.bHiddenInGame = false end)
        pcall(function() capsule:SetHiddenInGame(false) end)
        pcall(function() capsule:SetCapsuleSize(160, 400, false) end)
        pcall(function() capsule:SetCapsuleRadius(3, false) end)
        pcall(function() capsule:SetCapsuleHalfHeight(900000, false) end)
        pcall(function() capsule:UpdateBounds() end)
        pcall(function() capsule:UpdateOverlaps() end)
        pcall(function() capsule:RecreatePhysicsState() end)
    end)
end

_G.AnthenaOff = function(self)
    pcall(function()
        local mesh = self.Mesh
        if slua.isValid(mesh) then
            mesh.bHiddenInGame = false
            pcall(function() mesh:SetHiddenInGame(false) end)
        end

        local capsule = self.MeshBoundCapsuleComonent
        if not slua.isValid(capsule) then capsule = self.CapsuleComponent end
        if not slua.isValid(capsule) then return end

        pcall(function() capsule:SetCapsuleRadius(40, false) end)
        pcall(function() capsule:SetCapsuleHalfHeight(90, false) end)
        pcall(function() capsule.bHiddenInGame = true end)
        pcall(function() capsule:SetHiddenInGame(true) end)
        pcall(function() capsule:UpdateBounds() end)
        pcall(function() capsule:UpdateOverlaps() end)
        pcall(function() capsule:RecreatePhysicsState() end)
    end)
end

_G.LessRecoil = function()
    pcall(function()
        local player = GameplayData.GetPlayerCharacter()
        if not slua.isValid(player) then return end
        local weaponManager = player.WeaponManagerComponent
        if not weaponManager then return end
        local currentWeapon = weaponManager.CurrentWeaponReplicated
        if not currentWeapon then return end
        local shootComp = currentWeapon.ShootWeaponEntityComp
        if not shootComp then return end
        shootComp.RecoilKickADS = 0
        if shootComp.RecoilInfo then
            shootComp.RecoilInfo.RecoilValueClimb = 0.3
            shootComp.RecoilInfo.RecoilValueFail = 0.3
            shootComp.RecoilInfo.VerticalRecoilVariation = 0.3
            shootComp.RecoilInfo.RecoilSpeedVertical = 0.3
            shootComp.RecoilInfo.VerticalRecoilMin = 0.3
            shootComp.RecoilInfo.VerticalRecoilMax = 3
            shootComp.RecoilInfo.VerticalRecoveryModifier = 0.3
            shootComp.RecoilInfo.RecovertySpeedVertical = 0.3
            shootComp.RecoilInfo.VerticalRecoveryClamp = 0.3
            shootComp.RecoilInfo.VerticalRecoveryMax = 3
            shootComp.RecoilInfo.LeftMax = 0.03
            shootComp.RecoilInfo.RightMax = 0.03
            shootComp.RecoilInfo.HorizontalTendency = 0
            shootComp.RecoilInfo.RecoilHorizontalMinScalar = 0
            shootComp.RecoilInfo.RecoilSpeedHorizontal = 0.3
            shootComp.RecoilInfo.RecoilModifierStand = 0.3
            shootComp.RecoilInfo.RecoilModifierCrouch = 0.3
            shootComp.RecoilInfo.RecoilModifierProne = 0.3
        end
    end)
end

_G.NoSpreadBullet = function()
    pcall(function()
        local player = GameplayData.GetPlayerCharacter()
        if not slua.isValid(player) then return end
        local weaponManager = player.WeaponManagerComponent
        if not weaponManager then return end
        local currentWeapon = weaponManager.CurrentWeaponReplicated
        if not currentWeapon then return end
        local shootComp = currentWeapon.ShootWeaponEntityComp
        if not shootComp then return end
        shootComp.GameDeviationAccuracy = 0
    end)
end

_G.ApplyAutoAimHead = function()
    local player = GameplayData.GetPlayerCharacter()
    if not player or not player.AutoAimComp then return end
    player.AutoAimComp.Bones = { "Head", "Head", "Head" }
end

_G.ApplyAutoAimNeck = function()
    local player = GameplayData.GetPlayerCharacter()
    if not player or not player.AutoAimComp then return end
    player.AutoAimComp.Bones = { "neck_01", "neck_01", "neck_01" }
end

_G.ApplyAutoAimChest = function()
    local player = GameplayData.GetPlayerCharacter()
    if not player or not player.AutoAimComp then return end
    player.AutoAimComp.Bones = { "pelvis", "pelvis", "pelvis" }
end

_G.LowAimBot = function()
    pcall(function()
        local player = GameplayData.GetPlayerCharacter()
        if not slua.isValid(player) then return end
        local wm = player.WeaponManagerComponent
        local cw = wm and wm.CurrentWeaponReplicated
        if not cw then return end
        local sc = cw.ShootWeaponEntityComp
        if not sc or not sc.AutoAimingConfig then return end
        local aa = sc.AutoAimingConfig
        aa.OuterRange.Speed = 4
        aa.InnerRange.Speed = 4
        aa.OuterRange.SpeedRate = 2
        aa.InnerRange.SpeedRate = 2
        aa.OuterRange.CenterSpeedRate = 1
        aa.InnerRange.CenterSpeedRate = 1
        aa.OuterRange.RangeRate = 2
        aa.InnerRange.RangeRate = 2
        aa.OuterRange.RangeRateSight = 2
        aa.InnerRange.RangeRateSight = 2
        aa.OuterRange.SpeedRateSight = 2
        aa.InnerRange.SpeedRateSight = 2
        aa.OuterRange.CrouchRate = 1
        aa.InnerRange.CrouchRate = 1
        aa.OuterRange.ProneRate = 0.8
        aa.InnerRange.ProneRate = 0.8
        aa.OuterRange.DyingRate = 0
        aa.InnerRange.DyingRate = 0
    end)
end

_G.MediumAimBot = function()
    pcall(function()
        local player = GameplayData.GetPlayerCharacter()
        if not slua.isValid(player) then return end
        local wm = player.WeaponManagerComponent
        local cw = wm and wm.CurrentWeaponReplicated
        if not cw then return end
        local sc = cw.ShootWeaponEntityComp
        if not sc or not sc.AutoAimingConfig then return end
        local aa = sc.AutoAimingConfig
        aa.OuterRange.Speed = 5
        aa.InnerRange.Speed = 5
        aa.OuterRange.SpeedRate = 3
        aa.InnerRange.SpeedRate = 3
        aa.OuterRange.CenterSpeedRate = 3
        aa.InnerRange.CenterSpeedRate = 3
        aa.OuterRange.RangeRate = 3
        aa.InnerRange.RangeRate = 3
        aa.OuterRange.RangeRateSight = 3
        aa.InnerRange.RangeRateSight = 3
        aa.OuterRange.SpeedRateSight = 3
        aa.InnerRange.SpeedRateSight = 3
        aa.OuterRange.CrouchRate = 2
        aa.InnerRange.CrouchRate = 2
        aa.OuterRange.ProneRate = 2
        aa.InnerRange.ProneRate = 2
        aa.OuterRange.DyingRate = 0
        aa.InnerRange.DyingRate = 0
    end)
end

_G.HardAimBot = function()
    pcall(function()
        local player = GameplayData.GetPlayerCharacter()
        if not slua.isValid(player) then return end
        local wm = player.WeaponManagerComponent
        local cw = wm and wm.CurrentWeaponReplicated
        if not cw then return end
        local sc = cw.ShootWeaponEntityComp
        if not sc or not sc.AutoAimingConfig then return end
        local aa = sc.AutoAimingConfig
        aa.OuterRange.Speed = 7
        aa.InnerRange.Speed = 7
        aa.OuterRange.SpeedRate = 4
        aa.InnerRange.SpeedRate = 4
        aa.OuterRange.CenterSpeedRate = 7
        aa.InnerRange.CenterSpeedRate = 7
        aa.OuterRange.RangeRate = 4
        aa.InnerRange.RangeRate = 4
        aa.OuterRange.RangeRateSight = 4
        aa.InnerRange.RangeRateSight = 4
        aa.OuterRange.SpeedRateSight = 4
        aa.InnerRange.SpeedRateSight = 4
        aa.OuterRange.CrouchRate = 4
        aa.InnerRange.CrouchRate = 4
        aa.OuterRange.ProneRate = 4
        aa.InnerRange.ProneRate = 4
        aa.OuterRange.DyingRate = 0
        aa.InnerRange.DyingRate = 0
    end)
end

_G.ExtremeAimBot = function()
    pcall(function()
        local player = GameplayData.GetPlayerCharacter()
        if not slua.isValid(player) then return end
        local wm = player.WeaponManagerComponent
        local cw = wm and wm.CurrentWeaponReplicated
        if not cw then return end
        local sc = cw.ShootWeaponEntityComp
        if not sc then return end
        local aa = sc.AutoAimingConfig or sc.AimingConfig
        if not aa then return end
        aa.OuterRange.Speed = 15
        aa.InnerRange.Speed = 15
        aa.OuterRange.SpeedRate = 7
        aa.InnerRange.SpeedRate = 7
        aa.OuterRange.CenterSpeedRate = 10
        aa.InnerRange.CenterSpeedRate = 10
        aa.OuterRange.RangeRate = 7
        aa.InnerRange.RangeRate = 7
        aa.OuterRange.RangeRateSight = 7
        aa.InnerRange.RangeRateSight = 7
        aa.OuterRange.SpeedRateSight = 7
        aa.InnerRange.SpeedRateSight = 7
        aa.OuterRange.CrouchRate = 7
        aa.InnerRange.CrouchRate = 7
        aa.OuterRange.ProneRate = 7
        aa.InnerRange.ProneRate = 7
        aa.OuterRange.DyingRate = 0
        aa.InnerRange.DyingRate = 0
    end)
end

_G.AimBot = function()
    local mode = _G.DJTEAM.AimBotMode or 1
    if mode == 1 then pcall(_G.LowAimBot)
    elseif mode == 2 then pcall(_G.MediumAimBot)
    elseif mode == 3 then pcall(_G.HardAimBot)
    elseif mode == 4 then pcall(_G.ExtremeAimBot) end
end

_G.AutoHeadLockApply = function()
    pcall(function()
        local player = GameplayData.GetPlayerCharacter()
        if not slua.isValid(player) then return end
        local c = player.AutoAimComp
        if not c then return end
        pcall(function() c.Bones = { "Head", "Head", "Head" } end)
        local f = {
            LastSelectAimEnemyTime = 9999.0, LastFindAimEnemyTime = 9999.0,
            AIM_CD_WHEN_OPERATE_CAMERA_WHEN_JUMP = 9999.0, AIM_HOLD_WHEN_OPEN_FIRE = 9999.0,
            DEFAULT_CD_TIME = 0.0, SCOPE_AUTO_AIM_TIME = 0.0, OPEN_COLLISION_TIME = 0.0,
            AIM_CROSSHAIR_CHECK_DELTA = 9999.0, LOCK_TARGET_TOLERANCE = 9999.0,
            RANGE_SCALE = 9999.0, RANGE_SCALE_MAX = 9999.0,
            AC_AIM_CD_WHEN_OPERATE_CAMERA_WHEN_JUMP = 9999.0,
            AC_AIM_HOLD_WHEN_OPEN_FIRE = 9999.0, AC_DEFAULT_CD_TIME = 0.0,
            AC_SCOPE_AUTO_AIM_TIME = 0.0, AC_RANGE_SCALE = 9999.0, AC_RANGE_SCALE_MAX = 9999.0,
            AC_AutoAimBreakThroughRatio = 9999.0, TargetScreenWidth = 9999.0,
            AutoAimSensitiveScreenRatio = 9999.0, AutoAimSensitiveAngle = 9999.0,
            AutoAimBreakThroughAngle = 9999.0, AutoAimBreakThroughRatio = 9999.0,
            AutoAimBreakThroughStart = 0.0, AutoAimBreakThroughSensitiveScale = 9999.0,
        }
        for k, v in pairs(f) do pcall(function() c[k] = v end) end
        pcall(function() c.bEnableAimSensitiveOnlyInGunADS = false end)
        pcall(function() c.bShowDebug = false end)
        pcall(function() c.bEquipWeapon = true end)
    end)
end

_G.NAIM_BY       = { "FOV", "DISTANCE" }
_G.NAIM_TARGETS  = { "CHEST", "HEAD" }
_G.NAIM_TRIGGERS = { "SHOOTING", "NONE", "SCOPING", "BOTH", "ANY" }

_G.NAIM_BONES = {
    HEAD  = { "head", "Head", "head_socket", "neck_01" },
    CHEST = { "spine_03", "spine_02", "upperarm_l", "pelvis" },
}

_G.NAIM_LOCK = { actor = nil, at = 0 }

_G.NAimLockReset = function()
    _G.NAIM_LOCK.actor = nil
    _G.NAIM_LOCK.at = 0
end

_G.NAimBoneList = function()
    if (tonumber(_G.DJTEAM.NAimTarget) or 2) == 2 then return _G.NAIM_BONES.HEAD end
    return _G.NAIM_BONES.CHEST
end

NewVec = function(x, y, z)
    local FV = import("Vector") or import("/Script/CoreUObject.Vector")
    if FV then
        local ok, v = pcall(FV, x, y, z)
        if ok and v then return v end
    end
    return { X = x, Y = y, Z = z }
end

FRotator = import("Rotator") or import("/Script/CoreUObject.Rotator")

_G.NAimBoneOf = function(actor)
    if not slua.isValid(actor) then return nil end
    local list = _G.NAimBoneList()

    local PM = _G.PlayerMapMarker
    if PM and PM.GetBoneLocationWithFallback then
        for _, bn in ipairs(list) do
            local ok, loc = pcall(PM.GetBoneLocationWithFallback, actor, bn)
            if ok and loc and loc.X and (loc.X ~= 0 or loc.Y ~= 0 or loc.Z ~= 0) then
                return NewVec(loc.X, loc.Y, loc.Z)
            end
        end
    end

    local mesh = actor.Mesh
    if not slua.isValid(mesh) then return nil end
    for _, bn in ipairs(list) do
        local loc = nil
        pcall(function() loc = mesh:GetSocketLocation(bn) end)
        if not loc then pcall(function() loc = mesh:GetBoneLocation(bn) end) end
        if loc and loc.X and (loc.X ~= 0 or loc.Y ~= 0 or loc.Z ~= 0) then
            return NewVec(loc.X, loc.Y, loc.Z)
        end
    end
    return nil
end

_G.NAimVisible = function(pc, camManager, actor, camLoc)
    if not slua.isValid(pc) or not slua.isValid(actor) then return false end
    if camLoc then
        local ok, res = pcall(function() return pc:LineOfSightTo(actor, camLoc, true) end)
        if ok and res ~= nil then return (res == true or res == 1) end
    end
    if slua.isValid(camManager) then
        local ok, res = pcall(function() return camManager:LineOfSightTo(actor, camLoc, true) end)
        if ok and res ~= nil then return (res == true or res == 1) end
        local ok2, res2 = pcall(function() return camManager:LineOfSightTo(actor) end)
        if ok2 and res2 ~= nil then return (res2 == true or res2 == 1) end
    end
    return true
end

_G.NAimApplyRot = function(pc, player, pitch, yaw)
    local rot = nil
    if FRotator then
        local ok, r = pcall(FRotator, pitch, yaw, 0)
        if ok and r then rot = r end
    end
    if not rot then rot = { Pitch = pitch, Yaw = yaw, Roll = 0 } end

    local tries = {
        function() pc:SetControlRotation(rot) end,
        function() pc:SetControlRotation(rot, "NAim") end,
        function() pc:SetControlRotation(pitch, yaw, 0) end,
        function() player:SetControlRotation(rot) end,
        function() pc.ClientSetRotation(rot) end,
    }
    for _, fn in ipairs(tries) do
        if pcall(fn) then return true end
    end
    return false
end

_NAIM_FOV = { rings = {}, canvas = nil, at = 0, key = nil }

_NAIM_FOV_LAYERS = {
    { t = 3.6, a = 0.06, d = 2.6 },
    { t = 2.6, a = 0.13, d = 1.7 },
    { t = 1.8, a = 0.26, d = 0.9 },
    { t = 1.2, a = 1.00, d = 0.0 },
}
_NAIM_FOV_SEGS = 40

_NAIM_COL_LOCK   = FLinearColor(0.25, 1.00, 0.45, 1.0)
_NAIM_COL_UNLOCK = FLinearColor(1.00, 0.22, 0.22, 1.0)

_G.NAimClearFOV = function()
    for _, ring in pairs(_NAIM_FOV.rings) do
        for _, w in ipairs(ring) do
            if w and w.w and slua.isValid(w.w) then
                pcall(function() w.w:RemoveFromParent() end)
            end
        end
    end
    _NAIM_FOV.rings = {}
    _NAIM_FOV.canvas = nil
    _NAIM_FOV.at = 0
    _NAIM_FOV.key = nil
end

_NAimFovBuildRing = function(canvas, li, N)
    local ring = {}
    for i = 1, N do
        local b, slot = nil, nil
        pcall(function()
            b = CGame:NewObjectFromPath("/Script/UMG.Border", canvas)
            if b and slua.isValid(b) then
                b:SetWidgetVisibility(UEnums.ESlateVisibility.SelfHitTestInvisible)
                b:SetRenderTransformPivot(FVector2D(0.0, 0.5))
                slot = canvas:AddChildToCanvas(b)
                if slot then
                    slot:SetAutoSize(false)
                    slot:SetAlignment(FVector2D(0.0, 0.5))
                    slot:SetZOrder(944)
                end
            end
        end)
        if b and slot then
            local ang = (i / N) * math.pi * 2
            pcall(function() b:SetRenderAngle(math.deg(ang) + 90.0) end)
            ring[i] = { w = b, s = slot }
        end
    end
    _NAIM_FOV.rings[li] = ring
    return ring
end

_G.NAimDrawFOV = function(vp)
    if not _G.DJTEAM.NAimEnable or not _G.DJTEAM.NAimShowFOV then
        if next(_NAIM_FOV.rings) then pcall(_G.NAimClearFOV) end
        return
    end

    local now = 0
    pcall(function() now = os.clock() end)
    if (now - (_NAIM_FOV.at or 0)) < 0.05 then return end
    _NAIM_FOV.at = now

    local canvas = GetCanvas()
    if not canvas then
        if next(_NAIM_FOV.rings) then pcall(_G.NAimClearFOV) end
        return
    end

    if _NAIM_FOV.canvas ~= canvas then
        pcall(_G.NAimClearFOV)
        _NAIM_FOV.canvas = canvas
    end

    pcall(function() if _G.ESP_EnsureTransform then _G.ESP_EnsureTransform(canvas) end end)

    local sx, sy, ox, oy = 1, 1, 0, 0
    if _G.ESP_GetCT then
        local ok, a, b, c, d = pcall(_G.ESP_GetCT)
        if ok and a then sx, sy, ox, oy = a, b, c, d end
    end
    if not sx or sx <= 0 then sx = 1 end
    if not sy or sy <= 0 then sy = 1 end

    local ccx = math.floor((vp.X * 0.5) * sx + ox)
    local ccy = math.floor((vp.Y * 0.5) * sy + oy)
    local rad = math.floor((tonumber(_G.DJTEAM.NAimLine) or 120) * sx)
    if rad < 8 then rad = 8 end

    local locked = false
    if _G.NAIM_LOCK.actor then
        local okv, still = pcall(slua.isValid, _G.NAIM_LOCK.actor)
        locked = (okv and still) and true or false
    end

    local key = (locked and "L" or "A") .. ":" .. rad .. ":" .. ccx .. ":" .. ccy

    local layers = _NAIM_FOV_LAYERS
    local N = _NAIM_FOV_SEGS

    local rebuild = (key ~= _NAIM_FOV.key)
    if not rebuild then
        for li = 1, #layers do
            local ring = _NAIM_FOV.rings[li]
            if not ring or not ring[1] or not slua.isValid(ring[1].w) then
                rebuild = true
                break
            end
        end
    end
    if not rebuild then return end

    _NAIM_FOV.key = key

    local col = locked and _NAIM_COL_LOCK or _NAIM_COL_UNLOCK
    local cr, cg, cb = col.R or 0, col.G or 0, col.B or 0

    for li = 1, #layers do
        local L = layers[li]
        local ring = _NAIM_FOV.rings[li]
        if not ring or not ring[1] or not slua.isValid(ring[1].w) then
            ring = _NAimFovBuildRing(canvas, li, N)
        end
        local r = rad + L.d
        local chord = (2 * math.pi * r / N) * 1.32
        local wcol = FLinearColor(cr, cg, cb, L.a)
        for i = 1, N do
            local seg = ring[i]
            if seg and seg.w and seg.s then
                local ang = (i / N) * math.pi * 2
                seg.s:SetPosition(FVector2D(ccx + math.cos(ang) * r, ccy + math.sin(ang) * r))
                seg.s:SetSize(FVector2D(chord, L.t))
                seg.w:SetBrushColor(wcol)
            end
        end
    end
end

_G.NAimTick = function()
    if not _G.DJTEAM.NAimEnable then return end
    pcall(function()
        local player = GameplayData.GetPlayerCharacter()
        if not slua.isValid(player) then return end
        local pc = player:GetPlayerControllerSafety()
        if not slua.isValid(pc) then return end

        local ui_util = require("client.common.ui_util")
        local vp = ui_util and ui_util.GetViewportSize()
        if not vp then return end
        local cx, cy = vp.X * 0.5, vp.Y * 0.5

        pcall(_G.NAimDrawFOV, vp)

        local firing = player.bIsWeaponFiring and true or false
        local ads    = player.bIsGunADS and true or false
        local trig   = tonumber(_G.DJTEAM.NAimTrigger) or 1
        local okTrig
        if trig == 1 then okTrig = firing
        elseif trig == 2 then okTrig = true
        elseif trig == 3 then okTrig = ads
        elseif trig == 4 then okTrig = firing and ads
        else okTrig = firing or ads end
        if not okTrig then
            _G.NAimLockReset()
            return
        end

        local UGS = import("GameplayStatics")
        if not UGS then return end
        local camManager = UGS.GetPlayerCameraManager(pc, 0)
        if not camManager or not slua.isValid(camManager) then return end
        local camLoc = camManager:GetCameraLocation()
        if not camLoc then return end

        local ctrlRot = pc:GetControlRotation()
        if not ctrlRot then return end
        local camRot = camManager:GetCameraRotation()

        local maxDist = tonumber(_G.DJTEAM.NAimRange) or 100
        if maxDist < 5 then maxDist = 5 end
        local radius = tonumber(_G.DJTEAM.NAimLine) or 120
        if radius < 10 then radius = 10 end
        local useFOV   = (tonumber(_G.DJTEAM.NAimBy) or 1) == 1
        local useLimit = _G.DJTEAM.NAimRadius ~= false
        local wantVis  = _G.DJTEAM.NAimVis and true or false

        local enemies = _G.GetEnemyTargetsFromActors(maxDist * 100 + 3000)
        if not enemies or #enemies == 0 then return end

        local function Evaluate(e)
            if not slua.isValid(e) then return nil end
            local d = 0
            pcall(function() d = player:GetDistanceTo(e) / 100 end)
            if d <= 0 or d > maxDist then return nil end
            if e.bDead then return nil end

            if _G.DJTEAM.NAimIgnoreKnocked then
                local knocked = false
                if e.bIsGroggy ~= nil then knocked = (e.bIsGroggy == true) end
                if not knocked and e.bGroggy ~= nil then knocked = (e.bGroggy == true) end
                if not knocked then
                    local gs = tonumber(e.GroggyState)
                    if gs and gs > 0 then knocked = true end
                end
                if not knocked then
                    local hp = tonumber(e.Health)
                    if hp and hp <= 0 then knocked = true end
                end
                if knocked then return nil end
            end

            if _G.DJTEAM.NAimIgnoreBot and e.bEnsure then return nil end

            local pos = _G.NAimBoneOf(e)
            if not pos then return nil end

            local metric
            if useFOV then
                local sv = FVector2D()
                local ok = false
                pcall(function()
                    local r = pc:ProjectWorldLocationToScreen(pos, sv, true)
                    if r == true or r == 1 then ok = true end
                end)
                if not ok then return nil end
                if sv.X <= 0 or sv.Y <= 0 then return nil end
                local dx, dy = sv.X - cx, sv.Y - cy
                local dd = math.sqrt(dx * dx + dy * dy)
                if useLimit and dd > radius then return nil end
                metric = dd
            else
                metric = d
            end

            if wantVis and not _G.NAimVisible(pc, camManager, e, camLoc) then return nil end
            return pos, metric, d
        end

        local best, bestPos, bestD = nil, nil, nil
        local lockAge = 99
        pcall(function() lockAge = os.clock() - (_G.NAIM_LOCK.at or 0) end)

        if _G.NAIM_LOCK.actor and lockAge < 0.6 then
            local pos = Evaluate(_G.NAIM_LOCK.actor)
            if pos then
                best, bestPos = _G.NAIM_LOCK.actor, pos
                pcall(function() bestD = player:GetDistanceTo(best) / 100 end)
            end
        end

        if not best then
            local bestMetric = math.huge
            for _, e in ipairs(enemies) do
                local pos, metric, d = Evaluate(e)
                if pos and metric and metric < bestMetric then
                    bestMetric, best, bestPos, bestD = metric, e, pos, d
                end
            end
        end

        if not best or not bestPos then
            _G.NAimLockReset()
            return
        end

        _G.NAIM_LOCK.actor = best
        _G.NAIM_LOCK.at = os.clock()

        local tp = _G.NAimBoneOf(best) or bestPos

        if _G.DJTEAM.NAimRecoil and firing and bestD and bestD > 0 then
            tp = NewVec(tp.X, tp.Y, tp.Z - bestD * 1.5)
        end

        local vel = nil
        pcall(function() vel = best:GetVelocity() end)
        if vel and vel.X then
            local dx, dy, dz = tp.X - camLoc.X, tp.Y - camLoc.Y, tp.Z - camLoc.Z
            local dist = math.sqrt(dx * dx + dy * dy + dz * dz)
            if dist > 1 then
                local t = dist / 80000.0
                tp = NewVec(tp.X + vel.X * t, tp.Y + vel.Y * t, tp.Z + vel.Z * t)
            end
        end

        local KM = import("KismetMathLibrary")
        if not KM then return end
        local desired = KM.FindLookAtRotation(camLoc, tp)
        if not desired then return end

        local targetPitch, targetYaw = desired.Pitch, desired.Yaw

        if camRot then
            local pMod = camRot.Pitch - ctrlRot.Pitch
            local yMod = ((camRot.Yaw - ctrlRot.Yaw + 180) % 360) - 180
            targetPitch = desired.Pitch - pMod
            targetYaw   = desired.Yaw   - yMod
        end

        local dyaw   = ((targetYaw - ctrlRot.Yaw + 180) % 360) - 180
        local dpitch = targetPitch - ctrlRot.Pitch

        local smooth = tonumber(_G.DJTEAM.NAimSmooth) or 3
        if smooth < 1 then smooth = 1 end
        local alpha = 1.0 / smooth
        if alpha > 1 then alpha = 1 end
        if alpha < 0.05 then alpha = 0.05 end

        _G.NAimApplyRot(pc, player,
            ctrlRot.Pitch + dpitch * alpha,
            ctrlRot.Yaw   + dyaw   * alpha)
    end)
end

_G.GALAXY_BOOST_CMDS = {
    { "r.ShadowQuality", "0" },
    { "r.MobileMSAA", "0" },
    { "r.MSAACount", "0" },
    { "r.MobileHDR", "0" },
    { "r.VolumetricFog", "0" },
    { "r.DetailMode", "1" },
    { "r.ViewDistanceScale", "0.7" },
    { "r.MaterialQualityLevel", "0" },
    { "r.Streaming.MipBias", "1" },
}
_G.GALAXY_RESET_CMDS = {
    { "r.ShadowQuality", "3" },
    { "r.MobileMSAA", "1" },
    { "r.MSAACount", "4" },
    { "r.MobileHDR", "1" },
    { "r.VolumetricFog", "1" },
    { "r.DetailMode", "2" },
    { "r.ViewDistanceScale", "1" },
    { "r.MaterialQualityLevel", "1" },
    { "r.Streaming.MipBias", "0" },
}

_G.GalaxyBoostApply = function()
    pcall(function() SetFPS("120") end)
    pcall(function()
        local gi = require("client.slua.logic.setting.logic_setting_graphics").GetGameInstance()
        if not gi or not gi.ExecuteCMD then return end
        for _, c in ipairs(_G.GALAXY_BOOST_CMDS) do
            pcall(function() gi:ExecuteCMD(c[1], c[2]) end)
        end
    end)
end

_G.GalaxyBoostOff = function()
    pcall(function() SetFPS("60") end)
    pcall(function()
        local gi = require("client.slua.logic.setting.logic_setting_graphics").GetGameInstance()
        if not gi or not gi.ExecuteCMD then return end
        for _, c in ipairs(_G.GALAXY_RESET_CMDS) do
            pcall(function() gi:ExecuteCMD(c[1], c[2]) end)
        end
    end)
end

_G.DisableGrass = function()
    local gi = require("client.slua.logic.setting.logic_setting_graphics").GetGameInstance()
    if not gi then return end
    if _G.LexusConfig.DisableGrass then
        gi:ExecuteCMD("grass.heightScale", "0")
    else
        gi:ExecuteCMD("grass.heightScale", "1")
    end
end

_G.BlackSky = function()
    local gi = require("client.slua.logic.setting.logic_setting_graphics").GetGameInstance()
    if not gi then return end
    if _G.LexusConfig.BlackSky then
        gi:ExecuteCMD("r.CylinderMaxDrawHeight", "9999")
    else
        gi:ExecuteCMD("r.CylinderMaxDrawHeight", "0")
    end
end

_G.NoTree = function()
    local gi = require("client.slua.logic.setting.logic_setting_graphics").GetGameInstance()
    if gi then
        gi:ExecuteCMD("foliage.LODDistanceScale", "0")
    end
end

local function nop() return true end
local function retTrue() return true end
local function retFalse() return false end
local function retZero() return 0 end
local function retEmpty() return {} end

featureToggleUI = {}
featureLabels   = {}
sliderRegistry = {}
chamsColorVisuals = {}
chamsColorButtons = {}
chamsColorBorders = {}
vehColorVisuals = {}
vehColorButtons = {}
vehColorBorders = {}
itemGroupVisuals = {}
itemGroupButtons = {}
itemGroupBorders = {}
aimTouchGroupVisuals = {}
aimTouchGroupButtons = {}
aimBotGroupVisuals = {}
aimBotGroupButtons = {}
aimBotModeRefs = {}
aimTargetRefs = {}

textureStyleVisuals = {}
textureStyleButtons = {}
textureStyleBorders = {}

Scroll = { ctx = nil, data = {}, clipEnum = nil }

AddSlider = function(key, visuals, buttons)
    local s = sliderRegistry[key]
    if not s then
        s = { visuals = {}, buttons = {} }
        sliderRegistry[key] = s
    end
    for _, w in ipairs(visuals) do table.insert(s.visuals, w) end
    for _, w in ipairs(buttons) do table.insert(s.buttons, w) end
end

ShowSlider = function(key, show)
    local s = sliderRegistry[key]
    if not s then return end
    local visV = show and UEnums.ESlateVisibility.SelfHitTestInvisible or UEnums.ESlateVisibility.Collapsed
    local visB = show and UEnums.ESlateVisibility.Visible or UEnums.ESlateVisibility.Collapsed
    for _, wdg in ipairs(s.visuals) do
        if wdg and slua.isValid(wdg) then pcall(function() wdg:SetWidgetVisibility(visV) end) end
    end
    for _, wdg in ipairs(s.buttons) do
        if wdg and slua.isValid(wdg) then pcall(function() wdg:SetWidgetVisibility(visB) end) end
    end
end

ApplyIpadFOV = function()
    if _G.DJTEAM.IpadView then
        pcall(function() _G.SetFOV(_G.DJTEAM.IpadViewFOV) end)
    end
end

UpdateChamsColorSelection = function()
    for i, b in ipairs(chamsColorBorders) do
        if b and slua.isValid(b) then
            local sel = (i == _G.DJTEAM.ChamsColorIndex)
            pcall(function() b:SetBrushColor(sel and C.gold_hi or FLinearColor(0, 0, 0, 0)) end)
        end
    end
end

ShowChamsColorPicker = function(show)
    local visV = show and UEnums.ESlateVisibility.SelfHitTestInvisible or UEnums.ESlateVisibility.Collapsed
    local visB = show and UEnums.ESlateVisibility.Visible or UEnums.ESlateVisibility.Collapsed
    for _, wdg in ipairs(chamsColorVisuals) do
        if wdg and slua.isValid(wdg) then pcall(function() wdg:SetWidgetVisibility(visV) end) end
    end
    for _, wdg in ipairs(chamsColorButtons) do
        if wdg and slua.isValid(wdg) then pcall(function() wdg:SetWidgetVisibility(visB) end) end
    end
end

UpdateVehColorSelection = function()
    for i, b in ipairs(vehColorBorders) do
        if b and slua.isValid(b) then
            local sel = (i == _G.DJTEAM.VehColorIndex)
            pcall(function() b:SetBrushColor(sel and C.gold_hi or FLinearColor(0, 0, 0, 0)) end)
        end
    end
end

ShowVehColorPicker = function(show)
    local visV = show and UEnums.ESlateVisibility.SelfHitTestInvisible or UEnums.ESlateVisibility.Collapsed
    local visB = show and UEnums.ESlateVisibility.Visible or UEnums.ESlateVisibility.Collapsed
    for _, wdg in ipairs(vehColorVisuals) do
        if wdg and slua.isValid(wdg) then pcall(function() wdg:SetWidgetVisibility(visV) end) end
    end
    for _, wdg in ipairs(vehColorButtons) do
        if wdg and slua.isValid(wdg) then pcall(function() wdg:SetWidgetVisibility(visB) end) end
    end
end

UpdateItemColorSelection = function()
    for _, g in ipairs(ITEM_GROUPS) do
        local borders = itemGroupBorders[g.key]
        if borders then
            local cur = tonumber(_G.DJTEAM[g.key]) or 1
            for i, b in ipairs(borders) do
                if b and slua.isValid(b) then
                    pcall(function() b:SetBrushColor((i == cur) and C.gold_hi or FLinearColor(0, 0, 0, 0)) end)
                end
            end
        end
    end
end

ShowItemColorPickers = function(show)
    local visV = show and UEnums.ESlateVisibility.SelfHitTestInvisible or UEnums.ESlateVisibility.Collapsed
    local visB = show and UEnums.ESlateVisibility.Visible or UEnums.ESlateVisibility.Collapsed
    for _, g in ipairs(ITEM_GROUPS) do
        local vs = itemGroupVisuals[g.key]
        if vs then
            for _, wdg in ipairs(vs) do
                if wdg and slua.isValid(wdg) then pcall(function() wdg:SetWidgetVisibility(visV) end) end
            end
        end
        local bs = itemGroupButtons[g.key]
        if bs then
            for _, wdg in ipairs(bs) do
                if wdg and slua.isValid(wdg) then pcall(function() wdg:SetWidgetVisibility(visB) end) end
            end
        end
    end
end

ShowAimTouchGroup = function(show)
    local visV = show and UEnums.ESlateVisibility.SelfHitTestInvisible or UEnums.ESlateVisibility.Collapsed
    local visB = show and UEnums.ESlateVisibility.Visible or UEnums.ESlateVisibility.Collapsed
    for _, wdg in ipairs(aimTouchGroupVisuals) do
        if wdg and slua.isValid(wdg) then pcall(function() wdg:SetWidgetVisibility(visV) end) end
    end
    for _, wdg in ipairs(aimTouchGroupButtons) do
        if wdg and slua.isValid(wdg) then pcall(function() wdg:SetWidgetVisibility(visB) end) end
    end
end

ShowAimBotGroup = function(show)
    local visV = show and UEnums.ESlateVisibility.SelfHitTestInvisible or UEnums.ESlateVisibility.Collapsed
    local visB = show and UEnums.ESlateVisibility.Visible or UEnums.ESlateVisibility.Collapsed
    for _, wdg in ipairs(aimBotGroupVisuals) do
        if wdg and slua.isValid(wdg) then pcall(function() wdg:SetWidgetVisibility(visV) end) end
    end
    for _, wdg in ipairs(aimBotGroupButtons) do
        if wdg and slua.isValid(wdg) then pcall(function() wdg:SetWidgetVisibility(visB) end) end
    end
end

UpdateAimBotModeSelection = function()
    for i, r in ipairs(aimBotModeRefs) do
        if r and slua.isValid(r) then
            pcall(function() r:SetBrushColor((i == _G.DJTEAM.AimBotMode) and C.gold or C.navy4) end)
        end
    end
end

UpdateTextureStyleSelection = function()
    for i, b in ipairs(textureStyleBorders) do
        if b and slua.isValid(b) then
            pcall(function() b:SetBrushColor((i == _G.DJTEAM.TextureStyleIndex) and C.gold_hi or FLinearColor(0, 0, 0, 0)) end)
        end
    end
end

ShowTextureStylePicker = function(show)
    local visV = show and UEnums.ESlateVisibility.SelfHitTestInvisible or UEnums.ESlateVisibility.Collapsed
    local visB = show and UEnums.ESlateVisibility.Visible or UEnums.ESlateVisibility.Collapsed
    for _, wdg in ipairs(textureStyleVisuals) do
        if wdg and slua.isValid(wdg) then pcall(function() wdg:SetWidgetVisibility(visV) end) end
    end
    for _, wdg in ipairs(textureStyleButtons) do
        if wdg and slua.isValid(wdg) then pcall(function() wdg:SetWidgetVisibility(visB) end) end
    end
end

FEATURE_HANDLERS = {
    IpadView = {
        enable  = function() _G.SetFOV(_G.DJTEAM.IpadViewFOV) end,
        disable = function() _G.SetFOV(90) end,
    },
    Antena = {
        enable  = function() ApplyAntenaAll() end,
        disable = function() ApplyAntenaOffAll() end,
    },
    LessRecoil = { enable = function() _G.LessRecoil() end, disable = function() end },
    NoSpreadBullet = { enable = function() _G.NoSpreadBullet() end, disable = function() end },
    AutoHeadLock = { enable = function() pcall(_G.AutoHeadLockApply) end, disable = function() end },
    AimBot = {
        enable  = function() pcall(_G.AimBot) end,
        disable = function() end,
    },

    TextureRenderStyle = {
        enable  = function()
            _G.DJTEAM_TexCmdAt = 0
            pcall(_G.TextureStyleApply)
        end,
        disable = function() pcall(_G.TextureStyleOff) end,
    },
    GlowActive = {
        enable  = function()
            _G.DJTEAM_GlowAt = 0
            _G.DJTEAM_GlowQ  = nil
            pcall(_G.GlowActiveApply)
            local q = _G.GlowGetRenderQuality()
            if q then
                _Notice("[JINSHIFORYOU] GLOW: " .. _G.GlowQualityName(q) .. " -> HIGHDEFINITIONPLUS + HDR @120")
            else
                _Notice("[JINSHIFORYOU] GLOW ON: HIGHDEFINITIONPLUS + HDR @120")
            end
        end,
        disable = function() pcall(_G.GlowActiveOff) end,
    },
    GalaxyBoost = {
        enable  = function() pcall(_G.GalaxyBoostApply) end,
        disable = function() pcall(_G.GalaxyBoostOff) end,
    },
    DisableGrass = {
        enable  = function() _G.LexusConfig.DisableGrass = true;  _G.DisableGrass() end,
        disable = function() _G.LexusConfig.DisableGrass = false; _G.DisableGrass() end,
    },
    BlackSky = {
        enable  = function() _G.LexusConfig.BlackSky = true;  _G.BlackSky() end,
        disable = function() _G.LexusConfig.BlackSky = false; _G.BlackSky() end,
    },
    NoTree = {
        enable  = function() _G.LexusConfig.NoTree = true;  _G.NoTree() end,
        disable = function()
            _G.LexusConfig.NoTree = false
            pcall(function()
                local gi = require("client.slua.logic.setting.logic_setting_graphics").GetGameInstance()
                if gi then gi:ExecuteCMD("foliage.LODDistanceScale", "1") end
            end)
        end,
    },

    Chams = {
        enable  = function() pcall(_G.ChamsApply) end,
        disable = function() pcall(_G.ChamsDisable) end,
    },
    ChamsOpposite = {
        enable  = function() pcall(_G.ChamsApply) end,
        disable = function() pcall(_G.ChamsApply) end,
    },
    VehColor = {
        enable  = function() pcall(_G.VehColorApply) end,
        disable = function() pcall(_G.VehColorDisable) end,
    },
    VehColorOpposite = {
        enable  = function() pcall(_G.VehColorApply) end,
        disable = function() pcall(_G.VehColorApply) end,
    },
    ItemWallhack = {
        enable  = function() pcall(_G.ItemWallhackApply) end,
        disable = function() pcall(_G.ItemWallhackOff) end,
    },

    NAimEnable = {
        enable  = function() pcall(_G.NAimLockReset) end,
        disable = function() pcall(_G.NAimClearFOV); pcall(_G.NAimLockReset) end,
    },
    NAimShowFOV = {
        enable  = function() end,
        disable = function() pcall(_G.NAimClearFOV) end,
    },
}

_G.DJTEAM_ResetMatchCaches = function()
    _itemDyeCache = {}
    _enemyCache = {}
    _vehCache = { time = 0, list = {} }
end

ApplyAllEnabled = function()
    if _G.DJTEAM_TrialExpired then return end
    for key, on in pairs(_G.DJTEAM) do
        if on == true then
            local h = FEATURE_HANDLERS[key]
            if h and h.enable then pcall(h.enable) end
        end
    end
end

_lastPawnRef = nil

StartTimers = function()
    pcall(function()
        local pc = slua_GameFrontendHUD and slua_GameFrontendHUD:GetPlayerController()
        if not pc or not IsValid(pc) then return end

        pc:AddGameTimer(0.5, true, function()
            local p = GameplayData.GetPlayerCharacter()
            if p ~= _lastPawnRef then
                _lastPawnRef = p
                pcall(_G.DJTEAM_ResetMatchCaches)
                pcall(ApplyAllEnabled)
            end
        end)

        pc:AddGameTimer(0.01, true, function()
            if _G.DJTEAM.NAimEnable then pcall(_G.NAimTick) end
        end)

        pc:AddGameTimer(0.5, true, function()
            if _G.DJTEAM.Chams then pcall(_G.ChamsApply) end
            if _G.DJTEAM.VehColor then pcall(_G.VehColorApply) end
            if _G.DJTEAM.ItemWallhack then pcall(_G.ItemWallhackApply) end
            if _G.DJTEAM.AutoHeadLock then pcall(_G.AutoHeadLockApply) end
        end)

        pc:AddGameTimer(0.5, true, function()
            if _G.DJTEAM.TextureRenderStyle then pcall(_G.TextureStyleApply) end
            if _G.DJTEAM.GlowActive then pcall(_G.GlowActiveApply) end
        end)

        pc:AddGameTimer(0.5, true, function()
            local t = _G.DJTEAM.AimTarget
            if t == 1 then pcall(_G.ApplyAutoAimHead)
            elseif t == 2 then pcall(_G.ApplyAutoAimNeck)
            elseif t == 3 then pcall(_G.ApplyAutoAimChest) end
        end)

        pc:AddGameTimer(0.5, true, function()
            if _G.DJTEAM.LessRecoil then pcall(_G.LessRecoil) end
            if _G.DJTEAM.NoSpreadBullet then pcall(_G.NoSpreadBullet) end
            if _G.DJTEAM.AimBot then pcall(_G.AimBot) end
        end)

        pc:AddGameTimer(0.5, true, function()
            if _G.DJTEAM.Antena then pcall(ApplyAntenaAll) end
            if _G.DJTEAM.IpadView then pcall(function() _G.SetFOV(_G.DJTEAM.IpadViewFOV) end) end
        end)

        -- Refresh license status and enforce the loader-provided access flag.
        pc:AddGameTimer(1.0, true, function()
            pcall(_TrialLabelUpdate)
        end)

        pc:AddGameTimer(3.0, true, function()
            pcall(_G.DJTEAM_TrialEnforce)
        end)
    end)
end

parentCanvas = nil
menuPanel = nil
allWidgets = {}
isMenuOpen = false
menuBuilt = false

currentTab = "HOME"
tabPanels = {}
tabButtons = {}
tabHighlights = {}
tabIndicators = {}

GetCanvas = function()
    if parentCanvas and Game:IsValid(parentCanvas) then return parentCanvas end
    parentCanvas = nil
    pcall(function()
        local InGameUITools = require("GameLua.Mod.BaseMod.Common.UI.InGameUITools")
        local MainUI = InGameUITools.GetMainControlBaseUI()
        if not MainUI or not Game:IsValid(MainUI) then return end
        if MainUI.CanvasPanel_0 and Game:IsValid(MainUI.CanvasPanel_0) then parentCanvas = MainUI.CanvasPanel_0
        elseif MainUI.CanvasPanel_42 and Game:IsValid(MainUI.CanvasPanel_42) then parentCanvas = MainUI.CanvasPanel_42 end
    end)
    return parentCanvas
end

_CT = { sx = 1, sy = 1, ox = 0, oy = 0, at = -1, canvas = nil }
_CT_Slate = nil
pcall(function() _CT_Slate = import("SlateBlueprintLibrary") or import("/Script/UMG.SlateBlueprintLibrary") end)

_UpdateCT = function(canvas)
    local now = 0
    pcall(function() now = os.clock() end)
    if _CT.canvas == canvas and (now - _CT.at) < 0.5 then return end
    _CT.at = now
    _CT.canvas = canvas

    local ok = false
    if _CT_Slate and _CT_Slate.AbsoluteToLocal then
        pcall(function()
            local geom = canvas:GetCachedGeometry()
            if geom then
                local p0 = _CT_Slate.AbsoluteToLocal(geom, FVector2D(0, 0))
                local p100 = _CT_Slate.AbsoluteToLocal(geom, FVector2D(100, 100))
                if p0 and p100 then
                    _CT.sx = (p100.X - p0.X) / 100
                    _CT.sy = (p100.Y - p0.Y) / 100
                    _CT.ox = p0.X
                    _CT.oy = p0.Y
                    ok = true
                end
            end
        end)
    end

    if not ok then
        pcall(function()
            local geo = canvas:GetCachedGeometry()
            local sz = geo and geo:GetLocalSize()
            local vp = nil
            pcall(function()
                local ui_util = require("client.common.ui_util")
                vp = ui_util and ui_util.GetViewportSize()
            end)
            if sz and vp and vp.X > 0 and vp.Y > 0 and sz.X > 0 then
                _CT.sx = sz.X / vp.X
                _CT.sy = sz.Y / vp.Y
                _CT.ox = 0
                _CT.oy = 0
                ok = true
            end
        end)
    end

    if not ok or not _CT.sx or _CT.sx <= 0 then
        _CT.sx, _CT.sy, _CT.ox, _CT.oy = 1, 1, 0, 0
    end
end

_G.ESP_GetCT = function() return _CT.sx, _CT.sy, _CT.ox, _CT.oy end
_G.ESP_EnsureTransform = function(c) if c then _UpdateCT(c) end end

Layer = function(parent, x, y, w, h, color, z)
    local b = nil
    pcall(function()
        b = CGame:NewObjectFromPath("/Script/UMG.Border", parent)
        if b and slua.isValid(b) then
            b:SetBrushColor(color)
            b:SetWidgetVisibility(UEnums.ESlateVisibility.SelfHitTestInvisible)
            local slot = parent:AddChildToCanvas(b)
            if slot then
                slot:SetAutoSize(false)
                slot:SetPosition(FVector2D(x, y))
                slot:SetSize(FVector2D(w, h))
                slot:SetZOrder(z or 0)
                if Scroll.ctx then Scroll.ctx[#Scroll.ctx + 1] = { slot = slot, x = x, y = y } end
            end
        end
    end)
    table.insert(allWidgets, b)
    return b
end

_Atan2 = function(y, x)
    if math.atan2 then return math.atan2(y, x) end
    return math.atan(y, x)
end

Diamond = function(parent, cx, cy, size, color, z)
    local b = nil
    pcall(function()
        b = CGame:NewObjectFromPath("/Script/UMG.Border", parent)
        if b and slua.isValid(b) then
            b:SetBrushColor(color)
            b:SetWidgetVisibility(UEnums.ESlateVisibility.SelfHitTestInvisible)
            b:SetRenderTransformPivot(FVector2D(0.5, 0.5))
            local slot = parent:AddChildToCanvas(b)
            if slot then
                slot:SetAutoSize(false)
                slot:SetAlignment(FVector2D(0.5, 0.5))
                slot:SetPosition(FVector2D(cx, cy))
                slot:SetSize(FVector2D(size, size))
                slot:SetZOrder(z or 0)
                pcall(function() b:SetRenderAngle(45.0) end)
                if Scroll.ctx then Scroll.ctx[#Scroll.ctx + 1] = { slot = slot, x = cx, y = cy } end
            end
        end
    end)
    table.insert(allWidgets, b)
    return b
end

Seg = function(parent, x1, y1, x2, y2, thick, color, z)
    local b = nil
    pcall(function()
        local dx, dy = x2 - x1, y2 - y1
        local len = math.sqrt(dx * dx + dy * dy)
        if len < 0.5 then return end
        b = CGame:NewObjectFromPath("/Script/UMG.Border", parent)
        if b and slua.isValid(b) then
            b:SetBrushColor(color)
            b:SetWidgetVisibility(UEnums.ESlateVisibility.SelfHitTestInvisible)
            b:SetRenderTransformPivot(FVector2D(0.0, 0.5))
            local slot = parent:AddChildToCanvas(b)
            if slot then
                slot:SetAutoSize(false)
                slot:SetAlignment(FVector2D(0.0, 0.5))
                slot:SetPosition(FVector2D(x1, y1))
                slot:SetSize(FVector2D(len, thick))
                slot:SetZOrder(z or 0)
                pcall(function() b:SetRenderAngle(math.deg(_Atan2(dy, dx))) end)
                if Scroll.ctx then Scroll.ctx[#Scroll.ctx + 1] = { slot = slot, x = x1, y = y1 } end
            end
        end
    end)
    table.insert(allWidgets, b)
    return b
end

FlatPanel = function(parent, x, y, w, h, fill, z, border)
    z = z or 0
    local bc = border or C.gold
    Layer(parent, x, y, w, h, fill or C.navy, z)
    Layer(parent, x, y, w, 1, bc, z + 1)
    Layer(parent, x, y + h - 1, w, 1, bc, z + 1)
    Layer(parent, x, y, 1, h, bc, z + 1)
    Layer(parent, x + w - 1, y, 1, h, bc, z + 1)
end

Corners = function(parent, x, y, w, h, len, thick, color, z)
    Layer(parent, x, y, len, thick, color, z)
    Layer(parent, x, y, thick, len, color, z)
    Layer(parent, x + w - len, y, len, thick, color, z)
    Layer(parent, x + w - thick, y, thick, len, color, z)
    Layer(parent, x, y + h - thick, len, thick, color, z)
    Layer(parent, x, y + h - len, thick, len, color, z)
    Layer(parent, x + w - len, y + h - thick, len, thick, color, z)
    Layer(parent, x + w - thick, y + h - len, thick, len, color, z)
end

ChipRow = function(parent, x, y, w, h, z)
    z = z or 5
    FlatPanel(parent, x, y, w, h, C.navy2, z, C.gold)
    Layer(parent, x + 1, y + 1, 2, h - 2, C.gold_hi, z + 2)
end

GlassPanel = function(parent, x, y, w, h, z, deep)
    z = z or 0
    FlatPanel(parent, x, y, w, h, deep and C.navy3 or C.navy, z, C.gold)
    Layer(parent, x + 1, y + 1, w - 2, 1, C.gold_di, z + 1)
end

Text = function(parent, txt, x, y, size, color, z, alignX, alignY, bold)
    local t = nil
    pcall(function()
        t = CGame:NewObjectFromPath("/Script/UMG.TextBlock", parent)
        if t and slua.isValid(t) then
            t:SetText(txt)
            pcall(function() t:SetShadowOffset(FVector2D(0, 0)) end)
            pcall(function() t:SetShadowColorAndOpacity(FLinearColor(0, 0, 0, 0)) end)
            if FSlateColor then t:SetColorAndOpacity(FSlateColor(color))
            else t:SetColorAndOpacity(color) end
            if t.Font then local f = t.Font f.Size = size t.Font = f end
            if bold then
                pcall(function()
                    if t.Font then local f = t.Font f.TypefaceFontName = "Bold" t.Font = f end
                end)
            end
            t:SetRenderTransformPivot(FVector2D(alignX or 0.5, alignY or 0.5))
            t:SetWidgetVisibility(UEnums.ESlateVisibility.SelfHitTestInvisible)
            local slot = parent:AddChildToCanvas(t)
            if slot then
                slot:SetAutoSize(true)
                slot:SetAlignment(FVector2D(alignX or 0.5, alignY or 0.5))
                slot:SetPosition(FVector2D(x, y))
                slot:SetZOrder(z or 100)
                if Scroll.ctx then Scroll.ctx[#Scroll.ctx + 1] = { slot = slot, x = x, y = y } end
            end
        end
    end)
    table.insert(allWidgets, t)
    return t
end

TextFlat = function(parent, txt, x, y, size, color, z, alignX, alignY)
    local t = nil
    pcall(function()
        t = CGame:NewObjectFromPath("/Script/UMG.TextBlock", parent)
        if t and slua.isValid(t) then
            t:SetText(txt)
            pcall(function() t:SetShadowOffset(FVector2D(0, 0)) end)
            pcall(function() t:SetShadowColorAndOpacity(FLinearColor(0, 0, 0, 0)) end)
            pcall(function() t:SetOutlineSize(0) end)
            pcall(function() t:SetOutlineColor(FLinearColor(0, 0, 0, 0)) end)
            if FSlateColor then t:SetColorAndOpacity(FSlateColor(color))
            else t:SetColorAndOpacity(color) end
            if t.Font then
                local f = t.Font
                f.Size = size
                pcall(function() f.TypefaceFontName = "Regular" end)
                t.Font = f
                pcall(function() t:SetFont(f) end)
            end
            t:SetRenderTransformPivot(FVector2D(alignX or 0.5, alignY or 0.5))
            t:SetWidgetVisibility(UEnums.ESlateVisibility.SelfHitTestInvisible)
            local slot = parent:AddChildToCanvas(t)
            if slot then
                slot:SetAutoSize(true)
                slot:SetAlignment(FVector2D(alignX or 0.5, alignY or 0.5))
                slot:SetPosition(FVector2D(x, y))
                slot:SetZOrder(z or 100)
                if Scroll.ctx then Scroll.ctx[#Scroll.ctx + 1] = { slot = slot, x = x, y = y } end
            end
        end
    end)
    table.insert(allWidgets, t)
    return t
end

NeonText = function(parent, txt, x, y, size, color, z, alignX, alignY, glowColor)
    return Text(parent, txt, x, y, size, color, z, alignX, alignY, true)
end

MakeBtn = function(parent, x, y, w, h, z, onClick)
    local btn = nil
    pcall(function()
        btn = CGame:NewObjectFromPath("/Script/UMG.Button", parent)
        if btn and slua.isValid(btn) then
            pcall(function() btn:SetColorAndOpacity(C.transparent) end)
            pcall(function() btn:SetBackgroundColor(C.transparent) end)
            pcall(function() btn:SetWidgetVisibility(UEnums.ESlateVisibility.Visible) end)
            local slot = parent:AddChildToCanvas(btn)
            if slot then
                slot:SetAutoSize(false)
                slot:SetPosition(FVector2D(x, y))
                slot:SetSize(FVector2D(w, h))
                slot:SetZOrder(z or 900)
                if Scroll.ctx then Scroll.ctx[#Scroll.ctx + 1] = { slot = slot, x = x, y = y } end
            end
            if onClick then
                pcall(function() if btn.OnClicked then btn.OnClicked:Add(function() pcall(onClick) end) end end)
            end
        end
    end)
    table.insert(allWidgets, btn)
    return btn
end

SetFeature = function(key, on)
    -- Gate features using the online license flag.
    if on and _G.DJTEAM_TrialExpired then
        _Notice("[JINSHIFORYOU] LICENSE REQUIRED - FEATURES LOCKED")
        local ui = featureToggleUI[key]
        if ui and ui.text and slua.isValid(ui.text) then
            pcall(function() ui.text:SetText("OFF") end)
        end
        return
    end

    _G.DJTEAM[key] = on
    local ui = featureToggleUI[key]
    if ui then
        if ui.text and slua.isValid(ui.text) then
            ui.text:SetText(on and "ON" or "OFF")
            local tcol = on and C.navy4 or C.white
            if FSlateColor then ui.text:SetColorAndOpacity(FSlateColor(tcol))
            else ui.text:SetColorAndOpacity(tcol) end
        end
        if ui.bg and slua.isValid(ui.bg) then ui.bg:SetBrushColor(on and C.gold or C.navy4) end
    end
    if key == "IpadView" then ShowSlider("IpadView", on) end
    if key == "Chams" then ShowChamsColorPicker(on) end
    if key == "VehColor" then ShowVehColorPicker(on) end
    if key == "ItemWallhack" then ShowItemColorPickers(on) end
    if key == "AimBot" then ShowAimBotGroup(on) end
    if key == "NAimEnable" then ShowAimTouchGroup(on) end
    if key == "TextureRenderStyle" then ShowTextureStylePicker(on) end

    local label = featureLabels[key] or key
    local h = FEATURE_HANDLERS[key]

    if h then
        local fn = on and h.enable or h.disable
        if fn then
            local ok, err = pcall(fn)
            if ok then
                _Notice("[JINSHIFORYOU] " .. label .. (on and " ACTIVATED" or " DISABLE"))
            else
                _Notice("[JINSHIFORYOU] " .. label .. " ERROR: " .. tostring(err))
            end
        else
            _Notice("[JINSHIFORYOU] " .. label .. (on and " ACTIVATED" or " DISABLE"))
        end
    else
        _Notice("[JINSHIFORYOU] " .. label .. (on and " ACTIVATED" or " DISABLE"))
    end

    SaveConfig()
end

SwitchTab = function(tabName)
    if not tabPanels[tabName] then return end
    currentTab = tabName

    for name, panel in pairs(tabPanels) do
        if panel and slua.isValid(panel) then
            pcall(function() panel:SetWidgetVisibility(UEnums.ESlateVisibility.Collapsed) end)
        end
    end
    if tabPanels[tabName] and slua.isValid(tabPanels[tabName]) then
        pcall(function() tabPanels[tabName]:SetWidgetVisibility(UEnums.ESlateVisibility.SelfHitTestInvisible) end)
    end

    for name, highlight in pairs(tabHighlights) do
        if highlight and slua.isValid(highlight) then
            local isActive = (name == tabName)
            pcall(function() highlight:SetBrushColor(isActive and C.gold or FLinearColor(0, 0, 0, 0)) end)
        end
    end
    for name, indicator in pairs(tabIndicators) do
        if indicator and slua.isValid(indicator) then
            local isActive = (name == tabName)
            pcall(function() indicator:SetBrushColor(isActive and C.navy4 or FLinearColor(0, 0, 0, 0)) end)
        end
    end
    for name, btnData in pairs(tabButtons) do
        local isActive = (name == tabName)
        local newColor = isActive and C.navy4 or C.gold_text
        local numColor = isActive and C.navy4 or C.gold_di
        if btnData.text and slua.isValid(btnData.text) then
            pcall(function()
                if FSlateColor then btnData.text:SetColorAndOpacity(FSlateColor(newColor))
                else btnData.text:SetColorAndOpacity(newColor) end
            end)
        end
        if btnData.num and slua.isValid(btnData.num) then
            pcall(function()
                if FSlateColor then btnData.num:SetColorAndOpacity(FSlateColor(numColor))
                else btnData.num:SetColorAndOpacity(numColor) end
            end)
        end
        if btnData.chev and slua.isValid(btnData.chev) then
            pcall(function()
                if FSlateColor then btnData.chev:SetColorAndOpacity(FSlateColor(numColor))
                else btnData.chev:SetColorAndOpacity(numColor) end
            end)
        end
    end
end

ShowMenu = function()
    if menuPanel and IsValid(menuPanel) then
        pcall(function() menuPanel:SetWidgetVisibility(UEnums.ESlateVisibility.SelfHitTestInvisible) end)
    end
    isMenuOpen = true
end

HideMenu = function()
    if menuPanel and IsValid(menuPanel) then
        pcall(function() menuPanel:SetWidgetVisibility(UEnums.ESlateVisibility.Collapsed) end)
    end
    isMenuOpen = false
end

NewPanel = function(parent, x, y, w, h)
    local panel = nil
    pcall(function()
        panel = CGame:NewObjectFromPath("/Script/UMG.CanvasPanel", parent)
        if panel and slua.isValid(panel) then
            local slot = parent:AddChildToCanvas(panel)
            if slot then
                slot:SetAutoSize(false)
                slot:SetPosition(FVector2D(x, y))
                slot:SetSize(FVector2D(w, h))
                slot:SetZOrder(10)
                if Scroll.ctx then Scroll.ctx[#Scroll.ctx + 1] = { slot = slot, x = x, y = y } end
            end
        end
    end)
    if panel then table.insert(allWidgets, panel) end
    return panel
end

Scroll.Clip = function(panel)
    pcall(function()
        local ok = false
        if not Scroll.clipEnum then
            pcall(function() Scroll.clipEnum = import("EWidgetClipping") or import("/Script/UMG.EWidgetClipping") end)
        end
        if Scroll.clipEnum and Scroll.clipEnum.ClipToBounds ~= nil then
            pcall(function() panel:SetClipping(Scroll.clipEnum.ClipToBounds); ok = true end)
        end
        if not ok then pcall(function() panel:SetClipping(1) end) end
    end)
end

Scroll.New = function(parent, x, y, w, h)
    local panel = NewPanel(parent, x, y, w, h)
    if not panel then return nil end
    Scroll.Clip(panel)
    local items = {}
    Scroll.data[panel] = { items = items, offset = 0, target = 0, max = 0, h = h }
    Scroll.ctx = items
    return panel
end

Scroll.Header = function(panel, w, title)
    local saved = Scroll.ctx
    Scroll.ctx = nil
    Layer(panel, 0, 0, w, 58, C.navy, 880)
    Layer(panel, 0, 56, w, 2, C.gold, 881)
    Layer(panel, 0, 0, 4, 58, C.gold_hi, 882)
    NeonText(panel, title, 18, 27, 20, C.gold_hi, 890, 0, 0.5)
    Layer(panel, 18, 45, w - 70, 1, C.gold_di, 889)
    Scroll.ctx = saved
end

Scroll.Finish = function(panel)
    Scroll.ctx = nil
    local d = Scroll.data[panel]
    if not d then return end
    local maxBottom = 0
    for _, it in ipairs(d.items) do
        if it.y > maxBottom then maxBottom = it.y end
    end
    d.max = math.max(0, maxBottom + 70 - d.h)
    if d.target < -d.max then d.target = -d.max end
    if d.target > 0 then d.target = 0 end
end

Scroll.Do = function(panel, delta)
    local d = Scroll.data[panel]
    if not d then return end

    if not d.max or d.max <= 0 then Scroll.Finish(panel) end

    local newTarget = d.target + delta
    if newTarget > 0 then newTarget = 0 end
    if newTarget < -d.max then newTarget = -d.max end
    if newTarget == d.target then return end

    d.target = newTarget

    local diff = d.target - d.offset
    d.offset = d.offset + diff * 0.6
    _ApplyScrollOffset(d)

    StartScrollTicker()
end

_ApplyScrollOffset = function(d)
    local off = d.offset
    for _, it in ipairs(d.items) do
        if it.slot and slua.isValid(it.slot) then
            pcall(function() it.slot:SetPosition(FVector2D(it.x, it.y + off)) end)
        end
    end
end

Scroll.Step = function()
    for _, d in pairs(Scroll.data) do
        local diff = d.target - d.offset
        if diff ~= 0 then
            if math.abs(diff) < 0.5 then
                d.offset = d.target
            else
                d.offset = d.offset + diff * 0.45
            end
            _ApplyScrollOffset(d)
        end
    end
end

_scrollTickerOn = false
StartScrollTicker = function()
    if _scrollTickerOn then return end
    local pc = slua_GameFrontendHUD and slua_GameFrontendHUD:GetPlayerController()
    if pc and IsValid(pc) and pc.AddGameTimer then
        local ok = pcall(function()
            pc:AddGameTimer(0.01, true, function() pcall(Scroll.Step) end)
        end)
        _scrollTickerOn = ok
    end
end

Scroll.Buttons = function(panel, w, h)
    local bw, bh = 40, 32
    local bx = w - 50

    ChipRow(panel, bx, 64, bw, bh, 966)
    Text(panel, "^", bx + bw * 0.5, 64 + bh * 0.5, 18, C.gold_hi, 967, 0.5, 0.5, true)
    MakeBtn(panel, bx, 64, bw, bh, 972, function() Scroll.Do(panel, -140) end)

    local dy = h - 66
    ChipRow(panel, bx, dy, bw, bh, 966)
    Text(panel, "v", bx + bw * 0.5, dy + bh * 0.5, 18, C.gold_hi, 967, 0.5, 0.5, true)
    MakeBtn(panel, bx, dy, bw, bh, 972, function() Scroll.Do(panel, 140) end)
end

BuildToggleRow = function(panel, w, y, key, label, rowH)
    rowH = rowH or 44
    local btnH = 24
    local btnY = y + (rowH - btnH) * 0.5
    ChipRow(panel, 28, y, w - 56, rowH, 5)
    Text(panel, label, 44, y + rowH * 0.5, 14, C.white, 14, 0, 0.5, true)

    local on = _G.DJTEAM[key] and true or false
    local tbW = 84
    local tbX = w - 124
    local fill = on and C.gold or C.navy4

    local bg = Layer(panel, tbX, btnY, tbW, btnH, fill, 12)
    Layer(panel, tbX, btnY, tbW, 1, C.gold, 13)
    Layer(panel, tbX, btnY + btnH - 1, tbW, 1, C.gold, 13)
    Layer(panel, tbX, btnY, 1, btnH, C.gold, 13)
    Layer(panel, tbX + tbW - 1, btnY, 1, btnH, C.gold, 13)
    local txt = Text(panel, on and "ON" or "OFF", tbX + tbW * 0.5, y + rowH * 0.5, 12,
        on and C.navy4 or C.white, 14, 0.5, 0.5, true)

    featureToggleUI[key] = { bg = bg, text = txt }
    featureLabels[key] = label
    local hit = MakeBtn(panel, tbX, btnY, tbW, btnH, 900, function()
        SetFeature(key, not _G.DJTEAM[key])
    end)
    return rowH, { bg = bg, txt = txt, hit = hit }
end

BuildSlider = function(panel, w, topY, minV, maxV, step, getter, setter, barH)
    barH = barH or 34
    local barW = 300
    local bx = (w - barW) * 0.5

    local bg     = Layer(panel, bx, topY, barW, barH, C.navy3, 6)
    Layer(panel, bx, topY, barW, 1, C.gold, 7)
    Layer(panel, bx, topY + barH - 1, barW, 1, C.gold, 7)
    Layer(panel, bx, topY, 1, barH, C.gold, 7)
    Layer(panel, bx + barW - 1, topY, 1, barH, C.gold, 7)

    local minus  = Layer(panel, bx + 2, topY + 2, 40, barH - 4, C.navy4, 8)
    Layer(panel, bx + 40, topY + 2, 1, barH - 4, C.gold, 9)
    local minusT = Text(panel, "-", bx + 22, topY + barH * 0.5, 20, C.white, 10, 0.5, 0.5, true)
    local valBg  = Layer(panel, bx + 41, topY + 2, barW - 84, barH - 4, C.navy2, 7)
    local valT   = Text(panel, tostring(getter()), bx + barW * 0.5, topY + barH * 0.5, 15, C.gold_hi, 10, 0.5, 0.5, true)
    local valBar = Layer(panel, bx + barW * 0.5 - 30, topY + barH - 4, 60, 1, C.gold, 9)
    local plus   = Layer(panel, bx + barW - 42, topY + 2, 40, barH - 4, C.navy4, 8)
    Layer(panel, bx + barW - 42, topY + 2, 1, barH - 4, C.gold, 9)
    local plusT  = Text(panel, "+", bx + barW - 22, topY + barH * 0.5, 20, C.white, 10, 0.5, 0.5, true)

    local btnMinus = MakeBtn(panel, bx + 2, topY + 2, 40, barH - 4, 950, function()
        setter(math.max(minV, getter() - step))
        valT:SetText(tostring(getter()))
    end)
    local btnPlus = MakeBtn(panel, bx + barW - 42, topY + 2, 40, barH - 4, 950, function()
        setter(math.min(maxV, getter() + step))
        valT:SetText(tostring(getter()))
    end)

    return { bg, minus, minusT, valBg, valT, plus, plusT, valBar }, { btnMinus, btnPlus }
end

BuildSelectRow = function(panel, w, y, label, options, refsTable, getter, setter)
    Text(panel, label, 44, y, 13, C.text_grey, 10, 0, 0.5, true)
    local by = y + 22
    local n = #options
    local gap = 8
    local bw = (w - 56 - (n - 1) * gap) / n
    local bx = 28

    for i = 1, n do refsTable[i] = nil end

    for i, opt in ipairs(options) do
        local x = bx + (i - 1) * (bw + gap)
        local bg = Layer(panel, x, by, bw, 34, C.navy4, 8)
        Layer(panel, x, by, bw, 1, C.gold, 9)
        Layer(panel, x, by + 33, bw, 1, C.gold, 9)
        Layer(panel, x, by, 1, 34, C.gold, 9)
        Layer(panel, x + bw - 1, by, 1, 34, C.gold, 9)
        Text(panel, opt, x + bw * 0.5, by + 17, 12, C.white, 10, 0.5, 0.5, true)
        MakeBtn(panel, x, by, bw, 34, 950, function()
            setter(i)
            for idx, r in ipairs(refsTable) do
                if r and slua.isValid(r) then
                    r:SetBrushColor((idx == i) and C.gold or C.navy4)
                end
            end
            _Notice("[JINSHIFORYOU] " .. label .. ": " .. tostring(opt))
            SaveConfig()
        end)
        refsTable[i] = bg
    end

    local cur = getter()
    for idx, r in ipairs(refsTable) do
        if r and slua.isValid(r) then
            r:SetBrushColor((idx == cur) and C.gold or C.navy4)
        end
    end

    return 22 + 34 + 12
end

BuildChamsColorPicker = function(panel, w, topY)
    local size, gap = 32, 8
    local n = #_G.ChamsColors
    local totalW = n * size + (n - 1) * gap
    local bx = math.max(30, (w - totalW) * 0.5)

    chamsColorVisuals = {}
    chamsColorButtons = {}
    chamsColorBorders = {}

    for i, col in ipairs(_G.ChamsColors) do
        local x = bx + (i - 1) * (size + gap)
        local border = Layer(panel, x - 2, topY - 2, size + 4, size + 4, FLinearColor(0, 0, 0, 0), 7)
        local sw = Layer(panel, x, topY, size, size, col.Color, 8)
        Layer(panel, x, topY, size, 2, C.white, 9)
        local btn = MakeBtn(panel, x, topY, size, size, 950, function()
            _G.DJTEAM.ChamsColorIndex = i
            UpdateChamsColorSelection()
            if _G.DJTEAM.Chams then pcall(_G.ChamsRecolor) end
            _Notice("[JINSHIFORYOU] CHAMS COLOR: " .. col.Name)
            SaveConfig()
        end)
        table.insert(chamsColorVisuals, border)
        table.insert(chamsColorVisuals, sw)
        table.insert(chamsColorButtons, btn)
        chamsColorBorders[i] = border
    end

    UpdateChamsColorSelection()
    ShowChamsColorPicker(_G.DJTEAM.Chams)
    return size + 10
end

BuildVehColorPicker = function(panel, w, topY)
    local size, gap = 32, 8
    local n = #_G.ChamsColors
    local totalW = n * size + (n - 1) * gap
    local bx = math.max(30, (w - totalW) * 0.5)

    vehColorVisuals = {}
    vehColorButtons = {}
    vehColorBorders = {}

    for i, col in ipairs(_G.ChamsColors) do
        local x = bx + (i - 1) * (size + gap)
        local border = Layer(panel, x - 2, topY - 2, size + 4, size + 4, FLinearColor(0, 0, 0, 0), 7)
        local sw = Layer(panel, x, topY, size, size, col.Color, 8)
        Layer(panel, x, topY, size, 2, C.white, 9)
        local btn = MakeBtn(panel, x, topY, size, size, 950, function()
            _G.DJTEAM.VehColorIndex = i
            UpdateVehColorSelection()
            if _G.DJTEAM.VehColor then pcall(_G.VehColorApply) end
            _Notice("[JINSHIFORYOU] VEHICLE COLOR: " .. col.Name)
            SaveConfig()
        end)
        table.insert(vehColorVisuals, border)
        table.insert(vehColorVisuals, sw)
        table.insert(vehColorButtons, btn)
        vehColorBorders[i] = border
    end

    UpdateVehColorSelection()
    ShowVehColorPicker(_G.DJTEAM.VehColor)
    return size + 10
end

BuildItemColorPicker = function(panel, w, y, groupKey, groupName)
    local size, gap = 24, 6
    local n = #ITEM_PALETTE
    local totalW = n * size + (n - 1) * gap
    local bx = math.max(140, (w - totalW) * 0.5)

    local vs, bs, bords = {}, {}, {}
    vs[#vs + 1] = Text(panel, groupName, 30, y + size * 0.5, 10, C.text_grey, 10, 0, 0.5, true)

    for i, col in ipairs(ITEM_PALETTE) do
        local x = bx + (i - 1) * (size + gap)
        local border = Layer(panel, x - 2, y - 2, size + 4, size + 4, FLinearColor(0, 0, 0, 0), 7)
        local sw = Layer(panel, x, y, size, size, col.Color, 8)
        Layer(panel, x, y, size, 1, C.white, 9)
        local btn = MakeBtn(panel, x, y, size, size, 950, function()
            _G.DJTEAM[groupKey] = i
            UpdateItemColorSelection()
            if _G.DJTEAM.ItemWallhack then pcall(_G.ItemWallhackApply) end
            _Notice("[JINSHIFORYOU] ITEM COLOR " .. groupName .. ": " .. col.Name)
            SaveConfig()
        end)
        vs[#vs + 1] = border
        vs[#vs + 1] = sw
        bs[#bs + 1] = btn
        bords[i] = border
    end

    itemGroupVisuals[groupKey] = vs
    itemGroupButtons[groupKey] = bs
    itemGroupBorders[groupKey] = bords

    UpdateItemColorSelection()
    return size + 10
end

BuildHomeTab = function(parent, x, y, w, h)
    local panel = Scroll.New(parent, x, y, w, h)
    if not panel then return nil end
    Scroll.Header(panel, w, "HOME")

    local plateX = 30
    local plateW = w - 60
    local plateY = 92
    local plateH = 150

    FlatPanel(panel, plateX, plateY, plateW, plateH, C.navy3, 10, C.gold)
    Layer(panel, plateX + 1, plateY + 1, plateW - 2, 1, C.gold_di, 11)
    Corners(panel, plateX + 6, plateY + 6, plateW - 12, plateH - 12, 16, 1, C.gold_di, 12)

    Text(panel, "JINSHIFORYOU", w * 0.5, plateY + 44, 34, C.gold_hi, 14, 0.5, 0.5, true)
    Layer(panel, w * 0.5 - 70, plateY + 68, 140, 1, C.gold_di, 13)
    Text(panel, "JINSHIFORYOU PREMIUM", w * 0.5, plateY + 86, 15, C.white, 14, 0.5, 0.5, true)
    Text(panel, "JINSHIFORYOU", w * 0.5, plateY + 108, 12, C.text_grey, 14, 0.5, 0.5, true)

    local chipW = 96
    FlatPanel(panel, w * 0.5 - chipW * 0.5, plateY + 122, chipW, 20, C.navy4, 13, C.gold)
    Text(panel, "PREMIUM", w * 0.5, plateY + 132, 10, C.gold_hi, 14, 0.5, 0.5, true)

    Layer(panel, w * 0.28, plateY + plateH + 20, w * 0.44, 1, C.gold, 10)
    Text(panel, "ONLINE ACCESS  ·  JINSHIFORYOU", w * 0.5, plateY + plateH + 40, 11, C.text_grey, 10, 0.5, 0.5)

    _G.DJTEAM_TrialLabel = Text(panel, "LICENSE VERIFIED", w * 0.5, plateY + plateH + 62,
        13, C.gold_hi, 10, 0.5, 0.5, true)
    pcall(_TrialLabelUpdate)

    Scroll.Finish(panel)
    Scroll.Buttons(panel, w, h)
    return panel
end

BASIC_FEATURES = {
    {key="IpadView",       label="IPAD VIEW"},
    {key="Antena",         label="ANTENA"},
    {key="LessRecoil",     label="LESS RECOIL"},
    {key="AutoHeadLock",   label="AUTO HEADLOCK"},
    {key="NoSpreadBullet", label="NO SPREAD BULLET"},
}

BuildIpadSlider = function(panel, w, topY)
    local visuals, buttons = BuildSlider(panel, w, topY, IPAD_FOV.MIN, IPAD_FOV.MAX, IPAD_FOV.STEP,
        function() return _G.DJTEAM.IpadViewFOV end,
        function(v) _G.DJTEAM.IpadViewFOV = v; ApplyIpadFOV(); SaveConfig() end)
    AddSlider("IpadView", visuals, buttons)
    ShowSlider("IpadView", _G.DJTEAM.IpadView)
end

BuildBasicTab = function(parent, x, y, w, h)
    local panel = Scroll.New(parent, x, y, w, h)
    if not panel then return nil end
    Scroll.Header(panel, w, "BASIC MENU")

    local gap = 6
    local curY = 70
    for _, feat in ipairs(BASIC_FEATURES) do
        local used = BuildToggleRow(panel, w, curY, feat.key, feat.label, 42)
        if feat.key == "IpadView" then
            BuildIpadSlider(panel, w, curY + used + 4)
            curY = curY + used + gap + 42
        else
            curY = curY + used + gap
        end
    end
    Scroll.Finish(panel)
    Scroll.Buttons(panel, w, h)
    return panel
end

VISUAL_FEATURES = {
    {key="TextureRenderStyle", label="RENDER STYLE"},
    {key="GlowActive",         label="SMOOTH HDR 120FPS"},
    {key="GalaxyBoost",        label="DISABLE GLOW"},
    {key="DisableGrass",       label="NO GRASS"},
    {key="NoTree",             label="NO TREE"},
    {key="BlackSky",           label="BLACKSKY"},
}

BuildTextureStylePicker = function(panel, w, topY)
    textureStyleVisuals = {}
    textureStyleButtons = {}
    textureStyleBorders = {}

    local cols = 2
    local gap  = 8
    local bh   = 32
    local bw   = (w - 56 - (cols - 1) * gap) / cols
    local bx   = 28

    for i, st in ipairs(_G.TEXTURE_STYLES) do
        local col = (i - 1) % cols
        local row = math.floor((i - 1) / cols)
        local x = bx + col * (bw + gap)
        local y = topY + row * (bh + 6)

        local border = Layer(panel, x - 2, y - 2, bw + 4, bh + 4, FLinearColor(0, 0, 0, 0), 7)
        local bg = Layer(panel, x, y, bw, bh, C.navy4, 8)
        Layer(panel, x, y, bw, 1, C.gold, 9)
        Layer(panel, x, y + bh - 1, bw, 1, C.gold, 9)
        Layer(panel, x, y, 1, bh, C.gold, 9)
        Layer(panel, x + bw - 1, y, 1, bh, C.gold, 9)
        local tx = Text(panel, st.name, x + bw * 0.5, y + bh * 0.5, 11, C.white, 10, 0.5, 0.5, true)

        local btn = MakeBtn(panel, x, y, bw, bh, 950, function()
            _G.DJTEAM.TextureStyleIndex = i
            UpdateTextureStyleSelection()
            _G.DJTEAM_TexCmdAt = 0
            pcall(_G.TextureStyleApply)
            _Notice("[JINSHIFORYOU] TEXTURE STYLE: " .. st.name)
            SaveConfig()
        end)

        table.insert(textureStyleVisuals, border)
        table.insert(textureStyleVisuals, bg)
        table.insert(textureStyleVisuals, tx)
        table.insert(textureStyleButtons, btn)
        textureStyleBorders[i] = border
    end

    UpdateTextureStyleSelection()
    ShowTextureStylePicker(_G.DJTEAM.TextureRenderStyle)

    return math.ceil(#_G.TEXTURE_STYLES / cols) * (bh + 6)
end

BuildVisualTab = function(parent, x, y, w, h)
    local panel = Scroll.New(parent, x, y, w, h)
    if not panel then return nil end
    Scroll.Header(panel, w, "VISUAL")

    local gap = 6
    local curY = 70
    for _, feat in ipairs(VISUAL_FEATURES) do
        local used = BuildToggleRow(panel, w, curY, feat.key, feat.label, 42)
        if feat.key == "TextureRenderStyle" then
            Text(panel, "SELECT RENDER STYLE", 30, curY + used + 4, 10, C.text_grey, 10, 0, 0.5, true)
            curY = curY + used + 18
            curY = curY + BuildTextureStylePicker(panel, w, curY) + 4
        elseif feat.key == "GlowActive" then
            Text(panel, "OTOMATIS HIGHDEFINITIONPLUS + HDR @120 FPS",
                30, curY + used + 4, 10, C.text_grey, 10, 0, 0.5, true)
            curY = curY + used + 18
        elseif feat.key == "GalaxyBoost" then
            Text(panel, "MATIKAN GLOW / SHADOW + PAKSA 120 FPS",
                30, curY + used + 4, 10, C.text_grey, 10, 0, 0.5, true)
            curY = curY + used + 18
        else
            curY = curY + used + gap
        end
    end
    Scroll.Finish(panel)
    Scroll.Buttons(panel, w, h)
    return panel
end

BuildXrayTab = function(parent, x, y, w, h)
    local panel = Scroll.New(parent, x, y, w, h)
    if not panel then return nil end
    Scroll.Header(panel, w, "X-RAY")

    chamsColorVisuals = {}
    chamsColorButtons = {}
    chamsColorBorders = {}
    vehColorVisuals = {}
    vehColorButtons = {}
    vehColorBorders = {}

    local gap = 6
    local curY = 70

    local used1 = BuildToggleRow(panel, w, curY, "Chams", "CHAMS BODY", 42)
    curY = curY + used1 + 6
    Text(panel, "CHAMS COLOR", 30, curY + 2, 10, C.text_grey, 10, 0, 0.5, true)
    curY = curY + 16
    curY = curY + BuildChamsColorPicker(panel, w, curY) + gap

    local used2 = BuildToggleRow(panel, w, curY, "ChamsOpposite", "CHAMS OPPOSITE COLOR", 40)
    curY = curY + used2 + gap + 4

    local used3 = BuildToggleRow(panel, w, curY, "VehColor", "VEHICLE COLOR", 40)
    curY = curY + used3 + 6
    Text(panel, "VEHICLE COLOR", 30, curY + 2, 10, C.text_grey, 10, 0, 0.5, true)
    curY = curY + 16
    curY = curY + BuildVehColorPicker(panel, w, curY) + gap

    local used4 = BuildToggleRow(panel, w, curY, "VehColorOpposite", "VEHICLE OPPOSITE COLOR", 40)
    curY = curY + used4 + gap + 4

    local used5 = BuildToggleRow(panel, w, curY, "ItemWallhack", "ITEM WALLHACK", 40)
    curY = curY + used5 + 8

    Text(panel, "ITEM COLOR BY GROUP", 30, curY + 2, 10, C.text_grey, 10, 0, 0.5, true)
    curY = curY + 16

    for _, g in ipairs(ITEM_GROUPS) do
        curY = curY + BuildItemColorPicker(panel, w, curY, g.key, g.name)
    end

    ShowItemColorPickers(_G.DJTEAM.ItemWallhack)

    Scroll.Finish(panel)
    Scroll.Buttons(panel, w, h)
    return panel
end

AIM_TARGETS = {"HEAD", "NECK", "CHEST"}

BuildAimTouchTab = function(parent, x, y, w, h)
    local panel = Scroll.New(parent, x, y, w, h)
    if not panel then return nil end
    Scroll.Header(panel, w, "AIMTOUCH")

    local curY = 70
    BuildToggleRow(panel, w, curY, "NAimEnable", "AIMTOUCH JINSHIFORYOU STYLE", 42)
    curY = curY + 42 + 10

    aimTouchGroupVisuals = {}
    aimTouchGroupButtons = {}
    local function regV(wdg) table.insert(aimTouchGroupVisuals, wdg) end
    local function regB(wdg) table.insert(aimTouchGroupButtons, wdg) end

    local function naimLabel(txt)
        regV(Text(panel, txt, 44, curY, 12, C.text_grey, 10, 0, 0.5, true))
        curY = curY + 20
    end

    local function naimSelect(label, options, key)
        naimLabel(label)
        local n = #options
        local g = 8
        local bw = (w - 56 - (n - 1) * g) / n
        local bx = 28
        local refs = {}
        for i, opt in ipairs(options) do
            local px = bx + (i - 1) * (bw + g)
            local bg = Layer(panel, px, curY, bw, 32, C.navy4, 8)
            Layer(panel, px, curY, bw, 1, C.gold, 9)
            regV(bg)
            regV(Text(panel, opt, px + bw * 0.5, curY + 16, 11, C.white, 10, 0.5, 0.5, true))
            regB(MakeBtn(panel, px, curY, bw, 32, 950, function()
                _G.DJTEAM[key] = i
                for idx, r in ipairs(refs) do
                    if r and slua.isValid(r) then
                        r:SetBrushColor((idx == i) and C.gold or C.navy4)
                    end
                end
                _Notice("[JINSHIFORYOU] " .. label .. ": " .. tostring(opt))
                SaveConfig()
            end))
            refs[i] = bg
        end
        local cur = tonumber(_G.DJTEAM[key]) or 1
        for idx, r in ipairs(refs) do
            if r and slua.isValid(r) then
                r:SetBrushColor((idx == cur) and C.gold or C.navy4)
            end
        end
        curY = curY + 32 + 8
    end

    local function naimSlider(label, minV, maxV, step, key)
        naimLabel(label)
        local v, b = BuildSlider(panel, w, curY, minV, maxV, step,
            function() return _G.DJTEAM[key] end,
            function(val) _G.DJTEAM[key] = val; SaveConfig() end, 30)
        for _, wdg in ipairs(v) do regV(wdg) end
        for _, wdg in ipairs(b) do regB(wdg) end
        curY = curY + 30 + 10
    end

    local function naimToggle(key, label)
        local used, refs = BuildToggleRow(panel, w, curY, key, label, 32)
        regV(refs.bg) regV(refs.txt) regB(refs.hit)
        curY = curY + used + 6
    end

    regV(Text(panel, "MODE: AIM PREDICTION (FIX)", 44, curY, 11, C.gold_hi, 10, 0, 0.5, true))
    curY = curY + 18

    naimSelect("AIM BY", _G.NAIM_BY, "NAimBy")
    naimSelect("TARGET", _G.NAIM_TARGETS, "NAimTarget")
    naimSelect("TRIGGER", _G.NAIM_TRIGGERS, "NAimTrigger")

    naimToggle("NAimRadius", "FOV LIMIT")
    naimSlider("FOV (PIXEL)", 20, 800, 5, "NAimLine")
    naimSlider("RANGE (M)", 10, 400, 10, "NAimRange")
    naimSlider("SMOOTH", 1, 20, 1, "NAimSmooth")

    naimToggle("NAimVis", "VIS CHECK")
    naimToggle("NAimIgnoreKnocked", "IGNORE KNOCKED")
    naimToggle("NAimIgnoreBot", "IGNORE BOT")
    naimToggle("NAimRecoil", "RECOIL COMPENSATION")
    naimToggle("NAimShowFOV", "SHOW FOV RING")

    ShowAimTouchGroup(_G.DJTEAM.NAimEnable)
    Scroll.Finish(panel)
    Scroll.Buttons(panel, w, h)
    return panel
end

AIMBOT_MODES = {"LOW", "MEDIUM", "HARD", "EXTREME"}

BuildAimBotTab = function(parent, x, y, w, h)
    local panel = Scroll.New(parent, x, y, w, h)
    if not panel then return nil end
    Scroll.Header(panel, w, "AIMBOT")

    local curY = 70
    BuildToggleRow(panel, w, curY, "AimBot", "AIMBOT", 42)
    curY = curY + 42 + 10

    aimBotGroupVisuals = {}
    aimBotGroupButtons = {}
    aimBotModeRefs = {}
    local function regV(wdg) table.insert(aimBotGroupVisuals, wdg) end
    local function regB(wdg) table.insert(aimBotGroupButtons, wdg) end

    regV(Text(panel, "MODE AIMBOT", 44, curY, 13, C.text_grey, 10, 0, 0.5, true))
    curY = curY + 22

    local n = #AIMBOT_MODES
    local gap = 10
    local bw = (w - 56 - (n - 1) * gap) / n
    local bx = 28
    for i, nm in ipairs(AIMBOT_MODES) do
        local px = bx + (i - 1) * (bw + gap)
        local bg = Layer(panel, px, curY, bw, 38, C.navy4, 8)
        Layer(panel, px, curY, bw, 1, C.gold, 9)
        regV(bg)
        regV(Text(panel, nm, px + bw * 0.5, curY + 19, 13, C.white, 10, 0.5, 0.5, true))
        regB(MakeBtn(panel, px, curY, bw, 38, 950, function()
            _G.DJTEAM.AimBotMode = i
            UpdateAimBotModeSelection()
            if _G.DJTEAM.AimBot then pcall(_G.AimBot) end
            _Notice("[JINSHIFORYOU] AIMBOT MODE: " .. nm)
            SaveConfig()
        end))
        aimBotModeRefs[i] = bg
    end
    curY = curY + 38 + 16

    aimTargetRefs = {}
    curY = curY + BuildSelectRow(panel, w, curY, "AIM TARGET", AIM_TARGETS, aimTargetRefs,
        function() return _G.DJTEAM.AimTarget end,
        function(i) _G.DJTEAM.AimTarget = i end)

    ShowAimBotGroup(_G.DJTEAM.AimBot)
    UpdateAimBotModeSelection()
    Scroll.Finish(panel)
    Scroll.Buttons(panel, w, h)
    return panel
end

ApplyAntenaAll = function(enemies)
    enemies = enemies or _G.GetEnemyTargetsFromActors(20000)
    if not enemies then return end
    for _, e in pairs(enemies) do _G.Anthena(e) end
end

ApplyAntenaOffAll = function(enemies)
    enemies = enemies or _G.GetEnemyTargetsFromActors(20000)
    if not enemies then return end
    for _, e in pairs(enemies) do _G.AnthenaOff(e) end
end

BuildMenuStructure = function(parent, M_W, M_H)
    local HEADER_H = 58
    local SIDE_W   = 152
    local SIDE_X   = 12
    local SIDE_Y   = HEADER_H + 14

    Layer(parent, 0, 0, M_W, M_H, C.navy3, 0)
    Layer(parent, 0, 0, M_W, 1, C.gold, 1)
    Layer(parent, 0, M_H - 1, M_W, 1, C.gold, 1)
    Layer(parent, 0, 0, 1, M_H, C.gold, 1)
    Layer(parent, M_W - 1, 0, 1, M_H, C.gold, 1)

    Layer(parent, 0, 0, M_W, HEADER_H, C.navy, 5)
    Layer(parent, 0, HEADER_H - 2, M_W, 2, C.gold, 6)
    Layer(parent, 0, HEADER_H - 3, M_W, 1, C.gold_di, 6)

    Layer(parent, 0, 0, 4, HEADER_H, C.gold_hi, 9)
    Layer(parent, 6, 9, 1, HEADER_H - 18, C.gold_di, 9)

    NeonText(parent, "JINSHIFORYOU V5 4.7", 28, HEADER_H * 0.40, 20, C.gold_hi, 10, 0, 0.5)
    Text(parent, "PREMIUM ONLINE ACCESS", 28, HEADER_H * 0.74, 9, C.text_grey, 10, 0, 0.5)

    local stW = 130
    local cbW, cbH = 40, HEADER_H - 18
    local cbX, cbY = M_W - 12 - cbW, 9
    local stX = cbX - 10 - stW
    Text(parent, "ONLINE LICENSE", stX + stW * 0.5, cbY + cbH * 0.5, 9, C.gold_hi, 10, 0.5, 0.5, true)

    FlatPanel(parent, cbX, cbY, cbW, cbH, C.navy2, 8, C.gold)
    Text(parent, "X", cbX + cbW * 0.5, cbY + cbH * 0.5, 16, C.gold_hi, 10, 0.5, 0.5, true)
    MakeBtn(parent, cbX, cbY, cbW, cbH, 1500, function() HideMenu() end)

    local navItems = {
        {name="HOME",          label="HOME"},
        {name="BASIC",         label="BASIC"},
        {name="VISUAL",        label="VISUAL"},
        {name="X-RAY",         label="X-RAY"},
        {name="AIMTOUCH",      label="AIMTOUCH"},
        {name="AIMBOT",        label="AIMBOT"},
    }
    local rowH, rowGap = 32, 4
    local ny = SIDE_Y

    for i, item in ipairs(navItems) do
        ChipRow(parent, SIDE_X, ny, SIDE_W, rowH, 5)

        local highlight = Layer(parent, SIDE_X, ny, SIDE_W, rowH, FLinearColor(0, 0, 0, 0), 9)
        tabHighlights[item.name] = highlight

        local indicator = Layer(parent, SIDE_X, ny, 3, rowH, FLinearColor(0, 0, 0, 0), 10)
        tabIndicators[item.name] = indicator

        local numTxt = Text(parent, string.format("%02d", i), SIDE_X + 12, ny + rowH * 0.5, 10, C.gold_di, 12, 0, 0.5, true)
        local navText = Text(parent, item.label, SIDE_X + 32, ny + rowH * 0.5, 12, C.gold_text, 12, 0, 0.5, false)
        local chevTxt = Text(parent, ">", SIDE_X + SIDE_W - 12, ny + rowH * 0.5, 11, C.gold_di, 12, 1, 0.5, true)
        tabButtons[item.name] = { text = navText, num = numTxt, chev = chevTxt }

        MakeBtn(parent, SIDE_X, ny, SIDE_W, rowH, 900, function() SwitchTab(item.name) end)
        ny = ny + rowH + rowGap
    end

    Layer(parent, SIDE_X, ny + 6, SIDE_W, 1, C.gold_di, 10)
    Text(parent, "JINSHIFORYOU LICENSE", SIDE_X + 2, M_H - 34, 9, C.gold_hi, 10, 0, 0.5, true)
    Text(parent, "LICENSED ACCESS", SIDE_X + 2, M_H - 22, 8, C.text_grey, 10, 0, 0.5)

    local contentX = SIDE_X + SIDE_W + 12
    local contentY = HEADER_H + 12
    local contentW = M_W - contentX - 14
    local contentH = M_H - contentY - 30

    GlassPanel(parent, contentX, contentY, contentW, contentH, 3, true)
    Corners(parent, contentX + 4, contentY + 4, contentW - 8, contentH - 8, 14, 1, C.gold_di, 4)

    tabPanels["HOME"]          = BuildHomeTab(parent, contentX, contentY, contentW, contentH)
    tabPanels["BASIC"]         = BuildBasicTab(parent, contentX, contentY, contentW, contentH)
    tabPanels["VISUAL"]        = BuildVisualTab(parent, contentX, contentY, contentW, contentH)
    tabPanels["X-RAY"]         = BuildXrayTab(parent, contentX, contentY, contentW, contentH)
    tabPanels["AIMTOUCH"]      = BuildAimTouchTab(parent, contentX, contentY, contentW, contentH)
    tabPanels["AIMBOT"]        = BuildAimBotTab(parent, contentX, contentY, contentW, contentH)

    SwitchTab("HOME")

    Text(parent, "V5 4.7  ·  JINSHIFORYOU PREMIUM", M_W * 0.5 + SIDE_W * 0.5, M_H - 14, 9, C.gold_hi, 10, 0.5, 0.5, true)
end

BuildMenu = function()
    if menuBuilt then ShowMenu(); return end

    local canvas = GetCanvas()
    if not canvas then return end

    pcall(function()
        menuPanel = CGame:NewObjectFromPath("/Script/UMG.CanvasPanel", canvas)
        if menuPanel and slua.isValid(menuPanel) then
            local slot = canvas:AddChildToCanvas(menuPanel)
            if slot then
                slot:SetAutoSize(false)
                slot:SetZOrder(10000)
                slot:SetAnchors(FAnchors(0.12, 0.02, 0.88, 0.90))
                slot:SetPosition(FVector2D(0, 0))
                slot:SetSize(FVector2D(0, 0))
            end
        end
    end)

    if not menuPanel or not slua.isValid(menuPanel) then return end

    pcall(function()
        local pc = slua_GameFrontendHUD and slua_GameFrontendHUD:GetPlayerController()
        if pc and IsValid(pc) and pc.AddGameTimer then
            pc:AddGameTimer(0.2, false, function()
                local M_W, M_H = 1000, 600
                pcall(function()
                    local geo = menuPanel:GetCachedGeometry()
                    local sz = geo:GetLocalSize()
                    if sz and sz.X > 300 then
                        M_W = math.floor(sz.X)
                        M_H = math.floor(sz.Y)
                    end
                end)

                BuildMenuStructure(menuPanel, M_W, M_H)
            end)
        end
    end)

    menuBuilt = true
    ShowMenu()
end

_G.DJTEAM_FloatMade = false

CreateFloat = function()
    if _G.DJTEAM_FloatMade then return end
    pcall(function()
        local canvas = GetCanvas()
        if not canvas then return end

        local BW, BH = 106, 50

        local cont = nil
        pcall(function()
            cont = CGame:NewObjectFromPath("/Script/UMG.CanvasPanel", canvas)
            if cont and slua.isValid(cont) then
                local slot = canvas:AddChildToCanvas(cont)
                if slot then
                    slot:SetAutoSize(false)
                    slot:SetZOrder(11880)
                    slot:SetAnchors(FAnchors(0, 1, 0, 1))
                    slot:SetAlignment(FVector2D(0, 1))
                    slot:SetPosition(FVector2D(20, -20))
                    slot:SetSize(FVector2D(BW, BH))
                end
            end
        end)
        if not cont or not slua.isValid(cont) then return end

        _G.DJTEAM_FloatMade = true

        local cx, cy = BW * 0.5, BH * 0.5

        FlatPanel(cont, 0, 0, BW, BH, FLinearColor(0.129, 0.095, 0.036, 0.60), 20, FLinearColor(1.000, 0.420, 0.290, 0.70))
        Layer(cont, 1, 1, 2, BH - 2, FLinearColor(1.000, 0.420, 0.290, 0.85), 22)
        Corners(cont, 3, 3, BW - 6, BH - 6, 10, 1, FLinearColor(1.000, 0.420, 0.290, 0.45), 23)

        Text(cont, "JINSHIFORYOU", cx, cy - 7, 14, FLinearColor(1.000, 0.870, 0.760, 0.75), 60, 0.5, 0.5, true)
        Text(cont, "PREMIUM", cx, cy + 10, 8, FLinearColor(1.000, 0.600, 0.450, 0.60), 61, 0.5, 0.5, true)

        MakeBtn(cont, 0, 0, BW, BH, 900, function()
            if isMenuOpen then HideMenu() else BuildMenu() end
        end)
    end)
end

local function _BootLater(sec, fn)
    pcall(function()
        local pc = slua_GameFrontendHUD and slua_GameFrontendHUD:GetPlayerController()
        if pc and IsValid(pc) and pc.AddGameTimer then
            pc:AddGameTimer(sec, false, function() pcall(fn) end)
        end
    end)
end

pcall(function()
    pcall(_G.DJTEAM_PakBoot)

    -- Refresh online license status before enabling features.
    pcall(_TrialInit)
    pcall(_G.DJTEAM_TrialEnforce, true)
    if _G.DJTEAM_TrialExpired then
        _G.DJTEAM_TrialNotified = true
        _Notice("[JINSHIFORYOU] LICENSE REQUIRED - ALL FEATURES DISABLED")
    else
        _Notice("[JINSHIFORYOU] LICENSE VERIFIED")
    end

    local pc = slua_GameFrontendHUD and slua_GameFrontendHUD:GetPlayerController()
    if not pc or not IsValid(pc) then return end

    pcall(StartTimers)
    pcall(StartScrollTicker)

    _BootLater(0.3, function() pcall(_G.DJTEAM_PakBoot) end)

    local tries = 0
    local function tick()
        tries = tries + 1
        if GetCanvas() then
            pcall(CreateFloat)
            return
        end
        if tries < 240 then _BootLater(0.5, tick) end
    end
    tick()

    _BootLater(0.5, function() pcall(ApplyAllEnabled); pcall(_G.DJTEAM_TrialEnforce) end)
    _BootLater(1.0, function() pcall(ApplyAllEnabled); pcall(_G.DJTEAM_TrialEnforce) end)
end)

local AutoFeedback = {
    Config = {
        ServerURL = "https://jinshi-server.hnoob6541.workers.dev/",
        TestMode = false,
        RequireScreenshot = true,
        ModeWaitTimeout = 70,   -- max tunggu mode valid (detik)
        WorkerInterval  = 1,    -- interval cek queue (detik)
        -- ✅ dedup & lock config
        MaxRetry        = 3,    -- maksimal retry per item
        DedupWindow     = 300,  -- window dedup 5 menit (detik)
    },
    Hooked = false,
    Helper = {}
}

-- ============================================================================
-- ✅ GLOBAL STATE (dedup, lock, retry)
-- ============================================================================

_G.__DJTeamPendingQueue = _G.__DJTeamPendingQueue or {}
_G.__DJTeamModeCache    = _G.__DJTeamModeCache    or {}

-- ✅ Dedup: sudah terkirim (key = bid|path)
_G.__DJTeamSentCache    = _G.__DJTeamSentCache    or {}
-- ✅ Lock: sedang diproses (key = bid|path)
_G.__DJTeamProcessing   = _G.__DJTeamProcessing   or {}
-- ✅ Retry counter: (key = bid|path)
_G.__DJTeamRetryCount   = _G.__DJTeamRetryCount   or {}
-- ✅ Lock worker (biar 1 worker saja)
_G.__DJTeamWorkerRunning = _G.__DJTeamWorkerRunning or false
-- ✅ Flag sudah start timer worker (biar tidak dobel install)
_G.__DJTeamWorkerTimerInstalled = _G.__DJTeamWorkerTimerInstalled or false
-- ✅ Throttle ProcessQueue (jangan jalan lebih cepat dari X ms)
_G.__DJTeamLastProcessQueue = _G.__DJTeamLastProcessQueue or 0

-- ============================================================================
-- LEXUS NOTIFY
-- ============================================================================

_G.LexusNotify = function(msg)
    pcall(function()
        local s4, LocUtil = pcall(require, "common.loc_util")
        if s4 and LocUtil and LocUtil.ShowNotice then
            LocUtil.ShowNotice("Notification JINSHIFORYOU: " .. msg)
        end
        local s3, IngameTipsTools = pcall(require, "GameLua.Mod.BaseMod.Common.UI.InGameTipsTools")
        if s3 and IngameTipsTools and IngameTipsTools.BattleNormalTips then
            IngameTipsTools.BattleNormalTips("Notification JINSHIFORYOU: " .. msg, 2, 3)
        end
    end)
end

-- ============================================================================
-- HELPER FUNCTIONS
-- ============================================================================

AutoFeedback.Helper.Log = function(message)
    print(string.format("[JINSHIFORYOU_PUBG] [%s] %s", os.date("%H:%M:%S"), tostring(message)))
end

AutoFeedback.Helper.Notify = function(message)
    if _G.LexusNotify then pcall(_G.LexusNotify, message) end
end

AutoFeedback.Helper.GetModule = function(name, allowRequire)
    local loaded = package and package.loaded and package.loaded[name]
    if loaded then return loaded end
    if allowRequire == false then return nil end
    local ok, module = pcall(require, name)
    if ok then return module end
    return nil
end

AutoFeedback.Helper.AddTimerOnce = function(delay, callback)
    local ticker = AutoFeedback.Helper.GetModule("common.time_ticker")
    if ticker and type(ticker.AddTimerOnce) == "function" then
        ticker.AddTimerOnce(delay, callback)
        return true
    end
    return false
end

-- ============================================================================
-- BASE64 / URL ENCODE / FILE IO
-- ============================================================================

AutoFeedback.Helper.Base64Encode = function(data)
    if type(data) ~= "string" or #data == 0 then return "" end
    local alphabet = "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/"
    local output, outputIndex, index = {}, 0, 1
    while index <= #data - 2 do
        local a, b, c = string.byte(data, index, index + 2)
        local value = a * 65536 + b * 256 + c
        outputIndex = outputIndex + 1
        output[outputIndex] = string.char(
            string.byte(alphabet, math.floor(value / 262144) + 1),
            string.byte(alphabet, math.floor(value / 4096) % 64 + 1),
            string.byte(alphabet, math.floor(value / 64) % 64 + 1),
            string.byte(alphabet, value % 64 + 1))
        index = index + 3
    end
    local remaining = #data - index + 1
    if remaining == 2 then
        local a, b = string.byte(data, index, index + 1)
        local value = a * 65536 + b * 256
        outputIndex = outputIndex + 1
        output[outputIndex] = string.char(
            string.byte(alphabet, math.floor(value / 262144) + 1),
            string.byte(alphabet, math.floor(value / 4096) % 64 + 1),
            string.byte(alphabet, math.floor(value / 64) % 64 + 1),
            string.byte("="))
    elseif remaining == 1 then
        local value = string.byte(data, index) * 65536
        outputIndex = outputIndex + 1
        output[outputIndex] = string.char(
            string.byte(alphabet, math.floor(value / 262144) + 1),
            string.byte(alphabet, math.floor(value / 4096) % 64 + 1),
            string.byte("="), string.byte("="))
    end
    return table.concat(output)
end

AutoFeedback.Helper.UrlEncode = function(value)
    if value == nil then return nil end
    value = tostring(value):gsub("\n", "\r\n")
    value = value:gsub("([^A-Za-z0-9 %-%_%.%~])", function(c)
        return string.format("%%%02X", string.byte(c))
    end)
    return value:gsub(" ", "+")
end

AutoFeedback.Helper.ReadFile = function(path)
    local file = io.open(path, "rb")
    if not file then return "" end
    local data = file:read("*a") or ""
    file:close()
    return data
end

AutoFeedback.Helper.RemoveFile = function(path)
    pcall(os.remove, path)
end

-- ============================================================================
-- ✅ DEDUP HELPERS
-- ============================================================================

local function MakeDedupKey(bid, path)
    return tostring(bid or 0) .. "|" .. tostring(path or "nil")
end

AutoFeedback.Helper.IsAlreadySent = function(bid, path)
    local key = MakeDedupKey(bid, path)
    local t = _G.__DJTeamSentCache[key]
    if not t then return false end
    if os.time() - t > AutoFeedback.Config.DedupWindow then
        _G.__DJTeamSentCache[key] = nil
        return false
    end
    return true
end

AutoFeedback.Helper.MarkSent = function(bid, path)
    _G.__DJTeamSentCache[MakeDedupKey(bid, path)] = os.time()
end

AutoFeedback.Helper.IsProcessing = function(bid, path)
    return _G.__DJTeamProcessing[MakeDedupKey(bid, path)] == true
end

AutoFeedback.Helper.LockProcessing = function(bid, path)
    _G.__DJTeamProcessing[MakeDedupKey(bid, path)] = true
end

AutoFeedback.Helper.UnlockProcessing = function(bid, path)
    _G.__DJTeamProcessing[MakeDedupKey(bid, path)] = nil
end

AutoFeedback.Helper.CleanupDedupCache = function()
    local now = os.time()
    local w = AutoFeedback.Config.DedupWindow
    for k, t in pairs(_G.__DJTeamSentCache) do
        if now - t > w then _G.__DJTeamSentCache[k] = nil end
    end
    for k, t in pairs(_G.__DJTeamRetryCount) do
        if type(t) == "table" and now - (t.ts or 0) > w then
            _G.__DJTeamRetryCount[k] = nil
        end
    end
end

-- ============================================================================
-- RANK HELPERS
-- ============================================================================

AutoFeedback.Helper.GetRankName = function(rank)
    if rank < 1700 then return "Bronze" end
    if rank < 2200 then return "Silver" end
    if rank < 2700 then return "Gold" end
    if rank < 3200 then return "Platinum" end
    if rank < 3700 then return "Diamond" end
    if rank < 4200 then return "Crown" end
    if rank < 4700 then return "Ace" end
    if rank < 5200 then return "Ace Master" end
    if rank < 5600 then return "Ace Dominator" end
    return "Conqueror"
end

AutoFeedback.Helper.MaskUID = function(uid)
    uid = tostring(uid)
    if #uid <= 3 then return uid:sub(1, 1) .. "*" end
    return uid:sub(1, 2) .. string.rep("*", #uid - 3) .. uid:sub(-1)
end

AutoFeedback.Helper.MaskName = function(name)
    name = tostring(name)
    if #name <= 2 then return name:sub(1, 1) .. "*" end
    return name:sub(1, 2) .. string.rep("*", #name - 3) .. name:sub(-1)
end

-- ============================================================================
-- PLAYER INFO / RANK / BATTLE ID / KILLS
-- ============================================================================

AutoFeedback.Helper.GetPlayerInfo = function()
    local playerName = "Unknown"
    local playerUID = "0"
    pcall(function()
        local roleData = _G.DataMgr and _G.DataMgr.roleData
        if roleData then
            if roleData.roleName then playerName = tostring(roleData.roleName)
            elseif roleData.name then playerName = tostring(roleData.name)
            elseif roleData.nickName then playerName = tostring(roleData.nickName) end
            if roleData.uid then playerUID = tostring(roleData.uid)
            elseif roleData.player_uid then playerUID = tostring(roleData.player_uid)
            elseif roleData.roleID then playerUID = tostring(roleData.roleID) end
        end
    end)
    return playerName, playerUID
end

AutoFeedback.Helper.GetRankAndSegment = function()
    local rank = 0
    local segment = 0
    pcall(function()
        local brd = _G.BP_STRUCT_BattleResultData
        local rating = brd and (brd.rating or brd.BP_STRUCT_BTRating)
        if rating then
            rank = tonumber(rating.rank_rating or rating.RankRating) or 0
            segment = tonumber(rating.new_segment or rating.NewSegment) or 0
        end
        if rank == 0 and brd then
            rank = tonumber(brd.rank_rating or brd.RankRating or brd.rankRating) or 0
        end
        if rank == 0 then
            local roleData = _G.DataMgr and _G.DataMgr.roleData
            if roleData and roleData.segment_rating then
                for _, value in pairs(roleData.segment_rating) do
                    if type(value) == "table" then
                        for _, nv in pairs(value) do
                            if type(nv) == "number" and nv > rank then rank = nv end
                        end
                    elseif type(value) == "number" and value > rank then
                        rank = value
                    end
                end
            end
        end
    end)
    return rank, segment
end

AutoFeedback.Helper.GetBattleId = function()
    local bid = 0
    pcall(function()
        local brd = _G.BP_STRUCT_BattleResultData
        if brd then
            bid = tonumber(brd.battle_id or brd.BattleId) or 0
        end
    end)
    return bid
end

AutoFeedback.Helper.GetWinnerKills = function()
    local kills = 0
    pcall(function()
        local brd = _G.BP_STRUCT_BattleResultData
        if brd then
            kills = tonumber(brd.person_kill or brd.BP_mykill or brd.kill_num) or 0
        end
        if kills == 0 then
            local likeUtil = AutoFeedback.Helper.GetModule(
                "GameLua.Mod.BaseMod.Client.Like.IngameLikeUtilClient")
            if likeUtil and type(likeUtil.GetMyPlayerState) == "function" then
                local pState = likeUtil:GetMyPlayerState()
                if pState and pState.Kills then kills = tonumber(pState.Kills) or 0 end
            end
        end
    end)
    return kills
end

-- ============================================================================
-- HUD CONTROLLER
-- ============================================================================

AutoFeedback.Helper.CreateHudController = function()
    local hidden = {}
    local HudNames = {
        "BattleChat_UIBP", "Chat_UIBP", "ChatMsg_UIBP", "TeamAvatar_UIBP",
        "Team_UIBP", "VoiceChat_UIBP", "MiniMap_UIBP", "Bag_UIBP",
        "PickUp_UIBP", "PickUpList_UIBP", "SystemChat_UIBP", "InGameChat_UIBP",
        "InGameChatPanel_UIBP", "KillFeed_UIBP", "Elimination_UIBP",
        "ChatHUD_UIBP", "ChatPanel_UIBP", "MainHUD_UIBP", "BattleHUD_UIBP"
    }
    return function(hide)
        local UIManager = _G.UIManager
        if not UIManager then return end
        if hide then
            for _, name in ipairs(HudNames) do
                local config
                if UIManager.UI_Config_InGame and UIManager.UI_Config_InGame[name] then
                    config = UIManager.UI_Config_InGame[name]
                elseif UIManager.UI_Config and UIManager.UI_Config[name] then
                    config = UIManager.UI_Config[name]
                end
                if config then
                    local view = type(UIManager.GetUI) == "function" and UIManager.GetUI(config) or nil
                    if view then
                        pcall(function()
                            if type(view.SetVisibility) == "function" then view:SetVisibility(2)
                            elseif view.UIRoot and type(view.UIRoot.SetVisibility) == "function" then
                                view.UIRoot:SetVisibility(2) end
                        end)
                        table.insert(hidden, {config = config, view = view})
                    end
                end
            end
            return
        end
        for _, item in ipairs(hidden) do
            pcall(function()
                if item.view and type(item.view.SetVisibility) == "function" then
                    item.view:SetVisibility(0)
                elseif item.view and item.view.UIRoot and type(item.view.UIRoot.SetVisibility) == "function" then
                    item.view.UIRoot:SetVisibility(0)
                end
            end)
        end
        hidden = {}
    end
end

-- ============================================================================
-- SCREENSHOT DIRECTORY
-- ============================================================================

AutoFeedback.Helper.GetScreenshotDirectory = function()
    local funcUtil = AutoFeedback.Helper.GetModule("common.func_util")
    if funcUtil and type(funcUtil.GetDir) == "function" then
        local savedDir = funcUtil.GetDir("Saved")
        if savedDir and savedDir ~= "" then return savedDir .. "/" end
    end
    local AppUtil = AutoFeedback.Helper.GetModule("common.app_util") or _G.AppUtil
    local currentPkg = nil
    pcall(function()
        if AppUtil and type(AppUtil.GetPackageName) == "function" then
            currentPkg = AppUtil.GetPackageName()
        end
    end)
    local directories = {}
    if currentPkg and currentPkg ~= "" then
        table.insert(directories, "/storage/emulated/0/Android/data/" .. currentPkg ..
            "/files/UE4Game/ShadowTrackerExtra/ShadowTrackerExtra/Saved/")
    end
    local packages = {"com.tencent.ig", "com.vng.pubgmobile", "com.pubg.krmobile",
                      "com.rekoo.pubgm", "com.pubg.imobile", "com.tencent.igfit"}
    for _, pkg in ipairs(packages) do
        if pkg ~= currentPkg then
            table.insert(directories, "/storage/emulated/0/Android/data/" .. pkg ..
                "/files/UE4Game/ShadowTrackerExtra/ShadowTrackerExtra/Saved/")
        end
    end
    table.insert(directories, "/storage/emulated/0/")
    for _, dir in ipairs(directories) do
        local success = false
        pcall(function()
            local testPath = dir .. "test_DJTeam.tmp"
            local f = io.open(testPath, "w")
            if f then f:close(); os.remove(testPath); success = true end
        end)
        if success then return dir end
    end
    return directories[1] or "/storage/emulated/0/"
end

-- ============================================================================
-- MODE DETECTOR
-- ============================================================================

_G.__LastModeName = _G.__LastModeName or ""
_G.__LastModeInfo = _G.__LastModeInfo or {
    raw = "", mode = "", view = "", team = "", map = "",
    battle_type = 0, sub_mode = 0, map_id = 0,
}

_G.__DJTeamModeStorage = _G.__DJTeamModeStorage or {
    mode = "", timestamp = 0, battle_id = 0, sub_mode = 0,
}

local SubModeMap = {
    [2001] = "Classic Solo",     [2002] = "Classic Duo",     [2003] = "Classic Squad",
    [2101] = "Ranked Solo",      [2102] = "Ranked Duo",      [2103] = "Ranked Squad",
    [2201] = "Arena Solo",       [2202] = "Arena Duo",       [2203] = "Arena Squad",
    [2301] = "EvoGround Solo",   [2302] = "EvoGround Duo",   [2303] = "EvoGround Squad",
    [2311] = "Unranked Solo",    [2312] = "Unranked Duo",    [2313] = "Unranked Squad",
    [2401] = "Metro Solo",       [2402] = "Metro Duo",       [2403] = "Metro Squad",
    [2501] = "Payload Solo",     [2502] = "Payload Duo",     [2503] = "Payload Squad",
    [2601] = "Zombie Solo",      [2602] = "Zombie Duo",      [2603] = "Zombie Squad",
}

local MapIdMap = {
    [5001] = "Erangel", [5002] = "Miramar", [5003] = "Sanhok",
    [5004] = "Vikendi", [5005] = "Livik",   [5006] = "Karakin",
    [5007] = "Nusa",    [5008] = "Haven",
    [5020] = "Arena",   [5021] = "Warehouse", [5022] = "Arena", [5023] = "Arena",
}

local function ParseTeamModeName(rawName)
    if not rawName or rawName == "" then return nil end
    local info = { raw = rawName, mode = "", view = "", team = "", map = "" }
    local view = rawName:match("%((%u+)%)")
    if view then info.view = view end
    local parts = {}
    for part in rawName:gmatch("([^%-]+)") do
        local trimmed = part:gsub("^%s+", ""):gsub("%s+$", "")
        if trimmed ~= "" then table.insert(parts, trimmed) end
    end
    if parts[1] then info.mode = parts[1]:gsub("%s*%b()", ""):gsub("^%s+", ""):gsub("%s+$", "") end
    if parts[2] then info.team = parts[2] end
    if parts[3] then info.map = parts[3] end
    return info
end

AutoFeedback.Helper.GetModeFromGameplay = function()
    local modeName = ""
    local subMode, mapId = 0, 0
    local current_battle_id = AutoFeedback.Helper.GetBattleId()

    pcall(function()
        local brd = _G.BP_STRUCT_BattleResultData
        if not brd then return end
        modeName = brd.TeamModeName or brd.BP_TeamModeName
                or brd.ModeName or brd.mode_name or ""
        subMode = tonumber(brd.sub_mode_group or brd.sub_mode or brd.SubModeId) or 0
        mapId   = tonumber(brd.map_id or brd.MapId) or 0
    end)
    if modeName ~= "" then return modeName end

    if current_battle_id > 0 and _G.__DJTeamModeCache[current_battle_id] then
        return _G.__DJTeamModeCache[current_battle_id].mode
    end

    local storage = _G.__DJTeamModeStorage
    if storage and storage.mode ~= "" then
        local age = os.time() - (storage.timestamp or 0)
        local same_match = (current_battle_id > 0 and storage.battle_id == current_battle_id)
            or (current_battle_id == 0)
        if age < 900 and same_match then return storage.mode end
    end

    if _G.__LastModeName and _G.__LastModeName ~= "" then return _G.__LastModeName end

    if subMode > 0 then
        return (SubModeMap[subMode] or ("Mode " .. subMode))
             .. " - " .. (MapIdMap[mapId] or ("Map " .. mapId))
    end

    return ""
end

AutoFeedback.Helper.GetFormattedMode = function()
    local freshName = AutoFeedback.Helper.GetModeFromGameplay()
    if freshName and freshName ~= "" then
        _G.__LastModeName = freshName
        local info = ParseTeamModeName(freshName)
        if info and info.mode ~= "" then
            _G.__LastModeInfo = info
            return string.format("%s (%s) - %s - %s",
                info.mode,
                info.view ~= "" and info.view or "TPP",
                info.team ~= "" and info.team or "Solo",
                info.map  ~= "" and info.map  or "Unknown")
        end
        return freshName
    end
    local info = _G.__LastModeInfo
    if info and info.mode and info.mode ~= "" then
        return string.format("%s (%s) - %s - %s",
            info.mode,
            info.view ~= "" and info.view or "TPP",
            info.team ~= "" and info.team or "Solo",
            info.map  ~= "" and info.map  or "Unknown")
    end
    return "Mode Unknown"
end

-- ============================================================================
-- TEMPLATE CAPTION
-- ============================================================================

local FeedbackCaptionTemplate =
    "<b>🏆 ✨JINSHIFORYOU FEEDBACK✨ 🏆</b>\n\n" ..
    "<b>👤 PLAYER INFO</b>\n" ..
    "<b>├─ Name   :</b> <b>%s</b>\n" ..
    "<b>├─ UID    :</b> <b>%s</b>\n" ..
    "<b>└─ Time   :</b> <b>%s</b>\n\n" ..
    "<b>🎮 MATCH INFO</b>\n" ..
    "<b>├─ Mode   :</b> <b>%s</b>\n" ..
    "<b>├─ Result :</b> <b>🎯 %d Kills 🍗</b>\n" ..
    "<b>├─ Rank   :</b> <b>%s</b>\n" ..
    "<b>└─ Source By :</b> <b>@Jinshiforyou ⚡</b>\n\n" ..
    "<b>🔥 STATUS : ACTIVE &amp; SECURE 🔥</b>"

local function EscapeFeedbackHtml(value)
    return tostring(value or ""):gsub("&", "&amp;"):gsub("<", "&lt;"):gsub(">", "&gt;")
end

-- ============================================================================
-- ✅ SEND FEEDBACK NOW — dengan dedup + lock + retry
-- ============================================================================

AutoFeedback.Helper.SendFeedbackNow = function(path, kills, rank, segment, modeOverride, battleIdOverride)
    local bid = tonumber(battleIdOverride) or 0
    local key = MakeDedupKey(bid, path)

    if bid == 0 then
        return false
    end

    if AutoFeedback.Helper.IsAlreadySent(bid, path) then
        return false
    end

    if AutoFeedback.Helper.IsProcessing(bid, path) then
        return false
    end
    AutoFeedback.Helper.LockProcessing(bid, path)

    local rc = _G.__DJTeamRetryCount[key]
    if not rc then
        rc = { count = 0, ts = os.time() }
        _G.__DJTeamRetryCount[key] = rc
    end
    rc.count = rc.count + 1
    if rc.count > AutoFeedback.Config.MaxRetry then
        AutoFeedback.Helper.UnlockProcessing(bid, path)
        AutoFeedback.Helper.MarkSent(bid, path)
        return false
    end

    local ok, err = pcall(function()
        kills   = tonumber(kills) or 0
        rank    = tonumber(rank) or 0
        segment = tonumber(segment) or 0

        local playerName, playerUID = AutoFeedback.Helper.GetPlayerInfo()
        local censoredName = AutoFeedback.Helper.MaskName(playerName)
        local censoredUID  = AutoFeedback.Helper.MaskUID(playerUID)

        local formattedMode
        if modeOverride and modeOverride ~= "" then
            local info = ParseTeamModeName(modeOverride)
            if info and info.mode ~= "" then
                formattedMode = string.format("%s (%s) - %s - %s",
                    info.mode,
                    info.view ~= "" and info.view or "TPP",
                    info.team ~= "" and info.team or "Solo",
                    info.map  ~= "" and info.map  or "Unknown")
            else
                formattedMode = modeOverride
            end
        else
            formattedMode = AutoFeedback.Helper.GetFormattedMode()
        end

        local caption = string.format(
            FeedbackCaptionTemplate,
            EscapeFeedbackHtml(censoredName), EscapeFeedbackHtml(censoredUID),
            os.date("%H:%M:%S | %d/%m/%Y"),
            EscapeFeedbackHtml(formattedMode:gsub("Mode Klasik", "Classic Mode")), kills,
            EscapeFeedbackHtml(AutoFeedback.Helper.GetRankName(rank)))

        local file_removed = false
        local function safe_remove()
            if not file_removed and path then
                file_removed = true
                AutoFeedback.Helper.RemoveFile(path)
            end
        end

        local imageData = ""
        if path then imageData = AutoFeedback.Helper.ReadFile(path) end

        local httpManager = AutoFeedback.Helper.GetModule("client.slua.logic.http.http_manager")
        if not httpManager or type(httpManager.Post) ~= "function" then
            AutoFeedback.Helper.Notify("[JINSHIFORYOU] HTTP not found!")
            safe_remove()
            AutoFeedback.Helper.UnlockProcessing(bid, path)
            return
        end

        AutoFeedback.Helper.Notify("[JINSHIFORYOU] Uploading...")

        local encodedCaption = AutoFeedback.Helper.UrlEncode(caption)
        local encodedImage = ""
        if #imageData > 0 then
            encodedImage = AutoFeedback.Helper.Base64Encode(imageData)
            encodedImage = encodedImage:gsub("%+", "%%2B"):gsub("/", "%%2F"):gsub("=", "%%3D")
        end

        local body
        if #encodedImage > 0 then
            body = "base64_image=" .. encodedImage .. "&caption=" .. encodedCaption
        else
            body = "caption=" .. encodedCaption
        end

        local postOk, postErr = pcall(function()
            httpManager:Post(
                AutoFeedback.Config.ServerURL,
                {["Content-Type"] = "application/x-www-form-urlencoded"},
                body, nil,
                function(success, _, response, errorMessage)
                    pcall(function()
                        local respStr = tostring(response or "")
                        local errStr = tostring(errorMessage or "")
                        if success and respStr:find('"status":%s*true') then
                            AutoFeedback.Helper.Notify("[JINSHIFORYOU] ✅ Sent!")
                            AutoFeedback.Helper.MarkSent(bid, path)
                            _G.__DJTeamRetryCount[key] = nil
                        else
                            AutoFeedback.Helper.Notify("[JINSHIFORYOU] ❌ Error: " ..
                                (respStr ~= "" and respStr or errStr):sub(1, 50))
                        end
                        AutoFeedback.Helper.UnlockProcessing(bid, path)
                        safe_remove()
                    end)
                end,
                60)
        end)

        if not postOk then
            AutoFeedback.Helper.UnlockProcessing(bid, path)
            safe_remove()
        end

        local ticker = AutoFeedback.Helper.GetModule("common.time_ticker")
        if ticker and ticker.AddTimerOnce then
            ticker.AddTimerOnce(30.0, function()
                safe_remove()
                AutoFeedback.Helper.UnlockProcessing(bid, path)
            end)
        end
    end)

    if not ok then
        AutoFeedback.Helper.UnlockProcessing(bid, path)
    end

    return true
end

function AutoFeedback.SendFeedback(path, kills, rank, segment)
    return AutoFeedback.Helper.SendFeedbackNow(path, kills, rank, segment, nil, 0)
end

-- ============================================================================
-- ✅ PUSH TO QUEUE
-- ============================================================================

AutoFeedback.Helper.PushToQueue = function(path, kills, rank, segment)
    local bid = AutoFeedback.Helper.GetBattleId()

    if bid == 0 and _G.__DJTeamModeStorage and _G.__DJTeamModeStorage.battle_id then
        bid = tonumber(_G.__DJTeamModeStorage.battle_id) or 0
    end

    if bid > 0 and AutoFeedback.Helper.IsAlreadySent(bid, path) then
        return false
    end

    for _, item in ipairs(_G.__DJTeamPendingQueue) do
        if item.battle_id == bid and item.path == path then
            return false
        end
    end

    table.insert(_G.__DJTeamPendingQueue, {
        battle_id = bid,
        path      = path,
        kills     = kills,
        rank      = rank,
        segment   = segment,
        ts        = os.time(),
    })

    AutoFeedback.Helper.StartQueueWorker()
    return true
end

-- ============================================================================
-- ✅ START QUEUE WORKER (single instance)
-- ============================================================================

AutoFeedback.Helper.StartQueueWorker = function()
    if _G.__DJTeamWorkerTimerInstalled then
        return
    end

    local ticker = AutoFeedback.Helper.GetModule("common.time_ticker")
    if not ticker then return end

    if type(ticker.AddTimerLoop) == "function" then
        local ok = pcall(function()
            ticker.AddTimerLoop(function()
                local now = os.time()
                if now - _G.__DJTeamLastProcessQueue >= AutoFeedback.Config.WorkerInterval then
                    _G.__DJTeamLastProcessQueue = now
                    pcall(AutoFeedback.Helper.ProcessQueue)
                end
            end, AutoFeedback.Config.WorkerInterval)
        end)
        if ok then
            _G.__DJTeamWorkerTimerInstalled = true
            return
        end
    end

    if type(ticker.AddTimerOnce) == "function" then
        local function tick()
            local now = os.time()
            if now - _G.__DJTeamLastProcessQueue >= AutoFeedback.Config.WorkerInterval then
                _G.__DJTeamLastProcessQueue = now
                pcall(AutoFeedback.Helper.ProcessQueue)
            end
            local t = AutoFeedback.Helper.GetModule("common.time_ticker")
            if t and t.AddTimerOnce then
                pcall(t.AddTimerOnce, AutoFeedback.Config.WorkerInterval, tick)
            end
        end
        local ok = pcall(ticker.AddTimerOnce, AutoFeedback.Config.WorkerInterval, tick)
        if ok then
            _G.__DJTeamWorkerTimerInstalled = true
            return
        end
    end
end

-- ============================================================================
-- ✅ PROCESS QUEUE
-- ============================================================================

AutoFeedback.Helper.ProcessQueue = function()
    if _G.__DJTeamWorkerRunning then
        return
    end
    _G.__DJTeamWorkerRunning = true

    local now = os.time()
    local i = 1

    while i <= #_G.__DJTeamPendingQueue do
        local item = _G.__DJTeamPendingQueue[i]
        local aged = now - item.ts

        local cached = nil
        if item.battle_id > 0 then
            cached = _G.__DJTeamModeCache[item.battle_id]
        end

        if not cached and _G.__DJTeamModeCache["__latest__"] then
            local latest = _G.__DJTeamModeCache["__latest__"]
            if math.abs(latest.ts - item.ts) < 30 then
                cached = latest
            end
        end

        if cached and cached.mode and cached.mode ~= "" then
            local sent = AutoFeedback.Helper.SendFeedbackNow(
                item.path, item.kills, item.rank, item.segment,
                cached.mode, item.battle_id)

            if sent then
                table.remove(_G.__DJTeamPendingQueue, i)
                if item.battle_id > 0 then
                    _G.__DJTeamModeCache[item.battle_id] = nil
                end
            else
                i = i + 1
            end

        elseif aged >= AutoFeedback.Config.ModeWaitTimeout then
            local fallbackMode = (_G.__LastModeName ~= "" and _G.__LastModeName) or "Mode Unknown"
            local sent = AutoFeedback.Helper.SendFeedbackNow(
                item.path, item.kills, item.rank, item.segment,
                fallbackMode, item.battle_id)

            if sent then
                table.remove(_G.__DJTeamPendingQueue, i)
            else
                i = i + 1
            end
        else
            i = i + 1
        end
    end

    _G.__DJTeamWorkerRunning = false
end

-- ============================================================================
-- CAPTURE AND PUSH TO QUEUE
-- ============================================================================

AutoFeedback.Helper.CaptureAndSend = function(kills, rank, segment)
    local dir = AutoFeedback.Helper.GetScreenshotDirectory()
    local path = dir .. string.format("DJTeam_%s.jpg", os.time())

    local ScreenshotMaker = import("ScreenshotMaker")
    if not ScreenshotMaker then
        AutoFeedback.Helper.PushToQueue(nil, kills, rank, segment)
        return
    end

    local uiUtil = AutoFeedback.Helper.GetModule("client.common.ui_util")
    local gameInstance = uiUtil and uiUtil.GetGameInstance and uiUtil.GetGameInstance()
    local enginePreTick = gameInstance and gameInstance.EnginePreTick

    if not enginePreTick or type(enginePreTick.Add) ~= "function" then
        AutoFeedback.Helper.PushToQueue(nil, kills, rank, segment)
        return
    end

    enginePreTick:Add(function()
        local actualPath = ScreenshotMaker.MakePictureByName(path, true)
        if type(enginePreTick.Clear) == "function" then enginePreTick:Clear() end
        if actualPath and actualPath ~= "" then path = actualPath end

        local attempts = 0
        local function CheckCapture()
            attempts = attempts + 1
            local captured = false
            pcall(function() captured = ScreenshotMaker.HasCaptured(path) end)

            if captured then
                pcall(ScreenshotMaker.ResizePicture, path, 0.6, path)

                local ticker = AutoFeedback.Helper.GetModule("common.time_ticker")
                if ticker and ticker.AddTimerOnce then
                    ticker.AddTimerOnce(2.0, function()
                        if #AutoFeedback.Helper.ReadFile(path) > 0 then
                            AutoFeedback.Helper.PushToQueue(path, kills, rank, segment)
                        else
                            AutoFeedback.Helper.PushToQueue(nil, kills, rank, segment)
                        end
                    end)
                else
                    AutoFeedback.Helper.PushToQueue(path, kills, rank, segment)
                end
            elseif attempts < 15 then
                local ticker = AutoFeedback.Helper.GetModule("common.time_ticker")
                if ticker and ticker.AddTimerOnce then
                    ticker.AddTimerOnce(1, CheckCapture)
                end
            else
                AutoFeedback.Helper.PushToQueue(nil, kills, rank, segment)
            end
        end

        local ticker = AutoFeedback.Helper.GetModule("common.time_ticker")
        if ticker and ticker.AddTimerOnce then
            ticker.AddTimerOnce(1, CheckCapture)
        end
    end)
end

-- ============================================================================
-- INSTALL HOOKS
-- ============================================================================

AutoFeedback.Helper.InstallHooks = function()
    local ok, err = pcall(function()
        local UIManager = _G.UIManager
        if not UIManager or not UIManager.ShowUI then
            return
        end
        if UIManager.__DJTeamHooked then
            return
        end

        local originalShowUI = UIManager.ShowUI
        UIManager.ShowUI = function(config, params, ...)
            local result = originalShowUI(config, params, ...)

            pcall(function()
                local ctype = type(config)
                local cname = "?"
                if ctype == "string" then
                    cname = config
                elseif ctype == "table" then
                    cname = tostring(config.name or config.Path or config.UIName
                        or config.__name or "table:" .. tostring(config))
                end

                local cname_lower = cname:lower()

                if type(params) == "table" then
                    local modeName = params.BP_TeamModeName or params.TeamModeName
                    if modeName and modeName ~= "" then
                        local battle_id = tonumber(params.battle_id or params.BattleId) or 0

                        if battle_id > 0 then
                            _G.__DJTeamModeCache[battle_id] = {
                                mode = modeName,
                                ts   = os.time(),
                            }
                        else
                            _G.__DJTeamModeCache["__latest__"] = {
                                mode = modeName,
                                ts   = os.time(),
                            }
                        end

                        _G.__DJTeamModeStorage.mode = modeName
                        _G.__DJTeamModeStorage.timestamp = os.time()
                        _G.__DJTeamModeStorage.battle_id = battle_id
                        _G.__DJTeamModeStorage.sub_mode = tonumber(params.sub_mode or params.SubModeId) or 0
                        _G.__LastModeName = modeName
                    end
                end

                local inGameConfig = UIManager.UI_Config_InGame
                if not inGameConfig then return end

                local isBattleResultUI = false
                if config == inGameConfig.GameOverCountDown_UIBP then isBattleResultUI = true
                elseif config == inGameConfig.BattleResult_UIBP then isBattleResultUI = true
                elseif config == inGameConfig.BattleResultRanking_UIBP then isBattleResultUI = true
                elseif config == inGameConfig.BattleResultShowMVP_UIBP then isBattleResultUI = true
                end

                if not isBattleResultUI and cname ~= "?" then
                    if cname_lower:find("battleresult") or cname_lower:find("gameovercountdown")
                        or cname_lower:find("resultsranking") then
                        isBattleResultUI = true
                    end
                end

                if isBattleResultUI then
                    local isWinner = false
                    if type(params) == "table" then
                        if params.Reason == "win" or params.ShowedWinLogo then
                            isWinner = true
                        elseif tonumber(params.team_rank) == 1 then
                            isWinner = true
                        end
                    end

                    if AutoFeedback.Config.TestMode then
                        isWinner = true
                    end

                    if isWinner then
                        local brd = _G.BP_STRUCT_BattleResultData
                        local bid = brd and tonumber(brd.battle_id or brd.BattleId) or 0
                        local triggerKey = "trigger_" .. tostring(bid)

                        if bid > 0 and _G.__DJTeamSentCache[triggerKey] then
                            return
                        end

                        if bid > 0 then
                            _G.__DJTeamSentCache[triggerKey] = os.time()
                        end

                        local ticker = AutoFeedback.Helper.GetModule("common.time_ticker")
                        if ticker and ticker.AddTimerOnce then
                            ticker.AddTimerOnce(2.0, function()
                                local kills = AutoFeedback.Helper.GetWinnerKills()
                                AutoFeedback.ProcessWin(kills)
                            end)
                        else
                            AutoFeedback.ProcessWin(AutoFeedback.Helper.GetWinnerKills())
                        end
                    end
                end
            end)

            return result
        end

        pcall(function()
            if UIManager.GetUI and not UIManager.__DJTeamGetUIHooked then
                local origGetUI = UIManager.GetUI
                UIManager.GetUI = function(self, config, ...)
                    local result = origGetUI(self, config, ...)
                    return result
                end
                UIManager.__DJTeamGetUIHooked = true
            end
        end)

        UIManager.__DJTeamHooked = true
        AutoFeedback.Hooked = true
    end)

    -- HOOK 3: BattleResultDataLogic
    pcall(function()
        local resultLogic = AutoFeedback.Helper.GetModule(
            "GameLua.Mod.BaseMod.Client.BattleResult.BattleResultData.BattleResultDataLogic", false)
        if resultLogic and type(resultLogic.GetBattleResultData) == "function"
            and not resultLogic.__DJTeamHooked then
            local origGet = resultLogic.GetBattleResultData
            resultLogic.GetBattleResultData = function(self, ...)
                local result = origGet(self, ...)
                pcall(function()
                    if result then
                        local modeName = result.TeamModeName or result.BP_TeamModeName
                        if modeName and modeName ~= "" then
                            local bid = tonumber(result.battle_id or result.BattleId) or 0
                            if bid > 0 then
                                _G.__DJTeamModeCache[bid] = { mode = modeName, ts = os.time() }
                            else
                                _G.__DJTeamModeCache["__latest__"] = { mode = modeName, ts = os.time() }
                            end
                            _G.__DJTeamModeStorage.mode = modeName
                            _G.__DJTeamModeStorage.timestamp = os.time()
                            _G.__LastModeName = modeName
                        end
                    end
                end)
                return result
            end
            resultLogic.__DJTeamHooked = true
        end
    end)
end

-- ============================================================================
-- PROCESS WIN
-- ============================================================================

function AutoFeedback.ProcessWin(kills)
    kills = tonumber(kills) or 0
    local rank, segment = AutoFeedback.Helper.GetRankAndSegment()

    if AutoFeedback.Config.TestMode then
        if kills <= 0 then kills = 3 end
        if rank < 1700 then rank = 4200 end
    else
        if kills <= 5 then
            return
        end
        if rank > 0 and rank < 1700 then
            return
        end
    end

    AutoFeedback.Helper.Notify("[JINSHIFORYOU] Processing...")

    if not AutoFeedback.Config.RequireScreenshot then
        AutoFeedback.Helper.PushToQueue(nil, kills, rank, segment)
        return
    end

    local setHudHidden = AutoFeedback.Helper.CreateHudController()
    if setHudHidden then setHudHidden(true) end

    AutoFeedback.Helper.CaptureAndSend(kills, rank, segment)
end

-- ============================================================================
-- INSTALL
-- ============================================================================

function AutoFeedback.Install()
    _G.__DJTeamWorkerTimerInstalled = false
    _G.__DJTeamWorkerRunning = false
    _G.__DJTeamLastProcessQueue = 0

    local ticker = AutoFeedback.Helper.GetModule("common.time_ticker")

    if ticker and type(ticker.AddTimerOnce) == "function" then
        ticker.AddTimerOnce(0.1, function()
            AutoFeedback.Helper.InstallHooks()
            AutoFeedback.Helper.StartQueueWorker()
        end)
    else
        AutoFeedback.Helper.InstallHooks()
        AutoFeedback.Helper.StartQueueWorker()
    end

    if ticker and type(ticker.AddTimerLoop) == "function" then
        pcall(function()
            ticker.AddTimerLoop(function()
                pcall(AutoFeedback.Helper.CleanupDedupCache)
            end, 300)
        end)
    end

    if AutoFeedback.Config.TestMode and ticker and ticker.AddTimerOnce then
        ticker.AddTimerOnce(30.0, function()
            AutoFeedback.ProcessWin(10)
        end)
    end
end

AutoFeedback.Base64Encode = AutoFeedback.Helper.Base64Encode
AutoFeedback.UrlEncode = AutoFeedback.Helper.UrlEncode
AutoFeedback.GetRankName = AutoFeedback.Helper.GetRankName
_G.DJTeam_AutoFeedbackRecovered = AutoFeedback

AutoFeedback.Install()

return M
