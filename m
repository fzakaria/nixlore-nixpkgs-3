From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openblas: "backport" another patch, fix crash w/Go and Octave
Date: Thu, 12 Jul 2018 19:08:10 +0000
Message-ID: <43423.c404618702@nixpkgs.nixlore.dev>
In-Reply-To: <43423@nixpkgs.nixlore.dev>
References: <43423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43423#issuecomment-404618702
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43423&attempt_id=54885087-b2e4-4e2f-928a-ba8b23ab1b87)

Attempted: openblas

Partial log (click to expand)
```
cannot build derivation '/nix/store/k8znvcgspr19pc0nd31q1qlfl4gras9q-which-2.21.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/3gb1aszvnsvnjms520j3311xqjphpkli-gmp-6.1.2.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/hs3w1lhzbwjffc1xijp20x7gb0idb8jl-libelf-0.8.13.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/zkq3qrv3v00q7cm2f4k15v4hxfflm4xc-isl-0.17.1.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/bfisws9cwca3360yxqkdzci9670phdxn-mpfr-4.0.1.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/8v1v2j7kvbjcp2n2r2abv66albx6hfj1-libmpc-1.1.0.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/ihk4l7impvg8rdhyfn5nc9xvhz1d26y3-gfortran-7.3.0.drv': 13 dependencies couldn't be built
cannot build derivation '/nix/store/dv0l3dvnv7l4fll3vgjh5x0nxhbx0l4a-gfortran-wrapper-7.3.0.drv': 7 dependencies couldn't be built
cannot build derivation '/nix/store/jn9mghpmm7wvcasfhggsdhs453a4lzv5-openblas-0.3.1.drv': 5 dependencies couldn't be built
error: build of '/nix/store/jn9mghpmm7wvcasfhggsdhs453a4lzv5-openblas-0.3.1.drv' failed
```
