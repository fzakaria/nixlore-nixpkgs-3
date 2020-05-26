From: "calbrecht" <calbrecht@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] python: Extend test with site-packages import
Date: Tue, 26 May 2020 19:46:56 +0000
Message-ID: <88970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88970
X-GitHub-Login: calbrecht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
To aid those who want to support python.withPackages to be able to
import from site-packages inside venv or virtualenv

###### Things done
- [x] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  `for n in 27 35 36 37 38 ; do nix-build -A python${n}.tests ; done` in nixpkgs tree (in 39 is pytest broken)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/88970
base-commit: 48647c79a18964f4ecbd68a9ed56411380012453
