;;; config.el -*- lexical-binding: t; -*-
(setq doom-theme 'doom-solarized-dark
      doom-font (font-spec :family "Menlo" :size 14)
      display-line-numbers-type t
      org-directory "~/org-work/"
      org-agenda-files '("~/org-work/work.org")
      org-default-notes-file "~/org-work/notes.org"
      evil-vsplit-window-right t
      evil-split-window-below t
      shell-file-name "/bin/bash")

;; Preserve familiar personal macOS modifiers without importing personal config.
(when (eq system-type 'darwin)
  (setq mac-option-modifier 'super
        ns-option-modifier 'super
        mac-command-modifier 'meta
        ns-command-modifier 'meta
        ns-use-proxy-icon nil)
  (add-to-list 'default-frame-alist '(ns-transparent-titlebar . t))
  (add-to-list 'default-frame-alist '(ns-appearance . dark)))

(after! org
  (setq org-log-done 'time
        org-log-into-drawer t
        org-todo-keywords
        '((sequence "TODO(t)" "NEXT(n)" "INPROGRESS(i)" "WAITING(w@/!)"
                    "|" "DONE(d!)" "CANCELLED(c@)"))))
(after! doom-modeline
  (setq doom-modeline-persp-name t))
(global-auto-revert-mode 1)
;; No personal identity, credentials, agents, feeds, AI or external note paths.
