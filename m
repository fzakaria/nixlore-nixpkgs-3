From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Remove legacy cross, add aliases
Date: Mon, 25 Jun 2018 20:31:20 +0000
Message-ID: <42060.c400085459@nixpkgs.nixlore.dev>
In-Reply-To: <42060@nixpkgs.nixlore.dev>
References: <42060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42060#issuecomment-400085459
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42060&attempt_id=91e78ebc-5738-429e-80d2-9f23acb9af4e)

Attempted: pkgsCross.avr-atmel.stdenv.cc.cc, arm-frc-linux-gnueabi-gcc, xbursttools

Partial log (click to expand)
```
checking for avr-unknown-none-ar... avr-unknown-none-ar
configure: error: Wrong C compiler found; check the PATH!
builder for '/nix/store/ri859k40yp3igwnlmxpr9f5fiij12vib-avr-libc-2.0.0-avr-unknown-none.drv' failed with exit code 1
cannot build derivation '/nix/store/zj9cc0lq6mmp3ydz4mq31psad8rbsjf0-avr-unknown-none-binutils-wrapper-2.30.drv': 1 dependencies couldn't be built
building '/nix/store/zcmj4r5r945f3qq7wxmbjjs7r585n5l3-stdenv-darwin.drv'...
cannot build derivation '/nix/store/apkyvqcypa2x9wkci1azd9pahxyic1jm-avr-unknown-none-stage-final-gcc-debug-7.3.0.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/q8i8bg3sxilfky010vdanfmwm1w22d0a-glibc-2.27-arm-frc-linux-gnueabi.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/38xy7fd3v30n7mqw4hqkiq9bxjlmf462-arm-frc-linux-gnueabi-binutils-wrapper-2.30.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/97pjzp3d5mkigl40l034ys7h8cjxmcz0-arm-frc-linux-gnueabi-stage-final-gcc-debug-7.3.0.drv': 2 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/97pjzp3d5mkigl40l034ys7h8cjxmcz0-arm-frc-linux-gnueabi-stage-final-gcc-debug-7.3.0.drv', '/nix/store/apkyvqcypa2x9wkci1azd9pahxyic1jm-avr-unknown-none-stage-final-gcc-debug-7.3.0.drv', '/nix/store/w0qpj0v9n4gfl41imqsfmn5lwrrqb2hv-xburst-tools-2011-12-26.drv' failed
```
