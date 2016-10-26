From: "sid-kap" <sid-kap@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gnome.gnome_icon_theme install doesn't work
Date: Wed, 26 Oct 2016 22:00:42 +0000
Message-ID: <19908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19908
X-GitHub-Login: sid-kap
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

According to https://nixos.org/nixos/packages.html, gnome-icon-theme can be installed by adiding the attribute name `gnome.gnome_icon_theme` to my environment.systemPackages. However, this gives the error that gnome.gnome_icon_theme cannot be found.

If I instead type `gnome2.gnome_icon_theme`, then it works. Is there a typo in the packages list?
## Technical details
- System: 17.03pre93673.09e4b78 (Gorilla)
- Nix version: nix-env (Nix) 1.11.4
- Nixpkgs version: 17.03pre93673.09e4b78

---
GitHub: https://github.com/NixOS/nixpkgs/issues/19908
