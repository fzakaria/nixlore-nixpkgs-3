From: "srid" <srid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Read-only file system error trying to create __nix_qt5__
Date: Sat, 03 Feb 2018 22:45:34 +0000
Message-ID: <34569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34569
X-GitHub-Login: srid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
`nix-shell -p kate` fails trying to create a `__nix_qt5__` directory.

```
mkdir: cannot create directory ‘/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs/__nix_qt5__’: Read-only file system
```

### Steps to reproduce
1. Run `nix-shell -p kate` on today's NixOS


## Technical details

```
 - system: `"x86_64-linux"`
 - host os: `Linux 4.9.78, NixOS, 17.09.2905.c1d9aff56e0 (Hummingbird)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 1.11.16`
 - channels(srid): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/34569
