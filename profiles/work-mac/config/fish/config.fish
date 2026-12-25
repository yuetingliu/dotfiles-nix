# Standalone work configuration. Do not modify the macOS login shell.
if not status is-interactive
  return
end

# Session-local PATH changes only: no universal variables or global shellenv.
fish_add_path --path /opt/homebrew/bin /opt/homebrew/sbin
set -gx EDITOR nvim
set -gx VISUAL nvim
set -g fish_greeting

if command -q eza
  alias ll 'eza -lah --group-directories-first'
else
  alias ll 'ls -lah'
end
# Keep cat unchanged for predictable command behavior.
if command -q bat
  alias bcat bat
end
if command -q starship
  starship init fish | source
end
if command -q zoxide
  zoxide init fish | source
end
if command -q fzf
  fzf --fish | source
end
# No direnv auto-loading, SSH agent replacement, services or personal paths.
