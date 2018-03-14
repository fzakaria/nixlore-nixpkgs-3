From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] Make "localizations" sane again
Date: Wed, 14 Mar 2018 23:43:41 +0000
Message-ID: <37012.c373211623@nixpkgs.nixlore.dev>
In-Reply-To: <37012@nixpkgs.nixlore.dev>
References: <37012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37012#issuecomment-373211623
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37012&attempt_id=5ad9a1ca-44a3-4a4d-9f01-7323f097b728)

Attempted: gettext, libiconv

The following builds were skipped because they don't evaluate on x86_64-linux: darwin.libiconv

Partial log (click to expand)
```
cannot build derivation ‘/nix/store/jk1zz0s15yycck554d9r4yhmgs7i582g-diffutils-3.6.drv’: 3 dependencies couldn't be built
cannot build derivation ‘/nix/store/laz9k81r1k792rjzpmmb0y1yw3xqsc8s-ed-1.14.2.drv’: 2 dependencies couldn't be built
cannot build derivation ‘/nix/store/hn6zshz3xr72lk7hlxba1aah6414ybci-findutils-4.6.0.drv’: 2 dependencies couldn't be built
cannot build derivation ‘/nix/store/7fmzxrzc8h167q0fr5vnh6v8aina1plx-gcc-wrapper-7.3.0.drv’: 5 dependencies couldn't be built
cannot build derivation ‘/nix/store/dk98y3argxkb7gm4i0pk7aiqvw2ya3fy-patch-2.7.6.drv’: 2 dependencies couldn't be built
cannot build derivation ‘/nix/store/j2h5059p7i6jbqd3zbbf5zyl2wdm1gp2-stdenv-linux.drv’: 23 dependencies couldn't be built
cannot build derivation ‘/nix/store/qfas4r6j6bqsvqpjfmcybavzgh4ikwk4-stdenv-linux.drv’: 23 dependencies couldn't be built
cannot build derivation ‘/nix/store/nk9lgv621rkq31lc1hwj0kr56qba5y3a-gettext-0.19.8.drv’: 3 dependencies couldn't be built
cannot build derivation ‘/nix/store/8ypdk4zdxm2qbm9pp1xq4l9377h8ih5l-glibc-iconv-2.26-131.drv’: 2 dependencies couldn't be built
error: build of ‘/nix/store/8ypdk4zdxm2qbm9pp1xq4l9377h8ih5l-glibc-iconv-2.26-131.drv’, ‘/nix/store/nk9lgv621rkq31lc1hwj0kr56qba5y3a-gettext-0.19.8.drv’ failed
```
