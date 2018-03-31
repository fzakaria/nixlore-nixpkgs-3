From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] epoxy: explicitly search libGL path as fallback
Date: Sat, 31 Mar 2018 09:20:41 +0000
Message-ID: <38168.c377679373@nixpkgs.nixlore.dev>
In-Reply-To: <38168@nixpkgs.nixlore.dev>
References: <38168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38168#issuecomment-377679373
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38168&attempt_id=47d23df8-93d7-4633-8f6c-dc9896fc1b33)

Attempted: tests.sddm, tests.slim

Partial log (click to expand)
```
cannot build derivation '/nix/store/a31nzk2bx0d2h31lcp5127sbsm4w3jzi-unit-display-manager.service.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/0madwf1x4wmr2y99pm13y8j0vwlygjbs-system-units.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/aknicqhm950lmabap44p0jn50xvhjlg5-etc.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/bsyvhwgr8jf6lkwqjd0jfsylc2zqymgr-nixos-system-machine-18.09.git.881433a.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/ml393zlgghkkr5j8wczbjgfllw6pqkbh-closure-info.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/r123d1975l30h3d56rn50gy7vrcdp978-run-nixos-vm.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/52jigj0j9s6misa34caxxri3l4p862bk-nixos-vm.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/gy4bsdxbyj0asbham22b41138w9cbcqr-nixos-test-driver-slim.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/3hiydbdqqs4ayz7kw521nidpmpc6n8lc-vm-test-run-slim.drv': 1 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/3hiydbdqqs4ayz7kw521nidpmpc6n8lc-vm-test-run-slim.drv' failed
```
