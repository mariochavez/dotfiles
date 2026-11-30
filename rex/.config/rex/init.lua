-- Rex configuration, migrated from tmux, Herdr and Ghostty.
-- Prefix: ctrl+a

-- Send the prefix key itself to the terminal (tmux: bind C-a send-prefix)
rex.bind("ctrl+a>ctrl+a", "pane.send_key", { key = "ctrl+a" })

-- Splits (Herdr: split_vertical / split_horizontal; same keys as tmux)
rex.bind("ctrl+a>shift+\\", "pane.split", { direction = "right" })
rex.bind("ctrl+a>-", "pane.split", { direction = "down" })

-- Pane focus (tmux: bind h/j/k/l select-pane)
rex.bind("ctrl+a>h", "pane.focus", { direction = "left" })
rex.bind("ctrl+a>j", "pane.focus", { direction = "down" })
rex.bind("ctrl+a>k", "pane.focus", { direction = "up" })
rex.bind("ctrl+a>l", "pane.focus", { direction = "right" })

-- Pane resize (tmux: bind -r Left/Right/Down/Up resize-pane 2)
rex.bind("ctrl+a>left", "pane.resize", { amount = 2, direction = "left" })
rex.bind("ctrl+a>right", "pane.resize", { amount = 2, direction = "right" })
rex.bind("ctrl+a>down", "pane.resize", { amount = 2, direction = "down" })
rex.bind("ctrl+a>up", "pane.resize", { amount = 2, direction = "up" })

-- Repeat mode: stands in for tmux's `bind -r`. ctrl+a then ctrl+r enters it,
-- enter or escape leaves it.
rex.mode("repeat", { exclusive = true })
rex.bind("ctrl+a>ctrl+r", "client.mode.enter", { name = "repeat" })
rex.bind("repeat/enter", "client.mode.exit")
rex.bind("repeat/escape", "client.mode.exit")
rex.bind("repeat/left", "pane.resize", { amount = 2, direction = "left" })
rex.bind("repeat/right", "pane.resize", { amount = 2, direction = "right" })
rex.bind("repeat/down", "pane.resize", { amount = 2, direction = "down" })
rex.bind("repeat/up", "pane.resize", { amount = 2, direction = "up" })

-- Resize mode (Herdr: resize_mode = "prefix+r")
rex.mode("resize", { exclusive = true })
rex.bind("resize/enter", "client.mode.exit")
rex.bind("resize/escape", "client.mode.exit")
rex.bind("ctrl+a>r", "client.mode.enter", { name = "resize" })
rex.bind("resize/left", "pane.resize", { direction = "left" })
rex.bind("resize/down", "pane.resize", { direction = "down" })
rex.bind("resize/up", "pane.resize", { direction = "up" })
rex.bind("resize/right", "pane.resize", { direction = "right" })

-- Clipboard (Ghostty)
rex.bind("shift+insert", "pane.paste")
rex.bind("ctrl+insert", "pane.copy")
