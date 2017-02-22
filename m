From: "non-Jedi" <non-Jedi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Can't adjust laptop screen brightness running Gnome
Date: Wed, 22 Feb 2017 19:50:25 +0000
Message-ID: <23083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23083
X-GitHub-Login: non-Jedi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Attempting to adjust screen brightness with the gnome gui does nothing. Journalctl shows the log filling with:

    Feb 22 20:48:35 nixos gnome-settings-daemon.desktop[1246]: pkexec: cannot run `/nix/store/x7g0glbq3c7kl15w1wif3qncq1016wz4-polkit-0.113/bin/pkexec': No such file or directory

This was not the case 2 weeks ago when I last updated unstable. I can, of course, still change the brightness using xbacklight.

### Steps to reproduce

While running Gnome, press hardware brightness switches or adjust slider in dropdown menu. Screen backlight will not change.

## Technical details

* System: NixOS 17.03pre101636.183eeb3 (Gorilla)
* Nix version: 1.11.6
* Nixpkgs version: 17.03pre101636.183eeb3

---
GitHub: https://github.com/NixOS/nixpkgs/issues/23083
