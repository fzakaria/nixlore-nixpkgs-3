From: "phile314" <phile314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] uhc: 1.1.9.2 -> 1.1.9.3
Date: Fri, 26 Feb 2016 10:00:23 +0000
Message-ID: <13480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13480
X-GitHub-Login: phile314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Things done:
- [ ] Tested via `nix.useChroot`.
- [x] Built on platform(s): Fedora 23 amd64
- [x] Tested compilation of all pkgs that depend on this change.
- [x] Tested execution of binary products.
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).
###### Extra

Uses hackage again instead of stackage, as this makes hydra builds possible again.

cc @peti

---
GitHub: https://github.com/NixOS/nixpkgs/pull/13480
base-commit: 3833591d95ed8de2ed68f421ad86bc077bab9c48
