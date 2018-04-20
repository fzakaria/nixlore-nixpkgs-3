From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] renpy: 6.99.14.2 -> 6.99.14.3
Date: Fri, 20 Apr 2018 07:32:28 +0000
Message-ID: <39191.c383008677@nixpkgs.nixlore.dev>
In-Reply-To: <39191@nixpkgs.nixlore.dev>
References: <39191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39191#issuecomment-383008677
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39191&attempt_id=3fc726da-64f8-42f4-8593-59e5cb6c50db)

Attempted: renpy

Partial log (click to expand)
```
                 from memoryviewattrs.c:566:
/nix/store/savp4vc8d7i9nmb7wcsdx3pr
==============================
akp37vgv-python2.7-numpy-1.14.2/lib/python2.7/site-packages/numpy/core/include/numpy/npy_1_7_deprecated_api.h:15:2: warning: #warning "Using deprecated NumPy API, disable it by " "#defining NPY_NO_DEPRECATED_API NPY_1_7_API_VERSION" [-Wcpp]
 #warning "Using deprecated NumPy API, disable it by " \
  ^~~~~~~
building of '/nix/store/g9ccyb85m5kxbfb3gy26840d90qxsf9k-python2.7-Cython-0.28.1.drv' timed out after 3600 seconds
cannot build derivation '/nix/store/2rdh19g8gshjmaapmapqzi9fvv3dx2w5-python2.7-pygame_sdl2-2.1.0-6.99.14.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/09zsvaqi8snfjsfw9h4g1vbdgnam1ffx-renpy-6.99.14.3.drv': 2 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/09zsvaqi8snfjsfw9h4g1vbdgnam1ffx-renpy-6.99.14.3.drv' failed
```
