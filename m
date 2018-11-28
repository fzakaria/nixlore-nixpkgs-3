From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Various cross-compilation fixes
Date: Wed, 28 Nov 2018 02:58:52 +0000
Message-ID: <51154.c442300992@nixpkgs.nixlore.dev>
In-Reply-To: <51154@nixpkgs.nixlore.dev>
References: <51154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51154#issuecomment-442300992
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Timed out, unknown build status on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.51154&attempt_id=be01a42b-9d4e-4cde-8890-d1b71d90092a)

Attempted: freetype

The following builds were skipped because they don't evaluate on x86_64-darwin: libpfm, wayland

Partial log (click to expand)
```
cannot build derivation '/nix/store/cngz79qpv37bl1fi4f5fpg7wf9a2l955-clang-wrapper-5.0.2.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/7cbal229wlzi8pfyndc320kchh52c02g-stdenv-darwin.drv': 6 dependencies couldn't be built
cannot build derivation '/nix/store/r83dsz5i1pwllp4ns5nz6jivy05g1hrl-hook.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/a2sgalj8yyf92ylklmp8kkxfps28ki81-stdenv-darwin.drv': 7 dependencies couldn't be built
cannot build derivation '/nix/store/6cypr7n7z5f69rgddzqrqv2wyirxq1pq-hook.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/72vxm3n7ii4p0rw304wrv7jd57fc5ylv-libpng-apng-1.6.35.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/5c8j3d7j9svaiy5jjszs8z3ml454lx91-pkg-config-0.29.2.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/s0b83fpwnmqcc647g089ww79vb87ij9w-which-2.21.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/m00f6lq5szci2sy0z7d87hpv14j0zjhl-freetype-2.9.drv': 6 dependencies couldn't be built
error: build of '/nix/store/m00f6lq5szci2sy0z7d87hpv14j0zjhl-freetype-2.9.drv' failed
```
