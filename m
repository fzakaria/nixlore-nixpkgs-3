From: "Baughn" <Baughn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] java program: Init.
Date: Fri, 04 Mar 2016 00:59:24 +0000
Message-ID: <13661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13661
X-GitHub-Login: Baughn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Things done:
- [X] Tested using nixos-rebuild build-vm.
- [X] Built on platform(s): NixOS
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [X] Tested execution of all binary files (usually in `./result/bin/`)
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).
###### More

Fixes issue #13653

---

_Please note, that points are not mandatory, but rather desired._

Mostly just provides a shell hook for the jdk's setup-hook.
Tested with openjdk and jre.

---

This change is [https://reviewable.io/review_button.svg](https://reviewable.io/reviews/nixos/nixpkgs/13661)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/13661
base-commit: 36506df7fe1e087fd0af99f8eb6ee71759fffa81
