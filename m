From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] electrum and electron-cash: add support for btchip library
Date: Mon, 21 May 2018 13:06:36 +0000
Message-ID: <40816.c390648357@nixpkgs.nixlore.dev>
In-Reply-To: <40816@nixpkgs.nixlore.dev>
References: <40816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40816#issuecomment-390648357
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40816&attempt_id=36187519-f6b2-4c4b-ace4-7acb4ea391d7)

Attempted: pythonPackages.btchip

Partial log (click to expand)
```
                 from /nix/store/6p0715xklf0qr64ia3jqaav47j31ds2j-python2.7-numpy-1.14.2/lib/python2.7/site-packages/numpy/core/include/numpy/ndarrayobject.h:18,
                 from /nix/store/6p0715xklf0qr64ia3jqaav47j31ds2j-python2.7-numpy-1.14.2/lib/python2.7/site-packages/numpy/core/include/numpy/arrayobject.h:4,
                 from memoryviewattrs.cpp:580:
/nix/store/6p0715xklf0qr64ia3jqaav47j31ds2j-python2.7-numpy-1.14.2/lib/python2.7/site-packages/numpy/core/include/numpy/npy_1_7_deprecated_api.h:15:2: warning: #warning "Using deprecated NumPy API, disable it by " "#defining NPY_NO_DEPRECATED_API NPY_1_7_API_VERSION" [-Wcpp]
 #warning "Using deprecated NumPy API, disable it by " \
  ^~~~~~~
building of '/nix/store/15z1r7l6n9cljw0a0k09sblnx98wq1zq-python2.7-Cython-0.28.1.drv' timed out after 3600 seconds
cannot build derivation '/nix/store/08dn1ysl592ycrqa2pgcd7vz1my0fivs-python2.7-hidapi-0.7.99.post21.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/9c4v9p41b2h1z722347bcrnfabqnzbxv-python2.7-btchip-python-0.1.27.drv': 1 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/9c4v9p41b2h1z722347bcrnfabqnzbxv-python2.7-btchip-python-0.1.27.drv' failed
```
