From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] acsccid: init at 1.1.6
Date: Thu, 08 Nov 2018 10:43:27 +0000
Message-ID: <49900.c436951462@nixpkgs.nixlore.dev>
In-Reply-To: <49900@nixpkgs.nixlore.dev>
References: <49900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49900#issuecomment-436951462
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49900&attempt_id=a15bdcff-60d4-4920-bc37-6c39b8bfad5a)

Attempted: acsccid

Partial log (click to expand)
```
#include <iconv.h>
         ^~~~~~~~~
1 error generated.
make[2]: *** [Makefile:620: libacsccid_la-ifdhandler.lo] Error 1
make[2]: Leaving directory '/private/tmp/nix-build-acsccid-1.1.6.drv-0/source/src'
make[1]: *** [Makefile:443: all-recursive] Error 1
make[1]: Leaving directory '/private/tmp/nix-build-acsccid-1.1.6.drv-0/source'
make: *** [Makefile:375: all] Error 2
builder for '/nix/store/xhvjqaqq8smzs1bhdxf0d0lpiqa0l76c-acsccid-1.1.6.drv' failed with exit code 2
error: build of '/nix/store/xhvjqaqq8smzs1bhdxf0d0lpiqa0l76c-acsccid-1.1.6.drv' failed
```
