From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ncurses: fix enableStatic option to do what it says
Date: Sat, 14 Jul 2018 08:22:32 +0000
Message-ID: <43497.c405008255@nixpkgs.nixlore.dev>
In-Reply-To: <43497@nixpkgs.nixlore.dev>
References: <43497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43497#issuecomment-405008255
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43497&attempt_id=728065c0-4619-44d0-9905-67c9a034293a)

Attempted: ncurses, ncurses5, pkgsMusl.ncurses, pkgsMusl.ncurses5

Partial log (click to expand)
```
cannot build derivation '/nix/store/67b0a4qzkvjyhl58p70iday073q7892m-binutils-wrapper-2.30.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/9gixgfzsv861nhahdr2a8k3xbxn9949l-diffutils-3.6.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/1x4m3055pjmjrx3236ma7h4sgqf0jgv8-ed-1.14.2.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/6xqqbn07ywkk7fk1nbabmghi5vd8f13z-findutils-4.6.0.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/cmgixnz3i2hi1xmz5y4aj8vzsna6mncq-gcc-wrapper-7.3.0.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/0i8mksq5jnia8hiyhandvngjhlc4vqdy-stdenv-linux.drv': 26 dependencies couldn't be built
cannot build derivation '/nix/store/hbwnpg1nmvyv00a2kncg886s0nbyj1rh-pkg-config-0.29.2.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/v20wblc11fkk4wviaxgmzrm8l7x5chvb-ncurses-6.1-abi5-compat.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/6vjwk315fpga0s1wxx0nxfkxcvwll8cv-ncurses-6.1.drv': 4 dependencies couldn't be built
error: build of '/nix/store/6vjwk315fpga0s1wxx0nxfkxcvwll8cv-ncurses-6.1.drv', '/nix/store/v20wblc11fkk4wviaxgmzrm8l7x5chvb-ncurses-6.1-abi5-compat.drv' failed
```
