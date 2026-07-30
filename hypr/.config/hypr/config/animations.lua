-- Default curves and animations, see https://wiki.hypr.land/Configuring/Advanced-and-Cool/Animations/

-- Default beziers
hl.curve("easeOutQuint",   { type = "bezier", points = { {0.23, 1},    {0.32, 1}    } })
hl.curve("easeInOutCubic", { type = "bezier", points = { {0.65, 0.05}, {0.36, 1}    } })
hl.curve("linear",         { type = "bezier", points = { {0, 0},       {1, 1}       } })
hl.curve("almostLinear",   { type = "bezier", points = { {0.5, 0.5},   {0.75, 1}    } })
hl.curve("quick",          { type = "bezier", points = { {0.15, 0},    {0.1, 1}     } })
hl.curve("overshoot",      { type = "bezier", points = { {0.5, 0.9}, {0.1, 1.1}     } })

-- Default springs
hl.curve("easy",           { type = "spring", mass = 1, stiffness = 71.2633, dampening = 15.8273644 })
hl.curve("rubber",         { type = "spring", mass = 1, stiffness = 70,      dampening = 10         })

-- "easy" assentando mais rápido, com o MESMO caráter.
--
-- Regra: para ficar N× mais rápido sem mudar a sensação, stiffness × N² e
-- dampening × N. Isso preserva a razão de amortecimento
--     ζ = dampening / (2·√(stiffness · mass))
-- que na "easy" original vale 0,937 — logo abaixo de 1, ou seja levemente
-- subamortecida. É esse overshoot sutil que dá o caráter orgânico da mola;
-- mexer só na stiffness derruba o ζ e a janela passa a quicar.
--
-- Partindo de stiffness 71,2633 / dampening 15,8273644:
--   N = 1,25 → stiffness 111,35   dampening 19,784
--   N = 1,5  → stiffness 160,34   dampening 23,741
--   N = 1,75 → stiffness 218,24   dampening 27,698
--   N = 2    → stiffness 285,05   dampening 31,655   ← em uso
hl.curve("snappy",         { type = "spring", mass = 1, stiffness = 285.05,  dampening = 31.655     })

-- Animations
-- Histórico (30/jul/2026): a "easy" de fábrica ficou lenta após o upgrade
-- hyprland 0.55.4→0.56.1 + aquamarine 0.12.1→0.14.0, que mudou o integrador de
-- mola. Bezier "quick" a 200 ms consertou o tempo mas ficou abrupto — a curva
-- {0.15,0},{0.1,1} é uma ease dura, começa rápido e trava. Solução adotada:
-- manter mola, encurtar o assentamento. Para voltar ao de fábrica basta trocar
-- "snappy" por "easy" abaixo e rodar `hyprctl reload`.
hl.animation({ leaf = "global",              enabled = true, speed = 3, bezier = "quick"                 })
hl.animation({ leaf = "windows",             enabled = true, speed = 3, spring = "snappy", style = "slide" })
hl.animation({ leaf = "workspaces",          enabled = true, speed = 5, bezier = "quick", style = "slide" })
hl.animation({ leaf = "specialWorkspaceIn",  enabled = true, speed = 2, bezier = "quick", style = "slide top"})
hl.animation({ leaf = "specialWorkspaceOut", enabled = true, speed = 2, bezier = "quick", style = "slide bottom"})
