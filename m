From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pythonPackages.pykdtree: init at 1.3.0
Date: Tue, 05 Jun 2018 19:37:44 +0000
Message-ID: <41355.c394834142@nixpkgs.nixlore.dev>
In-Reply-To: <41355@nixpkgs.nixlore.dev>
References: <41355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41355#issuecomment-394834142
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41355&attempt_id=f487e448-58c6-4b59-996e-6206b8904605)

Attempted: pythonPackages.pykdtree, python3Packages.pykdtree

Partial log (click to expand)
```
/nix/store/jsildbay8mxa92jiq93pm06awh8f7qaw-python3.6-numpy-1.14.3/lib/python3.6/site-packages/numpy/core/include/numpy/npy_1_7_deprecated_api.h:15:2: warning: "Using deprecated NumPy API, disable it by "          "#defining NPY_NO_DEPRECATED_API NPY_1_7_API_VERSION" [-W#warnings]
#warning "Using deprecated NumPy API, disable it by " \
 ^
pykdtree/kdtree.c:529:10: fatal error: 'omp.h' file not found
#include <omp.h>
         ^~~~~~~
1 warning and 1 error generated.
error: command 'clang' failed with exit status 1
builder for '/nix/store/6jv5hklbng0v7dja8bxcn74m77qi4ijx-python3.6-pykdtree-1.3.0.drv' failed with exit code 1
error: build of '/nix/store/6jv5hklbng0v7dja8bxcn74m77qi4ijx-python3.6-pykdtree-1.3.0.drv', '/nix/store/6rpxih7vwvm0gh3n7h4r5snxz0535mg1-python2.7-pykdtree-1.3.0.drv' failed
```
