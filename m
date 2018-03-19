From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xorg.utilmacros: 1.19.1 -> 1.19.2
Date: Mon, 19 Mar 2018 03:25:24 +0000
Message-ID: <37342.c374090693@nixpkgs.nixlore.dev>
In-Reply-To: <37342@nixpkgs.nixlore.dev>
References: <37342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37342#issuecomment-374090693
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37342&attempt_id=eaa625b0-98a0-4552-ad45-4a431fed0ba4)

Attempted: xorg.utilmacros

Partial log (click to expand)
```
cannot build derivation '/nix/store/nn812d73y39kg5dfjq9wd0f3hk7id07z-automake-1.16.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/c6khqbclc55l4ifz44390qpn050kc3k5-help2man-1.47.5.drv': 6 dependencies couldn't be built
cannot build derivation '/nix/store/8xfj70pn20aak9q48fv7l47smf6lrp10-libkrb5-1.15.2.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/i9s7aaais9g7y017fg5w4qb4r707n5n4-libssh2-1.8.0.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/512pwlc3mq2714nb1hadhzb7pmvbw317-nghttp2-1.24.0.drv': 6 dependencies couldn't be built
cannot build derivation '/nix/store/xl27n0vwpf250573ih53za4k6ql17i32-curl-7.59.0.drv': 8 dependencies couldn't be built
cannot build derivation '/nix/store/4280b0f7dmphwsxpqr93p8qkfcf4j84i-libtool-2.4.6.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/1s4hns1idjb6rbdjx168ringwndbizxx-util-macros-1.19.2.tar.bz2.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/gx6r1harsv8awvzggxk7k1gf4anl9305-util-macros-1.19.2.drv': 7 dependencies couldn't be built
error: build of '/nix/store/gx6r1harsv8awvzggxk7k1gf4anl9305-util-macros-1.19.2.drv' failed
```
