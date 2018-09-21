From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] netbsd: 7.1.2 -> 8.0
Date: Fri, 21 Sep 2018 12:02:44 +0000
Message-ID: <47098.c423508351@nixpkgs.nixlore.dev>
In-Reply-To: <47098@nixpkgs.nixlore.dev>
References: <47098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47098#issuecomment-423508351
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47098&attempt_id=a8e9d8c5-6ebe-435b-8eac-49a8d34d5ca2)

Attempted: netbsd.libcurses

Partial log (click to expand)
```
make: stopped in /build/cvs-export/usr.bin/xinstall
builder for '/nix/store/qvn793fabshvs1fx149582j7j5d8vqg3-bsd-xinstall-netbsd-8.0.drv' failed with exit code 2
cannot build derivation '/nix/store/9p7pa54qyhsr2cgg3pa0z0bq85kw2jnj-bsd-lorder-netbsd-8.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/5rmh9ylsxjxj90gz57nrpb7i4v6xa0zz-bsd-stat-netbsd-8.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/ncjrp2kmyr7hx2klaf6f7854dzry823p-bsd-tsort-netbsd-8.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/5vax3vxhrpnk456ddl0aasra59rhxb55-bsd-nbperf-netbsd-8.0.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/dqk4ybpwf5i3z76lrq87mrbhy1i0av4q-bsd-tic-netbsd-8.0.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/zrwlp6kmr5qhprqnq7h1jvs7zybm4yxg-bsd-libterminfo-netbsd-8.0.drv': 6 dependencies couldn't be built
cannot build derivation '/nix/store/jn0g9bkc93sq1l8hc1xpj3yi5p03yag7-bsd-libcurses-netbsd-8.0.drv': 5 dependencies couldn't be built
error: build of '/nix/store/jn0g9bkc93sq1l8hc1xpj3yi5p03yag7-bsd-libcurses-netbsd-8.0.drv' failed
```
