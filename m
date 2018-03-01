From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] avrbinutils: 2.26 -> 2.30
Date: Thu, 01 Mar 2018 19:07:34 +0000
Message-ID: <36184.c369696670@nixpkgs.nixlore.dev>
In-Reply-To: <36184@nixpkgs.nixlore.dev>
References: <36184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36184#issuecomment-369696670
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36184&attempt_id=d5c478e6-cba9-48c5-933e-deb676984e2b)

Partial log (click to expand)
```
make[3]: Leaving directory '/private/tmp/nix-build-avr-binutils-2.30.drv-0/binutils-2.30/libiberty/testsuite'
make[2]: Leaving directory '/private/tmp/nix-build-avr-binutils-2.30.drv-0/binutils-2.30/libiberty'
make[1]: Nothing to be done for 'install-target'.
make[1]: Leaving directory '/private/tmp/nix-build-avr-binutils-2.30.drv-0/binutils-2.30'
post-installation fixup
gzipping man pages under /nix/store/ianb687igkiai5qg2ph2dfcf7afdsyma-avr-binutils-2.30/share/man/
strip is /nix/store/4sdh09gmvl15cy0zb6i7mbvxh5syz206-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/ianb687igkiai5qg2ph2dfcf7afdsyma-avr-binutils-2.30/bin
patching script interpreter paths in /nix/store/ianb687igkiai5qg2ph2dfcf7afdsyma-avr-binutils-2.30
/nix/store/ianb687igkiai5qg2ph2dfcf7afdsyma-avr-binutils-2.30
```
