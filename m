From: "coretemp" <coretemp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: intel driver: Atomic update failure on pipe A
Date: Thu, 01 Mar 2018 15:18:50 +0000
Message-ID: <36172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36172
X-GitHub-Login: coretemp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
```
 [drm:intel_pipe_update_end [i915]] *ERROR* Atomic update failure on pipe A (start=338790 end=338791) time 211 us, min 2146, max 2159, scanline start 2141, end 2170
```

### Steps to reproduce
Unknown

Same: https://bugs.freedesktop.org/show_bug.cgi?id=91883

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.13.4, NixOS, 17.09.git.39cd40f (Hummingbird)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 1.11.15`
 - channels(root): `"nixos-17.09.2182.7f6f0c49f0"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/36172
