From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] php: 7.2.8 -> 7.2.9
Date: Thu, 16 Aug 2018 22:01:55 +0000
Message-ID: <45159.c413698049@nixpkgs.nixlore.dev>
In-Reply-To: <45159@nixpkgs.nixlore.dev>
References: <45159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45159#issuecomment-413698049
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45159&attempt_id=5d774abd-0ed7-45d0-be0a-9afc7d076cf7)

Attempted: php

Partial log (click to expand)
```
/private/tmp/nix-build-php-7.2.9.drv-0/php-7.2.9/main/php_config.h:2619:24: note: expanded from macro 'zend_finite'
#define zend_finite(a) finite(a)
                       ^
/nix/store/ab07pdqrpdw3vadwbzazvb4pwdkgafqb-libc++-5.0.2/include/c++/v1/math.h:439:1: note: 'isfinite' declared here
isfinite(_A1 __lcpp_x) _NOEXCEPT
^
2 errors generated.
make: *** [Makefile:1177: ext/intl/intl_convertcpp.lo] Error 1
builder for '/nix/store/xxcrz3kwg51ik4y903kxdg3a6z0726m0-php-7.2.9.drv' failed with exit code 2
error: build of '/nix/store/xxcrz3kwg51ik4y903kxdg3a6z0726m0-php-7.2.9.drv' failed
```
