From: "CMCDragonkai" <CMCDragonkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: 19.03 XMonad and Plasma5 when launched from SDDM results in both launching even when only select XMonad
Date: Thu, 28 Mar 2019 07:16:57 +0000
Message-ID: <58473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/58473
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Testing on 19.03, when sddm and xmonad and plasma5 is installed. SDDM presents options on the bottom left `none + xmonad`, `plasma5 + xmonad` or `plasma5 + none`.

When selecting `none + xmonad`, xmonad is launched, but then KDE plasma5 launches at the same time as if you had selected `plasma5 + xmonad`. Note that selecting `plasma5` only does also launch xmonad.

This behaviour is not consistent with 18.09.

## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.

```
 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.31, Formbay ML 2 A, noversion`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2`
 - channels(root): `""`
 - nixpkgs: `/etc/nixos/nixpkgs`
```

It's running on nixpkgs: 23fd1394dc6bef03a2ff010278a24403a97f0647

---
GitHub: https://github.com/NixOS/nixpkgs/issues/58473
