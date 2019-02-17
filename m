From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Games don't work on sway-beta
Date: Sun, 17 Feb 2019 07:56:29 +0000
Message-ID: <55932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55932
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Don't know whether this is a sway issue or packaging issue. Starting from nixpkgs.

Games work on sway 0.15.2 but not on sway-beta 1.0-rc2

cc @primeos

### Steps to reproduce

`nix run nixpkgs.extremetuxracer -c etr`

```
----------- Extreme Tux Racer 0.7.5 ----------------
----------- (C) 2010-2018 Extreme Tuxracer Team  --------

The requested video mode is not available, switching to a valid mode
fish: 'nix run nixpkgs.extremetuxracer…' terminated by signal SIGSEGV (Address boundary error)
```

## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.

 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.20, NixOS, 19.03.git.36f3160 (Koi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2`
 - channels(gnidorah): `""`
 - channels(root): `"nixos-19.03pre169108.36f31600749"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/55932
