From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Remove legacy cross, add aliases
Date: Mon, 25 Jun 2018 19:47:34 +0000
Message-ID: <42060.c400072831@nixpkgs.nixlore.dev>
In-Reply-To: <42060@nixpkgs.nixlore.dev>
References: <42060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42060#issuecomment-400072831
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42060&attempt_id=47c86562-15b4-46e9-9e82-03e12d2d6aa7)

Attempted: pkgsCross.avr-atmel.stdenv.cc.cc, arm-frc-linux-gnueabi-gcc

The following builds were skipped because they don't evaluate on aarch64-linux: xbursttools

Partial log (click to expand)
```
checking dependency style of avr-unknown-none-gcc... none
checking for avr-unknown-none-as... avr-unknown-none-as
checking dependency style of avr-unknown-none-gcc... none
checking for avr-unknown-none-ranlib... avr-unknown-none-ranlib
checking for avr-unknown-none-ar... avr-unknown-none-ar
configure: error: Wrong C compiler found; check the PATH!
builder for '/nix/store/xgf6zmckzaxjhaas5falipwpxspawv52-avr-libc-2.0.0-avr-unknown-none.drv' failed with exit code 1
cannot build derivation '/nix/store/zyp5vqvyfq5xqklddann41i4avf5hnmc-avr-unknown-none-binutils-wrapper-2.30.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/pyn9bhcpd945lqrhhd898ncg2c27l8hp-avr-unknown-none-stage-final-gcc-debug-7.3.0.drv': 2 dependencies couldn't be built
error: build of '/nix/store/pyn9bhcpd945lqrhhd898ncg2c27l8hp-avr-unknown-none-stage-final-gcc-debug-7.3.0.drv' failed
```
