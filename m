From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/transmission: allow prestart to create directories
Date: Fri, 06 Jul 2018 04:27:49 +0000
Message-ID: <42537.c402922232@nixpkgs.nixlore.dev>
In-Reply-To: <42537@nixpkgs.nixlore.dev>
References: <42537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42537#issuecomment-402922232
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42537&attempt_id=d4728c8d-a426-4acc-aece-80d95aa0c39d)

Attempted: tests.transmission

Partial log (click to expand)
```
building '/nix/store/svlyrdkfcqs8i8rswvlynxznzwxn8aaw-unit-qemu-guest-agent.service.drv'...
cannot build derivation '/nix/store/wqlmvgiw3ymm7vgm716vqcbcjyipsavv-system-units.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/nx7hh1100r84hvj6wp48c72cv59jd89d-etc.drv': 6 dependencies couldn't be built
cannot build derivation '/nix/store/vqx1pmayxqm5qcib807vzwdv7aj03fw9-nixos-system-machine-18.09.git.ccf590b.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/jd86qrc51680xpyj5awf0qnf8kx7p6xr-closure-info.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/4mq6vx3m17j6wv58mhr3m3fq6n1hwv15-run-nixos-vm.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/4xp7f564g8s41jd75pmf3n9yylyy6jab-nixos-vm.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/xzws8sggzk7m3rkczi17rb1ww4dlr0a6-nixos-test-driver-transmission.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/wc14mhbpqgw52vjsc4grzkybyn2fplgl-vm-test-run-transmission.drv': 1 dependencies couldn't be built
error: build of '/nix/store/wc14mhbpqgw52vjsc4grzkybyn2fplgl-vm-test-run-transmission.drv' failed
```
