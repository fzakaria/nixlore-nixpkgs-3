From: "turion" <turion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: stack: Version is out of date (unsupported)
Date: Thu, 27 Sep 2018 14:25:18 +0000
Message-ID: <47423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/47423
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

The supported stack version is 1.9, but nixpkgs still has version 1.7.

### Steps to reproduce

```
$ nix-shell -p stack --run "stack --version"
Version 1.7.1 x86_64
Compiled with:
[...]

Warning: this is an unsupported build that may use different versions of
dependencies and GHC than the officially released binaries, and therefore may
not behave identically.  If you encounter problems, please try the latest
official build by running 'stack upgrade --force-download'.
```

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.69, NixOS, 19.03pre153158.7df10f388da (Koi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.1.2`
 - channels(turion): `""`
 - channels(root): `"nixos-19.03pre153158.7df10f388da"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/47423
