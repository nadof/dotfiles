hl.window_rule({
   match = {
      class = ".*",
   },
   suppress_event = "maximize",
})

hl.window_rule({
   match = {
      class = "^$",
      title = "^$",
      xwayland = true,
      float = true,
      fullscreen = false,
      pin = false,
   },
   no_focus = true,
})

hl.window_rule({
   match = {
      class = "^(audacious)$",
   },
   opacity = "0.7 0.7 1.0",
})
