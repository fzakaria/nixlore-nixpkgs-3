From: "truh" <truh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: wpa_supplicant_gui, icons have wrong size
Date: Sat, 29 Apr 2017 10:41:29 +0000
Message-ID: <25320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25320
X-GitHub-Login: truh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Most of the icons provided with the the package wpa_supplicant_gui have the wrong size.
For example the icon <pkg>/share/icons/hicolor/16x16/apps/wpa_gui.png
has the size 128x128 instead of the expected 16x16. As a consequence
the xfce applications menu doesn't get displayed properly.

### Steps to reproduce

Install wpa_supplicant_gui.

Look at the file <pkg>/share/icons/hicolor/16x16/apps/wpa_gui.png.

On my system that's /nix/store/gdfcyz90g3851xkch6kzb38i4i4ny3ya-wpa_gui-2.6/share/icons/hicolor/16x16/apps/wpa_gui.png

## Technical details

* System: (NixOS: `nixos-version`, Ubuntu/Fedora: `lsb_release -a`, ...)

``17.03.1057.c545296adc (Gorilla)``

* Nix version: (run `nix-env --version`)

``nix-env (Nix) 1.11.8``

* Nixpkgs version: (run `nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion`)

``"17.03.1057.c545296adc"``

---
GitHub: https://github.com/NixOS/nixpkgs/issues/25320
