-- Rex config migrated from tmux, Herdr, Ghostty and iTerm2.

-- Prefix ctrl+t: pass it through to programs when pressed twice.
rex.bind("ctrl+t>ctrl+t", "pane.send_key", { key = "ctrl+t" })

-- tmux (~/.config/tmux/tmux.conf)
rex.bind("ctrl+t>k", "pane.focus", { direction = "up" })
rex.bind("ctrl+t>j", "pane.focus", { direction = "down" })
rex.bind("ctrl+t>h", "pane.focus", { direction = "left" })
rex.bind("ctrl+t>l", "pane.focus", { direction = "right" })
rex.bind("ctrl+t>x", "pane.close")
rex.bind("ctrl+t>shift+7", "client.tab.close")
rex.bind("ctrl+t>c", "client.tab.new")
-- Copy mode like tmux's prefix+[ (shift+cmd+c clashes with another global hotkey).
rex.bind("ctrl+t>[", "pane.copy_mode.enter")

-- tmux repeatable bindings (bind -r): ctrl+t r enters, enter/escape leaves.
rex.mode("repeat", { exclusive = true })
rex.bind("ctrl+t>r", "client.mode.enter", { name = "repeat" })
rex.bind("repeat/enter", "client.mode.exit")
rex.bind("repeat/escape", "client.mode.exit")
rex.bind("repeat/k", "pane.focus", { direction = "up" })
rex.bind("repeat/j", "pane.focus", { direction = "down" })
rex.bind("repeat/h", "pane.focus", { direction = "left" })
rex.bind("repeat/l", "pane.focus", { direction = "right" })

-- Vim-like tab picker: ctrl+t w enters, enter/escape leaves.
rex.mode("tabs", { exclusive = true })
rex.bind("ctrl+t>w", "client.mode.enter", { name = "tabs" })
rex.bind("tabs/enter", "client.mode.exit")
rex.bind("tabs/escape", "client.mode.exit")
rex.bind("tabs/j", "client.tab.next")
rex.bind("tabs/k", "client.tab.previous")

-- Herdr (~/.config/herdr/config.toml); prefix+h and prefix+c are covered by tmux above.
rex.bind("ctrl+t>g", "session.switch")
rex.bind("ctrl+t>n", "client.tab.next")
rex.bind("ctrl+t>p", "client.tab.previous")
rex.bind("ctrl+t>-", "pane.split", { direction = "down" })

-- Toolbar tab up/down: cmd+j / cmd+k instead of the defaults.
-- cmd+k was Change Session; that stays on ctrl+t>g.
rex.unbind("ctrl+tab")
rex.unbind("shift+cmd+]")
rex.unbind("ctrl+shift+tab")
rex.unbind("shift+cmd+[")
rex.unbind("cmd+k")
rex.bind("cmd+j", "client.tab.next")
rex.bind("cmd+k", "client.tab.previous")
