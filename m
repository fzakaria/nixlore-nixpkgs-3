From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Remove reference to unpackaged GHC version
Date: Mon, 26 Nov 2018 00:21:24 +0000
Message-ID: <51050.c441487500@nixpkgs.nixlore.dev>
In-Reply-To: <51050@nixpkgs.nixlore.dev>
References: <51050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51050#issuecomment-441487500
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.51050&attempt_id=25eef1bb-3e84-495c-9969-0814a7c1feb3)

Attempted: haskell.packages.ghcHEAD.jailbreak-cabal

Partial log (click to expand)
```
builder for '/nix/store/xg8dk46g1ylqi95598pjjyaq37m6z605-llvm-3.9.1.drv' failed with exit code 2
cannot build derivation '/nix/store/8ghz4yg7jh9rlhjbnxql046sacrw2rjk-ghc-8.2.2-binary.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/vay6sm6s5k1cy90v1nzq616i5agillkg-hscolour-1.24.4.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/vl8z66hp2a09cbsdwcd4q8ak0y8jsm4a-hscolour-1.24.4.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/bxdf1ms46kcbnn25gjjiz937sb5v9ipx-mtl-2.2.2.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/x7f1n4760isg1mb2ra86rnkffpr86ybn-happy-1.19.9.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/z3f2s3spjc7favc5xrd2267lpzihd1fm-alex-3.2.4.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/yjsdfj1affmmlvw2j80briipxm2f2z3x-ghc-8.5.20180118.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/dsk5m17vyxp6iijbwry7xi6hcamqamgz-jailbreak-cabal-1.3.3.drv': 1 dependencies couldn't be built
error: build of '/nix/store/dsk5m17vyxp6iijbwry7xi6hcamqamgz-jailbreak-cabal-1.3.3.drv' failed
```
