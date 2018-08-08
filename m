From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pacman: 5.1.0 -> 5.1.1
Date: Wed, 08 Aug 2018 19:04:39 +0000
Message-ID: <44730.c411517355@nixpkgs.nixlore.dev>
In-Reply-To: <44730@nixpkgs.nixlore.dev>
References: <44730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44730#issuecomment-411517355
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44730&attempt_id=983dd6c2-ab0d-491a-9e09-614f56bfeb21)

Attempted: pacman

Partial log (click to expand)
```
copying path '/nix/store/zklcj51146l40w24chclmzp5z9gpqmf6-openssl-1.0.2o-bin' from 'https://cache.nixos.org'...
copying path '/nix/store/fg2b72lzchlwjjh4nj8c9apakcrmp55q-openssl-1.0.2o-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/iypadsikcd2bxmgyg402cr4mybdkk8cc-curl-7.61.0-dev' from 'https://cache.nixos.org'...
cannot build derivation '/nix/store/ckx0kf8dcn6bg3hziv0a5gmjfy3chlnz-pacman-5.1.1.tar.gz.drv': 1 dependencies couldn't be built
copying path '/nix/store/lg1xj4w90yfaj696f15kanlfgd6ks9v2-binutils-wrapper-2.30' from 'https://cache.nixos.org'...
copying path '/nix/store/fsskx0fm0ycmvp1wl2lhq4hghykkhi0q-gcc-wrapper-7.3.0' from 'https://cache.nixos.org'...
copying path '/nix/store/jri0qzh5f41my6sda8vpj2brn37pjnza-libtool-2.4.6' from 'https://cache.nixos.org'...
copying path '/nix/store/w4h54y45wpwvhidp1nc2fzwv5mhnp5a1-hook' from 'https://cache.nixos.org'...
cannot build derivation '/nix/store/nwsfz8l387lh2pz8vzigzhmjjk96yic6-pacman-5.1.1.drv': 2 dependencies couldn't be built
error: build of '/nix/store/nwsfz8l387lh2pz8vzigzhmjjk96yic6-pacman-5.1.1.drv' failed
```
