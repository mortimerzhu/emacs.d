;;; init-orgroam.el --- Org-roam setup -*- lexical-binding: t; -*-

(require-package 'org-roam)
(require 'org-roam)

(setq org-roam-directory (file-truename "~/notes")
      org-roam-complete-everywhere t
      org-roam-node-display-template
      (concat "${title:*} " (propertize "${tags:10}" 'face 'org-tag)))

(require 'org-roam-protocol)
(org-roam-db-autosync-mode 1)

(keymap-global-set "C-c n l" #'org-roam-buffer-toggle)
(keymap-global-set "C-c n f" #'org-roam-node-find)
(keymap-global-set "C-c n g" #'org-roam-graph)
(keymap-global-set "C-c n i" #'org-roam-node-insert)
(keymap-global-set "C-c n c" #'org-roam-capture)
(keymap-global-set "C-c n j" #'org-roam-dailies-capture-today)

(provide 'init-orgroam)
;;; init-orgroam.el ends here
