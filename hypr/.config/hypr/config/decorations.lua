-- Look and feel configuration

hl.config({
    general = {
        gaps_in = 5,
        gaps_out = 12,
        border_size = 2,
        extend_border_grab_area = 14,
        resize_on_border = true,
        col = {
            active_border = {
                colors = { CACHYWHITE },
                angle = 45,
            },
            inactive_border = PURPLE,
        },
    },
    group = {
        col = {
            border_active = CACHYLBLUE,
            border_inactive = CACHYGRAY,
            border_locked_active = CACHYDBLUE,
            border_locked_inactive = CACHYGRAY,
        },
        groupbar = {
            col = {
                active = CACHYLGREEN,
                inactive = CACHYGRAY,
                locked_active = CACHYDBLUE,
                locked_inactive = CACHYGRAY,
            },
        },
    },
    decoration = {
        dim_special = 0.3,
        rounding = 10,
        active_opacity = 0.95,
        inactive_opacity = 0.80,
        fullscreen_opacity = 1,
        blur = {
            size = 5,
            passes = 3,
            special = true,
        },
    },
})
