From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] uclibc: Bump and clean
Date: Thu, 10 May 2018 04:39:58 +0000
Message-ID: <40268.c387949971@nixpkgs.nixlore.dev>
In-Reply-To: <40268@nixpkgs.nixlore.dev>
References: <40268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40268#issuecomment-387949971
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40268&attempt_id=5504e78a-572d-4d20-bfa6-88c657ac9028)

Attempted: xbursttools

The following builds were skipped because they don't evaluate on x86_64-darwin: uclibc

Partial log (click to expand)
```
make[3]: Leaving directory '/private/tmp/nix-build-mipsel-unknown-linux-uclibc-binutils-2.30.drv-0/binutils-2.30/binutils'
make[2]: Leaving directory '/private/tmp/nix-build-mipsel-unknown-linux-uclibc-binutils-2.30.drv-0/binutils-2.30/binutils'
make[1]: Leaving directory '/private/tmp/nix-build-mipsel-unknown-linux-uclibc-binutils-2.30.drv-0/binutils-2.30'
make: *** [Makefile:880: all] Error 2
builder for '/nix/store/3w21d8xaq1dr2zz3az21kvrdzb6p19d7-mipsel-unknown-linux-uclibc-binutils-2.30.drv' failed with exit code 2
cannot build derivation '/nix/store/6c2cncd8yv29g5dnxghv1c3izzv7ain4-mipsel-unknown-linux-uclibc-mipsel-unknown-linux-uclibc-binutils-wrapper-2.30.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/4ybphg6npp9mw87bxqrz8ayc44ip8bm7-gcc-7.3.0-mipsel-unknown-linux-uclibc-stage-static.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/p62lrjmgg17pf5gjms9hdkrrc5m8hvvz-mipsel-unknown-linux-uclibc-gcc-cross-wrapper-7.3.0-mipsel-unknown-linux-uclibc-stage-static.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/694b2qkjgqcc01gyc2cxffhwc8c0yzf6-xburst-tools-2011-12-26.drv': 1 dependencies couldn't be built
error: build of '/nix/store/694b2qkjgqcc01gyc2cxffhwc8c0yzf6-xburst-tools-2011-12-26.drv' failed
```
