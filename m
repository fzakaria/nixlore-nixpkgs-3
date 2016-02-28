From: "dckc" <dckc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/6] Tortoisehg 3.7.1 and icon_path fix
Date: Sun, 28 Feb 2016 00:28:24 +0000
Message-ID: <13523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13523
X-GitHub-Login: dckc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Things done:
- [x] Tested via `nix.useChroot`.
- [ ] Built on platform(s):
  - linux
- [x] Tested compilation of all pkgs that depend on this change.
  - `nix-store --query --referrers $(which tortoisehg)` shows nothing but user-environments.
- [x] Tested execution of binary products.
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).
###### Extra

Fixes #13507

cc @k0ral

---
GitHub: https://github.com/NixOS/nixpkgs/pull/13523
base-commit: 93feb5d115bc93ed7996aa4b3cc739b8f8d0f905
