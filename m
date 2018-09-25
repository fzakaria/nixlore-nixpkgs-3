From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arb: 2.14.0 -> 2.15.0
Date: Tue, 25 Sep 2018 14:03:22 +0000
Message-ID: <47317.c424356101@nixpkgs.nixlore.dev>
In-Reply-To: <47317@nixpkgs.nixlore.dev>
References: <47317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47317#issuecomment-424356101
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47317&attempt_id=8ace5009-73f6-43af-86b9-a154aad38545)

Attempted: arb

Partial log (click to expand)
```
mkdir -p /nix/store/j67ni6w0yp9wabx9vq1vmirx3skd84y8-arb-2.15.0/include
cp  fmpr.h  arf.h  mag.h  arb.h  arb_mat.h  arb_poly.h  arb_calc.h  acb.h  acb_mat.h  acb_poly.h  acb_dft.h  acb_calc.h  acb_hypgeom.h  acb_elliptic.h  acb_modular.h  dirichlet.h  acb_dirichlet.h  arb_hypgeom.h  bernoulli.h  hypgeom.h  fmpz_extras.h  bool_mat.h  partitions.h  dlog.h  arb_fmpz_poly.h /nix/store/j67ni6w0yp9wabx9vq1vmirx3skd84y8-arb-2.15.0/include
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/j67ni6w0yp9wabx9vq1vmirx3skd84y8-arb-2.15.0
shrinking /nix/store/j67ni6w0yp9wabx9vq1vmirx3skd84y8-arb-2.15.0/lib/libarb.so.2.6.0
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/j67ni6w0yp9wabx9vq1vmirx3skd84y8-arb-2.15.0/lib
patching script interpreter paths in /nix/store/j67ni6w0yp9wabx9vq1vmirx3skd84y8-arb-2.15.0
checking for references to /build in /nix/store/j67ni6w0yp9wabx9vq1vmirx3skd84y8-arb-2.15.0...
/nix/store/j67ni6w0yp9wabx9vq1vmirx3skd84y8-arb-2.15.0
```
