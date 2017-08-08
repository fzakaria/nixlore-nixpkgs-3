From: "casey" <casey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] python.pkgs.feedgen: init at 0.5.1
Date: Tue, 08 Aug 2017 05:48:02 +0000
Message-ID: <28032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28032
X-GitHub-Login: casey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Needed the feedgen package for development. First nixpkg, so I'm sure I messed something up.

###### Things done

Added the python feedgen. Used name `feedgen` since that's what it's called on pypi.

- [x] Tested using sandboxing
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [x] Linux
- [N/A] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [N/A] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [N/A] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/28032
base-commit: 035e0198c5cf19338865cc176444aaafa0b21eae
