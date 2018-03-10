From: "jacobdillon" <jacobdillon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: GTK/QT themes section of manual is out of date
Date: Sat, 10 Mar 2018 21:22:17 +0000
Message-ID: <36771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36771
X-GitHub-Login: jacobdillon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

The [GTK/Qt themes section](https://nixos.org/nixos/manual/#idm140737316495440) of the wiki seems out of date - the `gtk` attribute for `qt5.qtbase` does not exist.


### Steps to reproduce

Try to put `qt5.qtbase.gtk` in systemPackages and do a `nixos-rebuild`, errors with "attribute 'gtk' missing".

## Technical details

- system: `"x86_64-linux"`
 - host os: `Linux 4.15.7, NixOS, 17.09.3145.df691948987 (Hummingbird)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 1.11.16`
 - channels(jad): `""`
 - channels(root): `"nixos-17.09.3145.df691948987"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/36771
