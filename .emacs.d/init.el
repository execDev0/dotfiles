;; Core UI and behavior
(setq inhibit-startup-message t)
(column-number-mode 1)
(xterm-mouse-mode 1)

;; Display line numbers globally
(global-display-line-numbers-mode 1)

;; Completely disable ~ backup files
(setq make-backup-files nil)

;; Dark theme
(load-theme 'wombat t)

;; Built-in bracket and quote pairing
(electric-pair-mode 1)

;; Expand /* into /*  */ with cursor in the middle for C/C++
(defun my-c-insert-block-comment ()
  "Insert `/*  */` and place point between the spaces."
  (interactive)
  (insert "/*  */")
  (backward-char 3))

(add-hook 'c-mode-common-hook
          (lambda ()
            (local-set-key (kbd "/*") #'my-c-insert-block-comment)))
