From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: Improve ELF detection for isELF
Date: Sun, 23 Sep 2018 21:43:50 +0000
Message-ID: <47244.c423850210@nixpkgs.nixlore.dev>
In-Reply-To: <47244@nixpkgs.nixlore.dev>
References: <47244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47244#issuecomment-423850210
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Timed out, unknown build status on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47244&attempt_id=9ea92dd7-1611-496f-94b8-5404f11e675e)

Attempted: stdenv

Partial log (click to expand)
```
cannot build derivation '/nix/store/3hqinlzcz5d4n10x8dhawa1f4fwhqamw-help2man-1.47.6.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/ilyrjs0r66w8z695j8f7xlf7hwwf265j-binutils-wrapper-2.30.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/mdkxl7g97ja1020q1xqv7nqm05xfz94i-diffutils-3.6.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/zn5dh93dki107vdf1b87w8568pz4cjx1-findutils-4.6.0.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/lb3ppajnhcjr3bxf0y3l91dqjwlb66i3-libtool-2.4.6.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/0rmaph4jvpp45fzjvgw3q6bxiq49yx2i-gcc-wrapper-7.3.0.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/np0ji3l22irw3j0d66sb07q4smzim88p-hook.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/309ynmllj9nmgn76jz5cf0mna3kzbzlm-patch-2.7.6.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/m3212880kwpvsk7p6spjxjk7m5asm688-stdenv-linux.drv': 23 dependencies couldn't be built
error: build of '/nix/store/m3212880kwpvsk7p6spjxjk7m5asm688-stdenv-linux.drv' failed
```
