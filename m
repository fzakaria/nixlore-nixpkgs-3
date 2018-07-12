From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openblas: "backport" another patch, fix crash w/Go and Octave
Date: Thu, 12 Jul 2018 18:00:48 +0000
Message-ID: <43423.c404598492@nixpkgs.nixlore.dev>
In-Reply-To: <43423@nixpkgs.nixlore.dev>
References: <43423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43423#issuecomment-404598492
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43423&attempt_id=30b92689-bada-4e55-ad7b-e93d5adb09fc)

Attempted: openblas

Partial log (click to expand)
```
cannot build derivation '/nix/store/wcjn6hpd3c265zzhh7zmps93xg1kvviy-gfortran-7.3.0.drv': 15 dependencies couldn't be built
cannot build derivation '/nix/store/hd3zkqa9zry54ghv31nv658z91wx469y-libssh2-1.8.0.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/bfcryivplxsdgi7z0ngrslca0s76562g-nghttp2-1.32.0.drv': 7 dependencies couldn't be built
cannot build derivation '/nix/store/fnzqbv0gcj1jxylq0i4zs4crfymrpih5-curl-7.60.0.drv': 8 dependencies couldn't be built
cannot build derivation '/nix/store/5d25d4jbj6lckj4g777gjfm4vxhxx3rm-gfortran-wrapper-7.3.0.drv': 8 dependencies couldn't be built
cannot build derivation '/nix/store/fg6c76l48y9wyyg166k4ncjix1drwxd6-5f2a3c05cd0e3872be3c5686b9da6b627658eeb7.patch.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/3s35fccpcb67m3c0rvi0hrbkxf9xcqid-a49203b48c4a3d6f86413fc8c4b1fbfaa1946463.patch.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/yzj0k8wzyg4hw6i057kb9kf3iv2d68zr-source.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/1lclnrvrcndbh3k4s67mfdxi1cv4mrj1-openblas-0.3.1.drv': 9 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/1lclnrvrcndbh3k4s67mfdxi1cv4mrj1-openblas-0.3.1.drv' failed
```
