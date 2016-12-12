From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: devhelp fails to start
Date: Mon, 12 Dec 2016 10:46:54 +0000
Message-ID: <21094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21094
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
```
% devhelp

(devhelp:24237): GLib-GIO-ERROR **: Settings schema 'org.gnome.desktop.interface' is not installed

zsh: trace trap  devhelp
```

### Steps to reproduce
Install (in this case, using nix-env) and try running devhelp. I suspect that it will work correctly in a GNOME environment, but it doesn't in my i3.

## Technical details

* System: 16.09.1229.f52eaf4
* Nix version: nix-env (Nix) 1.11.4
* Nixpkgs version: "16.09.1229.f52eaf4"

---
GitHub: https://github.com/NixOS/nixpkgs/issues/21094
