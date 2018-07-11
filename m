From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libyaml: 0.1.7 -> 0.2.1
Date: Wed, 11 Jul 2018 18:24:17 +0000
Message-ID: <43190.c404265562@nixpkgs.nixlore.dev>
In-Reply-To: <43190@nixpkgs.nixlore.dev>
References: <43190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43190#issuecomment-404265562
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43190&attempt_id=4699e228-9c9b-42cd-9e29-0c8346f887d0)

Attempted: libyaml

Partial log (click to expand)
```
cannot build derivation '/nix/store/j1d17m0qa3v9h7vj0kgcnw0w68azgfcp-libev-4.24.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/kv1dlql5svavxk6dfsa7rrqdag8b7g0w-perl-5.24.4.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/risl7ij45s34s0vs2v157iz0l84fxjvw-pkg-config-0.29.2.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/0n704zs2wp07ih48h3h415iyyxn88maq-openssl-1.0.2o.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/hd3zkqa9zry54ghv31nv658z91wx469y-libssh2-1.8.0.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/bfcryivplxsdgi7z0ngrslca0s76562g-nghttp2-1.32.0.drv': 7 dependencies couldn't be built
cannot build derivation '/nix/store/fnzqbv0gcj1jxylq0i4zs4crfymrpih5-curl-7.60.0.drv': 8 dependencies couldn't be built
cannot build derivation '/nix/store/qcvdki6s9c1zi4v26dx1fhsbah8ydxq2-yaml-0.2.1.tar.gz.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/259csawivfm32y6p0lk690slvbdgi9j0-libyaml-0.2.1.drv': 3 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/259csawivfm32y6p0lk690slvbdgi9j0-libyaml-0.2.1.drv' failed
```
