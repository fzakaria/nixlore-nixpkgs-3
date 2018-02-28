From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yubikey-personalization-gui: 3.1.24 -> 3.1.25
Date: Wed, 28 Feb 2018 05:23:56 +0000
Message-ID: <36102.c369125477@nixpkgs.nixlore.dev>
In-Reply-To: <36102@nixpkgs.nixlore.dev>
References: <36102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36102#issuecomment-369125477
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36102&attempt_id=7ccdadd7-4e3a-4ab1-8d43-f0ed84b501bd)

Partial log (click to expand)
```
In file included from ui/toolpage.cpp:30:
./yubikeyfinder.h:36:10: fatal error: 'ykpers.h' file not found
#include <ykpers.h>
         ^~~~~~~~~~
1 error generated.
make[1]: *** [Makefile:453: ../build/release/ObjFiles/toolpage.o] Error 1
make[1]: Leaving directory '/private/tmp/nix-build-yubikey-personalization-gui-3.1.25.drv-0/yubikey-personalization-gui-3.1.25/src'
make: *** [Makefile:77: sub-src-make_default-ordered] Error 2
builder for '/nix/store/bq9nbq470f1bhsp7vipk2qkcfzp4prja-yubikey-personalization-gui-3.1.25.drv' failed with exit code 2
error: build of '/nix/store/bq9nbq470f1bhsp7vipk2qkcfzp4prja-yubikey-personalization-gui-3.1.25.drv' failed
```
