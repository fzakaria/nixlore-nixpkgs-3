From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Go cross compilation
Date: Tue, 20 Nov 2018 14:23:26 +0000
Message-ID: <50835.c440290413@nixpkgs.nixlore.dev>
In-Reply-To: <50835@nixpkgs.nixlore.dev>
References: <50835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50835#issuecomment-440290413
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50835&attempt_id=91ec7a21-b9cf-4a4c-87ec-0ae19ce5a945)

Attempted: pkgsCross.aarch64-multiplatform.blsd

Partial log (click to expand)
```
checking for references to /build in /nix/store/igd30170wscmwsjp972q08d0vcv7pzn8-tzdata-2018e-aarch64-unknown-linux-gnu-man...
shrinking RPATHs of ELF executables and libraries in /nix/store/y9cpri48smg0zgi6sjl4jrkjqqdv671r-tzdata-2018e-aarch64-unknown-linux-gnu-dev
aarch64-unknown-linux-gnu-strip is /nix/store/spkgb1j8yhnj1k6hqvqd4plbh7p39a1a-aarch64-unknown-linux-gnu-binutils-2.30/bin/aarch64-unknown-linux-gnu-strip
stripping (with command aarch64-unknown-linux-gnu-strip and flags -S) in /nix/store/y9cpri48smg0zgi6sjl4jrkjqqdv671r-tzdata-2018e-aarch64-unknown-linux-gnu-dev/lib
patching script interpreter paths in /nix/store/y9cpri48smg0zgi6sjl4jrkjqqdv671r-tzdata-2018e-aarch64-unknown-linux-gnu-dev
checking for references to /build in /nix/store/y9cpri48smg0zgi6sjl4jrkjqqdv671r-tzdata-2018e-aarch64-unknown-linux-gnu-dev...
cannot build derivation '/nix/store/v2yc7jdrzgrkj5rydxng58qiwh7cb12n-go-1.11-aarch64-unknown-linux-gnu.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/4m3yc8zlgrxj1yljda7h0cpp7xi016wb-govers-20150109-3b5f175-aarch64-unknown-linux-gnu.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/m1515754gf40v196d3c1bvak6swic270-blsd-2017-07-27-aarch64-unknown-linux-gnu.drv': 4 dependencies couldn't be built
error: build of '/nix/store/m1515754gf40v196d3c1bvak6swic270-blsd-2017-07-27-aarch64-unknown-linux-gnu.drv' failed
```
