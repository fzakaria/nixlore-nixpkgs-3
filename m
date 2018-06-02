From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pythonPackages.pykdtree: init at 1.3.0
Date: Sat, 02 Jun 2018 10:51:13 +0000
Message-ID: <41355.c394078022@nixpkgs.nixlore.dev>
In-Reply-To: <41355@nixpkgs.nixlore.dev>
References: <41355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41355#issuecomment-394078022
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41355&attempt_id=241a1876-599f-4cdc-862e-493e08e1b5f5)

Attempted: pythonPackages.pykdtree, python3Packages.pykdtree

Partial log (click to expand)
```
pykdtree/kdtree.c:529:10: fatal error: 'omp.h' file not found
#include <omp.h>
         ^~~~~~~
1 warning and 1 error generated.
1 warning and 1 error generated.
error: command 'clang' failed with exit status 1
error: command 'clang' failed with exit status 1
builder for '/nix/store/q8ddc3mb723lhfhcrymk2m3pxascziif-python2.7-pykdtree-1.3.0.drv' failed with exit code 1
builder for '/nix/store/hyifzfa4q7jrb2881mgsab4ad34592q4-python3.6-pykdtree-1.3.0.drv' failed with exit code 1
error: build of '/nix/store/hyifzfa4q7jrb2881mgsab4ad34592q4-python3.6-pykdtree-1.3.0.drv', '/nix/store/q8ddc3mb723lhfhcrymk2m3pxascziif-python2.7-pykdtree-1.3.0.drv' failed
```
