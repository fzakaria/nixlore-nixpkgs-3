From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tachyon: Add support for jpeg, png, more platforms
Date: Mon, 09 Apr 2018 13:46:21 +0000
Message-ID: <38119.c379757550@nixpkgs.nixlore.dev>
In-Reply-To: <38119@nixpkgs.nixlore.dev>
References: <38119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38119#issuecomment-379757550
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38119&attempt_id=c096b831-b51c-47c0-822b-2eba36130219)

Attempted: tachyon

Partial log (click to expand)
```
#include <Carbon/Carbon.h>  /**< Carbon APIs for Multiprocessing */
         ^~~~~~~~~~~~~~~~~
1 error generated.
make[2]: *** [Makefile:278: ../compile/macosx-thr/libtachyon/threads.o] Error 1
make[2]: Leaving directory '/private/tmp/nix-build-tachyon-0.99b2.drv-0/tachyon/unix'
make[1]: *** [Makefile:84: all] Error 2
make[1]: Leaving directory '/private/tmp/nix-build-tachyon-0.99b2.drv-0/tachyon/unix'
make: *** [Make-arch:933: macosx-thr] Error 2
builder for '/nix/store/fipzjraknjwz8zan45mzxrk9v5mf1fbr-tachyon-0.99b2.drv' failed with exit code 2
[31;1merror:[0m build of '/nix/store/fipzjraknjwz8zan45mzxrk9v5mf1fbr-tachyon-0.99b2.drv' failed
```
