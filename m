From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xpra: 2.2.5 -> 2.2.6
Date: Fri, 20 Apr 2018 05:57:31 +0000
Message-ID: <39183.c382987039@nixpkgs.nixlore.dev>
In-Reply-To: <39183@nixpkgs.nixlore.dev>
References: <39183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39183#issuecomment-382987039
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39183&attempt_id=4c0bbc15-897d-486e-a1ed-fcadd0b11bd9)

Attempted: xpra

Partial log (click to expand)
```
                 from memoryviewattrs.cpp:580:
/nix/store/savp4vc8d7i9nmb7wcsdx3prakp37vgv-python2.7-numpy-1.14.2/lib/python2.7/site-packages/numpy/core/include/numpy/npy_1_7_deprecated_api.h:15:2: warning: #warning "Using deprecated NumPy API, disable it by " "#defining NPY_NO_DEPRECATED_API NPY_1_7_API_VERSION" [-Wcpp]
 #warning "Using deprecated NumPy API, disable it by " \
  ^~~~~~~
acquired default
acquired Global_A
building of '/nix/store/g9ccyb85m5kxbfb3gy26840d90qxsf9k-python2.7-Cython-0.28.1.drv' timed out after 3600 seconds
cannot build derivation '/nix/store/yvpfa7krv5nb0pikljii5l1wksg8f0k0-python2.7-rencode-git20150810.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/4f71mb09qmzzikifmwrfgc3j1fj8bwjl-xpra-2.2.6.drv': 2 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/4f71mb09qmzzikifmwrfgc3j1fj8bwjl-xpra-2.2.6.drv' failed
```
