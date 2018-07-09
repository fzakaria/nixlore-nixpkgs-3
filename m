From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] NodeJS: 10.5.0 -> 10.6.0
Date: Mon, 09 Jul 2018 09:50:38 +0000
Message-ID: <43250.c403424117@nixpkgs.nixlore.dev>
In-Reply-To: <43250@nixpkgs.nixlore.dev>
References: <43250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43250#issuecomment-403424117
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43250&attempt_id=fd3e114f-16c7-44fa-8b86-c3d42faaa76c)

Attempted: nodejs-10_x

Partial log (click to expand)
```
copying path '/nix/store/0qdl7ywnpnj9mvx4nnhxyv4jwnb4r240-util-linux-2.32-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/bkjm9cdxryyv7vibasskn2wai85gi51h-openssl-1.1.0h-dev' from 'https://cache.nixos.org'...

trying http://nodejs.org/dist/v10.6.0/node-v10.6.0.tar.xz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100 18.8M  100 18.8M    0     0  73.5M      0 --:--:-- --:--:-- --:--:-- 73.5M
fixed-output derivation produced path '/nix/store/y2g4piamnic4rrz8v4il801p7yw2fvkf-node-v10.6.0.tar.xz' with sha256 hash '13vyzh53j2c4mv3q3yb0hkdpl1mag5705k7kmb8nmcvdhcm78q0r' instead of the expected hash '0sxkhjkcqpyf5gkv1nw93w2hmkglwy2qzfsdy2hgx3z1pvxfn1w0'
cannot build derivation '/nix/store/c0da3hwxlxvbswj078mx48mh5s7w9sfk-nodejs-10.6.0.drv': 1 dependencies couldn't be built
error: build of '/nix/store/c0da3hwxlxvbswj078mx48mh5s7w9sfk-nodejs-10.6.0.drv' failed
```
