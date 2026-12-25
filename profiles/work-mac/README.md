# Work Mac (no Nix)

Standalone Apple Silicon profile: Ghostty, Fish, CLI tools, tmux, Neovim and
Emacs Plus/Doom. Personal Nix configurations are unchanged. No services, login
shell changes, system preferences, Git identity, SSH configuration or AI tools.

## Review before installation

Homebrew must already be approved and installed at `/opt/homebrew`. Inspect the
Brewfiles and `inventory.tsv` with your company's software policy in mind. The
inventory lists upstream license families, **not verified release-level legal
approval or a complete dependency/license inventory**. All entries still require
review. Casks can include bundled dependencies and third-party distribution
changes. In particular, review the `d12frosted/emacs-plus` tap and its
`emacs-plus-app` artifact. Homebrew verifies its declared artifact hashes; that
alone is not publisher verification or corporate approval.

No network installation has been performed as part of creating this profile.
Brewfiles are package selections, not version locks. Homebrew may require Command
Line Tools; arrange their installation through your approved process.

## Transfer the standalone profile

Only this directory is needed on the work laptop, not the repository or Git history.
On the personal machine, from the repository root:

```sh
tar -czf work-mac.tar.gz -C profiles work-mac
```

Transfer the archive through an approved channel. On the work laptop, extract it
into a permanent location (use a fresh destination for the initial installation):

```sh
mkdir -p ~/.local/share
tar -xzf ~/Downloads/work-mac.tar.gz -C ~/.local/share
cd ~/.local/share/work-mac
```

The archive preserves executable permissions. The profile's `setup` script locates
its files relative to itself; it needs no repository, PATH entry or Nix installation.
Review updates before replacing an existing profile.

## Use

From the profile directory (`profiles/work-mac` when working in this repository):

```sh
./setup plan
./setup check
# After review/approval:
./setup install
./setup install support       # Optional shell/Lua format/lint tools
./setup install convenience   # Optional UX tools and Iosevka
./setup link
```

`install` suppresses Homebrew auto-update and Bundle upgrades; it can still install
missing packages and required dependencies. It does not clean up packages or start
services. Updates are a separate, deliberate Homebrew maintenance operation.
`check` is read-only and reports tools visible on PATH; inspect their paths to
ensure they are the intended installation. It is not a license/security audit.

`link` preflights every destination and refuses existing configs, conflicting
legacy Emacs/tmux configs, and symlinked config parents. Nothing is overwritten.
It links the five application directories under `${XDG_CONFIG_HOME:-$HOME/.config}`.
Keep this profile directory at the same path after linking. Run `unlink` before moving it.
Ghostty's alternate macOS configuration at
`~/Library/Application Support/com.mitchellh.ghostty/config` should also be reviewed
manually: it may override settings. Use the standard XDG location for this profile;
custom XDG_CONFIG_HOME must also be present in GUI applications' environments.

```sh
./setup unlink
```

Unlink removes only symlinks pointing to this profile's exact source paths. It
leaves packages, caches, histories, notes, Doom itself and unrelated files alone.
Do not use broad `brew bundle cleanup` on a shared corporate Homebrew installation.

## Static application configuration

- **Ghostty:** complete config, Menlo 13, translucent background, Homebrew Fish.
  Menlo is macOS-provided, not an additional FOSS font installation. Install the
  optional Iosevka cask and edit `font-family`/Doom's font if preferred. No remote
  SSH integration is explicitly enabled. Review any terminal permissions normally.
- **Fish:** interactive-only PATH setup and guarded optional integrations. Does not
  change the login shell, persist universal variables or replace the SSH agent.
- **tmux:** Ctrl-A, vi copy mode, pane navigation and colored status bar. Prefix +
  `[` enters copy mode; `v` selects and `y` copies to the tmux buffer, not the macOS
  clipboard. Prefix + `]` pastes. No Byobu or plugins.
- **Neovim:** intentionally download-free, plugin-free baseline, **not LazyVim**.
  Space is leader; `Space e` opens netrw, `Space w` saves, Ctrl-h/j/k/l selects
  windows. `:grep pattern` uses ripgrep; `:copen` shows results. No automatic
  formatters, language servers, Treesitter downloads or plugin bootstrapping.
  A reviewed LazyVim package set can be a later addition, not a silent import of
  personal configuration and AI plugins.
- **Doom:** Evil, Corfu, Vertico, Magit, Org, Markdown and shell editing. Preserves
  Solarized Dark and Command=Meta / Option=Super. Notes are separate in `~/org-work`.
  No PDF/vterm/TeX toolchains, personal feeds, personal identity or AI integration.
  No extra packages beyond the selected modules; those modules still have their
  own third-party dependencies and installation/build behavior.

## Doom installation (explicit, separately reviewed)

The profile supplies Doom's user configuration only. It does not clone Doom,
install editor packages or run Emacs. Obtain Doom from
<https://github.com/doomemacs/doomemacs> at a company-reviewed commit and place that
checkout in `~/.config/emacs` (or `$XDG_CONFIG_HOME/emacs`). Record its exact commit;
review that revision's installation documentation, selected module recipes,
package pins, licenses, and build steps before running its `bin/doom install`.
Link this profile first, so installation uses the work module selection rather
than an unrelated default. Do not copy your personal Doom data directory.

After module changes, explicitly run the reviewed checkout's `bin/doom sync`.
This downloads/builds third-party code; it is not an offline configuration step.
Run `bin/doom doctor` and test GUI Emacs startup after installation. Keep updates
explicit and preserve the reviewed Doom/package revisions. No global Emacs daemon
is configured. Set work identity locally if required; do not commit credentials.

## Profile tests

From this directory, run `./tests/test-setup`. Tests use a temporary home and never
install packages or change your real application configuration. They also work
when this profile is extracted outside the repository.

## Provenance and validation on the work machine

After approved installation, keep local evidence (not credentials) such as:

```sh
HOMEBREW_NO_AUTO_UPDATE=1 brew info --json=v2 --installed > brew-installed.json
brew list --versions > brew-versions.txt
brew tap > brew-taps.txt
```

These describe the whole Homebrew installation and can contain company-specific
package names; keep them local. Review transitive and bundled dependencies and
actual release license files, not just the direct-tool inventory. Record Doom's
commit and resolved package revisions separately. Neovim currently has no plugins.

Test Ghostty startup and its Fish integration, a fresh Fish prompt, tmux keybindings
and status, Neovim editing, and Doom GUI startup/doctor. Config syntax checks alone
do not validate the installed app versions. No activation or installation is
needed on the personal machine to maintain this profile.
