From: "srid" <srid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Cursor is too tiny on HiDPI displays
Date: Mon, 05 Feb 2018 01:29:23 +0000
Message-ID: <34603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34603
X-GitHub-Login: srid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
Xcursor is not scaled on high dpi displays.

### Steps to reproduce
- Install NixOS and use unstable channel
- Connect a HiDPI display (I have a 5k monitor)
- Nvdia drivers auto detects DPI, and X will have fonts and UI elements scaled as one would expect
- Cursor however remains tiny


## Technical details

```
 - system: `"x86_64-linux"`
 - host os: `Linux 4.9.78, NixOS, 18.03pre126729.2e4aded3669 (Impala)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 1.11.16`
 - channels(srid): `""`
 - channels(root): `"nixos-18.03pre126729.2e4aded3669"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/34603
