From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] slurm: 17.11.5 -> 17.11.7, pyslurm: 20180427 -> 20180604
Date: Sun, 24 Jun 2018 21:53:52 +0000
Message-ID: <42536.c399790434@nixpkgs.nixlore.dev>
In-Reply-To: <42536@nixpkgs.nixlore.dev>
References: <42536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42536#issuecomment-399790434
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42536&attempt_id=ea0c47fb-0949-4a74-89c8-70daec833f77)

Attempted: slurm, pythonPackages.pyslurm

Partial log (click to expand)
```
In file included from /nix/store/cxp5iq3352qr87353d134yiaccfq7a35-python2.7-numpy-1.14.5/lib/python2.7/site-packages/numpy/core/include/numpy/ndarraytypes.h:1816:0,
                 from /nix/store/cxp5iq3352qr87353d134yiaccfq7a35-python2.7-numpy-1.14.5/lib/python2.7/site-packages/numpy/core/include/numpy/ndarrayobject.h:18,
                 from /nix/store/cxp5iq3352qr87353d134yiaccfq7a35-python2.7-numpy-1.14.5/lib/python2.7/site-packages/numpy/core/include/numpy/arrayobject.h:4,
                 from memoryviewattrs.cpp:581:
/nix/store/cxp5iq3352qr87353d134yiaccfq7a35-python2.7-numpy-1.14.5/lib/python2.7/site-packages/numpy/core/include/numpy/npy_1_7_deprecated_api.h:15:2: warning: #warning "Using deprecated NumPy API, disable it by " "#defining NPY_NO_DEPRECATED_API NPY_1_7_API_VERSION" [-Wcpp]
 #warning "Using deprecated NumPy API, disable it by " \
  ^~~~~~~
building of '/nix/store/q33v4a671f67g92k5dd8yfc721a9mxxc-python2.7-Cython-0.28.3.drv' timed out after 3600 seconds
cannot build derivation '/nix/store/7qci1ja5livz2ddzv9026byb97p1gkr3-python2.7-pyslurm-20180604.drv': 1 dependencies couldn't be built
error: build of '/nix/store/7qci1ja5livz2ddzv9026byb97p1gkr3-python2.7-pyslurm-20180604.drv' failed
```
