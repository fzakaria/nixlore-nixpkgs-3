From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arb: 2.13.0 -> 2.14.0
Date: Tue, 07 Aug 2018 10:26:01 +0000
Message-ID: <44600.c411010629@nixpkgs.nixlore.dev>
In-Reply-To: <44600@nixpkgs.nixlore.dev>
References: <44600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44600#issuecomment-411010629
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44600&attempt_id=3196fa92-17f3-495a-bdd7-59e4d7aca083)

Attempted: arb

Partial log (click to expand)
```
mkdir -p /nix/store/xg6dy8wcvjyvi77bb0pzjq9jlr472inb-arb-2.14.0/include
cp  fmpr.h  arf.h  mag.h  arb.h  arb_mat.h  arb_poly.h  arb_calc.h  acb.h  acb_mat.h  acb_poly.h  acb_dft.h  acb_calc.h  acb_hypgeom.h  acb_elliptic.h  acb_modular.h  dirichlet.h  acb_dirichlet.h  arb_hypgeom.h  bernoulli.h  hypgeom.h  fmpz_extras.h  bool_mat.h  partitions.h  dlog.h  arb_fmpz_poly.h /nix/store/xg6dy8wcvjyvi77bb0pzjq9jlr472inb-arb-2.14.0/include
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/xg6dy8wcvjyvi77bb0pzjq9jlr472inb-arb-2.14.0
shrinking /nix/store/xg6dy8wcvjyvi77bb0pzjq9jlr472inb-arb-2.14.0/lib/libarb.so.2.5.0
strip is /nix/store/1hi76hr87bd1y1q1qjk0lv8nmcjip1c8-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/xg6dy8wcvjyvi77bb0pzjq9jlr472inb-arb-2.14.0/lib
patching script interpreter paths in /nix/store/xg6dy8wcvjyvi77bb0pzjq9jlr472inb-arb-2.14.0
checking for references to /build in /nix/store/xg6dy8wcvjyvi77bb0pzjq9jlr472inb-arb-2.14.0...
/nix/store/xg6dy8wcvjyvi77bb0pzjq9jlr472inb-arb-2.14.0
```
