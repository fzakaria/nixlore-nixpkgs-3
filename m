From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: urxvt segfaults on i686
Date: Sat, 05 Nov 2016 12:48:16 +0000
Message-ID: <20185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20185
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

When I run ``urxvt &`` on i686, it runs until I open the second one.
The second and all following shortly flash on screen, kill any running one, and give ``segmentation fault  urxvt``.

Similarly ``urxvtd`` runs normally, and if no ``urxvt(c)`` windows have been opened, ``urxvtc`` runs fine, but the following ones give ``segmentation fault  urxvtd``.

## Technical details

* System: 16.09.git.8b0e91d (Flounder)
* Nix version: nix-env (Nix) 1.11.4
* Nixpkgs version: "16.09.741.354fd37"

---
GitHub: https://github.com/NixOS/nixpkgs/issues/20185
