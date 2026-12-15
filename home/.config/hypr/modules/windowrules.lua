--------------------------------
---- WINDOWS AND WORKSPACES ----
--------------------------------

-- See https://wiki.hypr.land/Configuring/Basics/Window-Rules/
-- and https://wiki.hypr.land/Configuring/Basics/Workspace-Rules/

-- Example window rules that are useful

hl.window_rule({
    -- Ignore maximize requests from all apps. You'll probably like this.
    name  = "suppress-maximize-events",
    match = { class = ".*" },

    suppress_event = "maximize",
})

hl.window_rule({
    -- OnlyOffice's unsaved-changes prompt spawns at 0,0 and hides under the noctalia bar
    name  = "center-onlyoffice-save-prompt",
    match = { class = "^DesktopEditors$" },

    float  = true,
    center = true,
})

hl.window_rule({
    -- Fix some dragging issues with XWayland
    name  = "fix-xwayland-drags",
    match = {
        class      = "^$",
        title      = "^$",
        xwayland   = true,
        float      = true,
        fullscreen = false,
        pin        = false,
    },

    no_focus = true,
})

-- Layer rules also return a handle.
-- local overlayLayerRule = hl.layer_rule({
--     name  = "no-anim-overlay",
--     match = { namespace = "^my-overlay$" },
--     no_anim = true,
-- })
-- overlayLayerRule:set_enabled(false)

-- Hyprland-run windowrule
--hl.window_rule({
--    name  = "move-hyprland-run",
--    match = { class = "hyprland-run" },

--    move  = "20 monitor_h-120",
--    float = true,
--})

hl.window_rule({
    -- Spotify transparency
    name  = "spotify-opacity",
    match = { class = "^spotify$" },

    opacity = "0.85 override",
})
