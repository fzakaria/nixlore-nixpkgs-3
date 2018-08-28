From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kernel-headers: 4.15 -> 4.18.3
Date: Tue, 28 Aug 2018 00:34:49 +0000
Message-ID: <45337.c416412257@nixpkgs.nixlore.dev>
In-Reply-To: <45337@nixpkgs.nixlore.dev>
References: <45337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45337#issuecomment-416412257
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Timed out, unknown build status on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45337&attempt_id=c381b81d-d714-4f5c-84ff-6155522e8cbc)

Attempted: linuxHeaders

Partial log (click to expand)
```
cannot build derivation '/nix/store/z808inz90s68kdjn6zwhcxziq2nxrmbk-findutils-4.6.0.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/r0drq6lhm63jwxmnb2z95wif9lxl2f78-libtool-2.4.6.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/c3199gfg6dc42ch33qqww3slzzdmz65z-gcc-wrapper-7.3.0.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/4d6k1xlkm0hgjz0777whg87yypcf5zc2-hook.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/lb3sgf3icvp5kaa18gy3pf1sbvx88n6v-patch-2.7.6.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/q771p1g1l7chyv6rqm9iprhjq5i9prii-stdenv-linux.drv': 23 dependencies couldn't be built
cannot build derivation '/nix/store/wvkva3k3i1drh65b3vkriiw37525l3w2-stdenv-linux.drv': 23 dependencies couldn't be built
cannot build derivation '/nix/store/shd4shxdr95rmlfh36igvn3578yjlz56-perl-5.28.0.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/jrrh5fmhav6503a89h2cvfy8ji67q2h1-linux-headers-4.18.3.drv': 4 dependencies couldn't be built
error: build of '/nix/store/jrrh5fmhav6503a89h2cvfy8ji67q2h1-linux-headers-4.18.3.drv' failed
```
