hl.config({
  general = {
    gaps_in = 6,
    gaps_out = 12,
    border_size = 2,
    layout = "dwindle",
  },

  dwindle = {
    preserve_split = true,
  },

  decoration = {
    rounding = 12,

    blur = {
      enabled = true,
      size = 6,
      passes = 3,
    },

    shadow = {
      enabled = true,
      range = 18,
      render_power = 3,
    },
  },
})

hl.curve("smooth", {
  type = "bezier",
  points = { { 0.22, 1 }, { 0.36, 1 } },
})

hl.curve("pop", {
  type = "bezier",
  points = { { 0.05, 0.9 }, { 0.1, 1.05 } },
})

hl.animation({
  leaf = "windows",
  enabled = true,
  speed = 4,
  bezier = "pop",
  style = "popin 85%",
})

hl.animation({
  leaf = "windowsOut",
  enabled = true,
  speed = 2.5,
  bezier = "smooth",
  style = "popin 85%",
})

hl.animation({
  leaf = "border",
  enabled = true,
  speed = 5,
  bezier = "smooth",
})

hl.animation({
  leaf = "fade",
  enabled = true,
  speed = 3,
  bezier = "smooth",
})

hl.animation({
  leaf = "workspaces",
  enabled = true,
  speed = 4,
  bezier = "smooth",
  style = "slide",
})

hl.layer_rule({
  name = "noctalia-rice",
  match = {
    namespace = "^noctalia-(bar-.+|notification|dock|panel|attached-panel|osd)$",
  },
  no_anim = true,
  blur = true,
  blur_popups = true,
  ignore_alpha = 0.5,
})
