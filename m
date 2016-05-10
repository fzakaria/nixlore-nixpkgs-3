From: "thedebugger" <thedebugger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] Add gohai and gopsutil package
Date: Tue, 10 May 2016 01:07:30 +0000
Message-ID: <15343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15343
X-GitHub-Login: thedebugger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Things done
- [y?] Tested using sandboxing
  (I tried `nix-build --option build-use-sandbox true -A goPackages.gopsutil` but passing `true1` or `0` also work fine)
- Built on platform(s)
  - [y] NixOS
  - [n] OS X
  - [n] Linux
- [y] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [y] Tested execution of all binary files (usually in `./result/bin/`)
- [y] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/15343
base-commit: ad0a9f5f52178a4b8b69e231c839b3fabfee3b2d
