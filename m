From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Skribilo: New Package(s)
Date: Wed, 27 Jun 2018 03:06:02 +0000
Message-ID: <42122.c400528492@nixpkgs.nixlore.dev>
In-Reply-To: <42122@nixpkgs.nixlore.dev>
References: <42122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42122#issuecomment-400528492
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42122&attempt_id=6837c7de-b152-4a5d-a2d8-fd4dcf3bc0c0)

Attempted: guile-reader, skribilo

Partial log (click to expand)
```
100  654k  100  654k    0     0   629k      0  0:00:01  0:00:01 --:--:-- 1106k
copying path '/nix/store/zlkz33z1aja95rizaqqmhwbbyjq5hzl1-texlive-core-big.bin-2017-luatex' from 'https://cache.nixos.org'...
copying path '/nix/store/52dv8vx8c6k33nfa9i1cds2z6xkxx3b0-texlive-core-big.bin-2017-metafont' from 'https://cache.nixos.org'...
copying path '/nix/store/gbwqy8jxnhfnfk5l2mbhm478c8wn2i6a-texlive-core-big.bin-2017-metapost' from 'https://cache.nixos.org'...
copying path '/nix/store/qz3n4pxyb05klz2lkl0bj2w9p91vv66m-texlive-core-big.bin-2017-xetex' from 'https://cache.nixos.org'...
cannot build derivation '/nix/store/404vj7vpvi43ymqs74qg283mqb6n3h0k-guile-reader-0.6.2.drv': 1 dependencies couldn't be built
100 1551k  100 1551k    0     0   871k      0  0:00:01  0:00:01 --:--:-- 1813k
copying path '/nix/store/lzbsypp5sy2dp3z8xig8a3n2d2javacc-texlive-combined-small-2017' from 'https://cache.nixos.org'...
cannot build derivation '/nix/store/g37r1iyysq16ajq7fpiis534dlsh5n98-skribilo-0.9.4.drv': 1 dependencies couldn't be built
error: build of '/nix/store/404vj7vpvi43ymqs74qg283mqb6n3h0k-guile-reader-0.6.2.drv', '/nix/store/g37r1iyysq16ajq7fpiis534dlsh5n98-skribilo-0.9.4.drv' failed
```
