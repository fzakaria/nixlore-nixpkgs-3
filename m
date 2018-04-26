From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] stdenv: change texinfo bootstrap handling; texinfo, bash: simplify expressions
Date: Thu, 26 Apr 2018 19:31:36 +0000
Message-ID: <39457.c384763129@nixpkgs.nixlore.dev>
In-Reply-To: <39457@nixpkgs.nixlore.dev>
References: <39457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39457#issuecomment-384763129
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39457&attempt_id=91d89da7-f4ea-4e77-aca7-7d61f9ed8a04)

Attempted: bash, stdenv, texinfo

Partial log (click to expand)
```
cannot build derivation '/nix/store/34g6vv5c3b3pxhygp6b3kjry24i19v1x-gnutar-1.30.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/pdgnl984y92aaxm46wyjk4jga5s21fa2-lzip-1.20.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/d489ld8w9c9zq2y9dvsk5dhlxml0hqyx-binutils-wrapper-2.30.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/8cafkqbig756m94q9a9mp5n3v2m1fn5n-diffutils-3.6.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/15p639q67vfbpipbhscbp7q7vk44wyli-ed-1.14.2.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/bg5gfx7p87vx4y805sgi5l8hg5zvfidc-findutils-4.6.0.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/kc0q8391swsb09kglkgsvqcjv2c5q030-gcc-wrapper-7.3.0.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/bis5sw94b4ikh4fpwk0r3mzr75fnw3ly-patch-2.7.6.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/7n0md6dvgmq3105n2rz17k2kc18h8kj3-stdenv-linux.drv': 24 dependencies couldn't be built
error: build of '/nix/store/2v21i25lhz9xw7i0nxg7ch33fb0zhrkh-texinfo-6.5.drv', '/nix/store/7n0md6dvgmq3105n2rz17k2kc18h8kj3-stdenv-linux.drv', '/nix/store/klf44h39spflryb9d87dz4xi3d3hkn7y-bash-4.4-p19.drv' failed
```
