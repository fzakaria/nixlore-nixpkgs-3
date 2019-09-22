From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Try zfsUnstable or set the NixOS option boot.zfs.enableUnstable.
Date: Sun, 22 Sep 2019 08:41:24 +0000
Message-ID: <69240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/69240
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Tried to upgrade my nixos

**To Reproduce**
Steps to reproduce the behavior:
1. set boot.zfs.enableUnstable = true; in your config
2. run  sudo nixos-rebuild --upgrade switch

**Expected behavior**
An upgrade

**Metadata**
Please run `nix run nixpkgs.nix-info -c nix-info -m` and paste the result.


[1 copied, 0.0 MiB DL]
 - system: `"x86_64-linux"`
 - host os: `Linux 5.2.16, NixOS, 19.03.173522.021d733ea3f (Koi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2.2`
 - channels(rndd): `""`
 - channels(root): `"nixos-20.03pre193781.d484f2b7fc0"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/69240
