From: "savorocks" <savorocks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Oxygen theme doesn't appear in lxappearance
Date: Wed, 06 Apr 2016 14:26:12 +0000
Message-ID: <14497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14497
X-GitHub-Login: savorocks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I followed the instructions that can be found on https://nixos.org/wiki/Enable_GTK_themes_in_KDE but the theme doesn't appear in lxappearance. The only one that does appear is 'raleigh', which has been there by default.

P.S. I managed to select oxygen normally on my previous installation of nixos, which I installed couple of months before, but I can't remember what I'd done differently.
### Steps to reproduce

nix-env -i oxygen-gtk2 oxygen-gtk3
cp -R ~/.nix-profile/share/themes/ ~/.themes
## Technical details

I am using nixos with xmonad window manager, no desktop environment. I don't know if this is enough detail, if you need something more please tell me and I'll post it.
- System: 16.03pre76756.885acea (Emu)
- Nix version: 1.11.1
- Nixpkgs version: "16.03pre76756.885acea"

---
GitHub: https://github.com/NixOS/nixpkgs/issues/14497
