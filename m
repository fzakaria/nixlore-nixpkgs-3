From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] crystal: 0.25.0 -> 0.25.1; mint 0.1.0 -> 0.2.0
Date: Tue, 31 Jul 2018 01:53:51 +0000
Message-ID: <44237.c409067897@nixpkgs.nixlore.dev>
In-Reply-To: <44237@nixpkgs.nixlore.dev>
References: <44237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44237#issuecomment-409067897
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44237&attempt_id=bdcd9424-ee70-4f79-8abd-d7172e480cc5)

Attempted: mint, shards, crystal

Partial log (click to expand)
```
cannot build derivation '/nix/store/n6n1filk16cfywqp7lxws744cq69mvfq-libarchive-3.3.2.drv': 12 dependencies couldn't be built
cannot build derivation '/nix/store/brzbcg1sl03wyxn42i4j8f9zf744j8j8-cmake-3.11.2.drv': 11 dependencies couldn't be built
cannot build derivation '/nix/store/ajv94pdmdmwzl51m750ic74dn4w8bzg6-llvm-5.0.2.drv': 8 dependencies couldn't be built
cannot build derivation '/nix/store/vmzwan8wi0cca141vid3ylv3hdzpxllc-clang-5.0.2.drv': 6 dependencies couldn't be built
cannot build derivation '/nix/store/3l79a74gj75n3w77i4dhlg1vn85znrzm-compiler-rt-5.0.2.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/1vcr0h7i6ck9ym0ay84fh003safni5w2-clang-wrapper-5.0.2.drv': 10 dependencies couldn't be built
cannot build derivation '/nix/store/k5m0p8705s083qsc4wa7ydrldzix4wbs-crystal-0.25.1.drv': 9 dependencies couldn't be built
cannot build derivation '/nix/store/cgy3s355c8vj0lh5m6yp1l7vh5iy1z83-mint-0.2.0.drv': 7 dependencies couldn't be built
cannot build derivation '/nix/store/kx245761mnal74s3bqn8dcyf783dqi8h-shards-0.8.1.drv': 5 dependencies couldn't be built
error: build of '/nix/store/cgy3s355c8vj0lh5m6yp1l7vh5iy1z83-mint-0.2.0.drv', '/nix/store/k5m0p8705s083qsc4wa7ydrldzix4wbs-crystal-0.25.1.drv', '/nix/store/kx245761mnal74s3bqn8dcyf783dqi8h-shards-0.8.1.drv' failed
```
