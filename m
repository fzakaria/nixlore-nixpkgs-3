From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] phpPackages.composer: 1.6.5 -> 1.7.2
Date: Fri, 07 Sep 2018 16:01:59 +0000
Message-ID: <46203.c419486368@nixpkgs.nixlore.dev>
In-Reply-To: <46203@nixpkgs.nixlore.dev>
References: <46203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46203#issuecomment-419486368
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46203&attempt_id=85b016c7-74ca-45f5-a055-08e914ce8834)

Attempted: php71Packages.composer, php72Packages.composer

Partial log (click to expand)
```
#define zend_finite(a) finite(a)
                       ^
/nix/store/qjmqrzk8nhn5maa093fhl3finczz72lw-libc++-5.0.2/include/c++/v1/math.h:439:1: note: 'isfinite' declared here
isfinite(_A1 __lcpp_x) _NOEXCEPT
^
2 errors generated.
make: *** [Makefile:1169: ext/intl/intl_convertcpp.lo] Error 1
builder for '/nix/store/2nzv7j1v1jn5q3l0z1w86m47rfq16gzg-php-7.1.21.drv' failed with exit code 2
cannot build derivation '/nix/store/by9xwwbapn37d5qn94v1dip5hlc061cd-composer-1.7.2.drv': 1 dependencies couldn't be built
error: build of '/nix/store/by9xwwbapn37d5qn94v1dip5hlc061cd-composer-1.7.2.drv' failed
```
