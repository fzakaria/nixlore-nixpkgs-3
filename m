From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Remove legacy cross, add aliases
Date: Mon, 25 Jun 2018 19:47:33 +0000
Message-ID: <42060.c400072820@nixpkgs.nixlore.dev>
In-Reply-To: <42060@nixpkgs.nixlore.dev>
References: <42060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42060#issuecomment-400072820
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42060&attempt_id=6cec8a1a-a572-4973-9c28-6538fb25f006)

Attempted: pkgsCross.avr-atmel.stdenv.cc.cc, arm-frc-linux-gnueabi-gcc

The following builds were skipped because they don't evaluate on aarch64-linux: xbursttools

Partial log (click to expand)
```
patching script interpreter paths in /nix/store/an55wfp5c2kqkhyvkpvq9lg62sgqqka2-arm-frc-linux-gnueabi-stage-final-gcc-debug-7.3.0-lib
checking for references to /build in /nix/store/an55wfp5c2kqkhyvkpvq9lg62sgqqka2-arm-frc-linux-gnueabi-stage-final-gcc-debug-7.3.0-lib...
shrinking RPATHs of ELF executables and libraries in /nix/store/jc2c36dzzm84djz75rnw79nfhzcn8scq-arm-frc-linux-gnueabi-stage-final-gcc-debug-7.3.0-man
gzipping man pages under /nix/store/jc2c36dzzm84djz75rnw79nfhzcn8scq-arm-frc-linux-gnueabi-stage-final-gcc-debug-7.3.0-man/share/man/
patching script interpreter paths in /nix/store/jc2c36dzzm84djz75rnw79nfhzcn8scq-arm-frc-linux-gnueabi-stage-final-gcc-debug-7.3.0-man
checking for references to /build in /nix/store/jc2c36dzzm84djz75rnw79nfhzcn8scq-arm-frc-linux-gnueabi-stage-final-gcc-debug-7.3.0-man...
shrinking RPATHs of ELF executables and libraries in /nix/store/mh9kygr7if4zvsz89w8g3j3y2zfb306l-arm-frc-linux-gnueabi-stage-final-gcc-debug-7.3.0-info
patching script interpreter paths in /nix/store/mh9kygr7if4zvsz89w8g3j3y2zfb306l-arm-frc-linux-gnueabi-stage-final-gcc-debug-7.3.0-info
checking for references to /build in /nix/store/mh9kygr7if4zvsz89w8g3j3y2zfb306l-arm-frc-linux-gnueabi-stage-final-gcc-debug-7.3.0-info...
error: build of '/nix/store/pyn9bhcpd945lqrhhd898ncg2c27l8hp-avr-unknown-none-stage-final-gcc-debug-7.3.0.drv' failed
```
