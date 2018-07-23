From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] patch-shebangs: respect cross compilation
Date: Mon, 23 Jul 2018 16:38:07 +0000
Message-ID: <43833.c407121696@nixpkgs.nixlore.dev>
In-Reply-To: <43833@nixpkgs.nixlore.dev>
References: <43833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43833#issuecomment-407121696
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43833&attempt_id=b3ac0914-3315-44dc-bdd7-9032c948840f)

Attempted: stdenv

Partial log (click to expand)
```
cannot build derivation '/nix/store/2ivzgkba8pcdhgq0qw1iixm3yvilbg93-gnutar-1.30.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/13rr8lnv24gyfrn1cw277gf64szw54km-lzip-1.20.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/wy1r2ha71ynxlh7r1fbbjbilin265fmr-binutils-wrapper-2.30.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/z6hxzd0h8db49vgzn8r2kvz2wkyg0xr1-diffutils-3.6.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/zbmrx7974n6xkspk15gzb9mmcalfrjmd-ed-1.14.2.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/jz216mk2ls0j9dhgdbq7dic7kgazgzk7-findutils-4.6.0.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/l563zk4ww2jn644ajbzclsa496a1xijn-gcc-wrapper-7.3.0.drv': 6 dependencies couldn't be built
cannot build derivation '/nix/store/fx9912xclm1bg8lnh2bnhgg7a2flawsk-patch-2.7.6.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/j2nqs7djmbwy1svhkz88kwlxbjp19454-stdenv-linux.drv': 24 dependencies couldn't be built
error: build of '/nix/store/j2nqs7djmbwy1svhkz88kwlxbjp19454-stdenv-linux.drv' failed
```
