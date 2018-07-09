From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] NodeJS: 10.5.0 -> 10.6.0
Date: Mon, 09 Jul 2018 09:51:04 +0000
Message-ID: <43250.c403424243@nixpkgs.nixlore.dev>
In-Reply-To: <43250@nixpkgs.nixlore.dev>
References: <43250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43250#issuecomment-403424243
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43250&attempt_id=538b218a-b2bc-4bfd-b211-b77174136392)

Attempted: nodejs-10_x

Partial log (click to expand)
```
copying path '/nix/store/rr8zzaghcxrcg984ar03myjbgw6mv95k-openssl-1.1.0h-bin' from 'https://cache.nixos.org'...
copying path '/nix/store/39p3hysp9mygpb4mzy2qyvic93n8gq8d-openssl-1.1.0h-dev' from 'https://cache.nixos.org'...

trying http://nodejs.org/dist/v10.6.0/node-v10.6.0.tar.xz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100 18.8M  100 18.8M    0     0  91.3M      0 --:--:-- --:--:-- --:--:-- 91.3M
output path '/nix/store/xr8fhnax9065xcqlpsfl2ha55nvpac8j-node-v10.6.0.tar.xz' has sha256 hash '13vyzh53j2c4mv3q3yb0hkdpl1mag5705k7kmb8nmcvdhcm78q0r' when '0sxkhjkcqpyf5gkv1nw93w2hmkglwy2qzfsdy2hgx3z1pvxfn1w0' was expected
cannot build derivation '/nix/store/h0008lgvcvqv18zczlk7jhv9gg3amqa1-nodejs-10.6.0.drv': 1 dependencies couldn't be built
error: build of '/nix/store/h0008lgvcvqv18zczlk7jhv9gg3amqa1-nodejs-10.6.0.drv' failed
```
