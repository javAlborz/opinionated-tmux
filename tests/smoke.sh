#!/bin/sh
set -eu
root=$(CDPATH= cd -- "$(dirname -- "$0")/.." && pwd)
tmp=$(mktemp -d)
tm() { tmux -S "$tmp/socket" "$@"; }
cleanup() {
    tm kill-server 2>/dev/null || :
    rm -rf -- "$tmp"
}
trap cleanup EXIT
unset TMUX TMUX_PANE
tm -f /dev/null new-session -d -s smoke -c "$tmp"
tm source-file "$root/opinionated.tmux.conf"
tm source-file "$root/opinionated.tmux.conf"
test "$(tm show -gv prefix)" = C-s
test "$(tm show -gv status-position)" = top
test "$(tm show -gwv mode-keys)" = vi
test "$(tm show -gv history-limit)" = 100000
tm list-keys -T prefix c | grep -F 'new-window -c "#{pane_current_path}"' >/dev/null
tm list-keys -T prefix '|' | grep -F 'split-window -h -c "#{pane_current_path}"' >/dev/null
tm list-keys -T prefix '-' | grep -F 'split-window -v -c "#{pane_current_path}"' >/dev/null
tm set -g prefix C-a
test "$(tm show -gv prefix)" = C-a
printf '%s\n' 'Profile load, reload, bindings, and override checks passed.'
