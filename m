From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sequeler: 0.5.5 -> 0.5.9
Date: Sun, 29 Jul 2018 16:20:08 +0000
Message-ID: <44198.c408688580@nixpkgs.nixlore.dev>
In-Reply-To: <44198@nixpkgs.nixlore.dev>
References: <44198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44198#issuecomment-408688580
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44198&attempt_id=0ec5119b-955e-4d64-81c8-5605c32ea34c)

Attempted: sequeler

Partial log (click to expand)
```
 ^
make[2]: *** [Makefile:663: parser.lo] Error 1
make[2]: *** Waiting for unfinished jobs....
make[2]: Leaving directory '/build/libgda-5.2.4/libgda/sql-parser'
make[1]: *** [Makefile:1222: all-recursive] Error 1
make[1]: Leaving directory '/build/libgda-5.2.4/libgda'
make: *** [Makefile:734: all-recursive] Error 1
builder for '/nix/store/axkl8v8i3b26y38dwd7kb77xzs6fa3f8-libgda-5.2.4.drv' failed with exit code 2
cannot build derivation '/nix/store/gdd3n28b8axs978mw0g0yq4mh8b08n0v-sequeler-0.5.9.drv': 1 dependencies couldn't be built
error: build of '/nix/store/gdd3n28b8axs978mw0g0yq4mh8b08n0v-sequeler-0.5.9.drv' failed
```
