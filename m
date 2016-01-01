From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wkhtmltopdf build failed on darwin
Date: Fri, 01 Jan 2016 00:03:26 +0000
Message-ID: <11861.c168263604@nixpkgs.nixlore.dev>
In-Reply-To: <11861@nixpkgs.nixlore.dev>
References: <11861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11861#issuecomment-168263604
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

previous problems fixed. next:
```
#include <ApplicationServices/ApplicationServices.h>
         ^
1 error generated.
Makefile:315: recipe for target 'pbuilder_pbx.o' failed
make: *** [pbuilder_pbx.o] Error 1
builder for ‘/nix/store/6br54284zm1bzqf8qmv16hk15d50vky6-qt-mod-4.8.6.drv’ failed with exit code 2
cannot build derivation ‘/nix/store/8b1divscwa6gf76l0inl4mddcjv56m49-wkhtmltopdf-0.12.2.4.drv’: 1 dependencies couldn't be built
error: build of ‘/nix/store/8b1divscwa6gf76l0inl4mddcjv56m49-wkhtmltopdf-0.12.2.4.drv’ failed
```
