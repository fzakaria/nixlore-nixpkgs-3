From: "vvs-" <vvs-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Lean can't be built on i686
Date: Sat, 16 Nov 2019 12:22:26 +0000
Message-ID: <73493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73493
X-GitHub-Login: vvs-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Lean needs gcc6 override on i686 because of `__divmoddi4` bug.

**To Reproduce**
Steps to reproduce the behavior:
1. nix-env -iA nixos.lean on i686 platform.

**Additional context**
upstream: ~~https://github.com/leanprover-community/lean/issues/84~~

**Metadata**
```
 - system: `"i686-linux"`
 - host os: `Linux 5.2.17, NixOS, 19.03.173553.6420e2649fa (Koi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2.2`
 - channels(root): `"nixos-19.03.173553.6420e2649fa"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/73493
