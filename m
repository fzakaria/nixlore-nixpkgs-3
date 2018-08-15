From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [18.03] openssl 1.0.2p & 1.1.0i
Date: Wed, 15 Aug 2018 21:27:34 +0000
Message-ID: <45082.c413343105@nixpkgs.nixlore.dev>
In-Reply-To: <45082@nixpkgs.nixlore.dev>
References: <45082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45082#issuecomment-413343105
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Timed out, unknown build status on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45082&attempt_id=c1891ed4-e41c-4037-9b03-3576503b89d3)

Attempted: openssl_1_0_2, openssl_1_1_0

Partial log (click to expand)
```
cannot build derivation '/nix/store/4zx70k7hq4lvvblp04ndh1xqi38375ix-cctools-binutils-darwin.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/l2wih26pjgrw7nd1hsdk9bqkl0fh4fh8-gnutar-1.30.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/9alkylr29d8v9jgfndbiz08k0qr59cdb-CF-osx-10.10.5.drv': 7 dependencies couldn't be built
cannot build derivation '/nix/store/bf3nawipmf41xrrcgwfjwzv8p2npksk6-cctools-binutils-darwin-wrapper.drv': 7 dependencies couldn't be built
cannot build derivation '/nix/store/739cixlgxbg2bw134flqd0xmxmass1bc-clang-wrapper-5.0.2.drv': 9 dependencies couldn't be built
cannot build derivation '/nix/store/yx01b302az3dxrc671asm0ncvaxz0cc7-stdenv-darwin.drv': 35 dependencies couldn't be built
cannot build derivation '/nix/store/76a7alwr1xrzi7idh0p5xsjxacl45wry-perl-5.24.3.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/kyxdm1a7b1icvw3d4y94215cf7w5fb78-openssl-1.0.2p.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/k00wd1j1wn83pz46ir7mgsn11kkdd2sx-openssl-1.1.0i.drv': 3 dependencies couldn't be built
error: build of '/nix/store/k00wd1j1wn83pz46ir7mgsn11kkdd2sx-openssl-1.1.0i.drv', '/nix/store/kyxdm1a7b1icvw3d4y94215cf7w5fb78-openssl-1.0.2p.drv' failed
```
