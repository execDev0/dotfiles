;; Core UI and behavior
(setq inhibit-startup-message t)
(column-number-mode 1)
(xterm-mouse-mode 1)

;; Display line numbers globally
(global-display-line-numbers-mode 1)

;; Completely disable ~ backup files
(setq make-backup-files nil)

;; Keep Customize edits in a separate file
(setq custom-file (locate-user-emacs-file "custom.el"))
(load custom-file 'noerror)

;; Set up package.el and MELPA
(require 'package)
(add-to-list 'package-archives '("melpa" . "https://melpa.org/packages/") t)
(package-initialize)

;; Install gruber-darker-theme automatically if not installed
(unless (package-installed-p 'gruber-darker-theme)
  (package-refresh-contents)
  (package-install 'gruber-darker-theme))

;; Load Gruber Darker
(mapc #'disable-theme custom-enabled-themes)
(load-theme 'gruber-darker t)

;; Built-in bracket and quote pairing
(electric-pair-mode 1)

;; Expand /* into /*  */ with cursor in the middle for C/C++
(defun my-c-maybe-expand-block-comment ()
  "Insert `*' or expand `/*' into `/*  */' with cursor in the middle."
  (interactive)
  (if (and (not (use-region-p))
           (eq (char-before) ?/))
      (progn
        (insert "*  */")
        (backward-char 3))
    (call-interactively #'self-insert-command)))

(add-hook 'c-mode-common-hook
          (lambda ()
            (local-set-key (kbd "*") #'my-c-maybe-expand-block-comment)))
