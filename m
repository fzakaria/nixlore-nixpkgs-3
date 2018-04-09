From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flint: Always create proper so file, support blas
Date: Mon, 09 Apr 2018 06:45:30 +0000
Message-ID: <38120.c379651159@nixpkgs.nixlore.dev>
In-Reply-To: <38120@nixpkgs.nixlore.dev>
References: <38120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38120#issuecomment-379651159
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38120&attempt_id=c028ea4d-9b34-4635-aeb2-179bc2223de4)

Attempted: arb

Partial log (click to expand)
```
mkdir -p /nix/store/rnygmzknlyxk31621mzax31hly89y8gb-arb-2.8.1/include
cp  fmpr.h  arf.h  mag.h  arb.h  arb_mat.h  arb_poly.h  arb_calc.h  acb.h  acb_mat.h  acb_poly.h  acb_calc.h  acb_hypgeom.h  acb_modular.h  fmprb.h  bernoulli.h  hypgeom.h  fmpz_extras.h  partitions.h /nix/store/rnygmzknlyxk31621mzax31hly89y8gb-arb-2.8.1/include
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/rnygmzknlyxk31621mzax31hly89y8gb-arb-2.8.1
shrinking /nix/store/rnygmzknlyxk31621mzax31hly89y8gb-arb-2.8.1/lib/libarb.so.1.1.1
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/rnygmzknlyxk31621mzax31hly89y8gb-arb-2.8.1/lib
patching script interpreter paths in /nix/store/rnygmzknlyxk31621mzax31hly89y8gb-arb-2.8.1
checking for references to /build in /nix/store/rnygmzknlyxk31621mzax31hly89y8gb-arb-2.8.1...
/nix/store/rnygmzknlyxk31621mzax31hly89y8gb-arb-2.8.1
```
