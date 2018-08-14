From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flint: Add darwin support
Date: Tue, 14 Aug 2018 07:57:42 +0000
Message-ID: <45004.c412787215@nixpkgs.nixlore.dev>
In-Reply-To: <45004@nixpkgs.nixlore.dev>
References: <45004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45004#issuecomment-412787215
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45004&attempt_id=02156796-b1c3-4ee9-92f6-b5e94e0cdd94)

Attempted: flint

Partial log (click to expand)
```
mkdir -p "/nix/store/33an4jjnd7xissz80niy1miziir8ff4w-flint-2.5.2/include/flint"
cp  ulong_extras.h  long_extras.h  perm.h  fmpz.h  fmpz_vec.h  fmpz_poly.h  fmpq_poly.h  fmpz_mat.h  fmpz_lll.h  mpfr_vec.h  mpfr_mat.h  mpf_vec.h  mpf_mat.h  nmod_vec.h  nmod_poly.h  nmod_poly_factor.h  arith.h  mpn_extras.h  nmod_mat.h  fmpq.h  fmpq_vec.h  fmpq_mat.h  padic.h  fmpz_poly_q.h  fmpz_poly_mat.h  nmod_poly_mat.h  fmpz_mod_poly.h  fmpz_mod_poly_factor.h  fmpz_factor.h  fmpz_poly_factor.h  fft.h  qsieve.h  double_extras.h  d_vec.h  d_mat.h  padic_poly.h  padic_mat.h  qadic.h  fq.h  fq_vec.h  fq_mat.h  fq_poly.h  fq_poly_factor.h  fq_nmod.h  fq_nmod_vec.h  fq_nmod_mat.h  fq_nmod_poly.h  fq_nmod_poly_factor.h  fq_zech.h  fq_zech_vec.h  fq_zech_mat.h  fq_zech_poly.h  fq_zech_poly_factor.h NTL-interface.h flint.h longlong.h config.h gmpcompat.h fft_tuning.h fmpz-conversions.h profiler.h templates.h  fq_vec_templates.h  fq_mat_templates.h  fq_poly_templates.h  fq_poly_factor_templates.h  fq_templates.h "/nix/store/33an4jjnd7xissz80niy1miziir8ff4w-flint-2.5.2/include/flint"
mkdir -p "/nix/store/33an4jjnd7xissz80niy1miziir8ff4w-flint-2.5.2/include/flint/flintxx"
cp flintxx/*.h "/nix/store/33an4jjnd7xissz80niy1miziir8ff4w-flint-2.5.2/include/flint/flintxx"
cp *xx.h "/nix/store/33an4jjnd7xissz80niy1miziir8ff4w-flint-2.5.2/include/flint"
post-installation fixup
strip is /nix/store/251fvx4mx9q4zarbca5cciasmn66p668-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/33an4jjnd7xissz80niy1miziir8ff4w-flint-2.5.2/lib
patching script interpreter paths in /nix/store/33an4jjnd7xissz80niy1miziir8ff4w-flint-2.5.2
/nix/store/33an4jjnd7xissz80niy1miziir8ff4w-flint-2.5.2
```
