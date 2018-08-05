From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stdenv: simplify a bit using shadowing
Date: Sun, 05 Aug 2018 21:06:38 +0000
Message-ID: <44517.c410548049@nixpkgs.nixlore.dev>
In-Reply-To: <44517@nixpkgs.nixlore.dev>
References: <44517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44517#issuecomment-410548049
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44517&attempt_id=3fabbc4f-4ff3-4c33-89d7-20dafeb8b1f9)

Attempted: stdenv

Partial log (click to expand)
```
cannot build derivation ‘/nix/store/82k222n78k6dk7lpy3lsnya7jvc29v3i-gnutar-1.30.drv’: 2 dependencies couldn't be built
cannot build derivation ‘/nix/store/n73b7hi28phjixdsja3hm0iwdwz130a8-lzip-1.20.drv’: 2 dependencies couldn't be built
cannot build derivation ‘/nix/store/vrfcx3kppxabv391g3kghxpa0nbd0jp3-binutils-wrapper-2.30.drv’: 4 dependencies couldn't be built
cannot build derivation ‘/nix/store/1pc118s47wdwpfqf401mbybhs6r6vawh-diffutils-3.6.drv’: 3 dependencies couldn't be built
cannot build derivation ‘/nix/store/r6sa40nancl069fdwc48qnd5kjragb4r-ed-1.14.2.drv’: 2 dependencies couldn't be built
cannot build derivation ‘/nix/store/p95ad017x4anfmznxkhmldzbi01ancgm-findutils-4.6.0.drv’: 2 dependencies couldn't be built
cannot build derivation ‘/nix/store/fl3a1cappy75c11xyi8vlzd1j9alypdq-gcc-wrapper-7.3.0.drv’: 5 dependencies couldn't be built
cannot build derivation ‘/nix/store/15y50jrxx14r03p0rrnhfb4d18jbhr4h-patch-2.7.6.drv’: 2 dependencies couldn't be built
cannot build derivation ‘/nix/store/y0za17cvyfg7a16vv5kb7n9r4hmd34jz-stdenv-linux.drv’: 24 dependencies couldn't be built
error: build of ‘/nix/store/y0za17cvyfg7a16vv5kb7n9r4hmd34jz-stdenv-linux.drv’ failed
```
