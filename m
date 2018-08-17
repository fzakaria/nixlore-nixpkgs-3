From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] asymptote: 2.46 -> 2.47
Date: Fri, 17 Aug 2018 15:49:54 +0000
Message-ID: <45273.c413908155@nixpkgs.nixlore.dev>
In-Reply-To: <45273@nixpkgs.nixlore.dev>
References: <45273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45273#issuecomment-413908155
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45273&attempt_id=70376d8c-6fd0-498d-9f1a-066ffc360f78)

Attempted: asymptote

Partial log (click to expand)
```
make[3]: *** [Makefile:733: test-suite.log] Error 1
make[3]: Leaving directory '/build/gsl-1.16/eigen'
make[2]: *** [Makefile:841: check-TESTS] Error 2
make[2]: Leaving directory '/build/gsl-1.16/eigen'
make[1]: *** [Makefile:912: check-am] Error 2
make[1]: Leaving directory '/build/gsl-1.16/eigen'
make: *** [Makefile:955: check-recursive] Error 1
builder for '/nix/store/f1xrb8vi9zaniv16vnfiypm0qlylsiiw-gsl-1.16.drv' failed with exit code 2
cannot build derivation '/nix/store/p80mn6kcq3pdfbmc6336mi5m8kvppn99-asymptote-2.47.drv': 1 dependencies couldn't be built
error: build of '/nix/store/p80mn6kcq3pdfbmc6336mi5m8kvppn99-asymptote-2.47.drv' failed
```
