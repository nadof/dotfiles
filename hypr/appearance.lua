hl.config({
    general = {
        gaps_in = 2,
        gaps_out = 2,
        border_size = 2,
        col = {
            active_border = "rgba(458588ff)",
            inactive_border = "rgba(a89984ff)",
        },
        resize_on_border = false,
        allow_tearing = false,
        layout = "dwindle",
    },
})
hl.config({
    decoration = {
        rounding = 2,
        rounding_power = 2,
        active_opacity = 1.0,
        inactive_opacity = 1.0,
        shadow = {
            enabled = true,
            range = 4,
            render_power = 3,
            color = "rgba(1a1a1aee)",
        },
        blur = {
            enabled = true,
            size = 3,
            passes = 1,
            vibrancy = 0.1696,
        },
    },
})
-- TODO(hyprvalidate convert): 'animations.enabled' = 'yes, please :)' doesn't confidently match its expected type (boolean); 'animations.bezier' is not a known Hyprland config key; 'animations.bezier' is not a known Hyprland config key; 'animations.bezier' is not a known Hyprland config key; 'animations.bezier' is not a known Hyprland config key; 'animations.bezier' is not a known Hyprland config key; 'animations.animation' is not a known Hyprland config key; 'animations.animation' is not a known Hyprland config key; 'animations.animation' is not a known Hyprland config key; 'animations.animation' is not a known Hyprland config key; 'animations.animation' is not a known Hyprland config key; 'animations.animation' is not a known Hyprland config key; 'animations.animation' is not a known Hyprland config key; 'animations.animation' is not a known Hyprland config key; 'animations.animation' is not a known Hyprland config key; 'animations.animation' is not a known Hyprland config key; 'animations.animation' is not a known Hyprland config key; 'animations.animation' is not a known Hyprland config key; 'animations.animation' is not a known Hyprland config key; 'animations.animation' is not a known Hyprland config key; 'animations.animation' is not a known Hyprland config key; 'animations.animation' is not a known Hyprland config key (hyprland.conf line 79)
hl.config({
    animations = {
        enabled = true,
    },
})
-- TODO(hyprvalidate convert): 'dwindle.pseudotile' is not a known Hyprland config key (hyprland.conf line 106)
hl.config({
    dwindle = {
        preserve_split = true,
    },
})
hl.config({
    master = {
        new_status = "master",
    },
})
hl.config({
    misc = {
        force_default_wallpaper = 0,
        disable_hyprland_logo = true,
    },
})
