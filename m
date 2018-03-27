From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [18.03] openssl{,1_1_0} update (1.0.2o, 1.1.0h)
Date: Tue, 27 Mar 2018 23:07:17 +0000
Message-ID: <37948.c376704502@nixpkgs.nixlore.dev>
In-Reply-To: <37948@nixpkgs.nixlore.dev>
References: <37948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37948#issuecomment-376704502
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37948&attempt_id=75e743fb-e504-4ff7-bf3e-3f447ca39749)

Attempted: openssl, openssl_1_1_0

Partial log (click to expand)
```
cannot build derivation '/nix/store/r0p953xid3q0657fs6p6x131hd7k7c2z-cctools-binutils-darwin.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/lss16jrdasxizcr2yrryxy57rjamyvfj-gnutar-1.30.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/jaz5810cs23g5zx2yp53s5s2zy0bk0a9-CF-osx-10.10.5.drv': 7 dependencies couldn't be built
cannot build derivation '/nix/store/hddmylz588ib90jzn3vpm286985cl7n7-cctools-binutils-darwin-wrapper.drv': 7 dependencies couldn't be built
cannot build derivation '/nix/store/lb286kz3gn7k7cvbp2x9mc4kyarbxar6-clang-wrapper-5.0.1.drv': 9 dependencies couldn't be built
cannot build derivation '/nix/store/sx770ma2l7wj45prnyfbn04snw6zf0wm-stdenv-darwin.drv': 35 dependencies couldn't be built
cannot build derivation '/nix/store/4hwknc0q9561zfgyf1z2ipr42z5zg7xa-perl-5.24.3.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/l0zgdpspnil4arwv2sxv8wm9ywv3blly-openssl-1.0.2o.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/sw9prazf85rfw8fy1d3bls13nk8f0w2g-openssl-1.1.0h.drv': 3 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/l0zgdpspnil4arwv2sxv8wm9ywv3blly-openssl-1.0.2o.drv', '/nix/store/sw9prazf85rfw8fy1d3bls13nk8f0w2g-openssl-1.1.0h.drv' failed
```
