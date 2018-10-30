From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gcc6: 6.4.0 -> 6.5.0
Date: Tue, 30 Oct 2018 14:53:35 +0000
Message-ID: <49455.c434333019@nixpkgs.nixlore.dev>
In-Reply-To: <49455@nixpkgs.nixlore.dev>
References: <49455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49455#issuecomment-434333019
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Timed out, unknown build status on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49455&attempt_id=2ce4ffa1-773c-4e9c-a7d5-b973c2f341bf)

Attempted: pkgsMusl.gcc6

Partial log (click to expand)
```
cannot build derivation '/nix/store/f6wni529sm0ri0z9wa40i8yfwm529n21-which-2.21.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/ij1xmdmknw2ci1fnyyszsjjaia5is60n-gmp-6.1.2.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/hsr8v0pyx0z4i2nzsc7i5rrw7h8f0jsm-libelf-0.8.13.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/g76n2adjf1k65qqpnnflqx0fb84l0wsy-texinfo-6.5.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/lg68vl70ilci251b94zx9whwkl1ar1pp-isl-0.14.1.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/3z7q8f0kddcc8rk0fndx58ar4wawldvh-mpfr-4.0.1.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/c8lbrh62kif1636fc3glsqqskgmx3fjs-libmpc-1.1.0.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/srzfjp2grm468yq69dz127vxywxpa6h5-gcc-6.5.0.drv': 13 dependencies couldn't be built
cannot build derivation '/nix/store/zc77l2zpdz6yz3gf06g0321f51rdwjyq-gcc-wrapper-6.5.0.drv': 7 dependencies couldn't be built
error: build of '/nix/store/zc77l2zpdz6yz3gf06g0321f51rdwjyq-gcc-wrapper-6.5.0.drv' failed
```
