From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] slurm: add lz4 dependency
Date: Fri, 05 Oct 2018 17:29:41 +0000
Message-ID: <47922.c427440946@nixpkgs.nixlore.dev>
In-Reply-To: <47922@nixpkgs.nixlore.dev>
References: <47922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47922#issuecomment-427440946
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47922&attempt_id=aa2fe40a-30dc-431e-9634-d27d03cf41b8)

Attempted: tests.slurm

Partial log (click to expand)
```
cannot build derivation '/nix/store/ms2k7c654l32qifnyl1nzcb3lkf2gy4r-run-nixos-vm.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/w4s5nd8fszpiqxynxc0kjjv135nbxc93-run-nixos-vm.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/0adcm9cff9n4ah601zrq5q127n9zgikk-nixos-vm.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/0j4nc2bh3czvh41n6sf77xn9r1wsmpxa-nixos-vm.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/hczvmal765bzvxj3wjnx9fvz910lgfqq-nixos-vm.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/m63wv7d82pbl40qh2ikkn22p5aiswiwb-nixos-vm.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/xfd5818gp5dxsalwsrrap5fbzgv2xrhi-nixos-vm.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/gavr5f8gg6yccbp15j2mrqnxypy0q21a-nixos-test-driver-slurm.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/wxsgylx97yaxl5lxys3m4vnjp36dcvg1-vm-test-run-slurm.drv': 1 dependencies couldn't be built
error: build of '/nix/store/wxsgylx97yaxl5lxys3m4vnjp36dcvg1-vm-test-run-slurm.drv' failed
```
