From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] darwin: fix Libsystem compatibility for macOS 10.14
Date: Thu, 09 Aug 2018 00:51:51 +0000
Message-ID: <43140.c411601689@nixpkgs.nixlore.dev>
In-Reply-To: <43140@nixpkgs.nixlore.dev>
References: <43140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43140#issuecomment-411601689
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Timed out, unknown build status on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43140&attempt_id=2722f320-6692-4d57-9e38-626c26b97e5d)

Attempted: stdenv

Partial log (click to expand)
```
cannot build derivation '/nix/store/w11inn5hhnpj4dhrlni4vclshiba3x45-binutils-wrapper-2.30.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/rj7n9187xy95g6sy6qn1lzs0fw2dj3bs-diffutils-3.6.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/y1p9hi8z2mw54m1107p7k4qprf0skspl-ed-1.14.2.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/v3bs2bvzlr389iji0nbxily2ajyvh1bv-findutils-4.6.0.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/8rw4xnd8qjbar84p3fdknv7b786g3glz-libtool-2.4.6.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/bwkhnbk5qr2pxdwr10klr345m03b3dfi-gcc-wrapper-7.3.0.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/ycc73vnyckly3yz5szk527p7l9vn0g4g-hook.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/xiphwmh6pyasbpn862hl8yiqvxsd119m-patch-2.7.6.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/gf7bv4d4pygwmgg4f27fmfdlimcn0ha3-stdenv-linux.drv': 24 dependencies couldn't be built
error: build of '/nix/store/gf7bv4d4pygwmgg4f27fmfdlimcn0ha3-stdenv-linux.drv' failed
```
