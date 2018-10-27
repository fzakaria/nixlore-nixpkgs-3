From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sage: fix attrname, add sagemath alias (18.09)
Date: Sat, 27 Oct 2018 13:07:49 +0000
Message-ID: <49249.c433618794@nixpkgs.nixlore.dev>
In-Reply-To: <49249@nixpkgs.nixlore.dev>
References: <49249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49249#issuecomment-433618794
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49249&attempt_id=a6901c0e-268b-4193-9f2b-8c89f869b767)

Attempted: sage

Partial log (click to expand)
```
make[1]: *** [Makefile.common:165: test-all-basics] Error 1
make[1]: Leaving directory '/build/R-3.4.4/tests'
make: *** [Makefile:239: check] Error 2
builder for '/nix/store/jfaspyjvp7r399myxg41rxnafk8pnkwx-R-3.4.4.drv' failed with exit code 2
cannot build derivation '/nix/store/vzlqvqbkjr4gdi0h904dk3bkkhww71ij-R-3.4.4-wrapper.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/qn6ba5d0x1cadnjxirbzn4ksh0ij5xg0-sage-env.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/yx4xa76kaigpg9xmnzry20b3ii3a48fx-sage-with-env-8.3.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/xbbvnnbrrx7vc0zqgaiasclncwg0b9ii-sage-tests-8.3.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/12h7bk9kz7c46a7ganfaqij0hywbipbz-sage-8.3.drv': 1 dependencies couldn't be built
error: build of '/nix/store/12h7bk9kz7c46a7ganfaqij0hywbipbz-sage-8.3.drv' failed
```
