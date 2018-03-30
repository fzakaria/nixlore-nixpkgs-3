From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] umockdev: 0.11.1 -> 0.11.2
Date: Fri, 30 Mar 2018 18:39:36 +0000
Message-ID: <38128.c377592945@nixpkgs.nixlore.dev>
In-Reply-To: <38128@nixpkgs.nixlore.dev>
References: <38128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38128#issuecomment-377592945
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38128&attempt_id=17cfe80f-05ba-462f-8dee-3ccb9b6776e2)

Attempted: tests.fwupd

Partial log (click to expand)
```
building path(s) ‘/nix/store/skapqhsnrpkvjifh9zqsqa583fxja1qf-etc’
building path(s) ‘/nix/store/n551bxbb32mv2dczbj45zm4iy27f6azb-nixos-system-machine-18.09.git.a085b8e’
building path(s) ‘/nix/store/n4f78dw9sw6sgvcy1pnr71kvdb9a0y9q-closure-info’
/nix/store/aj9rz4k3xvg8q9fzqfnb0q123707zp0n-builder: line 1: .attrs.sh: No such file or directory
builder for ‘/nix/store/mzcvkgkhy0bjvbhifd6y87xpzz585m4x-closure-info.drv’ failed with exit code 1
cannot build derivation ‘/nix/store/1j9bry8z0bg1zl5xbv4w67cc7x14kqwd-run-nixos-vm.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/l40s9zb441647ywi57zgz003lq4qh2y6-nixos-vm.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/qzfv8cdvzic35cqs6gkrrbi7fvahv81r-nixos-test-driver-fwupd.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/wjilhgbxlpswkv7bw6jsr7br1v0r1gmr-vm-test-run-fwupd.drv’: 1 dependencies couldn't be built
error: build of ‘/nix/store/wjilhgbxlpswkv7bw6jsr7br1v0r1gmr-vm-test-run-fwupd.drv’ failed
```
