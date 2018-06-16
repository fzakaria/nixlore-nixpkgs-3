From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd: Allow building systemd without libmicrohttpd
Date: Sat, 16 Jun 2018 03:51:21 +0000
Message-ID: <41970.c397784063@nixpkgs.nixlore.dev>
In-Reply-To: <41970@nixpkgs.nixlore.dev>
References: <41970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41970#issuecomment-397784063
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41970&attempt_id=efa8ff57-af7b-4eb7-8b9a-95d434e83fb9)

Attempted: tests.systemd

Partial log (click to expand)
```
building '/nix/store/pr1ka25fx6dgmddwiqn7rnlyqfk2lcdg-stage-1-init.sh.drv'...
building '/nix/store/fh9hpvycqgbn9p1vqrwc91xx0zcb57bm-initrd.drv'...
39527 blocks
cannot build derivation '/nix/store/k8q72yxq366dpsmdnick2x9w31kxh9w9-nixos-system-machine-18.09.git.f46cf21.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/mcvk1nwxjhjcwahwsh5975f928mpgi8q-closure-info.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/6p2248bdln410jazmnrky4s2cjj003aw-run-nixos-vm.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/3sp2kcpbznjdg6lsmgi8l1k437h8l7n7-nixos-vm.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/drpk2wf8cf833s5plvpdw9a7app2pz3b-nixos-test-driver-systemd.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/742mppd702wjbfb9irbdknq50zlmw0sk-vm-test-run-systemd.drv': 1 dependencies couldn't be built
error: build of '/nix/store/742mppd702wjbfb9irbdknq50zlmw0sk-vm-test-run-systemd.drv' failed
```
