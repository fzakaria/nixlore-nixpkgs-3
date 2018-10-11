From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] coreutils: split a coreutils-full version
Date: Thu, 11 Oct 2018 19:48:51 +0000
Message-ID: <45720.c429094215@nixpkgs.nixlore.dev>
In-Reply-To: <45720@nixpkgs.nixlore.dev>
References: <45720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45720#issuecomment-429094215
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45720&attempt_id=8dccb206-ca69-4f70-98d8-ad872b7c61e1)

Attempted: pkgsCross.scaleway-c1.coreutils-full, pkgsCross.armv7l-hf-multiplatform.coreutils-full

Partial log (click to expand)
```
make[5]: Entering directory '/build/coreutils-8.30/gnulib-tests'
make[5]: Leaving directory '/build/coreutils-8.30/gnulib-tests'
make[4]: Leaving directory '/build/coreutils-8.30/gnulib-tests'
make[3]: Leaving directory '/build/coreutils-8.30/gnulib-tests'
make[2]: Leaving directory '/build/coreutils-8.30/gnulib-tests'
make[1]: Leaving directory '/build/coreutils-8.30'
cp: missing destination file operand after '/nix/store/ad4ryljg480mm5fq6k6whss7953c5dj6-coreutils-8.30-armv7a-unknown-linux-gnueabihf/share/man/man1'
Try 'cp --help' for more information.
builder for '/nix/store/fngmjs05c22lhixqfs8h4a1dw1v53g3h-coreutils-8.30-armv7a-unknown-linux-gnueabihf.drv' failed with exit code 1
error: build of '/nix/store/fngmjs05c22lhixqfs8h4a1dw1v53g3h-coreutils-8.30-armv7a-unknown-linux-gnueabihf.drv', '/nix/store/g7fysp9040mv071mr682388z9g854mb6-coreutils-8.30-armv7a-unknown-linux-gnueabihf.drv' failed
```
