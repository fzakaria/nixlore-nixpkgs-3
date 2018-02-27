From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libmicrohttpd: 0.9.58 -> 0.9.59
Date: Tue, 27 Feb 2018 11:11:08 +0000
Message-ID: <35789.c368838248@nixpkgs.nixlore.dev>
In-Reply-To: <35789@nixpkgs.nixlore.dev>
References: <35789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35789#issuecomment-368838248
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35789&attempt_id=63cc7aa4-9312-4148-b464-3b36ce8dfc56)

Partial log (click to expand)
```
cannot build derivation ‘/nix/store/25i8wxba9zsvkhvjzj0bvam173b7allj-guile-2.0.13.drv’: 12 dependencies couldn't be built
cannot build derivation ‘/nix/store/6dbnbzn6cck4qq7ir971vm6922ni77gs-libmicrohttpd-0.9.59.tar.gz.drv’: 4 dependencies couldn't be built
cannot build derivation ‘/nix/store/w1x2rk7djijl18rbfd6dv2ypa1cvz2qb-libxml2-2.9.7.drv’: 4 dependencies couldn't be built
cannot build derivation ‘/nix/store/5lp3dv8yf18nqilygrvqaw58q5pby6k1-autogen-5.18.12.drv’: 7 dependencies couldn't be built
cannot build derivation ‘/nix/store/k39bq03d8y3jqsvwsqnq7aszf31yj5rg-automake-1.16.drv’: 5 dependencies couldn't be built
cannot build derivation ‘/nix/store/gr8lf4yj9622lv230i3ybkz2lzr56md5-hook.drv’: 6 dependencies couldn't be built
cannot build derivation ‘/nix/store/rrw0420d50b81h2z954f91vlccda60xa-p11-kit-0.23.9.drv’: 8 dependencies couldn't be built
cannot build derivation ‘/nix/store/pk5ndrcxr2mb2cs8m1lfh38fgy5ycw8g-gnutls-3.6.2.drv’: 17 dependencies couldn't be built
cannot build derivation ‘/nix/store/c1jfjx2irdf9c2y7lydbn7grrryw6gzh-libmicrohttpd-0.9.59.drv’: 7 dependencies couldn't be built
error: build of ‘/nix/store/c1jfjx2irdf9c2y7lydbn7grrryw6gzh-libmicrohttpd-0.9.59.drv’ failed
```
