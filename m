From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] thepeg: 2.1.1 -> 2.1.2
Date: Wed, 28 Feb 2018 19:17:20 +0000
Message-ID: <36054.c369351016@nixpkgs.nixlore.dev>
In-Reply-To: <36054@nixpkgs.nixlore.dev>
References: <36054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36054#issuecomment-369351016
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36054&attempt_id=b84446f3-a47f-421b-a9d1-5f8ac3505f4f)

Partial log (click to expand)
```
make[3]: Leaving directory '/build/gsl-2.4/linalg'
make[2]: *** [Makefile:859: check-TESTS] Error 2
make[2]: Leaving directory '/build/gsl-2.4/linalg'
make[1]: *** [Makefile:930: check-am] Error 2
make[1]: Leaving directory '/build/gsl-2.4/linalg'
make: *** [Makefile:961: check-recursive] Error 1
builder for '/nix/store/vphhsb14n5nq6kbyihcz8xf93y0sgnzz-gsl-2.4.drv' failed with exit code 2
cannot build derivation '/nix/store/0r1jgdw0sli4ngnbvv6lkwczmlwqlk8p-rivet-2.6.0.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/70zpzl4ysiwrqylad683qmrbxcm7n0zm-thepeg-2.1.2.drv': 2 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/70zpzl4ysiwrqylad683qmrbxcm7n0zm-thepeg-2.1.2.drv' failed
```
