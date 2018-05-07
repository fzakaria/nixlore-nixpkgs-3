From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] init bulletml and rrootage
Date: Mon, 07 May 2018 11:11:38 +0000
Message-ID: <35482.c387033194@nixpkgs.nixlore.dev>
In-Reply-To: <35482@nixpkgs.nixlore.dev>
References: <35482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35482#issuecomment-387033194
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35482&attempt_id=78c7e6f0-3578-4c62-9d98-c3e7f250a678)

Attempted: bulletml, rrootage

Partial log (click to expand)
```
make[1]: Entering directory '/private/tmp/nix-build-bulletml-0.0.6.drv-0/bulletml/src/tinyxml'
g++ -c -Wall -Wno-unknown-pragmas -Wno-format -O2   tinyxml.cpp -o tinyxml.o
/nix/store/r8bx3qf1bpncb14i9gzma4vr089pc3pv-bash-4.4-p19/bin/bash: g++: command not found
make[1]: *** [Makefile:109: tinyxml.o] Error 127
make[1]: Leaving directory '/private/tmp/nix-build-bulletml-0.0.6.drv-0/bulletml/src/tinyxml'
make: *** [Makefile:33: tinyxml/tinyxml.o] Error 2
make: Leaving directory '/private/tmp/nix-build-bulletml-0.0.6.drv-0/bulletml/src'
builder for '/nix/store/801aqgampdr1zs3hszq8n0qgbbp4v85k-bulletml-0.0.6.drv' failed with exit code 2
cannot build derivation '/nix/store/80jhnmglywlad132gb0jq3aa7cd3dp61-rrootage-0.23a.drv': 1 dependencies couldn't be built
error: build of '/nix/store/801aqgampdr1zs3hszq8n0qgbbp4v85k-bulletml-0.0.6.drv', '/nix/store/80jhnmglywlad132gb0jq3aa7cd3dp61-rrootage-0.23a.drv' failed
```
