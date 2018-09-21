From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] netbsd: 7.1.2 -> 8.0
Date: Fri, 21 Sep 2018 12:01:55 +0000
Message-ID: <47098.c423508134@nixpkgs.nixlore.dev>
In-Reply-To: <47098@nixpkgs.nixlore.dev>
References: <47098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47098#issuecomment-423508134
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47098&attempt_id=7a71c8ea-4c2d-42e2-8215-56eb900f82f4)

Attempted: netbsd.libcurses

Partial log (click to expand)
```
builder for '/nix/store/3papcg4yr2dj9k43x3yn2yff9ci2njk1-bsd-fts-netbsd-8.0.drv' failed with exit code 1
cannot build derivation '/nix/store/4ps63lzbgh5l1r21nfq1gdjy4z0n64n5-bsd-xinstall-netbsd-8.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/qy9fac0g8xwawsjfkliaqq351b6da0c7-bsd-lorder-netbsd-8.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/v5b2fpwqh1hnmzd8ixzp4rimfp62whwq-bsd-stat-netbsd-8.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/cyk6l33x77d0jidpb9jn2wm5p9gdlz67-bsd-tsort-netbsd-8.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/x80mjln443bqdgq16zmg4spg6w24jds2-bsd-nbperf-netbsd-8.0.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/vzkbzszr1crmpyx6r1ymkr510lri65mz-bsd-tic-netbsd-8.0.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/mp16v2b5wkkz92jd0w5nfraqz5hvrnrg-bsd-libterminfo-netbsd-8.0.drv': 6 dependencies couldn't be built
cannot build derivation '/nix/store/m3h0byxanwdbn90i54m19m0mg5qxa0wq-bsd-libcurses-netbsd-8.0.drv': 5 dependencies couldn't be built
error: build of '/nix/store/m3h0byxanwdbn90i54m19m0mg5qxa0wq-bsd-libcurses-netbsd-8.0.drv' failed
```
