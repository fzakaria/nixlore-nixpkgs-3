From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] Make "localizations" sane again
Date: Wed, 14 Mar 2018 23:54:08 +0000
Message-ID: <37012.c373213587@nixpkgs.nixlore.dev>
In-Reply-To: <37012@nixpkgs.nixlore.dev>
References: <37012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37012#issuecomment-373213587
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37012&attempt_id=c7f63627-9036-44d9-84d9-9eedc1f35156)

Attempted: gettext, libiconv

The following builds were skipped because they don't evaluate on x86_64-linux: darwin.libiconv

Partial log (click to expand)
```
cannot build derivation '/nix/store/fjcraxc3nc3qz6qw2ha36kvbpjij4lx2-diffutils-3.6.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/16rjbgjp9657jn35glb689ki1ps39kpl-ed-1.14.2.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/7xpimzwfwqdy65zvdsqk75cm5s2d7nhn-findutils-4.6.0.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/xm1svjp3493qqkgva8kldkkqik458v6d-gcc-wrapper-7.3.0.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/4d8sd6dg2hm5z9zvrlsc745ay3y4vn98-patch-2.7.6.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/wy3nlfj9b9ab9paxl0c9586vi27ib125-stdenv-linux.drv': 23 dependencies couldn't be built
cannot build derivation '/nix/store/yv156y1lv30gn96w9inadhg8lxqvi195-stdenv-linux.drv': 23 dependencies couldn't be built
cannot build derivation '/nix/store/s7imi3mm76k2plxfz8hjj67anxaiqr04-gettext-0.19.8.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/nlkrp2qm064b87w00vgd6x0xvr74ypva-glibc-iconv-2.26-131.drv': 2 dependencies couldn't be built
error: build of '/nix/store/nlkrp2qm064b87w00vgd6x0xvr74ypva-glibc-iconv-2.26-131.drv', '/nix/store/s7imi3mm76k2plxfz8hjj67anxaiqr04-gettext-0.19.8.drv' failed
```
