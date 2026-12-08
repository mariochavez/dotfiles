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
rex.bind("resize/left", "pane.resize", { direction = "left" })
rex.bind("resize/down", "pane.resize", { direction = "down" })
rex.bind("resize/up", "pane.resize", { direction = "up" })
rex.bind("resize/right", "pane.resize", { direction = "right" })

-- Clipboard (Ghostty)
rex.bind("shift+insert", "pane.paste")
rex.bind("ctrl+insert", "pane.copy")

-- ---------------------------------------------------------------------------
-- tmux defaults (prefix ctrl+a), matching ~/.config/tmux/tmux.conf
-- ---------------------------------------------------------------------------

-- Reload config (tmux: bind r source-file). Resize mode moves to prefix+R.
rex.bind("ctrl+a>r", "client.config.reload")
rex.bind("ctrl+a>shift+r", "client.mode.enter", { name = "resize" })

-- Windows -> Rex tabs (base-index 1, same as Rex tab numbering)
rex.bind("ctrl+a>c", "client.tab.new")
rex.bind("ctrl+a>n", "client.tab.next")
rex.bind("ctrl+a>p", "client.tab.previous")
rex.bind("ctrl+a>,", "client.tab.rename")
rex.bind("ctrl+a>shift+7", "client.tab.close")          -- &  kill-window
for i = 1, 9 do
  rex.bind("ctrl+a>" .. i, "client.tab.goto", { index = i })
end

-- Panes
rex.bind("ctrl+a>x", "pane.close")                      -- kill-pane
rex.bind("ctrl+a>z", "pane.zoom")                       -- resize-pane -Z
rex.bind("ctrl+a>o", "pane.focus_next")                 -- select-pane -t :.+
rex.bind("ctrl+a>;", "pane.focus_previous")             -- last-pane (approx.)
rex.bind("ctrl+a>shift+1", "pane.move_to_new_tab")      -- !  break-pane
rex.bind("ctrl+a>[", "pane.copy_mode.enter")            -- copy-mode

-- Sessions
rex.bind("ctrl+a>s", "session.switch")                  -- choose-tree
rex.bind("ctrl+a>w", "session.switch")
rex.bind("ctrl+a>shift+4", "session.rename")            -- $  rename-session
rex.bind("ctrl+a>shift+9", "session.previous")          -- (
rex.bind("ctrl+a>shift+0", "session.next")             -- )

-- vim-tmux-navigator: ctrl+h/j/k/l move between panes, but pass through to
-- (n)vim / fzf so they can handle the key themselves.
local passthrough = { vim = true, nvim = true, vi = true, view = true, fzf = true }
local function navigate(direction)
  return function(ctx, ev)
    local p = rex.block.call("com.superlogical.terminal", "process", { block_id = ctx.block_id })
    local fg = p and p.foreground
    local name = fg and (fg.argv0 or fg.name) or ""
    name = name:gsub("^.*/", "")
    if passthrough[name] then
      return false
    end
    rex.session.focus_direction{ direction = direction }
    return true
  end
end
rex.bind("ctrl+h", navigate("left"))
rex.bind("ctrl+j", navigate("down"))
rex.bind("ctrl+k", navigate("up"))
rex.bind("ctrl+l", navigate("right"))
