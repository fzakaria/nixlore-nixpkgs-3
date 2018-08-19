From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kernel-headers: 4.15 -> 4.18.3
Date: Sun, 19 Aug 2018 16:53:17 +0000
Message-ID: <45337.c414140508@nixpkgs.nixlore.dev>
In-Reply-To: <45337@nixpkgs.nixlore.dev>
References: <45337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45337#issuecomment-414140508
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Timed out, unknown build status on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45337&attempt_id=df74ffc5-0d2d-4392-aa0b-9c5075a2a052)

Attempted: linuxHeaders

Partial log (click to expand)
```
cannot build derivation '/nix/store/1nyasw4d08y7wbw0cfz3sy7jacwl85qi-findutils-4.6.0.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/3jvaq0407k3f5airwza8pw1i1l1ajzyh-libtool-2.4.6.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/apv3ijn07h2442avhwcznm3nirfwq8jr-gcc-wrapper-7.3.0.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/xi931k6sgz7n4dkm2pj6i2jjmyfdxyh9-hook.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/ahrh7lfypjx89ipl61azc2zng8d9cszy-patch-2.7.6.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/s03hlryfbm897vndprsbcnpvwx90j9p0-stdenv-linux.drv': 24 dependencies couldn't be built
cannot build derivation '/nix/store/wh3pp5rshjyvnwqq3bbi7k5cqa20sp19-stdenv-linux.drv': 24 dependencies couldn't be built
cannot build derivation '/nix/store/n5b21sdxm0hc2ga3x5l5z4v1rvmcwa9y-perl-5.28.0.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/kv5nbgxpdf243zrk8sa7d0rzv71wl5k8-linux-headers-4.18.3.drv': 4 dependencies couldn't be built
error: build of '/nix/store/kv5nbgxpdf243zrk8sa7d0rzv71wl5k8-linux-headers-4.18.3.drv' failed
```
