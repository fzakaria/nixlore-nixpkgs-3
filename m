From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.fpylll: init at 0.3.0dev
Date: Sat, 14 Apr 2018 08:33:06 +0000
Message-ID: <38790.c381313513@nixpkgs.nixlore.dev>
In-Reply-To: <38790@nixpkgs.nixlore.dev>
References: <38790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38790#issuecomment-381313513
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38790&attempt_id=7b415674-8b09-4b5c-87c7-fdd7019dc19b)

Attempted: python3.pkgs.fpylll

The following builds were skipped because they don't evaluate on aarch64-linux: python2.pkgs.fpyll

Partial log (click to expand)
```
                 from memoryviewattrs.cpp:580:
/nix/store/i8py6fv0irvkl3s3kndqpw8szl1rzcic-python3.6-numpy-1.14.2/lib/python3.6/site-packages/numpy/core/include/numpy/npy_1_7_deprecated_api.h:15:2: warning: #warning "Using deprecated NumPy API, disable it by " "#defining NPY_NO_DEPRECATED_API NPY_1_7_API_VERSION" [-Wcpp]
 #warning "Using deprecated NumPy API, disable it by " \
  ^~~~~~~
acquired default
acquired Global_A
building of '/nix/store/l60jan1mgs2yd0lnkmsprzjapx4rynv9-python3.6-Cython-0.28.1.drv' timed out after 3600 seconds
cannot build derivation '/nix/store/bc3rqbznfssmzrpc90wgm6aygjqpb60v-python3.6-cysignals-1.6.9.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/nmrkn3c8lb7yvvkd4a42g90grba3qyrg-python3.6-fpylll-0.3.0dev.drv': 2 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/nmrkn3c8lb7yvvkd4a42g90grba3qyrg-python3.6-fpylll-0.3.0dev.drv' failed
```
