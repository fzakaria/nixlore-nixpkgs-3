From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] {cc,bintools}-wrapper, ghc, libgcc: Define wrapper env vars as full paths
Date: Wed, 08 Aug 2018 22:24:30 +0000
Message-ID: <44767.c411572704@nixpkgs.nixlore.dev>
In-Reply-To: <44767@nixpkgs.nixlore.dev>
References: <44767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44767#issuecomment-411572704
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44767&attempt_id=09b7651c-8e27-4ed9-ae69-979f968a2974)

Attempted: libgcc

Partial log (click to expand)
```
cannot build derivation '/nix/store/pvjql10zvzk9db8lnbh3bs939p1cq5q8-CF-osx-10.10.5.drv': 7 dependencies couldn't be built
cannot build derivation '/nix/store/lgmcgcfpp7byvaqc9mbcw5l4d0l0cx1q-cctools-binutils-darwin-wrapper.drv': 7 dependencies couldn't be built
cannot build derivation '/nix/store/q0pw11wrqi3rc66lp0cz6qmyx1v8fh6x-cctools-binutils-darwin-wrapper.drv': 6 dependencies couldn't be built
cannot build derivation '/nix/store/8yxi4fy91vmlqp0raavqsblrvvf0ib6x-clang-wrapper-5.0.2.drv': 11 dependencies couldn't be built
cannot build derivation '/nix/store/n8ll7dmfh81d6dm5n28bddabqyy87pk2-clang-wrapper-5.0.2.drv': 8 dependencies couldn't be built
cannot build derivation '/nix/store/gl0sjvc9acjkaviq7whyjqrh1maqlick-stdenv-darwin.drv': 36 dependencies couldn't be built
cannot build derivation '/nix/store/h01cbk6dp6zjr24zbnr8gwz6f0immf4d-stdenv-darwin.drv': 38 dependencies couldn't be built
cannot build derivation '/nix/store/rbhyzqkfma5bf42rdjg2ijgnj1ijilpq-libiberty-7.3.0.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/bjyk4f5k3400ma24d93gnsm9dsrkhjbn-libgcc-7.3.0.drv': 4 dependencies couldn't be built
error: build of '/nix/store/bjyk4f5k3400ma24d93gnsm9dsrkhjbn-libgcc-7.3.0.drv' failed
```
