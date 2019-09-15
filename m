From: "spavlovich001" <spavlovich001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ycmd package --> Where located ycmd/examples/.ycm_extra_conf.py?
Date: Sun, 15 Sep 2019 21:48:25 +0000
Message-ID: <68868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/68868
X-GitHub-Login: spavlovich001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I use in debian non-system ycmd, but in nixos I need use system package ycmd. Ycmd need config file(.ycm_extra_conf.py), but in .../store/some-nix/ I not find example/.ycm_extra_conf.py

```
 (defvar ycmd-path (concat (getenv "HOME") "/.emacs.d/packages/ycmd/ycmd"))
  (set-variable 'ycmd-server-command `("python", ycmd-path))
  (set-variable 'ycmd-global-config "~/.emacs.d/packages/ycmd/examples/.ycm_extra_conf.py")
  (set-variable 'ycmd-startup-timeout 15)
  (add-hook 'python-mode-hook 'ycmd-mode)
  (add-hook 'c-mode-hook 'ycmd-mode)
  (add-hook 'go-mode-hook 'ycmd-mode)
  (add-hook 'c++-mode-hook 'ycmd-mode)

```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/68868
