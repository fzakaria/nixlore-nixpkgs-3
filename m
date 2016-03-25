From: "tavyc" <tavyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] quagga: 0.99.24.1 -> 1.0.20160315
Date: Fri, 25 Mar 2016 16:02:38 +0000
Message-ID: <14203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14203
X-GitHub-Login: tavyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Things done:
- [x] Tested using sandboxing (`nix-build --option build-use-chroot true` or [nix.useChroot](http://nixos.org/nixos/manual/options.html#opt-nix.useChroot) on NixOS)
- Built on platform(s)
  - [x] NixOS
  - [ ] OS X
  - [x] Linux
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).
###### More

Security update, fixes [CVE-2016-2342](https://web.nvd.nist.gov/view/vuln/detail?vulnId=CVE-2016-2342)
Please cherry-pick to release-16.03.

Tested on master (61fc93b) and release-16.03 (18fd4c1).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/14203
base-commit: 7f61c7289f62066c055411c2dfa466bfa2472e12
