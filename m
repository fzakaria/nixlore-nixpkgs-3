From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gdb: 8.1.1 -> 8.2, rework debug-info-from-env
Date: Wed, 26 Sep 2018 23:22:01 +0000
Message-ID: <46229.c424902297@nixpkgs.nixlore.dev>
In-Reply-To: <46229@nixpkgs.nixlore.dev>
References: <46229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46229#issuecomment-424902297
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Timed out, unknown build status on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46229&attempt_id=861b6d9b-2dfe-44ff-ab40-791ce770bcf7)

Attempted: gdb

Partial log (click to expand)
```
cannot build derivation '/nix/store/9qj90vrlwj2bv3qsp965px9maga55540-libkrb5-1.15.2.drv': 6 dependencies couldn't be built
cannot build derivation '/nix/store/2lkkr5nxfiarx9a5qck347xhbwvy3k65-libssh2-1.8.0.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/0bdv6i02sawh30a9mxsfnwfpxaghq8af-mpfr-4.0.1.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/pc4k164mcz39fy2rafc3dp36i4lidy9y-nghttp2-1.32.0.drv': 6 dependencies couldn't be built
cannot build derivation '/nix/store/46j5s6zasvv4kai04da380h1mfaw74wl-readline-6.3p08.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/1slb2gph4l90ys3wsy4gx6afzw4rcdm9-curl-7.61.1.drv': 8 dependencies couldn't be built
cannot build derivation '/nix/store/8qy76nv654pwnh2f1acdz324fv9lxm8y-python-2.7.15.drv': 10 dependencies couldn't be built
cannot build derivation '/nix/store/8nmldqwcdhksd0rl1q76r64aljzpx642-gdb-8.2.tar.xz.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/8cj0n8cxixp3l27j2sql69kgwdr2qcax-gdb-8.2.drv': 13 dependencies couldn't be built
error: build of '/nix/store/8cj0n8cxixp3l27j2sql69kgwdr2qcax-gdb-8.2.drv' failed
```
