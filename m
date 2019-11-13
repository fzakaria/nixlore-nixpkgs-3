From: "pio2398" <pio2398@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: flatpak-builder rofiles-fuse not available, doing without
Date: Wed, 13 Nov 2019 06:33:48 +0000
Message-ID: <73325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73325
X-GitHub-Login: pio2398
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
flatpak-builder for some reasons can't use rofiles-fuse

**To Reproduce**
Steps to reproduce the behavior:
1. Try build any app using flatpak-builder

**Expected behavior**
flatpak-builder should use rofiles-fuse.

**Screenshots**


**Additional context**


**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 5.3.10, NixOS, 19.09.1208.ef8c34c4721 (Loris)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3`
 - channels(root): `"nixos-19.09.1208.ef8c34c4721"`
 - channels(piotrek): `"home-manager"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`


Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/73325
