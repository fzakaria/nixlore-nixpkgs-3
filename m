From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openssl_1_0_2: 1.0.2o -> 1.0.2p
Date: Wed, 15 Aug 2018 20:45:36 +0000
Message-ID: <45081.c413330256@nixpkgs.nixlore.dev>
In-Reply-To: <45081@nixpkgs.nixlore.dev>
References: <45081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45081#issuecomment-413330256
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Timed out, unknown build status on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45081&attempt_id=68fda2fd-3597-49d5-aa50-4b4bd2831492)

Attempted: openssl_1_0_2

Partial log (click to expand)
```
cannot build derivation '/nix/store/fb2zycmpk3b3rpbmk56jypsm8cr8lmps-ICU-osx-10.10.5.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/cvsqcfqwh0jpfvhd36r9jvv0l0k62q1z-cctools-binutils-darwin.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/l0iskv5rj77qv26gyxpwlhxcihqbpfxb-gnutar-1.30.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/y02pdjg2ix51kz8f14d730kik46rkm47-CF-osx-10.10.5.drv': 7 dependencies couldn't be built
cannot build derivation '/nix/store/phxliv9fbqlgn3p86lmqia0hgm119wdk-cctools-binutils-darwin-wrapper.drv': 7 dependencies couldn't be built
cannot build derivation '/nix/store/jxm98nypaghmbk66pciyj38j63r3ffax-clang-wrapper-5.0.2.drv': 11 dependencies couldn't be built
cannot build derivation '/nix/store/785lvdx0jnvbrkqnd43bkacsb6k237wk-stdenv-darwin.drv': 36 dependencies couldn't be built
cannot build derivation '/nix/store/knmlbgw61k9wg8bvycv82yb8gn6j6968-perl-5.28.0.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/p72y2nc47pd2khm41h9x8vgv6122hdib-openssl-1.0.2p.drv': 3 dependencies couldn't be built
error: build of '/nix/store/p72y2nc47pd2khm41h9x8vgv6122hdib-openssl-1.0.2p.drv' failed
```
