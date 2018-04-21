From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bitcoin-{unlimited,xt}: fix darwin
Date: Sat, 21 Apr 2018 19:57:41 +0000
Message-ID: <39310.c383325639@nixpkgs.nixlore.dev>
In-Reply-To: <39310@nixpkgs.nixlore.dev>
References: <39310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39310#issuecomment-383325639
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39310&attempt_id=d90455cb-790d-4df4-a8ce-24e236681a7b)

Attempted: altcoins.bitcoin-unlimited, altcoins.bitcoin-xt

Partial log (click to expand)
```
#include <QLabel>
         ^~~~~~~~
1 error generated.
make[2]: *** [Makefile:6697: qt/bitcoin_qt-bitcoin.o] Error 1
make[2]: Leaving directory '/private/tmp/nix-build-bitcoin-xt-0.11H.drv-0/source/src'
make[1]: *** [Makefile:7935: all-recursive] Error 1
make[1]: Leaving directory '/private/tmp/nix-build-bitcoin-xt-0.11H.drv-0/source/src'
make: *** [Makefile:649: all-recursive] Error 1
builder for '/nix/store/i8nrzwbd8jb25vghpmwafqzvz1kwh32m-bitcoin-xt-0.11H.drv' failed with exit code 2
[31;1merror:[0m build of '/nix/store/cdxdc0akd8318zv4magklda0fq2l5j3r-bitcoin-unlimited-1.0.3.0.drv', '/nix/store/i8nrzwbd8jb25vghpmwafqzvz1kwh32m-bitcoin-xt-0.11H.drv' failed
```
