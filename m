From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Measure phase metrics in stdenv
Date: Thu, 04 Oct 2018 02:46:58 +0000
Message-ID: <45744.c426867682@nixpkgs.nixlore.dev>
In-Reply-To: <45744@nixpkgs.nixlore.dev>
References: <45744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45744#issuecomment-426867682
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45744&attempt_id=d89377fe-d158-4b1e-896f-58905a00b2a3)

Attempted: stdenv

Partial log (click to expand)
```
cannot build derivation '/nix/store/8y8fxkm670nkbjkvy9lad22vjaby3yv4-flex-2.6.4.drv': 7 dependencies couldn't be built
cannot build derivation '/nix/store/i5qbgv1nww19wfp5rk9ys84600h3pj0g-gnutar-1.30.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/fv7kgwck5gfsi2bmrpjvmpg1b2bbfmkw-bootstrap_cmds-dev-tools-7.0.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/impn03h5g61wr9lbddhqzjw2lz5q3z1j-cctools-binutils-darwin-wrapper.drv': 7 dependencies couldn't be built
cannot build derivation '/nix/store/3vdmv022g01ayx6ckzrqv07xfdjn23an-clang-wrapper-5.0.2.drv': 11 dependencies couldn't be built
cannot build derivation '/nix/store/f7yxr15dxas9dvnp96whcyb9wqi9jinx-libkrb5-1.15.2.drv': 6 dependencies couldn't be built
cannot build derivation '/nix/store/2y6680cym6kghya4yzkfb16p6jh6j65s-curl-7.61.1.drv': 9 dependencies couldn't be built
cannot build derivation '/nix/store/5vjkiagdbb7y5872dqpn9km334yx5b0w-swift-corefoundation.drv': 8 dependencies couldn't be built
cannot build derivation '/nix/store/bxzhlphl36zyirnkjh3lihr32zjcrckc-stdenv-darwin.drv': 42 dependencies couldn't be built
error: build of '/nix/store/bxzhlphl36zyirnkjh3lihr32zjcrckc-stdenv-darwin.drv' failed
```
