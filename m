From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] boehmgc: 7.6.8 -> 8.0.0
Date: Tue, 20 Nov 2018 05:06:34 +0000
Message-ID: <50827.c440140130@nixpkgs.nixlore.dev>
In-Reply-To: <50827@nixpkgs.nixlore.dev>
References: <50827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50827#issuecomment-440140130
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Timed out, unknown build status on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50827&attempt_id=45738031-d612-43f4-956b-0bbc9ffdc34f)

Attempted: boehmgc

Partial log (click to expand)
```
cannot build derivation '/nix/store/9wz7d7nxi2yhvi5dhq0nzgwlsc0c14vn-clang-5.0.2.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/372n5gnp6088yk92cikmdnsrqh6gb1zq-compiler-rt-5.0.2.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/pna9s3cspkkx7qfbwl09dblwjgwn08hq-cctools-binutils-darwin.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/5rzbmkg7za1rqbcv7blhjj0gqjwklcdh-cctools-binutils-darwin-wrapper.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/w2j5zljrlpj07cgc4hq5xw0kl97b9hp4-clang-wrapper-5.0.2.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/9y8c66lbibw5hic2bnc7pzpgkvc5pwwk-stdenv-darwin.drv': 7 dependencies couldn't be built
cannot build derivation '/nix/store/r9n21qgmv5r3m4jwhhqaz91xsfwlnxdb-libatomic_ops-7.6.6.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/359p6jblap777jgs10cplh9n9l9bf8vv-pkg-config-0.29.2.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/p94b1mjxqyvzk02bys6f216wz9699szc-boehm-gc-8.0.0.drv': 3 dependencies couldn't be built
error: build of '/nix/store/p94b1mjxqyvzk02bys6f216wz9699szc-boehm-gc-8.0.0.drv' failed
```
