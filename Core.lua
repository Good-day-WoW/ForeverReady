-- ForeverReady (v2.0) — светофор готовности к подземелью и рейду
-- Клиент: WoW: Forever, Interface 16001 (современный Retail-совместимый API)
-- Стиль: чистые текстуры (ApplySolidBox / SetBoxColors), без Backdrop

local ADDON_NAME, FR = ...
local IS_RU = (GetLocale() == "ruRU")
local ADDON_VERSION = "2.0"

local SCALE_MIN, SCALE_MAX, SCALE_STEP = 90, 130, 10

-- ==========================================================
-- Локализация
-- ==========================================================

local L = IS_RU and {
    TITLE               = "ForeverReady",
    SUBTITLE            = "Светофор готовности • %s",
    LOADED              = "|cff00ff96ForeverReady v%s загружен.|r Нажми на записку у миникарты или введи /fr",

    MINIMAP_TT          = "Клик: открыть светофор готовности (/fr)",
    MINIMAP_SHIFT       = "Shift+клик: сводка готовности в чат",
    MINIMAP_DRAG        = "Зажать ЛКМ: переместить вокруг миникарты",
    MSG_MM_HIDDEN       = "|cff00ff96ForeverReady:|r кнопка у миникарты скрыта. Вернуть: /fr minimap",
    MSG_MM_SHOWN        = "|cff00ff96ForeverReady:|r кнопка у миникарты снова видна.",

    THEME_BTN           = "Тема: %s",
    THEME_TT            = "Нажми, чтобы переключить стиль окна",
    THEME_GOLD          = "Золото",
    THEME_SLATE         = "Графит",
    THEME_DARK          = "Уголь",
    THEME_EMERALD       = "Изумруд",

    SCALE_BTN           = "Масштаб %d%%",
    SCALE_TT            = "Масштаб окна: ЛКМ — крупнее, ПКМ — мельче (90-130%)",

    PRESET_DUNGEON      = "Подземелье",
    PRESET_RAID1        = "Рейд: MC / Ony / BWL",
    PRESET_RAID2        = "Рейд: AQ40 / Naxx",
    PRESET_TT           = "%s\nНормы: прочность ≥ %d%%, свободных слотов ≥ %d, зелий ≥ %d",

    BTN_CHECK           = "Проверить",
    BTN_REPORT          = "Отчёт в чат",
    REPORT_TT           = "Сводка готовности: клик — в чат, Shift+клик — в рейд или группу",
    FEEDBACK_URL        = "Фидбек: boosty.to/good_day_wow",

    CHK_DURA            = "Прочность экипировки",
    CHK_BAGS            = "Свободное место в сумках",
    CHK_ENCH            = "Чарки и накладки",
    CHK_AMMO            = "Боеприпасы и реагенты",
    CHK_BUFFS           = "Расходники и баффы",
    CHK_POTIONS         = "Зелья и бинты",

    STATUS_OK           = "|cff33ff66ОК|r",
    STATUS_WARN         = "|cffffd100ВНИМАНИЕ|r",
    STATUS_BAD          = "|cffff5555ПРОБЛЕМА|r",

    DETAIL_DURA         = "мин %d%% • сред. %d%%",
    DETAIL_BAGS         = "%d свободных слотов",
    DETAIL_ENCH         = "%d из %d зачаровано",
    DETAIL_AMMO         = "Боеприпасы: %d",
    DETAIL_REAGENTS     = "Реагенты: %d из %d",
    DETAIL_BUFFS        = "Еда: %s • Эликсир: %s • Оружие: %s",
    DETAIL_POTIONS      = "Зелья: %d • Бинты: %d",
    DETAIL_NOT_REQUIRED = "не требуется",
    DETAIL_NO_DATA      = "нет данных",

    YES                 = "да",
    NO                  = "нет",

    WARN_DURA           = "%d предметов ниже %d%%",
    WARN_BAGS           = "меньше %d слотов",
    WARN_ENCH           = "нет чарки: %s",
    WARN_AMMO           = "мало боеприпасов: %d / %d",
    WARN_REAGENT        = "нет реагента: %s",
    WARN_FOOD           = "нет баффа еды",
    WARN_ELIXIR         = "нет эликсира/фласки",
    WARN_WEAPON         = "оружие без улучшения",
    WARN_POTIONS        = "мало зелий: %d / %d",
    WARN_BANDAGES       = "мало бинтов: %d / %d",

    TT_ENCH             = "Слоты без чарки:",
    TT_LOW_DURA         = "Предметы с низкой прочностью:",
    TT_AMMO             = "Боеприпасы и реагенты:",
    TT_BUFFS            = "Активные улучшения:",
    TT_NONE             = "Всё в порядке.",
    TT_HINT             = "Нажми «Проверить», чтобы обновить",

    HINT_DURA           = "Норма пресета: прочность не ниже %d%%",
    HINT_BAGS           = "Норма пресета: не меньше %d свободных слотов",
    HINT_ENCH           = "Проверяются: оружие, нагрудник, плащ, наручи, перчатки, штаны и сапоги",
    HINT_AMMO           = "Проверяются боеприпасы и классовые реагенты в сумках",
    HINT_BUFFS          = "Проверяются бафф еды, эликсир/фласка и временное улучшение оружия",
    HINT_POTIONS        = "Норма пресета: зелий ≥ %d, бинтов ≥ %d",

    VERDICT_READY       = "ГОТОВ К ВЫХОДУ",
    VERDICT_WARN        = "ПОЧТИ ГОТОВ — %d замеч.",
    VERDICT_BAD         = "НЕ ГОТОВ — %d замеч.",
    VERDICT_SUB         = "• в норме %d из %d",

    REPORT_TITLE        = "|cff00ff96ForeverReady:|r «%s» — в норме %d из %d",
    REPORT_LINE         = "  %s: %s — %s",
    REPORT_CHAT_TITLE   = "ForeverReady: %s — %d/%d проверок в норме",
    REPORT_CHAT_LINE    = "%s: %s",
    REPORT_CHAT_OK      = "ок",
    REPORT_CHAT_WARN    = "внимание",
    REPORT_CHAT_BAD     = "проблема",
    MSG_REPORT_RAID     = "|cff00ff96ForeverReady:|r сводка отправлена в рейд-чат.",
    MSG_REPORT_PARTY    = "|cff00ff96ForeverReady:|r сводка отправлена в чат группы.",
    MSG_REPORT_SOLO     = "|cffffd100ForeverReady:|r ты не в группе — сводка выведена только локально.",
    MSG_RESET           = "|cff00ff96ForeverReady:|r позиция окна сброшена.",

    SLOT_MAINHAND       = "Оружие",
    SLOT_CHEST          = "Нагрудник",
    SLOT_BACK           = "Плащ",
    SLOT_WRIST          = "Наручи",
    SLOT_HANDS          = "Перчатки",
    SLOT_LEGS           = "Штаны",
    SLOT_FEET           = "Сапоги",

    ITEM_FALLBACK       = "предмет #%d",
    AMMO_HUNTER         = "Стрелы/пули: %d",
    AMMO_THROWN         = "Метательное: %d",
    REAGENT_LINE        = "%s: %d / %d",
    BUFF_LINE           = "%s: %s",
    LABEL_FOOD          = "Еда",
    LABEL_ELIXIR        = "Эликсир",
    LABEL_WEAPON        = "Оружие",
    WEAPON_TEMP         = "временное улучшение",
    WEAPON_PERM         = "постоянная чарка",
    WEAPON_NONE         = "нет улучшения",

    HELP                = "|cff00ff96ForeverReady v%s|r\n/fr — открыть или закрыть светофор готовности\n/fr report — сводка в чат (Shift — в рейд или группу)\n/fr reset — сбросить позицию окна\n/fr minimap — показать или скрыть кнопку у миникарты",
} or {
    TITLE               = "ForeverReady",
    SUBTITLE            = "Ready-check traffic light • %s",
    LOADED              = "|cff00ff96ForeverReady v%s loaded.|r Click the note near the minimap or type /fr",

    MINIMAP_TT          = "Click: open the ready check (/fr)",
    MINIMAP_SHIFT       = "Shift+click: ready summary to chat",
    MINIMAP_DRAG        = "Hold left mouse: move around the minimap",
    MSG_MM_HIDDEN       = "|cff00ff96ForeverReady:|r minimap button hidden. Restore with /fr minimap",
    MSG_MM_SHOWN        = "|cff00ff96ForeverReady:|r minimap button is visible again.",

    THEME_BTN           = "Theme: %s",
    THEME_TT            = "Click to switch the window style",
    THEME_GOLD          = "Gold",
    THEME_SLATE         = "Slate",
    THEME_DARK          = "Dark",
    THEME_EMERALD       = "Emerald",

    SCALE_BTN           = "Scale %d%%",
    SCALE_TT            = "Window scale: left click — bigger, right click — smaller (90-130%)",

    PRESET_DUNGEON      = "Dungeon",
    PRESET_RAID1        = "Raid: MC / Ony / BWL",
    PRESET_RAID2        = "Raid: AQ40 / Naxx",
    PRESET_TT           = "%s\nNorms: durability ≥ %d%%, free slots ≥ %d, potions ≥ %d",

    BTN_CHECK           = "Check",
    BTN_REPORT          = "Report to chat",
    REPORT_TT           = "Ready summary: click — to chat, Shift+click — to raid or party",
    FEEDBACK_URL        = "Feedback: boosty.to/good_day_wow",

    CHK_DURA            = "Gear durability",
    CHK_BAGS            = "Free bag space",
    CHK_ENCH            = "Enchants and armor kits",
    CHK_AMMO            = "Ammo and reagents",
    CHK_BUFFS           = "Consumables and buffs",
    CHK_POTIONS         = "Potions and bandages",

    STATUS_OK           = "|cff33ff66OK|r",
    STATUS_WARN         = "|cffffd100WARNING|r",
    STATUS_BAD          = "|cffff5555PROBLEM|r",

    DETAIL_DURA         = "min %d%% • avg %d%%",
    DETAIL_BAGS         = "%d free slots",
    DETAIL_ENCH         = "%d of %d enchanted",
    DETAIL_AMMO         = "Ammo: %d",
    DETAIL_REAGENTS     = "Reagents: %d of %d",
    DETAIL_BUFFS        = "Food: %s • Elixir: %s • Weapon: %s",
    DETAIL_POTIONS      = "Potions: %d • Bandages: %d",
    DETAIL_NOT_REQUIRED = "not required",
    DETAIL_NO_DATA      = "no data",

    YES                 = "yes",
    NO                  = "no",

    WARN_DURA           = "%d items below %d%%",
    WARN_BAGS           = "less than %d slots",
    WARN_ENCH           = "missing enchant: %s",
    WARN_AMMO           = "low ammo: %d / %d",
    WARN_REAGENT        = "missing reagent: %s",
    WARN_FOOD           = "no food buff",
    WARN_ELIXIR         = "no elixir/flask",
    WARN_WEAPON         = "weapon has no upgrade",
    WARN_POTIONS        = "low potions: %d / %d",
    WARN_BANDAGES       = "low bandages: %d / %d",

    TT_ENCH             = "Slots without enchant:",
    TT_LOW_DURA         = "Low durability items:",
    TT_AMMO             = "Ammo and reagents:",
    TT_BUFFS            = "Active upgrades:",
    TT_NONE             = "Everything is fine.",
    TT_HINT             = "Press «Check» to refresh",

    HINT_DURA           = "Preset norm: durability at least %d%%",
    HINT_BAGS           = "Preset norm: at least %d free slots",
    HINT_ENCH           = "Checked: weapon, chest, back, wrist, hands, legs and feet",
    HINT_AMMO           = "Ammo and class reagents in your bags are checked",
    HINT_BUFFS          = "Food buff, elixir/flask and temporary weapon upgrade are checked",
    HINT_POTIONS        = "Preset norm: potions ≥ %d, bandages ≥ %d",

    VERDICT_READY       = "READY TO GO",
    VERDICT_WARN        = "ALMOST READY — %d issues",
    VERDICT_BAD         = "NOT READY — %d issues",
    VERDICT_SUB         = "• %d of %d checks passed",

    REPORT_TITLE        = "|cff00ff96ForeverReady:|r \"%s\" — %d of %d checks passed",
    REPORT_LINE         = "  %s: %s — %s",
    REPORT_CHAT_TITLE   = "ForeverReady: %s — %d/%d checks passed",
    REPORT_CHAT_LINE    = "%s: %s",
    REPORT_CHAT_OK      = "ok",
    REPORT_CHAT_WARN    = "warning",
    REPORT_CHAT_BAD     = "problem",
    MSG_REPORT_RAID     = "|cff00ff96ForeverReady:|r summary sent to raid chat.",
    MSG_REPORT_PARTY    = "|cff00ff96ForeverReady:|r summary sent to party chat.",
    MSG_REPORT_SOLO     = "|cffffd100ForeverReady:|r you are not in a group — summary printed locally only.",
    MSG_RESET           = "|cff00ff96ForeverReady:|r window position reset.",

    SLOT_MAINHAND       = "Weapon",
    SLOT_CHEST          = "Chest",
    SLOT_BACK           = "Back",
    SLOT_WRIST          = "Wrist",
    SLOT_HANDS          = "Hands",
    SLOT_LEGS           = "Legs",
    SLOT_FEET           = "Feet",

    ITEM_FALLBACK       = "item #%d",
    AMMO_HUNTER         = "Arrows/bullets: %d",
    AMMO_THROWN         = "Thrown: %d",
    REAGENT_LINE        = "%s: %d / %d",
    BUFF_LINE           = "%s: %s",
    LABEL_FOOD          = "Food",
    LABEL_ELIXIR        = "Elixir",
    LABEL_WEAPON        = "Weapon",
    WEAPON_TEMP         = "temporary upgrade",
    WEAPON_PERM         = "permanent enchant",
    WEAPON_NONE         = "no upgrade",

    HELP                = "|cff00ff96ForeverReady v%s|r\n/fr — open or close the ready check\n/fr report — summary to chat (Shift — to raid or party)\n/fr reset — reset window position\n/fr minimap — show or hide the minimap button",
}

-- ==========================================================
-- Темы оформления
-- ==========================================================

local THEME_ORDER = { "gold", "slate", "dark", "emerald" }

local THEMES = {
    gold = {
        label = L.THEME_GOLD,
        mainBg = { 0.06, 0.05, 0.03, 0.95 },
        mainBorder = { 0.65, 0.52, 0.18, 1 },
        headerBg = { 0.12, 0.09, 0.04, 1 },
        subText = { 0.72, 0.68, 0.58, 1 },
        cardBg = { 0.10, 0.09, 0.06, 0.95 },
        cardBg2 = { 0.14, 0.12, 0.07, 1 },
        cardBorder = { 0.32, 0.27, 0.14, 1 },
        detHdr = { 0.95, 0.82, 0.42, 1 },
        tabIdleBg = { 0.10, 0.09, 0.06, 1 },
        tabIdleBrd = { 0.30, 0.26, 0.14, 1 },
        tabActBg = { 0.22, 0.17, 0.06, 1 },
        tabActBrd = { 0.85, 0.68, 0.25, 1 },
        tabActTxt = { 1.00, 0.90, 0.60, 1 },
        rowBg = { 0.10, 0.09, 0.06, 0.95 },
        rowBrd = { 0.32, 0.27, 0.14, 1 },
        rowHoverBg = { 0.16, 0.14, 0.08, 1 },
        rowSelBg = { 0.22, 0.18, 0.09, 1 },
        accent = { 1.00, 0.82, 0.35, 1 },
    },
    slate = {
        label = L.THEME_SLATE,
        mainBg = { 0.07, 0.08, 0.10, 0.95 },
        mainBorder = { 0.40, 0.46, 0.55, 1 },
        headerBg = { 0.12, 0.14, 0.18, 1 },
        subText = { 0.68, 0.72, 0.78, 1 },
        cardBg = { 0.10, 0.11, 0.14, 0.95 },
        cardBg2 = { 0.14, 0.16, 0.20, 1 },
        cardBorder = { 0.28, 0.32, 0.38, 1 },
        detHdr = { 0.68, 0.82, 0.96, 1 },
        tabIdleBg = { 0.10, 0.11, 0.14, 1 },
        tabIdleBrd = { 0.26, 0.30, 0.36, 1 },
        tabActBg = { 0.18, 0.22, 0.29, 1 },
        tabActBrd = { 0.62, 0.72, 0.86, 1 },
        tabActTxt = { 0.90, 0.95, 1.00, 1 },
        rowBg = { 0.10, 0.11, 0.14, 0.95 },
        rowBrd = { 0.28, 0.32, 0.38, 1 },
        rowHoverBg = { 0.15, 0.17, 0.22, 1 },
        rowSelBg = { 0.20, 0.24, 0.31, 1 },
        accent = { 0.62, 0.80, 1.00, 1 },
    },
    dark = {
        label = L.THEME_DARK,
        mainBg = { 0.03, 0.03, 0.03, 0.96 },
        mainBorder = { 0.24, 0.24, 0.24, 1 },
        headerBg = { 0.07, 0.07, 0.07, 1 },
        subText = { 0.60, 0.60, 0.60, 1 },
        cardBg = { 0.06, 0.06, 0.06, 0.95 },
        cardBg2 = { 0.10, 0.10, 0.10, 1 },
        cardBorder = { 0.20, 0.20, 0.20, 1 },
        detHdr = { 0.85, 0.85, 0.85, 1 },
        tabIdleBg = { 0.06, 0.06, 0.06, 1 },
        tabIdleBrd = { 0.20, 0.20, 0.20, 1 },
        tabActBg = { 0.16, 0.16, 0.16, 1 },
        tabActBrd = { 0.70, 0.70, 0.70, 1 },
        tabActTxt = { 0.95, 0.95, 0.95, 1 },
        rowBg = { 0.06, 0.06, 0.06, 0.95 },
        rowBrd = { 0.20, 0.20, 0.20, 1 },
        rowHoverBg = { 0.12, 0.12, 0.12, 1 },
        rowSelBg = { 0.18, 0.18, 0.18, 1 },
        accent = { 0.85, 0.85, 0.85, 1 },
    },
    emerald = {
        label = L.THEME_EMERALD,
        mainBg = { 0.03, 0.07, 0.05, 0.95 },
        mainBorder = { 0.20, 0.62, 0.38, 1 },
        headerBg = { 0.05, 0.13, 0.09, 1 },
        subText = { 0.60, 0.76, 0.66, 1 },
        cardBg = { 0.06, 0.11, 0.08, 0.95 },
        cardBg2 = { 0.08, 0.15, 0.11, 1 },
        cardBorder = { 0.16, 0.34, 0.24, 1 },
        detHdr = { 0.55, 0.96, 0.70, 1 },
        tabIdleBg = { 0.06, 0.11, 0.08, 1 },
        tabIdleBrd = { 0.16, 0.32, 0.22, 1 },
        tabActBg = { 0.10, 0.24, 0.16, 1 },
        tabActBrd = { 0.35, 0.85, 0.55, 1 },
        tabActTxt = { 0.78, 1.00, 0.86, 1 },
        rowBg = { 0.06, 0.11, 0.08, 0.95 },
        rowBrd = { 0.16, 0.34, 0.24, 1 },
        rowHoverBg = { 0.09, 0.17, 0.12, 1 },
        rowSelBg = { 0.12, 0.22, 0.16, 1 },
        accent = { 0.40, 0.95, 0.60, 1 },
    },
}

local function GetCurrentTheme()
    local key = ForeverReadyDB and ForeverReadyDB.theme
    return THEMES[key] or THEMES.gold
end

-- ==========================================================
-- Хелперы отрисовки (чистые текстуры, без Backdrop)
-- ==========================================================

local function ApplySolidBox(f, bgR, bgG, bgB, bgA,
                             borderR, borderG, borderB, borderA, borderSize)
    if not f then return end
    local bs = borderSize or 1
    if not f.bgTex then
        f.bgTex = f:CreateTexture(nil, "BACKGROUND")
        f.bgTex:SetAllPoints()
    end
    f.bgTex:SetColorTexture(bgR or 0, bgG or 0, bgB or 0, bgA or 1)
    if borderR then
        if not f.borderTop then
            f.borderTop = f:CreateTexture(nil, "BORDER")
            f.borderTop:SetPoint("TOPLEFT", 0, 0)
            f.borderTop:SetPoint("TOPRIGHT", 0, 0)
            f.borderTop:SetHeight(bs)
            f.borderBottom = f:CreateTexture(nil, "BORDER")
            f.borderBottom:SetPoint("BOTTOMLEFT", 0, 0)
            f.borderBottom:SetPoint("BOTTOMRIGHT", 0, 0)
            f.borderBottom:SetHeight(bs)
            f.borderLeft = f:CreateTexture(nil, "BORDER")
            f.borderLeft:SetPoint("TOPLEFT", 0, 0)
            f.borderLeft:SetPoint("BOTTOMLEFT", 0, 0)
            f.borderLeft:SetWidth(bs)
            f.borderRight = f:CreateTexture(nil, "BORDER")
            f.borderRight:SetPoint("TOPRIGHT", 0, 0)
            f.borderRight:SetPoint("BOTTOMRIGHT", 0, 0)
            f.borderRight:SetWidth(bs)
        end
        f.borderTop:SetColorTexture(borderR, borderG, borderB, borderA or 1)
        f.borderBottom:SetColorTexture(borderR, borderG, borderB, borderA or 1)
        f.borderLeft:SetColorTexture(borderR, borderG, borderB, borderA or 1)
        f.borderRight:SetColorTexture(borderR, borderG, borderB, borderA or 1)
    end
end

local function SetBoxColors(f, bgR, bgG, bgB, bgA,
                            borderR, borderG, borderB, borderA)
    if not f then return end
    if f.bgTex then f.bgTex:SetColorTexture(bgR, bgG, bgB, bgA) end
    if borderR and f.borderTop then
        f.borderTop:SetColorTexture(borderR, borderG, borderB, borderA)
        f.borderBottom:SetColorTexture(borderR, borderG, borderB, borderA)
        f.borderLeft:SetColorTexture(borderR, borderG, borderB, borderA)
        f.borderRight:SetColorTexture(borderR, borderG, borderB, borderA)
    end
end

local function UnpackColor(c)
    return c[1], c[2], c[3], c[4]
end

-- ==========================================================
-- Данные проверок
-- ==========================================================

local PRESETS = {
    {
        id = "dungeon",
        label = L.PRESET_DUNGEON,
        durability = 80,
        bags = 8,
        ammo = 600,
        potions = 2,
        bandages = 5,
        requireElixir = false,
    },
    {
        id = "raid1",
        label = L.PRESET_RAID1,
        durability = 90,
        bags = 10,
        ammo = 1400,
        potions = 3,
        bandages = 5,
        requireElixir = true,
    },
    {
        id = "raid2",
        label = L.PRESET_RAID2,
        durability = 90,
        bags = 12,
        ammo = 2000,
        potions = 5,
        bandages = 10,
        requireElixir = true,
    },
}

-- Слоты экипировки, которые проверяем на чарку/накладку
local ENCHANT_SLOTS = {
    { slot = 16, key = "SLOT_MAINHAND" },
    { slot = 5,  key = "SLOT_CHEST" },
    { slot = 15, key = "SLOT_BACK" },
    { slot = 9,  key = "SLOT_WRIST" },
    { slot = 10, key = "SLOT_HANDS" },
    { slot = 7,  key = "SLOT_LEGS" },
    { slot = 8,  key = "SLOT_FEET" },
}

-- Классовые реагенты (классические)
local CLASS_REAGENTS = {
    MAGE    = { { id = 17031, need = 5 }, { id = 17032, need = 2 } },
    WARLOCK = { { id = 6265,  need = 5 } },
    PRIEST  = { { id = 17057, need = 10 } },
    PALADIN = { { id = 21177, need = 10 }, { id = 17033, need = 2 } },
    DRUID   = { { id = 17034, need = 2 } },
    SHAMAN  = { { id = 17030, need = 5 } },
    ROGUE   = { { id = 5140,  need = 10 }, { id = 5530, need = 5 } },
}

-- Шаблоны названий баффов (сравнение в нижнем регистре)
local FOOD_PATTERNS = {
    "well fed", "сытост", "питательн", "накормлен", "угощен", "насыщен",
}
local ELIXIR_PATTERNS = {
    "flask", "elixir", "флакон", "эликсир", "настой",
}

local AMMO_CLASS = 6          -- Projectile (стрелы/пули)
local WEAPON_CLASS = 2
local THROWN_SUBCLASS = 16
local CONSUMABLE_CLASS = 0
local POTION_SUBCLASS = 1
local BANDAGE_SUBCLASS = 6

local STATUS_COLORS = {
    ok   = { line = { 0.20, 0.90, 0.40 }, bg = { 0.07, 0.20, 0.10, 0.92 }, border = { 0.22, 0.85, 0.42 } },
    warn = { line = { 0.95, 0.78, 0.30 }, bg = { 0.23, 0.18, 0.05, 0.92 }, border = { 0.95, 0.78, 0.30 } },
    bad  = { line = { 0.92, 0.30, 0.30 }, bg = { 0.25, 0.07, 0.07, 0.92 }, border = { 0.92, 0.30, 0.30 } },
}

local DEFAULT_POS = { point = "CENTER", relPoint = "CENTER", x = 0, y = 0 }

-- Угол кнопки у миникарты по умолчанию. Соседние аддоны занимают
-- 215° (FarmLedger), 235° (Milestones) и 270° (CapGuard), поэтому
-- ставим кнопку в свободный правый нижний сектор внешнего обода.
local MINIMAP_DEFAULT_ANGLE = 320

local function EnsureDB()
    if type(ForeverReadyDB) ~= "table" then ForeverReadyDB = {} end
    local db = ForeverReadyDB
    if type(db.theme) ~= "string" or not THEMES[db.theme] then db.theme = "gold" end
    if type(db.scale) ~= "number" then db.scale = 100 end
    db.scale = math.max(SCALE_MIN, math.min(SCALE_MAX, db.scale))
    if type(db.preset) ~= "number" or not PRESETS[db.preset] then db.preset = 1 end
    if type(db.minimap) ~= "boolean" then db.minimap = true end
    if type(db.minimapAngle) ~= "number" then db.minimapAngle = MINIMAP_DEFAULT_ANGLE end
    -- Разовая миграция: старый дефолт 200° (радиус 80) наезжал на кнопки
    -- соседних аддонов. Переносим сохранённую позицию на внешний обод.
    if not db.minimapMoved then
        db.minimapMoved = true
        if db.minimapAngle == 200 then db.minimapAngle = MINIMAP_DEFAULT_ANGLE end
    end
    if type(db.pos) ~= "table" then
        db.pos = { point = DEFAULT_POS.point, relPoint = DEFAULT_POS.relPoint,
                   x = DEFAULT_POS.x, y = DEFAULT_POS.y }
    end
    return db
end

local function GetPreset()
    local db = EnsureDB()
    return PRESETS[db.preset] or PRESETS[1]
end

-- ==========================================================
-- Безопасные обёртки над API
-- ==========================================================

local function IsSecretValue(v)
    if issecretvalue then
        local ok, secret = pcall(issecretvalue, v)
        if ok then return secret end
    end
    return false
end

local function SafeNumber(v)
    if type(v) == "number" and not IsSecretValue(v) then return v end
    return nil
end

local function SafeString(v)
    if type(v) == "string" and not IsSecretValue(v) then return v end
    return nil
end

local itemInfoCache = {}

local function GetItemInfoSafe(item)
    if not item then return nil end
    local cached = itemInfoCache[item]
    if cached then
        return cached.classID, cached.subClassID, cached.subType, cached.name
    end
    local name, itemSubType, classID, subClassID
    if C_Item and C_Item.GetItemInfo then
        local ok, n, _, _, _, _, _, ist, _, _, _, _, cid, scid = pcall(C_Item.GetItemInfo, item)
        if ok then
            name, itemSubType, classID, subClassID = n, ist, cid, scid
        end
    end
    if not classID and GetItemInfo then
        local ok, n, _, _, _, _, _, ist, _, _, _, _, cid, scid = pcall(GetItemInfo, item)
        if ok then
            name, itemSubType, classID, subClassID = n, ist, cid, scid
        end
    end
    local info = { name = SafeString(name), subType = SafeString(itemSubType),
                   classID = SafeNumber(classID), subClassID = SafeNumber(subClassID) }
    if info.classID then itemInfoCache[item] = info end
    return info.classID, info.subClassID, info.subType, info.name
end

local function GetItemName(itemID)
    local name
    if GetItemInfo then
        local ok, n = pcall(GetItemInfo, itemID)
        if ok then name = SafeString(n) end
    end
    if not name and C_Item and C_Item.GetItemNameByID then
        local ok, n = pcall(C_Item.GetItemNameByID, itemID)
        if ok then name = SafeString(n) end
    end
    if not name and C_Item and C_Item.RequestLoadItemDataByID then
        pcall(C_Item.RequestLoadItemDataByID, itemID)
    end
    return name or string.format(L.ITEM_FALLBACK, itemID)
end

local function NameMatches(name, patterns)
    if not name then return false end
    local low = string.lower(name)
    for _, pattern in ipairs(patterns) do
        if string.find(low, pattern, 1, true) then return true end
    end
    return false
end

local POTION_WORDS = { "potion", "зель" }
local BANDAGE_WORDS = { "bandage", "бинт" }

-- Один проход по сумкам: свободные слоты, боеприпасы, зелья, бинты, предметы
local function ScanBags()
    local res = { free = 0, projectiles = 0, thrown = 0, potions = 0, bandages = 0, items = {} }
    if not C_Container then return res end

    local maxBag = NUM_BAG_SLOTS or 4
    for bag = 0, maxBag do
        if C_Container.GetContainerNumFreeSlots then
            local ok, free = pcall(C_Container.GetContainerNumFreeSlots, bag)
            local freeNum = ok and SafeNumber(free) or nil
            if freeNum then res.free = res.free + freeNum end
        end

        local numSlots = 0
        if C_Container.GetContainerNumSlots then
            local ok, n = pcall(C_Container.GetContainerNumSlots, bag)
            numSlots = (ok and SafeNumber(n)) or 0
        end

        for slot = 1, numSlots do
            local info
            if C_Container.GetContainerItemInfo then
                local ok, data = pcall(C_Container.GetContainerItemInfo, bag, slot)
                if ok and type(data) == "table" then info = data end
            end
            if info then
                local itemID = SafeNumber(info.itemID or info.itemId)
                local stack = SafeNumber(info.stackCount) or 1
                if itemID then
                    res.items[itemID] = (res.items[itemID] or 0) + stack
                    local classID, subClassID, subType = GetItemInfoSafe(itemID)
                    if classID == AMMO_CLASS then
                        res.projectiles = res.projectiles + stack
                    elseif classID == WEAPON_CLASS and subClassID == THROWN_SUBCLASS then
                        res.thrown = res.thrown + stack
                    elseif classID == CONSUMABLE_CLASS then
                        if subClassID == POTION_SUBCLASS or NameMatches(subType, POTION_WORDS) then
                            res.potions = res.potions + stack
                        elseif subClassID == BANDAGE_SUBCLASS or NameMatches(subType, BANDAGE_WORDS) then
                            res.bandages = res.bandages + stack
                        end
                    end
                end
            end
        end
    end
    return res
end

local function GetEquippedLink(slot)
    if not GetInventoryItemLink then return nil end
    local ok, link = pcall(GetInventoryItemLink, "player", slot)
    if ok then return SafeString(link) end
    return nil
end

-- В ссылке на предмет поле enchantID идёт вторым: item:ID:ENCHANT:...
local function ParseEnchantID(link)
    if not link then return 0 end
    local enchant = string.match(link, "Hitem:%d+:(%d+)")
    return tonumber(enchant) or 0
end

-- Слоты экипировки, у которых бывает прочность: голова, плечи, грудь, пояс,
-- ноги, ступни, запястья, кисти, основная и левая рука, щит.
local DURABILITY_SLOTS = { 1, 3, 5, 6, 7, 8, 9, 10, 16, 17, 18 }

-- Прочность одного слота.
-- В современном движке (Interface 16001) слот передаётся одним аргументом:
-- GetInventoryItemDurability(slot). Вариант с юнитом ("player", slot)
-- оставлен запасным для сборок со старым поведением.
local function ReadSlotDurability(slot)
    if not GetInventoryItemDurability then return nil end
    local ok, cur, max = pcall(GetInventoryItemDurability, slot)
    if not ok or type(cur) ~= "number" or type(max) ~= "number" then
        ok, cur, max = pcall(GetInventoryItemDurability, "player", slot)
    end
    if not ok or type(cur) ~= "number" or type(max) ~= "number" then
        return nil
    end
    -- Значение может прийти помеченным как secret: тогда любая арифметика
    -- (даже сравнение) выбросит ошибку. Проверяем это отдельным pcall,
    -- чтобы обычные числа не отбрасывались проверкой на secret values.
    local mathOk, valid = pcall(function()
        return max > 0 and cur >= 0
    end)
    if not mathOk or not valid then return nil end
    return cur, max
end

-- Прочность всей надетой экипировки
local function ScanDurability()
    local res = { minPct = 100, avgPct = 100, count = 0, items = {} }
    local totalCur, totalMax = 0, 0

    for _, slot in ipairs(DURABILITY_SLOTS) do
        local cur, max = ReadSlotDurability(slot)
        if cur and max then
            local pct = (cur / max) * 100
            totalCur = totalCur + cur
            totalMax = totalMax + max
            res.count = res.count + 1
            if pct < res.minPct then res.minPct = pct end
            local link = GetEquippedLink(slot)
            local name
            if link then
                local _, _, _, itemName = GetItemInfoSafe(link)
                name = itemName
            elseif GetInventoryItemID then
                local okID, itemID = pcall(GetInventoryItemID, "player", slot)
                if okID and type(itemID) == "number" then name = GetItemName(itemID) end
            end
            res.items[#res.items + 1] = { name = name or link or "?", pct = pct }
        end
    end

    if totalMax > 0 then res.avgPct = (totalCur / totalMax) * 100 end
    if res.count == 0 then
        res.minPct = 100
        res.avgPct = 100
    end
    return res
end

-- Чарки/накладки на ключевых слотах
local function ScanEnchants()
    local res = { total = 0, enchanted = 0, missing = {} }
    for _, entry in ipairs(ENCHANT_SLOTS) do
        local link = GetEquippedLink(entry.slot)
        if link then
            res.total = res.total + 1
            if ParseEnchantID(link) > 0 then
                res.enchanted = res.enchanted + 1
            else
                res.missing[#res.missing + 1] = L[entry.key]
            end
        end
    end
    return res
end

-- Временное улучшение оружия (яды, камни, масла) или постоянная чарка
local function ScanWeaponUpgrade()
    if GetWeaponEnchantInfo then
        local ok, hasMain, _, _, hasOff = pcall(GetWeaponEnchantInfo)
        if ok then
            local mainOk = hasMain and not IsSecretValue(hasMain)
            local offOk = hasOff and not IsSecretValue(hasOff)
            if mainOk or offOk then
                return true, L.WEAPON_TEMP
            end
        end
    end

    for _, slot in ipairs({ 16, 17, 18 }) do
        local link = GetEquippedLink(slot)
        if link and ParseEnchantID(link) > 0 then
            return true, L.WEAPON_PERM
        end
    end
    return false, L.WEAPON_NONE
end

-- Бафф еды и эликсира/фласки
local function ScanAuras()
    local res = { food = nil, elixir = nil }
    for index = 1, 40 do
        local name
        if C_UnitAuras and C_UnitAuras.GetAuraDataByIndex then
            local ok, data = pcall(C_UnitAuras.GetAuraDataByIndex, "player", index, "HELPFUL")
            if ok and type(data) == "table" then name = SafeString(data.name) end
        elseif UnitAura then
            local ok, auraName = pcall(UnitAura, "player", index, "HELPFUL")
            if ok then name = SafeString(auraName) end
        end
        if not name then break end
        if not res.food and NameMatches(name, FOOD_PATTERNS) then res.food = name end
        if not res.elixir and NameMatches(name, ELIXIR_PATTERNS) then res.elixir = name end
        if res.food and res.elixir then break end
    end
    return res
end

-- ==========================================================
-- Проверки готовности
-- ==========================================================

local ICON = {
    dura    = "Interface\\Icons\\INV_Misc_ArmorKit_01",
    bags    = "Interface\\Icons\\INV_Misc_Bag_08",
    ench    = "Interface\\Icons\\INV_Enchant_ShardGlowingLarge",
    ammo    = "Interface\\Icons\\INV_Ammo_Arrow_02",
    buffs   = "Interface\\Icons\\INV_Potion_54",
    potions = "Interface\\Icons\\INV_Potion_52",
}

local ROW_COUNT = 6

local function AddInfo(list, line)
    if line and line ~= "" then
        list[#list + 1] = line
    end
end

local function RunChecks()
    local preset = GetPreset()
    local bags = ScanBags()
    local dura = ScanDurability()
    local ench = ScanEnchants()
    local weaponOk, weaponState = ScanWeaponUpgrade()
    local auras = ScanAuras()

    local classToken
    if UnitClass then
        local ok, _, token = pcall(UnitClass, "player")
        if ok then classToken = SafeString(token) end
    end

    local results = { total = ROW_COUNT, okCount = 0, warnCount = 0, badCount = 0 }

    -- 1. Прочность
    local lowList = {}
    for _, item in ipairs(dura.items) do
        if item.pct < preset.durability then
            lowList[#lowList + 1] = string.format("%s — %d%%", item.name, math.floor(item.pct + 0.5))
        end
    end
    local duraStatus = "ok"
    if dura.count > 0 then
        if dura.minPct < 50 then
            duraStatus = "bad"
        elseif #lowList > 0 then
            duraStatus = "warn"
        end
    end
    local duraDetail
    if dura.count == 0 then
        duraDetail = L.DETAIL_NO_DATA
    else
        duraDetail = string.format(L.DETAIL_DURA, math.floor(dura.minPct + 0.5), math.floor(dura.avgPct + 0.5))
        if #lowList > 0 then
            duraDetail = duraDetail .. " • " .. string.format(L.WARN_DURA, #lowList, preset.durability)
        end
    end
    results[1] = {
        icon = ICON.dura,
        title = L.CHK_DURA,
        status = duraStatus,
        detail = duraDetail,
        infoTitle = L.TT_LOW_DURA,
        info = lowList,
        hint = string.format(L.HINT_DURA, preset.durability),
    }

    -- 2. Сумки
    local bagsStatus = "ok"
    if bags.free <= 0 then
        bagsStatus = "bad"
    elseif bags.free < preset.bags then
        bagsStatus = "warn"
    end
    local bagsInfo = {}
    if bagsStatus ~= "ok" then
        AddInfo(bagsInfo, string.format(L.WARN_BAGS, preset.bags))
    end
    results[2] = {
        icon = ICON.bags,
        title = L.CHK_BAGS,
        status = bagsStatus,
        detail = string.format(L.DETAIL_BAGS, bags.free),
        infoTitle = nil,
        info = bagsInfo,
        hint = string.format(L.HINT_BAGS, preset.bags),
    }

    -- 3. Чарки
    local enchStatus = "ok"
    if ench.total > 0 then
        if #ench.missing >= 4 then
            enchStatus = "bad"
        elseif #ench.missing > 0 then
            enchStatus = "warn"
        end
    end
    local enchDetail
    if ench.total == 0 then
        enchDetail = L.DETAIL_NO_DATA
    else
        enchDetail = string.format(L.DETAIL_ENCH, ench.enchanted, ench.total)
    end
    results[3] = {
        icon = ICON.ench,
        title = L.CHK_ENCH,
        status = enchStatus,
        detail = enchDetail,
        infoTitle = L.TT_ENCH,
        info = ench.missing,
        hint = L.HINT_ENCH,
    }

    -- 4. Боеприпасы и реагенты
    local reqList = (classToken and CLASS_REAGENTS[classToken]) or {}
    local ammoStatus = "ok"
    local ammoInfo = {}
    local ammoParts = {}
    local needAmmo = false

    if classToken == "HUNTER" then
        needAmmo = true
        local count = bags.projectiles
        if count <= 0 then
            ammoStatus = "bad"
        elseif count < preset.ammo then
            ammoStatus = "warn"
        end
        ammoParts[#ammoParts + 1] = string.format(L.AMMO_HUNTER, count)
        AddInfo(ammoInfo, string.format(L.AMMO_HUNTER, count))
        if count < preset.ammo then
            AddInfo(ammoInfo, string.format(L.WARN_AMMO, count, preset.ammo))
        end
    end

    local reagentFound = 0
    for _, reagent in ipairs(reqList) do
        local have = bags.items[reagent.id] or 0
        if have >= reagent.need then
            reagentFound = reagentFound + 1
        end
        if have <= 0 then
            ammoStatus = "bad"
        elseif have < reagent.need and ammoStatus == "ok" then
            ammoStatus = "warn"
        end
        AddInfo(ammoInfo, string.format(L.REAGENT_LINE, GetItemName(reagent.id), have, reagent.need))
    end

    local ammoDetail
    if not needAmmo and #reqList == 0 then
        ammoDetail = L.DETAIL_NOT_REQUIRED
    else
        local parts = {}
        if needAmmo and ammoParts[1] then parts[#parts + 1] = ammoParts[1] end
        if #reqList > 0 then
            parts[#parts + 1] = string.format(L.DETAIL_REAGENTS, reagentFound, #reqList)
        end
        ammoDetail = table.concat(parts, " • ")
    end
    results[4] = {
        icon = ICON.ammo,
        title = L.CHK_AMMO,
        status = ammoStatus,
        detail = ammoDetail,
        infoTitle = L.TT_AMMO,
        info = ammoInfo,
        hint = L.HINT_AMMO,
    }

    -- 5. Еда, эликсир/фласка, улучшение оружия
    local buffStatus = "ok"
    local foodYes = auras.food ~= nil
    local elixirYes = auras.elixir ~= nil
    if not foodYes then buffStatus = "warn" end
    if preset.requireElixir and not elixirYes then buffStatus = "warn" end
    if not weaponOk then buffStatus = "warn" end
    if not foodYes and not elixirYes and not weaponOk then buffStatus = "bad" end

    local buffInfo = {}
    AddInfo(buffInfo, string.format(L.BUFF_LINE, L.LABEL_FOOD, auras.food or L.NO))
    AddInfo(buffInfo, string.format(L.BUFF_LINE, L.LABEL_ELIXIR, auras.elixir or L.NO))
    AddInfo(buffInfo, string.format(L.BUFF_LINE, L.LABEL_WEAPON, weaponState))

    results[5] = {
        icon = ICON.buffs,
        title = L.CHK_BUFFS,
        status = buffStatus,
        detail = string.format(L.DETAIL_BUFFS,
            foodYes and L.YES or L.NO,
            elixirYes and L.YES or L.NO,
            weaponOk and L.YES or L.NO),
        infoTitle = L.TT_BUFFS,
        info = buffInfo,
        hint = L.HINT_BUFFS,
    }

    -- 6. Зелья и бинты
    local consumStatus = "ok"
    if bags.potions <= 0 and bags.bandages <= 0 then
        consumStatus = "bad"
    elseif bags.potions < preset.potions or bags.bandages < preset.bandages then
        consumStatus = "warn"
    end
    local consumInfo = {}
    if bags.potions < preset.potions then
        AddInfo(consumInfo, string.format(L.WARN_POTIONS, bags.potions, preset.potions))
    end
    if bags.bandages < preset.bandages then
        AddInfo(consumInfo, string.format(L.WARN_BANDAGES, bags.bandages, preset.bandages))
    end
    results[6] = {
        icon = ICON.potions,
        title = L.CHK_POTIONS,
        status = consumStatus,
        detail = string.format(L.DETAIL_POTIONS, bags.potions, bags.bandages),
        -- Заголовок строки уже выведен, поэтому в тултипе сразу идут детали.
        infoTitle = nil,
        info = consumInfo,
        hint = string.format(L.HINT_POTIONS, preset.potions, preset.bandages),
    }

    for index = 1, ROW_COUNT do
        local row = results[index]
        if row then
            if row.status == "bad" then
                results.badCount = results.badCount + 1
            elseif row.status == "warn" then
                results.warnCount = results.warnCount + 1
            else
                results.okCount = results.okCount + 1
            end
        end
    end

    if results.badCount > 0 then
        results.verdict = "bad"
    elseif results.warnCount > 0 then
        results.verdict = "warn"
    else
        results.verdict = "ok"
    end

    return results
end

-- ==========================================================
-- Интерфейс
-- ==========================================================

local function SetBoxFromTheme(f, bg, brd)
    if not bg or not brd then return end
    SetBoxColors(f, bg[1], bg[2], bg[3], bg[4], brd[1], brd[2], brd[3], brd[4])
end

local FRAME_WIDTH, FRAME_HEIGHT = 460, 472

local frame = CreateFrame("Frame", "ForeverReadyFrame", UIParent)
frame:SetSize(FRAME_WIDTH, FRAME_HEIGHT)
frame:SetPoint("CENTER", UIParent, "CENTER", 0, 0)
frame:SetClampedToScreen(true)
frame:SetMovable(true)
frame:EnableMouse(true)
frame:RegisterForDrag("LeftButton")
frame:SetFrameStrata("HIGH")
frame:SetToplevel(true)
frame:Hide()
ApplySolidBox(frame, 0, 0, 0, 1, 0, 0, 0, 1, 1)
tinsert(UISpecialFrames, "ForeverReadyFrame")

local function MakeButton(parent, width, height, text)
    local btn = CreateFrame("Button", nil, parent)
    btn:SetSize(width, height)
    ApplySolidBox(btn, 0, 0, 0, 1, 0, 0, 0, 1, 1)
    btn.label = btn:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
    btn.label:SetPoint("CENTER", 0, 0)
    btn.label:SetJustifyH("CENTER")
    btn.label:SetText(text or "")
    btn:RegisterForClicks("LeftButtonUp", "RightButtonUp")
    btn:SetScript("OnEnter", function(self)
        if self.active then return end
        local theme = GetCurrentTheme()
        SetBoxFromTheme(self, theme.rowHoverBg, theme.accent)
    end)
    btn:SetScript("OnLeave", function(self)
        local theme = GetCurrentTheme()
        if self.active then
            SetBoxFromTheme(self, theme.tabActBg, theme.tabActBrd)
        else
            SetBoxFromTheme(self, theme.tabIdleBg, theme.tabIdleBrd)
        end
    end)
    return btn
end

-- Шапка окна
frame.headerBg = frame:CreateTexture(nil, "ARTWORK")
frame.headerBg:SetPoint("TOPLEFT", 1, -1)
frame.headerBg:SetPoint("TOPRIGHT", -1, -1)
frame.headerBg:SetHeight(62)
frame.headerBg:SetColorTexture(0.12, 0.09, 0.04, 1)

frame.headerLine = frame:CreateTexture(nil, "ARTWORK")
frame.headerLine:SetPoint("TOPLEFT", frame.headerBg, "BOTTOMLEFT", 0, 0)
frame.headerLine:SetPoint("TOPRIGHT", frame.headerBg, "BOTTOMRIGHT", 0, 0)
frame.headerLine:SetHeight(1)
frame.headerLine:SetColorTexture(0.65, 0.52, 0.18, 1)

frame.logo = frame:CreateTexture(nil, "ARTWORK")
frame.logo:SetSize(30, 30)
frame.logo:SetPoint("TOPLEFT", 14, -16)
frame.logo:SetTexture("Interface\\Icons\\INV_Misc_Note_01")
frame.logo:SetTexCoord(0.08, 0.92, 0.08, 0.92)

frame.title = frame:CreateFontString(nil, "OVERLAY", "GameFontNormalLarge")
frame.title:SetPoint("TOPLEFT", frame.logo, "TOPRIGHT", 10, -1)
frame.title:SetText(L.TITLE)

frame.subtitle = frame:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
frame.subtitle:SetPoint("TOPLEFT", frame.title, "BOTTOMLEFT", 0, -3)
frame.subtitle:SetPoint("RIGHT", frame, "RIGHT", -150, 0)
frame.subtitle:SetJustifyH("LEFT")

frame.closeBtn = CreateFrame("Button", nil, frame, "UIPanelCloseButton")
frame.closeBtn:SetPoint("TOPRIGHT", -6, -6)
frame.closeBtn:SetScript("OnClick", function() frame:Hide() end)

frame.themeBtn = MakeButton(frame, 118, 19, "")
frame.themeBtn:SetPoint("RIGHT", frame.closeBtn, "LEFT", -6, -1)
frame.themeBtn.swatch = frame.themeBtn:CreateTexture(nil, "ARTWORK")
frame.themeBtn.swatch:SetSize(10, 10)
frame.themeBtn.swatch:SetPoint("LEFT", 6, 0)
frame.themeBtn.label:ClearAllPoints()
frame.themeBtn.label:SetPoint("LEFT", frame.themeBtn.swatch, "RIGHT", 5, 0)
frame.themeBtn.label:SetPoint("RIGHT", -4, 0)
frame.themeBtn.label:SetJustifyH("LEFT")

frame.scaleBtn = MakeButton(frame, 90, 17, "")
frame.scaleBtn:SetPoint("TOPRIGHT", frame.themeBtn, "BOTTOMRIGHT", 0, -3)

-- Баннер вердикта
frame.verdict = CreateFrame("Frame", nil, frame)
frame.verdict:SetSize(FRAME_WIDTH - 24, 36)
frame.verdict:SetPoint("TOPLEFT", 12, -100)
ApplySolidBox(frame.verdict, 0, 0, 0, 1, 0, 0, 0, 1, 1)

frame.verdictMain = frame.verdict:CreateFontString(nil, "OVERLAY", "GameFontNormal")
frame.verdictMain:SetPoint("TOPLEFT", 10, -5)
frame.verdictMain:SetText(L.VERDICT_READY)

frame.verdictSub = frame.verdict:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
frame.verdictSub:SetPoint("BOTTOMRIGHT", -10, 6)
frame.verdictSub:SetJustifyH("RIGHT")

frame.feedback = frame:CreateFontString(nil, "OVERLAY", "GameFontDisableSmall")
frame.feedback:SetPoint("BOTTOM", 0, 10)
frame.feedback:SetText(L.FEEDBACK_URL)

local UpdateTabs, RefreshChecks, ApplyTheme, ApplyScale

-- Вкладки пресетов
local TAB_WIDTHS = { 116, 150, 146 }
frame.tabs = {}

for index = 1, #PRESETS do
    local preset = PRESETS[index]
    local tab = MakeButton(frame, TAB_WIDTHS[index] or 130, 24, preset.label)
    if index == 1 then
        tab:SetPoint("TOPLEFT", 12, -72)
    else
        tab:SetPoint("LEFT", frame.tabs[index - 1], "RIGHT", 6, 0)
    end
    tab.presetIndex = index
    tab:SetScript("OnClick", function(self)
        local db = EnsureDB()
        db.preset = self.presetIndex
        if UpdateTabs then UpdateTabs() end
        if RefreshChecks then RefreshChecks() end
    end)
    tab:SetScript("OnEnter", function(self)
        if not self.active then
            local theme = GetCurrentTheme()
            SetBoxFromTheme(self, theme.rowHoverBg, theme.accent)
        end
        if GameTooltip then
            GameTooltip:SetOwner(self, "ANCHOR_RIGHT")
            GameTooltip:AddLine(string.format(L.PRESET_TT, preset.label, preset.durability,
                preset.bags, preset.potions), 1, 0.90, 0.60, true)
            GameTooltip:AddLine(L.TT_HINT, 0.60, 0.60, 0.60, true)
            GameTooltip:Show()
        end
    end)
    tab:SetScript("OnLeave", function(self)
        local theme = GetCurrentTheme()
        if self.active then
            SetBoxFromTheme(self, theme.tabActBg, theme.tabActBrd)
        else
            SetBoxFromTheme(self, theme.tabIdleBg, theme.tabIdleBrd)
        end
        if GameTooltip then GameTooltip:Hide() end
    end)
    frame.tabs[index] = tab
end

-- Строки проверок
local rows = {}

for index = 1, ROW_COUNT do
    local row = CreateFrame("Frame", nil, frame)
    row:SetSize(FRAME_WIDTH - 24, 44)
    if index == 1 then
        row:SetPoint("TOPLEFT", 12, -144)
    else
        row:SetPoint("TOPLEFT", rows[index - 1], "BOTTOMLEFT", 0, -1)
    end
    ApplySolidBox(row, 0, 0, 0, 1, 0, 0, 0, 1, 1)

    row.stripe = row:CreateTexture(nil, "OVERLAY")
    row.stripe:SetSize(3, 38)
    row.stripe:SetPoint("LEFT", 1, 0)
    row.stripe:SetColorTexture(0.2, 0.9, 0.4, 1)

    row.iconFrame = CreateFrame("Frame", nil, row)
    row.iconFrame:SetSize(30, 30)
    row.iconFrame:SetPoint("LEFT", 10, 0)
    ApplySolidBox(row.iconFrame, 0.04, 0.04, 0.05, 1, 0, 0, 0, 1, 1)

    row.icon = row.iconFrame:CreateTexture(nil, "ARTWORK")
    row.icon:SetPoint("TOPLEFT", 2, -2)
    row.icon:SetPoint("BOTTOMRIGHT", -2, 2)
    row.icon:SetTexCoord(0.08, 0.92, 0.08, 0.92)

    row.title = row:CreateFontString(nil, "OVERLAY", "GameFontNormalSmall")
    row.title:SetPoint("TOPLEFT", row.iconFrame, "TOPRIGHT", 8, -3)

    row.status = row:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
    row.status:SetPoint("TOPRIGHT", -8, -3)

    row.detail = row:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
    row.detail:SetPoint("TOPLEFT", row.title, "BOTTOMLEFT", 0, -3)
    row.detail:SetPoint("RIGHT", row, "RIGHT", -8, 0)
    row.detail:SetJustifyH("LEFT")
    row.detail:SetWordWrap(false)

    row:EnableMouse(true)
    row:SetScript("OnEnter", function(self)
        local theme = GetCurrentTheme()
        SetBoxFromTheme(self, theme.rowHoverBg, theme.cardBorder)
        if not GameTooltip then return end
        GameTooltip:SetOwner(self, "ANCHOR_RIGHT")
        GameTooltip:AddLine(self.title:GetText() or "", 1, 0.82, 0.40)
        local info = self.info or {}
        if self.infoTitle and #info > 0 then
            GameTooltip:AddLine(self.infoTitle, 0.95, 0.82, 0.42)
        end
        if #info > 0 then
            for _, line in ipairs(info) do
                GameTooltip:AddLine(line, 0.85, 0.90, 0.95)
            end
        else
            GameTooltip:AddLine(L.TT_NONE, 0.20, 0.90, 0.40)
        end
        if self.hint then
            GameTooltip:AddLine(" ")
            GameTooltip:AddLine(self.hint, 0.60, 0.60, 0.60, true)
        end
        GameTooltip:Show()
    end)
    row:SetScript("OnLeave", function(self)
        local theme = GetCurrentTheme()
        SetBoxFromTheme(self, theme.cardBg, theme.cardBorder)
        if GameTooltip then GameTooltip:Hide() end
    end)

    rows[index] = row
end

-- Кнопки действий
frame.checkBtn = MakeButton(frame, 112, 22, L.BTN_CHECK)
frame.checkBtn:SetPoint("BOTTOMLEFT", 12, 26)
frame.checkBtn:SetScript("OnClick", function()
    if RefreshChecks then RefreshChecks() end
end)
frame.checkBtn:HookScript("OnEnter", function(self)
    if not GameTooltip then return end
    GameTooltip:SetOwner(self, "ANCHOR_TOP")
    GameTooltip:AddLine(L.BTN_CHECK, 1, 0.82, 0.40)
    GameTooltip:AddLine(L.TT_HINT, 0.85, 0.90, 0.95, true)
    GameTooltip:Show()
end)
frame.checkBtn:HookScript("OnLeave", function()
    if GameTooltip then GameTooltip:Hide() end
end)

frame.reportBtn = MakeButton(frame, 132, 22, L.BTN_REPORT)
frame.reportBtn:SetPoint("BOTTOMRIGHT", -12, 26)
frame.reportBtn:SetScript("OnClick", function(_, button)
    local shift = IsShiftKeyDown and IsShiftKeyDown()
    FR.SendReport(shift or button == "RightButton")
end)
frame.reportBtn:HookScript("OnEnter", function(self)
    if not GameTooltip then return end
    GameTooltip:SetOwner(self, "ANCHOR_TOP")
    GameTooltip:AddLine(L.BTN_REPORT, 1, 0.82, 0.40)
    GameTooltip:AddLine(L.REPORT_TT, 0.85, 0.90, 0.95, true)
    GameTooltip:Show()
end)
frame.reportBtn:HookScript("OnLeave", function()
    if GameTooltip then GameTooltip:Hide() end
end)

frame.themeBtn:HookScript("OnEnter", function(self)
    if not GameTooltip then return end
    GameTooltip:SetOwner(self, "ANCHOR_LEFT")
    GameTooltip:AddLine(L.THEME_TT, 0.85, 0.90, 0.95, true)
    GameTooltip:Show()
end)
frame.themeBtn:HookScript("OnLeave", function()
    if GameTooltip then GameTooltip:Hide() end
end)

frame.scaleBtn:HookScript("OnEnter", function(self)
    if not GameTooltip then return end
    GameTooltip:SetOwner(self, "ANCHOR_LEFT")
    GameTooltip:AddLine(L.SCALE_TT, 0.85, 0.90, 0.95, true)
    GameTooltip:Show()
end)
frame.scaleBtn:HookScript("OnLeave", function()
    if GameTooltip then GameTooltip:Hide() end
end)

-- Позиция и масштаб окна
local function SavePosition()
    local point, _, relPoint, x, y = frame:GetPoint(1)
    if point and x and y then
        EnsureDB().pos = { point = point, relPoint = relPoint or point, x = x, y = y }
    end
end

local function RestorePosition()
    local pos = EnsureDB().pos or DEFAULT_POS
    frame:ClearAllPoints()
    frame:SetPoint(pos.point or "CENTER", UIParent, pos.relPoint or pos.point or "CENTER",
        pos.x or 0, pos.y or 0)
end

local function ClampToScreen()
    local left, right = frame:GetLeft(), frame:GetRight()
    local top, bottom = frame:GetTop(), frame:GetBottom()
    if not (left and right and top and bottom) then return end
    local screenW, screenH = UIParent:GetWidth(), UIParent:GetHeight()
    if not (screenW and screenH and screenW > 0 and screenH > 0) then return end
    local dx, dy = 0, 0
    if left < 0 then
        dx = -left
    elseif right > screenW then
        dx = screenW - right
    end
    if bottom < 0 then
        dy = -bottom
    elseif top > screenH then
        dy = screenH - top
    end
    if dx ~= 0 or dy ~= 0 then
        local point, _, relPoint, x, y = frame:GetPoint(1)
        frame:ClearAllPoints()
        frame:SetPoint(point or "CENTER", UIParent, relPoint or point or "CENTER",
            (x or 0) + dx, (y or 0) + dy)
    end
end

function ApplyScale(value)
    local db = EnsureDB()
    value = tonumber(value) or db.scale
    value = math.max(SCALE_MIN, math.min(SCALE_MAX, value))
    db.scale = value
    frame:SetScale(value / 100)
    frame.scaleBtn.label:SetText(string.format(L.SCALE_BTN, value))
    ClampToScreen()
    if frame:IsShown() then SavePosition() end
end
FR.ApplyScale = ApplyScale

-- Применение результатов проверки к строкам и баннеру
local lastResults

local function ApplyResults(results)
    local theme = GetCurrentTheme()

    for index = 1, ROW_COUNT do
        local row = rows[index]
        local res = results[index]
        if row and res then
            local sc = STATUS_COLORS[res.status] or STATUS_COLORS.ok
            SetBoxFromTheme(row, theme.cardBg, theme.cardBorder)
            row.title:SetText(res.title)
            row.title:SetTextColor(theme.detHdr[1], theme.detHdr[2], theme.detHdr[3], 1)
            row.detail:SetText(res.detail or "")
            row.detail:SetTextColor(theme.subText[1], theme.subText[2], theme.subText[3], 1)
            row.status:SetTextColor(1, 1, 1, 1)
            if res.status == "ok" then
                row.status:SetText(L.STATUS_OK)
            elseif res.status == "warn" then
                row.status:SetText(L.STATUS_WARN)
            else
                row.status:SetText(L.STATUS_BAD)
            end
            row.icon:SetTexture(res.icon)
            row.stripe:SetColorTexture(sc.line[1], sc.line[2], sc.line[3], 1)
            SetBoxColors(row.iconFrame, 0.04, 0.04, 0.05, 1,
                sc.border[1], sc.border[2], sc.border[3], 1)
            row.infoTitle = res.infoTitle
            row.info = res.info
            row.hint = res.hint
        end
    end

    local vc = STATUS_COLORS[results.verdict] or STATUS_COLORS.ok
    SetBoxColors(frame.verdict, vc.bg[1], vc.bg[2], vc.bg[3], vc.bg[4],
        vc.border[1], vc.border[2], vc.border[3], 1)
    frame.verdictMain:SetTextColor(vc.line[1], vc.line[2], vc.line[3], 1)
    if results.verdict == "ok" then
        frame.verdictMain:SetText(L.VERDICT_READY)
    elseif results.verdict == "warn" then
        frame.verdictMain:SetText(string.format(L.VERDICT_WARN, results.warnCount))
    else
        frame.verdictMain:SetText(string.format(L.VERDICT_BAD, results.badCount + results.warnCount))
    end
    frame.verdictSub:SetText(string.format(L.VERDICT_SUB, results.okCount, results.total))
    frame.verdictSub:SetTextColor(theme.subText[1], theme.subText[2], theme.subText[3], 1)
end

function RefreshChecks()
    lastResults = RunChecks()
    ApplyResults(lastResults)
end
FR.Refresh = RefreshChecks

function UpdateTabs()
    local db = EnsureDB()
    local theme = GetCurrentTheme()

    for index, tab in ipairs(frame.tabs) do
        tab.active = (index == db.preset)
        if tab.active then
            SetBoxFromTheme(tab, theme.tabActBg, theme.tabActBrd)
            tab.label:SetTextColor(theme.tabActTxt[1], theme.tabActTxt[2], theme.tabActTxt[3], 1)
        else
            SetBoxFromTheme(tab, theme.tabIdleBg, theme.tabIdleBrd)
            tab.label:SetTextColor(theme.subText[1], theme.subText[2], theme.subText[3], 1)
        end
    end

    frame.subtitle:SetText(string.format(L.SUBTITLE, GetPreset().label))
end

function ApplyTheme()
    local theme = GetCurrentTheme()

    SetBoxFromTheme(frame, theme.mainBg, theme.mainBorder)
    frame.headerBg:SetColorTexture(theme.headerBg[1], theme.headerBg[2], theme.headerBg[3], 1)
    frame.headerLine:SetColorTexture(theme.mainBorder[1], theme.mainBorder[2], theme.mainBorder[3], 1)
    frame.title:SetTextColor(theme.detHdr[1], theme.detHdr[2], theme.detHdr[3], 1)
    frame.subtitle:SetTextColor(theme.subText[1], theme.subText[2], theme.subText[3], 1)
    frame.feedback:SetTextColor(theme.subText[1], theme.subText[2], theme.subText[3], 1)

    frame.themeBtn.swatch:SetColorTexture(theme.accent[1], theme.accent[2], theme.accent[3], 1)
    frame.themeBtn.label:SetText(string.format(L.THEME_BTN, theme.label))
    frame.themeBtn.label:SetTextColor(theme.tabActTxt[1], theme.tabActTxt[2], theme.tabActTxt[3], 1)
    SetBoxFromTheme(frame.themeBtn, theme.tabIdleBg, theme.tabIdleBrd)

    frame.scaleBtn.label:SetText(string.format(L.SCALE_BTN, EnsureDB().scale))
    frame.scaleBtn.label:SetTextColor(theme.tabActTxt[1], theme.tabActTxt[2], theme.tabActTxt[3], 1)
    SetBoxFromTheme(frame.scaleBtn, theme.tabIdleBg, theme.tabIdleBrd)

    frame.checkBtn.label:SetTextColor(theme.tabActTxt[1], theme.tabActTxt[2], theme.tabActTxt[3], 1)
    SetBoxFromTheme(frame.checkBtn, theme.tabIdleBg, theme.tabIdleBrd)
    frame.reportBtn.label:SetTextColor(theme.tabActTxt[1], theme.tabActTxt[2], theme.tabActTxt[3], 1)
    SetBoxFromTheme(frame.reportBtn, theme.tabIdleBg, theme.tabIdleBrd)

    for _, row in ipairs(rows) do
        SetBoxFromTheme(row, theme.cardBg, theme.cardBorder)
        row.title:SetTextColor(theme.detHdr[1], theme.detHdr[2], theme.detHdr[3], 1)
        row.detail:SetTextColor(theme.subText[1], theme.subText[2], theme.subText[3], 1)
    end

    UpdateTabs()

    if lastResults then
        ApplyResults(lastResults)
    elseif frame:IsShown() then
        RefreshChecks()
    end
end
FR.ApplyTheme = ApplyTheme

-- Переключатели темы и масштаба
frame.themeBtn:SetScript("OnClick", function()
    local db = EnsureDB()
    local nextKey = THEME_ORDER[1]
    for index, key in ipairs(THEME_ORDER) do
        if key == db.theme then
            nextKey = THEME_ORDER[(index % #THEME_ORDER) + 1]
            break
        end
    end
    db.theme = nextKey
    ApplyTheme()
end)

frame.scaleBtn:SetScript("OnClick", function(_, button)
    local db = EnsureDB()
    local delta = (button == "RightButton") and -SCALE_STEP or SCALE_STEP
    ApplyScale(db.scale + delta)
end)

-- Перетаскивание окна
frame:SetScript("OnDragStart", function(self)
    if GameTooltip then GameTooltip:Hide() end
    self:StartMoving()
end)
frame:SetScript("OnDragStop", function(self)
    self:StopMovingOrSizing()
    ClampToScreen()
    SavePosition()
end)

frame:SetScript("OnShow", function()
    RefreshChecks()
end)
frame:SetScript("OnHide", function()
    if GameTooltip then GameTooltip:Hide() end
end)

for _, row in ipairs(rows) do
    row:RegisterForDrag("LeftButton")
    row:SetScript("OnDragStart", function()
        if GameTooltip then GameTooltip:Hide() end
        frame:StartMoving()
    end)
    row:SetScript("OnDragStop", function()
        frame:StopMovingOrSizing()
        ClampToScreen()
        SavePosition()
    end)
end

-- ==========================================================
-- Кнопка у миникарты
-- ==========================================================

-- Радиус орбиты как у кнопок CapGuard и Milestones: 105 от центра
-- миникарты — тогда кнопка сидит на внешнем ободе карты.
local MINIMAP_RADIUS = 105

local minimapBtn = CreateFrame("Button", "ForeverReadyMinimapButton", Minimap or UIParent)
minimapBtn:SetSize(32, 32)
minimapBtn:SetFrameStrata("MEDIUM")
minimapBtn:SetFrameLevel(8)
minimapBtn:RegisterForClicks("LeftButtonUp")
minimapBtn:RegisterForDrag("LeftButton")

local minimapBg = minimapBtn:CreateTexture(nil, "BACKGROUND")
minimapBg:SetSize(24, 24)
minimapBg:SetPoint("CENTER", 0, 0)
minimapBg:SetTexture("Interface\\Minimap\\UI-Minimap-Background")

local minimapIcon = minimapBtn:CreateTexture(nil, "ARTWORK")
minimapIcon:SetSize(20, 20)
minimapIcon:SetPoint("CENTER", 0, 0)
minimapIcon:SetTexture("Interface\\Icons\\INV_Misc_Note_01")
minimapIcon:SetTexCoord(0.08, 0.92, 0.08, 0.92)

-- Рамка кнопки — как у CapGuard и Milestones: текстура 54x54 с якорем
-- TOPLEFT кнопки 32x32. Кольцо в текстуре нарисовано так, что его центр
-- приходится ровно на (16,16) от TOPLEFT, т.е. на центр кнопки, поэтому
-- рамка не съезжает относительно иконки и фона.
local minimapRing = minimapBtn:CreateTexture(nil, "OVERLAY")
minimapRing:SetSize(54, 54)
minimapRing:SetPoint("TOPLEFT", 0, 0)
minimapRing:SetTexture("Interface\\Minimap\\MiniMap-TrackingBorder")

minimapBtn:SetHighlightTexture("Interface\\Minimap\\UI-Minimap-ZoomButton-Highlight")
local minimapHighlight = minimapBtn:GetHighlightTexture()
if minimapHighlight then
    minimapHighlight:SetSize(32, 32)
    minimapHighlight:SetPoint("CENTER", 0, 0)
end

-- atan2 есть не во всех сборках Lua, поэтому считаем угол с запасным вариантом
local function Atan2(y, x)
    if x > 0 then
        return math.atan(y / x)
    elseif x < 0 then
        return math.atan(y / x) + (y >= 0 and math.pi or -math.pi)
    elseif y > 0 then
        return math.pi / 2
    elseif y < 0 then
        return -math.pi / 2
    end
    return 0
end

local function UpdateMinimapPosition(angle)
    local rad = math.rad(angle or MINIMAP_DEFAULT_ANGLE)
    minimapBtn:ClearAllPoints()
    minimapBtn:SetPoint("CENTER", Minimap or UIParent, "CENTER",
        math.cos(rad) * MINIMAP_RADIUS, math.sin(rad) * MINIMAP_RADIUS)
end

local function UpdateMinimapVisibility()
    local db = EnsureDB()
    UpdateMinimapPosition(db.minimapAngle)
    minimapBtn:SetShown(db.minimap and true or false)
end
FR.UpdateMinimapVisibility = UpdateMinimapVisibility

local function ToggleFrame()
    if frame:IsShown() then
        frame:Hide()
    else
        frame:Show()
    end
end
FR.Toggle = ToggleFrame

minimapBtn:SetScript("OnDragStart", function(self)
    if GameTooltip then GameTooltip:Hide() end
    self:LockHighlight()
    self:SetScript("OnUpdate", function()
        if not Minimap then return end
        local mx, my = Minimap:GetCenter()
        if not (mx and my) then return end
        local scale = Minimap:GetEffectiveScale()
        local px, py = GetCursorPosition()
        if not (px and py and scale and scale > 0) then return end
        px, py = px / scale, py / scale
        local angle = math.deg(Atan2(py - my, px - mx))
        local db = EnsureDB()
        db.minimapAngle = angle
        UpdateMinimapPosition(angle)
    end)
end)

minimapBtn:SetScript("OnDragStop", function(self)
    self:UnlockHighlight()
    self:SetScript("OnUpdate", nil)
end)

minimapBtn:SetScript("OnClick", function()
    local shift = IsShiftKeyDown and IsShiftKeyDown()
    if shift then
        FR.SendReport(false)
    else
        ToggleFrame()
    end
end)

minimapBtn:SetScript("OnEnter", function(self)
    if not GameTooltip then return end
    GameTooltip:SetOwner(self, "ANCHOR_LEFT")
    GameTooltip:AddLine(string.format("%s v%s", L.TITLE, ADDON_VERSION), 1, 0.82, 0.40)
    GameTooltip:AddLine(L.MINIMAP_TT, 0.85, 0.90, 0.95)
    GameTooltip:AddLine(L.MINIMAP_SHIFT, 0.85, 0.90, 0.95)
    GameTooltip:AddLine(L.MINIMAP_DRAG, 0.60, 0.60, 0.60, true)
    GameTooltip:Show()
end)

minimapBtn:SetScript("OnLeave", function()
    if GameTooltip then GameTooltip:Hide() end
end)

UpdateMinimapPosition(MINIMAP_DEFAULT_ANGLE)

-- ==========================================================
-- Отчёт в чат
-- ==========================================================

local function TrimLine(text, limit)
    text = tostring(text or "")
    if #text <= limit then
        return text
    end
    if utf8 and utf8.offset then
        local pos = utf8.offset(text, limit)
        if pos then
            return string.sub(text, 1, pos - 1) .. "..."
        end
        return text
    end
    return text
end

function FR.SendReport(forceGroup)
    local results = RunChecks()
    local preset = GetPreset()
    local statusWord = {
        ok = L.REPORT_CHAT_OK,
        warn = L.REPORT_CHAT_WARN,
        bad = L.REPORT_CHAT_BAD,
    }

    -- Локальная сводка: всегда полностью
    print(string.format(L.REPORT_TITLE, preset.label, results.okCount, results.total))
    for index = 1, ROW_COUNT do
        local res = results[index]
        if res then
            print(string.format(L.REPORT_LINE, res.title,
                statusWord[res.status] or statusWord.ok, TrimLine(res.detail, 160)))
        end
    end

    if not forceGroup then
        return
    end

    local channel
    if IsInRaid and IsInRaid() then
        channel = "RAID"
    elseif IsInGroup and IsInGroup() then
        channel = "PARTY"
    end

    if not channel then
        print(L.MSG_REPORT_SOLO)
        return
    end

    -- В группу уходит заголовок и только проблемные пункты
    SendChatMessage(string.format(L.REPORT_CHAT_TITLE, preset.label,
        results.okCount, results.total), channel)
    for index = 1, ROW_COUNT do
        local res = results[index]
        if res and res.status ~= "ok" then
            local detail = TrimLine(res.detail, 140)
            SendChatMessage(string.format(L.REPORT_CHAT_LINE, res.title,
                detail .. " (" .. (statusWord[res.status] or statusWord.warn) .. ")"), channel)
        end
    end

    print(channel == "RAID" and L.MSG_REPORT_RAID or L.MSG_REPORT_PARTY)
end

-- ==========================================================
-- Команды чата
-- ==========================================================

SLASH_FOREVERREADY1 = "/fr"
SLASH_FOREVERREADY2 = "/foreverready"
SlashCmdList["FOREVERREADY"] = function(msg)
    local command = string.lower(string.match(msg or "", "^%s*(.-)%s*$") or "")

    if command == "" or command == "toggle" then
        ToggleFrame()
    elseif command == "report" then
        FR.SendReport(IsShiftKeyDown and IsShiftKeyDown())
    elseif command == "reset" then
        local db = EnsureDB()
        db.pos = { point = DEFAULT_POS.point, relPoint = DEFAULT_POS.relPoint,
                   x = DEFAULT_POS.x, y = DEFAULT_POS.y }
        RestorePosition()
        ApplyScale(db.scale)
        ClampToScreen()
        if frame:IsShown() then SavePosition() end
        print(L.MSG_RESET)
    elseif command == "minimap" then
        local db = EnsureDB()
        db.minimap = not db.minimap
        UpdateMinimapVisibility()
        print(db.minimap and L.MSG_MM_SHOWN or L.MSG_MM_HIDDEN)
    else
        print(string.format(L.HELP, ADDON_VERSION))
    end
end

-- ==========================================================
-- События и инициализация
-- ==========================================================

local initialized = false

local function Initialize()
    if initialized then return end
    initialized = true
    local db = EnsureDB()
    ApplyTheme()
    ApplyScale(db.scale)
    RestorePosition()
    UpdateMinimapVisibility()
end

local refreshQueued = false

local function QueueRefresh()
    if refreshQueued or not frame:IsShown() then return end
    refreshQueued = true
    local function run()
        refreshQueued = false
        if frame:IsShown() then
            RefreshChecks()
        end
    end
    if C_Timer and C_Timer.After then
        C_Timer.After(0.5, run)
    else
        run()
    end
end

local eventFrame = CreateFrame("Frame")
eventFrame:RegisterEvent("ADDON_LOADED")
eventFrame:RegisterEvent("PLAYER_LOGIN")
eventFrame:RegisterEvent("PLAYER_ENTERING_WORLD")
eventFrame:RegisterEvent("PLAYER_EQUIPMENT_CHANGED")
eventFrame:RegisterEvent("UNIT_INVENTORY_CHANGED")
eventFrame:RegisterEvent("BAG_UPDATE_DELAYED")
eventFrame:RegisterEvent("UNIT_AURA")
eventFrame:RegisterEvent("UPDATE_INVENTORY_DURABILITY")

eventFrame:SetScript("OnEvent", function(_, event, arg1)
    if event == "ADDON_LOADED" then
        if arg1 == ADDON_NAME then
            Initialize()
        end
    elseif event == "PLAYER_LOGIN" then
        Initialize()
        print(string.format(L.LOADED, ADDON_VERSION))
    elseif event == "UNIT_AURA" or event == "UNIT_INVENTORY_CHANGED" then
        if arg1 == "player" then
            QueueRefresh()
        end
    elseif event == "PLAYER_EQUIPMENT_CHANGED"
        or event == "BAG_UPDATE_DELAYED"
        or event == "UPDATE_INVENTORY_DURABILITY"
        or event == "PLAYER_ENTERING_WORLD" then
        Initialize()
        QueueRefresh()
    end
end)
