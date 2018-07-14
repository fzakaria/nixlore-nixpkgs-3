From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ncurses: fix enableStatic option to do what it says
Date: Sat, 14 Jul 2018 07:19:18 +0000
Message-ID: <43497.c405005109@nixpkgs.nixlore.dev>
In-Reply-To: <43497@nixpkgs.nixlore.dev>
References: <43497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43497#issuecomment-405005109
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43497&attempt_id=23b616af-0110-40e5-a3ce-5279f80fad40)

Attempted: ncurses, ncurses5, pkgsMusl.ncurses, pkgsMusl.ncurses5

Partial log (click to expand)
```
cannot build derivation '/nix/store/15hvr7cngd12l9i84bkpni55l54v2cia-binutils-wrapper-2.30.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/s0zq6q4bf7970m75rhig9qgxhyzljff9-diffutils-3.6.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/csli3rap0rnzffi7ld4hs9qq15qfx3vz-ed-1.14.2.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/gj91l8gsy7cv17bq0r7qmr1dplgx4l6a-findutils-4.6.0.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/q2plzj674fpcn3l21l6gd184nszjizi2-gcc-wrapper-7.3.0.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/i928fgfssh6si0rjhps8r8a433jqrbs5-stdenv-linux.drv': 24 dependencies couldn't be built
cannot build derivation '/nix/store/nvyiap1s08jcr7l5kzcch1finlq8hm9d-pkg-config-0.29.2.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/fvlbxz56ffijylr40iy352slssmhz2zr-ncurses-6.1-abi5-compat.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/qjl3x749fiqhzhvknq5074cha4gybsbq-ncurses-6.1.drv': 4 dependencies couldn't be built
error: build of '/nix/store/fvlbxz56ffijylr40iy352slssmhz2zr-ncurses-6.1-abi5-compat.drv', '/nix/store/qjl3x749fiqhzhvknq5074cha4gybsbq-ncurses-6.1.drv' failed
```
