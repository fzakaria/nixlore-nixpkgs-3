From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Remove legacy cross, add aliases
Date: Mon, 25 Jun 2018 19:42:50 +0000
Message-ID: <42060.c400071634@nixpkgs.nixlore.dev>
In-Reply-To: <42060@nixpkgs.nixlore.dev>
References: <42060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42060#issuecomment-400071634
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42060&attempt_id=8236fdb1-c21a-4efe-95c9-f5b0b1286a1f)

Attempted: pkgsCross.avr-atmel.stdenv.cc.cc, arm-frc-linux-gnueabi-gcc, xbursttools

Partial log (click to expand)
```
checking dependency style of avr-unknown-none-gcc... none
checking for avr-unknown-none-as... avr-unknown-none-as
checking dependency style of avr-unknown-none-gcc... none
checking for avr-unknown-none-ranlib... avr-unknown-none-ranlib
checking for avr-unknown-none-ar... avr-unknown-none-ar
configure: error: Wrong C compiler found; check the PATH!
builder for '/nix/store/bgkbpncbhy11rsnfl8bj8i3r8czfkhqa-avr-libc-2.0.0-avr-unknown-none.drv' failed with exit code 1
cannot build derivation '/nix/store/ydq5kk8nkzf4yw25l2nphcwz9m1yhyg0-avr-unknown-none-binutils-wrapper-2.30.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/18qgdpyvmps8n0wlpfw0vls8lbxldy07-avr-unknown-none-stage-final-gcc-debug-7.3.0.drv': 2 dependencies couldn't be built
error: build of '/nix/store/18qgdpyvmps8n0wlpfw0vls8lbxldy07-avr-unknown-none-stage-final-gcc-debug-7.3.0.drv', '/nix/store/w5gxkf3y973v3cq73s602fykpvlnaqly-xburst-tools-2011-12-26.drv' failed
```
