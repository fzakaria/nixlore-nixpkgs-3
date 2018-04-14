From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: latte-dock: customizations are not preserved after process ends
Date: Sat, 14 Apr 2018 14:53:58 +0000
Message-ID: <38938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38938
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
If I apply a customization(pin an app , etc) to latte-dock and then kill the program,
the customization appears to not be preserved when starting it again.
Making this application unusable.

### Steps to reproduce
![latte](https://user-images.githubusercontent.com/28888242/38769373-ffed9cfe-3fcf-11e8-9740-ed3671c3b795.gif)
1. start latte-dock
2. pin an app (it pins while running of course)
3. kill latte-dock
4. start latte-dock
4. app isn't pinned :(

This applies for any other setting also.

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.32, NixOS, 18.03.131807.489a14add9a (Impala)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.0`
 - channels(root): `"nixos-18.03"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/38938
