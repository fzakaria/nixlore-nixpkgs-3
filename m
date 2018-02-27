From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hugin: 2017.0.0 -> 2018.0.0
Date: Tue, 27 Feb 2018 03:41:46 +0000
Message-ID: <35728.c368737369@nixpkgs.nixlore.dev>
In-Reply-To: <35728@nixpkgs.nixlore.dev>
References: <35728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35728#issuecomment-368737369
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35728&attempt_id=2c3dfd52-4709-4d9d-b433-5d0c8fba2934)

Partial log (click to expand)
```
make[3]: Leaving directory '/build/gsl-2.4/linalg'
make[2]: *** [Makefile:859: check-TESTS] Error 2
make[2]: Leaving directory '/build/gsl-2.4/linalg'
make[1]: *** [Makefile:930: check-am] Error 2
make[1]: Leaving directory '/build/gsl-2.4/linalg'
make: *** [Makefile:961: check-recursive] Error 1
builder for '/nix/store/vphhsb14n5nq6kbyihcz8xf93y0sgnzz-gsl-2.4.drv' failed with exit code 2
cannot build derivation '/nix/store/rmksn6ihwypixyz5jwrg6k0p359n3fa8-enblend-enfuse-4.2.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/960m6v122r5r19z2ysclxccl49yxmb09-hugin-2018.0.0.drv': 2 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/960m6v122r5r19z2ysclxccl49yxmb09-hugin-2018.0.0.drv' failed
```
