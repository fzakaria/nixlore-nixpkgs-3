From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arb: 2.8.1 -> 2.13.0
Date: Sun, 22 Apr 2018 22:08:57 +0000
Message-ID: <39346.c383416240@nixpkgs.nixlore.dev>
In-Reply-To: <39346@nixpkgs.nixlore.dev>
References: <39346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39346#issuecomment-383416240
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39346&attempt_id=eda5ab93-a257-4aef-b887-89c1e38abeec)

Attempted: arb

Partial log (click to expand)
```
mkdir -p /nix/store/igkavrinckl6imrnaj3msk8ng4jnvf4i-arb-2.13.0/include
cp  fmpr.h  arf.h  mag.h  arb.h  arb_mat.h  arb_poly.h  arb_calc.h  acb.h  acb_mat.h  acb_poly.h  acb_dft.h  acb_calc.h  acb_hypgeom.h  acb_elliptic.h  acb_modular.h  dirichlet.h  acb_dirichlet.h  arb_hypgeom.h  bernoulli.h  hypgeom.h  fmpz_extras.h  bool_mat.h  partitions.h  dlog.h  arb_fmpz_poly.h /nix/store/igkavrinckl6imrnaj3msk8ng4jnvf4i-arb-2.13.0/include
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/igkavrinckl6imrnaj3msk8ng4jnvf4i-arb-2.13.0
shrinking /nix/store/igkavrinckl6imrnaj3msk8ng4jnvf4i-arb-2.13.0/lib/libarb.so.2.4.0
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/igkavrinckl6imrnaj3msk8ng4jnvf4i-arb-2.13.0/lib
patching script interpreter paths in /nix/store/igkavrinckl6imrnaj3msk8ng4jnvf4i-arb-2.13.0
checking for references to /build in /nix/store/igkavrinckl6imrnaj3msk8ng4jnvf4i-arb-2.13.0...
/nix/store/igkavrinckl6imrnaj3msk8ng4jnvf4i-arb-2.13.0
```
