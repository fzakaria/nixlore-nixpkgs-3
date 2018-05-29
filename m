From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sqlite: do not contaminate dependent libtool-based projects with sqlite dependencies
Date: Tue, 29 May 2018 16:20:35 +0000
Message-ID: <41211.c392838960@nixpkgs.nixlore.dev>
In-Reply-To: <41211@nixpkgs.nixlore.dev>
References: <41211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41211#issuecomment-392838960
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41211&attempt_id=783809d9-eacb-4c37-b5bd-deeacf6d0f5a)

Attempted: sqlite

Partial log (click to expand)
```
cannot build derivation '/nix/store/4b0w599fcdckb4z1gxdm3myrbj64gr2h-hook.drv': 6 dependencies couldn't be built
cannot build derivation '/nix/store/2csimkv5zxcw7ml2ibdfy7xxiz3iqrix-ICU-osx-10.10.5.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/0carlg1mxy8hpzb5fndn5b3xk4lpmf7r-cctools-binutils-darwin.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/inhzm6bg71kvxw6qh3myc0izwqlnavn2-gnutar-1.30.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/fk42yd4ya958lizr397cdg0s6r5bs6h8-CF-osx-10.10.5.drv': 7 dependencies couldn't be built
cannot build derivation '/nix/store/zzg32lq1875glx8v4n504c9vgap3lnf4-cctools-binutils-darwin-wrapper.drv': 7 dependencies couldn't be built
cannot build derivation '/nix/store/xif36r5y592vi1mjjscrzcqq569aamz4-clang-wrapper-5.0.2.drv': 9 dependencies couldn't be built
cannot build derivation '/nix/store/p4rr4h4l44rdvcqbyyc82gh8h71a4clf-stdenv-darwin.drv': 35 dependencies couldn't be built
cannot build derivation '/nix/store/348r20mqxhx32l39dw1qhdsbazay6yzh-sqlite-3.23.1.drv': 3 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/348r20mqxhx32l39dw1qhdsbazay6yzh-sqlite-3.23.1.drv' failed
```
