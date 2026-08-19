;;; markserv.el --- Realtime Markdown previews for Emacs -*- lexical-binding: t; -*-

;; Copyright (C) 2014-2016 Hrvoje Simic
;; Copyright (C) 2026 superguaricho

;; Author: Hrvoje Simic <hrvoje@twobucks.co>
;; Maintainer: superguaricho
;; Version: 1.0.0
;; Package-Requires: ((emacs "24.4"))
;; Keywords: markdown, preview, live
;; URL: https://github.com/superguaricho/markserv

;;; Commentary:

;; Realtime Markdown previews for Emacs.

;;; Code:

(defgroup markserv nil
  "Realtime Markdown previews"
  :group 'markserv
  :prefix "markserv-")

(defcustom markserv-port 8030
  "Port on which markserv server will run."
  :type 'integer
  :group 'markserv)

(defcustom markserv-open t
  "Open browser automatically."
  :type 'boolean
  :group 'markserv)

(defcustom markserv-browser nil
  "Open alternative browser."
  :type 'string
  :group 'markserv)

(defcustom markserv-autostart nil
  "Auto-open previews when opening markdown files."
  :type 'boolean
  :group 'markserv)

(defcustom markserv-command "markserv"
  "Command to run markserv."
  :type 'string
  :group 'markserv)

;;;###autoload
(defun markserv-preview ()
  "Preview the current file with markserv."
  (interactive)
  ;; Stop existing process if any
  (when (get-process "emacs-markserv")
    (delete-process "emacs-markserv"))
  (call-process-shell-command "pkill -f 'markserv' || true")

  ;; Start new markserv process
  (start-process-shell-command
    "emacs-markserv"
    "*emacs-markserv-buffer*"
    (format "%s -b -i -p %s -l %s %s"
      markserv-command
      markserv-port
      (+ markserv-port 1)
      (shell-quote-argument (file-name-nondirectory buffer-file-name))))
  (message "markserv rendering %s" buffer-file-name))

;;;###autoload
(defun markserv-kill (&optional async)
  "Stops the markserv process."
  (interactive)
  (when (get-process "emacs-markserv")
    (delete-process "emacs-markserv"))
  (call-process-shell-command "pkill -f 'markserv' || true"))

(if markserv-autostart
  (eval-after-load 'markdown-mode '(markserv-preview)))

(add-hook 'kill-emacs-query-functions (lambda () (markserv-kill t)))

(provide 'markserv)
;;; markserv.el ends here
