From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] stdenv: implement most of #33599
Date: Wed, 25 Apr 2018 21:46:17 +0000
Message-ID: <39464.c384444656@nixpkgs.nixlore.dev>
In-Reply-To: <39464@nixpkgs.nixlore.dev>
References: <39464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39464#issuecomment-384444656
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39464&attempt_id=a94aafb7-0b0c-4e52-8f89-d1ee151f1b7d)

Attempted: stdenv

Partial log (click to expand)
```
cannot build derivation '/nix/store/gqj4f3ndvqkf5b742akvph2k95xsvikw-gnutar-1.30.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/195ry64n1q9y7ycxih8mqp2d0bnndddw-lzip-1.20.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/krwgh8xv2v8f0w0yqs9x1jp8v83cbp0r-binutils-wrapper-2.30.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/4qzxj0cr9c1fl3hz8gml9zz9kdbjfh3n-diffutils-3.6.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/2n4750yd7fvy2akybvi80ai9vi74p2sf-ed-1.14.2.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/0al95qv0i3w7br6h93kjd19jqh7vjlg3-findutils-4.6.0.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/qddq5p0j1b7a7smbmsl3lmy655azq36q-gcc-wrapper-7.3.0.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/5l59kccx3q9yd0g47vw1srydlwhxiyvr-patch-2.7.6.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/pg7629bbv8h9nr3ygy3ysi3v2d6770i7-stdenv-linux.drv': 25 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/pg7629bbv8h9nr3ygy3ysi3v2d6770i7-stdenv-linux.drv' failed
```
