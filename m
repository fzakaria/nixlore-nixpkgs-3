From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.h5py: 2.7.1 -> 2.8.0
Date: Thu, 07 Jun 2018 12:47:50 +0000
Message-ID: <41581.c395407823@nixpkgs.nixlore.dev>
In-Reply-To: <41581@nixpkgs.nixlore.dev>
References: <41581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41581#issuecomment-395407823
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41581&attempt_id=2c1117ed-e6a1-47c7-af05-95834f009245)

Attempted: pythonPackages.h5py, python3Packages.h5py

Partial log (click to expand)
```
                 from /nix/store/mw19w3iwk7dnww2m5qfnhzcm227nzbba-python2.7-numpy-1.14.3/lib/python2.7/site-packages/numpy/core/include/numpy/arrayobject.h:4,
                 from extension_type_memoryview.cpp:580:
/nix/store/mw19w3iwk7dnww2m5qfnhzcm227nzbba-python2.7-numpy-1.14.3/lib/python2.7/site-packages/numpy/core/include/numpy/npy_1_7_deprecated_api.h:15:2: warning: #warning "Using deprecated NumPy API, disable it by " "#defining NPY_NO_DEPRECATED_API NPY_1_7_API_VERSION" [-Wcpp]
 #warning "Using deprecated NumPy API, disable it by " \
  ^~~~~~~
building of '/nix/store/29h5im265mc174afsf4qza8iqzv0svq0-python2.7-Cython-0.28.2.drv' timed out after 3600 seconds
cannot build derivation '/nix/store/cazda0cldk3bndp7gvylh059v9qazrqy-python2.7-h5py-2.8.0.drv': 1 dependencies couldn't be built
building of '/nix/store/zh4vgh550i8iypbhi305wavx1xdkcrv2-python3.6-Cython-0.28.2.drv' timed out after 3600 seconds
cannot build derivation '/nix/store/2d8q1xfkixzxqkizz0zpwm7xxbrwqw52-python3.6-h5py-2.8.0.drv': 1 dependencies couldn't be built
error: build of '/nix/store/2d8q1xfkixzxqkizz0zpwm7xxbrwqw52-python3.6-h5py-2.8.0.drv', '/nix/store/cazda0cldk3bndp7gvylh059v9qazrqy-python2.7-h5py-2.8.0.drv' failed
```
