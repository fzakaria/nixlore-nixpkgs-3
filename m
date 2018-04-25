From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests/keymap: wait for xdotool to succeed
Date: Wed, 25 Apr 2018 09:00:49 +0000
Message-ID: <39473.c384215040@nixpkgs.nixlore.dev>
In-Reply-To: <39473@nixpkgs.nixlore.dev>
References: <39473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39473#issuecomment-384215040
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39473&attempt_id=bf14f8f0-c966-45d8-b0a1-c2c2c62463dc)

Attempted: tests.keymap.dvorak

Partial log (click to expand)
```
cannot build derivation '/nix/store/2ziylmi49xnl5aabqrkp4kb1r29m96jr-etc.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/kdg66d86l6nbswjblgydsb4h7c86dkrs-stage-1-init.sh.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/mz477nswb8ykyqxl8gmkd0jy59y58bn5-initrd.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/xppcvna7iwmy2f4wwxq2w5c022f2pfs1-nixos-system-machine-18.09.git.8f73b1f.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/1xxaix7d2rl2bv5f8445q70lrzihmm1z-closure-info.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/8vc9psm3m47dqphgki0nnw2ggbn0ckwp-run-nixos-vm.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/95l1bfy6chn28gm6h6cb2hyqyc6i68d8-nixos-vm.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/vy2fra8z4jik0cgc4j64dfwzhbkzdm4z-nixos-test-driver-keymap-dvorak.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/zd5hh8zis0kc40vwibrk0hk39d6sb19j-vm-test-run-keymap-dvorak.drv': 1 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/zd5hh8zis0kc40vwibrk0hk39d6sb19j-vm-test-run-keymap-dvorak.drv' failed
```
