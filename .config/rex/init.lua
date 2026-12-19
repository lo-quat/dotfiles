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

-- Seamless ctrl+h/j/k/l between Rex panes and Neovim splits (vim-tmux-navigator style).
-- When the focused pane runs (n)vim or Claude Code, the key goes to it; Neovim moves between its
-- splits and calls `rex focus <dir>` at the edge. Otherwise Rex moves pane focus.
local terminal = "com.superlogical.terminal"
local vim_names = { nvim = true, vim = true, vi = true, view = true, vimdiff = true }

-- (n)vim may not be the foreground process, e.g. when Claude Code opens it as
-- its prompt editor, so also trust Neovim's " - Nvim" title (cleared on exit).
local function runs_vim(block_id)
  if block_id == nil then return false end
  local p = rex.block.call(terminal, "process", { block_id = block_id })
  local fg = p and p.foreground
  if fg ~= nil and vim_names[(fg.name or ""):lower()] then return true end
  -- Claude Code needs ctrl+h/j/k/l in its prompt (its binary is named after its version).
  if fg ~= nil and (fg.argv0 == "claude" or (fg.path or ""):find("/claude/versions/", 1, true)) then return true end
  local t = rex.block.call(terminal, "title", { block_id = block_id })
  return t ~= nil and (t.title or ""):lower():match(" %- n?vim$") ~= nil
end

for key, dir in pairs({ h = "left", j = "down", k = "up", l = "right" }) do
  rex.bind("ctrl+" .. key, function(ctx, ev)
    if runs_vim(ctx.block_id) then return false end
    rex.session.focus_direction{ direction = dir }
    return true
  end)
end
