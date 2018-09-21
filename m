From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] netbsd: 7.1.2 -> 8.0
Date: Fri, 21 Sep 2018 04:41:04 +0000
Message-ID: <47098.c423411290@nixpkgs.nixlore.dev>
In-Reply-To: <47098@nixpkgs.nixlore.dev>
References: <47098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47098#issuecomment-423411290
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47098&attempt_id=6fbd9a52-017e-4c4f-9005-ac85e2a2add6)

Attempted: netbsd.libcurses

Partial log (click to expand)
```
make: stopped in /build/cvs-export/usr.bin/xinstall
builder for '/nix/store/kgsz05yhp7rvy9qjrm8z6cfiabnd6n72-bsd-xinstall-netbsd-8.0.drv' failed with exit code 2
cannot build derivation '/nix/store/g278f6s0bgrqasir6hr2bq4ifl2g6sld-bsd-lorder-netbsd-8.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/pg4bbpmvknnnfahqp92anhnqhb1p1cjz-bsd-stat-netbsd-8.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/hd3mi205p9yyavjh8yvr85rv9cn1vchg-bsd-tsort-netbsd-8.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/9pilig06s9ycvfwdfgb4cr1bqvwi2wl9-bsd-nbperf-netbsd-8.0.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/1yqhiz3byry7npm81fh3qzwxc3j7iiqz-bsd-tic-netbsd-8.0.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/k6ddhsb1h8isn51iqyhcdinjs4z42dzz-bsd-libterminfo-netbsd-8.0.drv': 6 dependencies couldn't be built
cannot build derivation '/nix/store/17d3hk4n3bpp92y57yy3qgs0brbdff9d-bsd-libcurses-netbsd-8.0.drv': 5 dependencies couldn't be built
error: build of '/nix/store/17d3hk4n3bpp92y57yy3qgs0brbdff9d-bsd-libcurses-netbsd-8.0.drv' failed
```
