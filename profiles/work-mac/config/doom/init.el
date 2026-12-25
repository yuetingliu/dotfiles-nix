;;; init.el -*- lexical-binding: t; -*-
;; Independent work selection. Package installation requires explicit doom sync.
(doom! :completion
       corfu
       vertico
       :ui
       doom
       dashboard
       hl-todo
       modeline
       ophints
       (popup +defaults)
       workspaces
       :editor
       (evil +everywhere)
       fold
       snippets
       :emacs
       dired
       electric
       undo
       vc
       :tools
       magit
       :os
       macos
       :lang
       emacs-lisp
       markdown
       org
       sh
       :config
       (default +bindings +smartparens))
