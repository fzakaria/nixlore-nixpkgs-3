From: "luispedro" <luispedro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] pythonPackages.jug: 1.4.0 -> 1.6.1
Date: Wed, 30 Aug 2017 18:58:14 +0000
Message-ID: <28760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28760
X-GitHub-Login: luispedro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update Jug Python package

###### Motivation for this change

This is a trivial update of the origin of the source.

###### Things done

- [x] Tested using sandboxing
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] Linux
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`

No dependencies
- [x] Tested execution of all binary files (usually in `./result/bin/`)

Python files only. Package includes unit tests.

- [x] Fits [CONTRIBUTING.md]

---
GitHub: https://github.com/NixOS/nixpkgs/pull/28760
base-commit: 56c1c527aa60bb6df46735a6912d27a3bd61421a
