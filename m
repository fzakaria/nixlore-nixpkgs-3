From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] init bulletml and rrootage
Date: Tue, 08 May 2018 07:46:10 +0000
Message-ID: <35482.c387315181@nixpkgs.nixlore.dev>
In-Reply-To: <35482@nixpkgs.nixlore.dev>
References: <35482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35482#issuecomment-387315181
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35482&attempt_id=68c09e83-c1f2-435d-b8f1-47f21c6a9d61)

Attempted: bulletml, rrootage

Partial log (click to expand)
```
In file included from ./formula-variables.h:5:
./bulletmlrunner.h:14:10: fatal error: 'tr1/memory' file not found
#include <tr1/memory>
         ^~~~~~~~~~~~
1 error generated.
make: *** [Makefile:43: calc.o] Error 1
make: Leaving directory '/private/tmp/nix-build-bulletml-0.0.6.drv-0/bulletml/src'
builder for '/nix/store/pg5fblnbc72nppcf6b00mjywmbd3m5d9-bulletml-0.0.6.drv' failed with exit code 2
cannot build derivation '/nix/store/7j2rrbpl2f4343j4d34fxqhy6fnmxp0b-rrootage-0.23a.drv': 1 dependencies couldn't be built
error: build of '/nix/store/7j2rrbpl2f4343j4d34fxqhy6fnmxp0b-rrootage-0.23a.drv', '/nix/store/pg5fblnbc72nppcf6b00mjywmbd3m5d9-bulletml-0.0.6.drv' failed
```
