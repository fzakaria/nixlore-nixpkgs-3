From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] GNUs on Darwin
Date: Tue, 01 May 2018 18:51:51 +0000
Message-ID: <39790.c385755583@nixpkgs.nixlore.dev>
In-Reply-To: <39790@nixpkgs.nixlore.dev>
References: <39790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39790#issuecomment-385755583
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39790&attempt_id=30f5b216-848c-4199-b5a9-f11b2dba395d)

Attempted: mailutils

Partial log (click to expand)
```
make[4]: Leaving directory '/build/mailutils-3.4/mh/tests'
make[3]: *** [Makefile:1222: check-am] Error 2
make[3]: Leaving directory '/build/mailutils-3.4/mh/tests'
make[2]: *** [Makefile:1641: check-recursive] Error 1
make[2]: Leaving directory '/build/mailutils-3.4/mh'
make[1]: *** [Makefile:1793: check] Error 2
make[1]: Leaving directory '/build/mailutils-3.4/mh'
make: *** [Makefile:1173: check-recursive] Error 1
builder for '/nix/store/47hp7p27b96liznsb2p8w1y075nggs0x-mailutils-3.4.drv' failed with exit code 2
error: build of '/nix/store/47hp7p27b96liznsb2p8w1y075nggs0x-mailutils-3.4.drv' failed
```
