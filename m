From: "sboehler" <sboehler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Gnome 3.32: cycle-windows / cycle-windows-backwards stopped working
Date: Fri, 19 Apr 2019 09:49:16 +0000
Message-ID: <59877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/59877
X-GitHub-Login: sboehler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I have just upgraded to Gnome 3.32 (NixOS Unstable) and seem to be unable to switch windows using the 'org/gnome/desktop/wm/keybindings/cycle-windows' and 'org/gnome/desktop/wm/keybindings/cycle-windows-backwards' actions. The default shortcut is Alt-Escape, but customizing this shortcut does not work either. Resetting my dconf state did not help.

Other similar actions (cycle-group etc) do work as expected. 

Not sure whether this is an upstream issue, however both actions work as expected in Ubuntu 19.04 with Gnome 3.32, and I didn't find a relevant issue or commit upstream.

### Steps to reproduce

- Install Gnome 3.32
- Hit Alt-Escape
- Observe windows do not switch

## Technical details

- system: `"x86_64-linux"`
 - host os: `Linux 5.0.7, NixOS, 19.09.git.1fc591f (Loris)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2`
 - channels(root): `""`
 - nixpkgs: `/nix/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/59877
