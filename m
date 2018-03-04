From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] init bulletml and rrootage
Date: Sun, 04 Mar 2018 20:30:12 +0000
Message-ID: <35482.c370261275@nixpkgs.nixlore.dev>
In-Reply-To: <35482@nixpkgs.nixlore.dev>
References: <35482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35482#issuecomment-370261275
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35482&attempt_id=f55c9698-bd95-4d7e-aab5-665b624b30b0)

Partial log (click to expand)
```
make[1]: Entering directory '/private/tmp/nix-build-bulletml-0.0.6.drv-0/bulletml/src/tinyxml'
g++ -c -Wall -Wno-unknown-pragmas -Wno-format -O2   tinyxml.cpp -o tinyxml.o
/nix/store/pkjmwq7sqrvjg7cjiph6hq0khsmfl6p8-bash-4.4-p12/bin/bash: g++: command not found
make[1]: *** [Makefile:109: tinyxml.o] Error 127
make[1]: Leaving directory '/private/tmp/nix-build-bulletml-0.0.6.drv-0/bulletml/src/tinyxml'
make: *** [Makefile:33: tinyxml/tinyxml.o] Error 2
make: Leaving directory '/private/tmp/nix-build-bulletml-0.0.6.drv-0/bulletml/src'
builder for '/nix/store/w7p1018kvp5rchnvx70msk0zamkdq441-bulletml-0.0.6.drv' failed with exit code 2
cannot build derivation '/nix/store/va4kvckq9zff6pvxm1q1ar93awv9xxqp-rrootage-0.23a.drv': 1 dependencies couldn't be built
error: build of '/nix/store/va4kvckq9zff6pvxm1q1ar93awv9xxqp-rrootage-0.23a.drv', '/nix/store/w7p1018kvp5rchnvx70msk0zamkdq441-bulletml-0.0.6.drv' failed
```
