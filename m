From: "coretemp" <coretemp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Intel i915: *ERROR* failed to enable link training
Date: Tue, 06 Mar 2018 20:27:26 +0000
Message-ID: <36392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36392
X-GitHub-Login: coretemp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

```[150056.612876] [drm:intel_dp_start_link_train [i915]] *ERROR* failed to enable link training```

Issue is more widely reported, but I have never seen a fix for it.

Most visible user impact is that the service `redshift` stopped working. 


### Steps to reproduce
Unknown, but try to log in and out 3 times in rapid succession from a Plasma5 session.

## Technical details
 - system: `"x86_64-linux"`
 - host os: `Linux 4.13.4, NixOS, 17.09.git.1dcd022 (Hummingbird)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 1.11.16`
 - channels(root): `"nixos-17.09.2182.7f6f0c49f0"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/36392
