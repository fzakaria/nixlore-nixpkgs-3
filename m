From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stubby: init at 0.2.2
Date: Fri, 02 Mar 2018 16:21:59 +0000
Message-ID: <36225.c369971096@nixpkgs.nixlore.dev>
In-Reply-To: <36225@nixpkgs.nixlore.dev>
References: <36225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36225#issuecomment-369971096
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36225&attempt_id=d6fa066d-4043-4115-99a0-6cb157ece13d)

Partial log (click to expand)
```
#include <Security/Authorization.h>
         ^~~~~~~~~~~~~~~~~~~~~~~~~~
1 error generated.
make[2]: *** [Makefile:388: stubby-ui-helper.o] Error 1
make[2]: Leaving directory '/private/tmp/nix-build-stubby-0.2.2.drv-0/source/macos'
make[1]: *** [Makefile:495: all-recursive] Error 1
make[1]: Leaving directory '/private/tmp/nix-build-stubby-0.2.2.drv-0/source'
make: *** [Makefile:351: all] Error 2
builder for '/nix/store/qqsx466ckbgxag8prz9jy69r2nmpaq1z-stubby-0.2.2.drv' failed with exit code 2
error: build of '/nix/store/qqsx466ckbgxag8prz9jy69r2nmpaq1z-stubby-0.2.2.drv' failed
```
