From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arb: 2.14.0 -> 2.15.1
Date: Sat, 27 Oct 2018 10:36:15 +0000
Message-ID: <49225.c433609557@nixpkgs.nixlore.dev>
In-Reply-To: <49225@nixpkgs.nixlore.dev>
References: <49225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49225#issuecomment-433609557
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49225&attempt_id=73b39475-ab91-4e0f-89c4-964ff7c9ee51)

Attempted: arb

Partial log (click to expand)
```
mkdir -p /nix/store/i6fda65lwyrazn0si548z1i58w3mjcy5-arb-2.15.1/include
cp  fmpr.h  arf.h  mag.h  arb.h  arb_mat.h  arb_poly.h  arb_calc.h  acb.h  acb_mat.h  acb_poly.h  acb_dft.h  acb_calc.h  acb_hypgeom.h  acb_elliptic.h  acb_modular.h  dirichlet.h  acb_dirichlet.h  arb_hypgeom.h  bernoulli.h  hypgeom.h  fmpz_extras.h  bool_mat.h  partitions.h  dlog.h  arb_fmpz_poly.h /nix/store/i6fda65lwyrazn0si548z1i58w3mjcy5-arb-2.15.1/include
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/i6fda65lwyrazn0si548z1i58w3mjcy5-arb-2.15.1
shrinking /nix/store/i6fda65lwyrazn0si548z1i58w3mjcy5-arb-2.15.1/lib/libarb.so.2.6.1
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/i6fda65lwyrazn0si548z1i58w3mjcy5-arb-2.15.1/lib
patching script interpreter paths in /nix/store/i6fda65lwyrazn0si548z1i58w3mjcy5-arb-2.15.1
checking for references to /build in /nix/store/i6fda65lwyrazn0si548z1i58w3mjcy5-arb-2.15.1...
/nix/store/i6fda65lwyrazn0si548z1i58w3mjcy5-arb-2.15.1
```
