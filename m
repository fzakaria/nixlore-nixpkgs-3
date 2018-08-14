From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] {cc,bintools}-wrapper, ghc, libgcc: Define wrapper env vars as full paths
Date: Tue, 14 Aug 2018 16:49:51 +0000
Message-ID: <44767.c412940023@nixpkgs.nixlore.dev>
In-Reply-To: <44767@nixpkgs.nixlore.dev>
References: <44767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44767#issuecomment-412940023
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Timed out, unknown build status on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44767&attempt_id=c8c38241-fb38-4887-884f-5a1102a4fbe4)

Attempted: stdenv

Partial log (click to expand)
```
cannot build derivation '/nix/store/xf1m6mf6anp4mi3v46am2s3bb1kzv9ws-cctools-port-895.drv': 7 dependencies couldn't be built
cannot build derivation '/nix/store/lzs2yfhy2jchimz3ab9cq72azvmy9zkb-hook.drv': 6 dependencies couldn't be built
cannot build derivation '/nix/store/n4gz4jsms0k92gnmrk0ih9nhk7v6w57q-ICU-osx-10.10.5.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/h8z8qj6r9w9yl2hvlw8gpz7zpb7jc0zs-cctools-binutils-darwin.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/gm556rfqmjm1kyr3bslwxj1g2mv342bl-gnutar-1.30.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/i4pvj66lxsdw1ybv9kzc5j5a1xci763x-CF-osx-10.10.5.drv': 7 dependencies couldn't be built
cannot build derivation '/nix/store/sl9vjxc7pc1076z37k7a91ghmq2sygvb-cctools-binutils-darwin-wrapper.drv': 7 dependencies couldn't be built
cannot build derivation '/nix/store/pf3mpkg0acpf44ngmky00zw63grxrkvp-clang-wrapper-5.0.2.drv': 11 dependencies couldn't be built
cannot build derivation '/nix/store/ddjdvxsk56dd3xwwf2y554bkjswps9jc-stdenv-darwin.drv': 36 dependencies couldn't be built
error: build of '/nix/store/ddjdvxsk56dd3xwwf2y554bkjswps9jc-stdenv-darwin.drv' failed
```
