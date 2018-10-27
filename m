From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Measure phase metrics in stdenv
Date: Sat, 27 Oct 2018 11:52:17 +0000
Message-ID: <45744.c433613928@nixpkgs.nixlore.dev>
In-Reply-To: <45744@nixpkgs.nixlore.dev>
References: <45744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45744#issuecomment-433613928
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45744&attempt_id=e3f77021-dd29-4eab-96f2-a8a9467eba35)

Attempted: stdenv

Partial log (click to expand)
```
cannot build derivation '/nix/store/b8afwh2gws77dkpi7hr352xbilnvs9s7-help2man-1.47.7.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/asks21wjaasa0jm60smgvjx6wz6w1cnc-binutils-wrapper-2.30.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/23sx1k31m1ydz6b5hnm68hfwf95nr2is-diffutils-3.6.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/88lv41hwxwkq7k7naash8mxw2maislf7-findutils-4.6.0.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/hjz82fbjmrb3521lwsa1frpzgqc2zrll-libtool-2.4.6.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/gw7lkkikn7v2nwqfdl39smw2fyxsggha-gcc-wrapper-7.3.0.drv': 6 dependencies couldn't be built
cannot build derivation '/nix/store/fi498bbra092c9rrjhgyd9m4f1v4qbbk-hook.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/y0cpj3psxizy8anxmjvqchymc7mf0ilp-patch-2.7.6.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/1h94lccw3i8638rshhxdjrg4khnx9lb2-stdenv-linux.drv': 23 dependencies couldn't be built
error: build of '/nix/store/1h94lccw3i8638rshhxdjrg4khnx9lb2-stdenv-linux.drv' failed
```
