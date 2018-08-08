From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oprofile: 1.2.0 -> 1.3.0
Date: Wed, 08 Aug 2018 19:44:11 +0000
Message-ID: <44733.c411528551@nixpkgs.nixlore.dev>
In-Reply-To: <44733@nixpkgs.nixlore.dev>
References: <44733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44733#issuecomment-411528551
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44733&attempt_id=9a89b34f-c995-4a40-9eb3-490103f005dc)

Attempted: oprofile

Partial log (click to expand)
```
acquiring/releasing lock: Resource deadlock avoided
copying path '/nix/store/zklcj51146l40w24chclmzp5z9gpqmf6-openssl-1.0.2o-bin' from 'https://cache.nixos.org'...
copying path '/nix/store/fg2b72lzchlwjjh4nj8c9apakcrmp55q-openssl-1.0.2o-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/iypadsikcd2bxmgyg402cr4mybdkk8cc-curl-7.61.0-dev' from 'https://cache.nixos.org'...
cannot build derivation '/nix/store/dqkm2ybnrvm55pcjq80x37735ac27g3k-oprofile-1.3.0.tar.gz.drv': 1 dependencies couldn't be built
copying path '/nix/store/lg1xj4w90yfaj696f15kanlfgd6ks9v2-binutils-wrapper-2.30' from 'https://cache.nixos.org'...
copying path '/nix/store/fsskx0fm0ycmvp1wl2lhq4hghykkhi0q-gcc-wrapper-7.3.0' from 'https://cache.nixos.org'...
copying path '/nix/store/l894k7y266rxizaycig6mww3lrgas4r7-stdenv-linux' from 'https://cache.nixos.org'...
cannot build derivation '/nix/store/a50j8hjhp4l4h8bf944f9a72mqmivzjz-oprofile-1.3.0.drv': 1 dependencies couldn't be built
error: build of '/nix/store/a50j8hjhp4l4h8bf944f9a72mqmivzjz-oprofile-1.3.0.drv' failed
```
