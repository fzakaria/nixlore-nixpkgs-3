From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] avrbinutils: 2.30 -> 2.31.1
Date: Thu, 09 Aug 2018 02:34:19 +0000
Message-ID: <44795.c411617490@nixpkgs.nixlore.dev>
In-Reply-To: <44795@nixpkgs.nixlore.dev>
References: <44795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44795#issuecomment-411617490
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44795&attempt_id=8eb890d6-eea1-4903-8f09-03a237de945b)

Attempted: avrbinutils

Partial log (click to expand)
```
make[3]: Leaving directory '/private/tmp/nix-build-avr-binutils-2.31.1.drv-0/binutils-2.31.1/libiberty/testsuite'
make[2]: Leaving directory '/private/tmp/nix-build-avr-binutils-2.31.1.drv-0/binutils-2.31.1/libiberty'
make[1]: Nothing to be done for 'install-target'.
make[1]: Leaving directory '/private/tmp/nix-build-avr-binutils-2.31.1.drv-0/binutils-2.31.1'
post-installation fixup
gzipping man pages under /nix/store/700bd3ks674njxh145rsn4svkmbmp57j-avr-binutils-2.31.1/share/man/
strip is /nix/store/qfxcr8c4fg7lkybrny9n2sb77bmippdx-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/700bd3ks674njxh145rsn4svkmbmp57j-avr-binutils-2.31.1/bin
patching script interpreter paths in /nix/store/700bd3ks674njxh145rsn4svkmbmp57j-avr-binutils-2.31.1
/nix/store/700bd3ks674njxh145rsn4svkmbmp57j-avr-binutils-2.31.1
```
