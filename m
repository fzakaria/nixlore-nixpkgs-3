From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python36Packages.cython: Disable tests on aarch64
Date: Mon, 04 Jun 2018 18:21:58 +0000
Message-ID: <41453.c394450877@nixpkgs.nixlore.dev>
In-Reply-To: <41453@nixpkgs.nixlore.dev>
References: <41453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41453#issuecomment-394450877
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41453&attempt_id=d10465b6-fae6-49a7-8d4f-aef87850095d)

Attempted: python36Packages.cython

Partial log (click to expand)
```
                 from /nix/store/sh7z6vib9kxhsj5rjydcd0hqs9acs5y0-python3.6-numpy-1.14.3/lib/python3.6/site-packages/numpy/core/include/numpy/ndarrayobject.h:18,
                 from /nix/store/sh7z6vib9kxhsj5rjydcd0hqs9acs5y0-python3.6-numpy-1.14.3/lib/python3.6/site-packages/numpy/core/include/numpy/arrayobject.h:4,
                 from memoryviewattrs.cpp:580:
/nix/store/sh7z6vib9kxhsj5rjydcd0hqs9acs5y0-python3.6-numpy-1.14.3/lib/python3.6/site-packages/numpy/core/include/numpy/npy_1_7_deprecated_api.h:15:2: warning: #warning "Using deprecated NumPy API, disable it by " "#defining NPY_NO_DEPRECATED_API NPY_1_7_API_VERSION" [-Wcpp]
 #warning "Using deprecated NumPy API, disable it by " \
  ^~~~~~~
acquired default
acquired Global_A
building of '/nix/store/7g7hv0caz1wr66ca0r4yj2v867mnghd6-python3.6-Cython-0.28.2.drv' timed out after 3600 seconds
error: build of '/nix/store/7g7hv0caz1wr66ca0r4yj2v867mnghd6-python3.6-Cython-0.28.2.drv' failed
```
