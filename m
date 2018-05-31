From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fftwLongDouble: 3.3.7 -> 3.3.8
Date: Thu, 31 May 2018 05:47:44 +0000
Message-ID: <41299.c393411878@nixpkgs.nixlore.dev>
In-Reply-To: <41299@nixpkgs.nixlore.dev>
References: <41299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41299#issuecomment-393411878
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41299&attempt_id=0683adb3-4764-44c9-97f9-82b88acd555b)

Attempted: fftwLongDouble

Partial log (click to expand)
```
cannot build derivation '/nix/store/4b0w599fcdckb4z1gxdm3myrbj64gr2h-hook.drv': 6 dependencies couldn't be built
cannot build derivation '/nix/store/2csimkv5zxcw7ml2ibdfy7xxiz3iqrix-ICU-osx-10.10.5.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/0carlg1mxy8hpzb5fndn5b3xk4lpmf7r-cctools-binutils-darwin.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/inhzm6bg71kvxw6qh3myc0izwqlnavn2-gnutar-1.30.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/fk42yd4ya958lizr397cdg0s6r5bs6h8-CF-osx-10.10.5.drv': 7 dependencies couldn't be built
cannot build derivation '/nix/store/zzg32lq1875glx8v4n504c9vgap3lnf4-cctools-binutils-darwin-wrapper.drv': 7 dependencies couldn't be built
cannot build derivation '/nix/store/3ksrhd9h9rnv11nl12w87li5mifib6k5-clang-wrapper-5.0.2.drv': 9 dependencies couldn't be built
cannot build derivation '/nix/store/jyfi4kmly8x2fdscrjr5xvk93gqqm0sj-stdenv-darwin.drv': 35 dependencies couldn't be built
cannot build derivation '/nix/store/xfb8qh22lq9p1d0vdsxkw9r7z8nn38h9-fftw-long-double-3.3.8.drv': 2 dependencies couldn't be built
error: build of '/nix/store/xfb8qh22lq9p1d0vdsxkw9r7z8nn38h9-fftw-long-double-3.3.8.drv' failed
```
