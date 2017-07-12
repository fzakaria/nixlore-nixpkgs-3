From: "michaelpj" <michaelpj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: xfce plugins aren't found on reboot
Date: Wed, 12 Jul 2017 19:08:49 +0000
Message-ID: <27339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27339
X-GitHub-Login: michaelpj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I've added several xfce plugins to my `environment.systemPackages`, and this works fine. However, when I reboot the machine, they can't be found (items disappear from panels and can't be re-added).

Doing a `nixos-rebuild switch` brings them back again.

### Steps to reproduce

`environment.systemPackages = [ pkgs.xfce.xfce4_whiskermenu_plugin ]`

Add a whisker menu item to a panel. Reboot.

## Technical details

* System: 17.09pre110213.01c3847b9c
* Nix version: 1.11.11
* Nixpkgs version: 17.09pre110213.01c3847b9c
* Sandboxing enabled: true

---
GitHub: https://github.com/NixOS/nixpkgs/issues/27339
