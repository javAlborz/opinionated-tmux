# Opinionated tmux

A small tmux profile for people who navigate with the keyboard. Use Ctrl+S as the prefix, open panes in the current directory, and keep the window list at the top. The profile works on its own and has been tested with tmux 3.4 on Linux.

## Install

Clone a release into your personal config directory.

```sh
git clone --branch v0.1.1 --depth 1 https://github.com/javAlborz/opinionated-tmux.git ~/.config/opinionated-tmux
```

Add this line to your active tmux config (usually `~/.tmux.conf` or `~/.config/tmux/tmux.conf`). Put your personal settings after it so they take precedence.

```tmux
source-file ~/.config/opinionated-tmux/opinionated.tmux.conf
```

Start tmux. To apply the profile to a running server, reload your active config with `tmux source-file` followed by its path. If Ctrl+S freezes the terminal, press Ctrl+Q to resume, then run `stty -ixon` in the outer terminal before attaching.

## Keys

Press Ctrl+S, release it, then press the key.

| Key | Action |
| --- | --- |
| c | Open a window in the session’s starting directory |
| `\|` / `-` | Split into left/right or top/bottom panes in the active pane’s directory |
| h / j / k / l | Move left, down, up, or right |
| w / s | Pick a window or session |
| [ | Enter vi copy mode |
| Ctrl+S | Send a literal Ctrl+S to the pane |
| d | Detach |

In copy mode, press `v` to start selecting, `r` to toggle a rectangle, and `y` to copy to the tmux buffer. Enter copies and exits. Paste with prefix then `]`.

The profile enables mouse navigation, numbers windows and panes from 1, and keeps 100,000 lines of history for new panes. The status bar shows the session, windows, and host. The session name turns yellow while tmux waits for a prefix key binding.

## Optional agent integration

For agent session names and activity indicators, install [tmux-ai-session-name](https://github.com/javAlborz/tmux-ai-session-name) using its setup guide. Load it after this profile. The base profile has no plugin dependencies.

## Test

Run `./tests/smoke.sh`. It loads the profile twice on a temporary tmux socket, checks key bindings and options, and verifies that a later user setting takes precedence.
