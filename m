From: "lsix" <lsix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] pkgs.motuclient: move application away from pythonPackages
Date: Sat, 27 Feb 2016 18:03:30 +0000
Message-ID: <13510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13510
X-GitHub-Login: lsix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Things done:
- [X] Tested via `nix.useChroot`.
- [X] Built on platform(s): x86_64-linux.
- [X] Tested compilation of all pkgs that depend on this change (none).
- [X] Tested execution of binary products.
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).
###### Extra

---

This moves a regular application away from the `python-packages.nix` file since it should only contain packages.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/13510
base-commit: 999bf7c9c710486b8a92cf8998c385fbc64ac762
