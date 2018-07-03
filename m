From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/firewall: per-interface port options
Date: Tue, 03 Jul 2018 14:57:42 +0000
Message-ID: <41222.c402187196@nixpkgs.nixlore.dev>
In-Reply-To: <41222@nixpkgs.nixlore.dev>
References: <41222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41222#issuecomment-402187196
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41222&attempt_id=99bb157b-a71e-4b2a-aa0a-bc3d68984bb5)

Attempted: tests.firewall, tests.networking

The following builds were skipped because they don't evaluate on x86_64-linux: tests.containers-restart-networking

Partial log (click to expand)
```
cannot build derivation '/nix/store/vl3zx1rl920jn11s6lsdmrma5mmwc33i-nixos-system-walled-18.09.git.5a49e15.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/8nmn4lbkb30zczsn2m81vpb225rzs8z2-closure-info.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/yawyaniv5h17b9n3p3hshd00iimlwp65-closure-info.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/izb3297kvqz1whzs2zp8bl5jk8hx54dz-run-nixos-vm.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/kj2gg8m06q2nb4kcbj7j4wzrncb5biga-run-nixos-vm.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/4lkwg8139i16wysaa51z4zq1blv2k2kg-nixos-vm.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/qspz11pw1dz60pas6117hbs6vvra6jma-nixos-vm.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/vs10csbclnxx2i9qa0la91ksca93xbji-nixos-test-driver-firewall.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/7k6k3pg1432p7a3395wvkaj3i8ihz9d9-vm-test-run-firewall.drv': 1 dependencies couldn't be built
error: build of '/nix/store/7k6k3pg1432p7a3395wvkaj3i8ihz9d9-vm-test-run-firewall.drv' failed
```
