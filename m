From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] coreutils: split a coreutils-full version
Date: Thu, 11 Oct 2018 19:27:56 +0000
Message-ID: <45720.c429087740@nixpkgs.nixlore.dev>
In-Reply-To: <45720@nixpkgs.nixlore.dev>
References: <45720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45720#issuecomment-429087740
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45720&attempt_id=3958814e-63b9-4d84-a3ac-857af81868a2)

Attempted: pkgsCross.scaleway-c1.coreutils-full, pkgsCross.armv7l-hf-multiplatform.coreutils-full

Partial log (click to expand)
```
make[5]: Entering directory '/build/coreutils-8.30/gnulib-tests'
make[5]: Leaving directory '/build/coreutils-8.30/gnulib-tests'
make[4]: Leaving directory '/build/coreutils-8.30/gnulib-tests'
make[3]: Leaving directory '/build/coreutils-8.30/gnulib-tests'
make[2]: Leaving directory '/build/coreutils-8.30/gnulib-tests'
make[1]: Leaving directory '/build/coreutils-8.30'
cp: missing destination file operand after '/nix/store/w7hy21dn1mpnyxqgmj8d4hxvgd5xy7l7-coreutils-8.30-armv7a-unknown-linux-gnueabihf/share/man/man1'
Try 'cp --help' for more information.
builder for '/nix/store/cnr563b7zv9s7c2wfskl1x3zbi2yg86y-coreutils-8.30-armv7a-unknown-linux-gnueabihf.drv' failed with exit code 1
error: build of '/nix/store/73dlmv1g7bj72c3aaa44qjav2qfng0ma-coreutils-8.30-armv7a-unknown-linux-gnueabihf.drv', '/nix/store/cnr563b7zv9s7c2wfskl1x3zbi2yg86y-coreutils-8.30-armv7a-unknown-linux-gnueabihf.drv' failed
```
