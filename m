From: "afranchuk" <afranchuk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] libreswan: add package and service to nixos
Date: Wed, 24 Feb 2016 04:24:24 +0000
Message-ID: <13412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13412
X-GitHub-Login: afranchuk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Things done:
- [x] Tested via `nix.useChroot`.
- [x] Built on platform(s): linux.
- [x] Tested compilation of all pkgs that depend on this change. (none)
- [x] Tested execution of binary products.
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

I have tested the resulting binaries/services and have been able to use the package to successfully connect to a rather temperamental VPN (to which strongswan couldn't connect).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/13412
base-commit: bd7f379a3f4d661a0ae611e7ca4d7d85297f13d7
