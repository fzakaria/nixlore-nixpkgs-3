From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: Improve ELF detection for isELF
Date: Sun, 23 Sep 2018 20:54:40 +0000
Message-ID: <47244.c423847158@nixpkgs.nixlore.dev>
In-Reply-To: <47244@nixpkgs.nixlore.dev>
References: <47244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47244#issuecomment-423847158
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47244&attempt_id=c3e7bcd2-9231-4cd4-b1a4-500451ed182e)

Attempted: stdenv

Partial log (click to expand)
```
cannot build derivation '/nix/store/xwzjpk6pik9msnadh9112v0wnhilkmdi-flex-2.6.4.drv': 7 dependencies couldn't be built
cannot build derivation '/nix/store/9p1phra4yvqz6haj28wka2grhhy9r27p-gnutar-1.30.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/8268yqd9fsx7rjhwsvx2r1i12as03jrc-bootstrap_cmds-dev-tools-7.0.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/23jpv454vzvyajp8x5ywag6pnw0msdkg-cctools-binutils-darwin-wrapper.drv': 7 dependencies couldn't be built
cannot build derivation '/nix/store/hxpr3d97ynxjkm9bbblgrblvr45jw408-clang-wrapper-5.0.2.drv': 11 dependencies couldn't be built
cannot build derivation '/nix/store/4hvna8a2zga7hi5db37mbs878a772r4g-libkrb5-1.15.2.drv': 6 dependencies couldn't be built
cannot build derivation '/nix/store/300svd6041gha9z8x9gdq0wwfn8r7i2w-curl-7.61.1.drv': 9 dependencies couldn't be built
cannot build derivation '/nix/store/0avgldfkwa5ffxac2w42fd43gngxbn6z-swift-corefoundation.drv': 8 dependencies couldn't be built
cannot build derivation '/nix/store/rp2kvcy30mp4rrszzrq2wh0z0d4565rj-stdenv-darwin.drv': 43 dependencies couldn't be built
error: build of '/nix/store/rp2kvcy30mp4rrszzrq2wh0z0d4565rj-stdenv-darwin.drv' failed
```
