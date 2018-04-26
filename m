From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.hdbscan: init at 0.8.12
Date: Thu, 26 Apr 2018 07:10:20 +0000
Message-ID: <37762.c384536594@nixpkgs.nixlore.dev>
In-Reply-To: <37762@nixpkgs.nixlore.dev>
References: <37762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37762#issuecomment-384536594
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37762&attempt_id=718c18cc-544f-42e1-ad35-74787f911393)

Attempted: python2.pkgs.hdbscan, python3.pkgs.hdbscan

Partial log (click to expand)
```
                 from /nix/store/savp4vc8d7i9nmb7wcsdx3prakp37vgv-python2.7-numpy-1.14.2/lib/python2.7/site-packages/numpy/core/include/numpy/arrayobject.h:4,
                 from extension_type_memoryview.cpp:580:
/nix/store/savp4vc8d7i9nmb7wcsdx3prakp37vgv-python2.7-numpy-1.14.2/lib/python2.7/site-packages/numpy/core/include/numpy/npy_1_7_deprecated_api.h:15:2: warning: #warning "Using deprecated NumPy API, disable it by " "#defining NPY_NO_DEPRECATED_API NPY_1_7_API_VERSION" [-Wcpp]
 #warning "Using deprecated NumPy API, disable it by " \
  ^~~~~~~
building of '/nix/store/g9ccyb85m5kxbfb3gy26840d90qxsf9k-python2.7-Cython-0.28.1.drv' timed out after 3600 seconds
building of '/nix/store/l60jan1mgs2yd0lnkmsprzjapx4rynv9-python3.6-Cython-0.28.1.drv' timed out after 3600 seconds
cannot build derivation '/nix/store/zn3mx7hvjjslbw2jzz4nw2pr708dzq89-python2.7-hdbscan-0.8.12.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/qf2g8l733swq4bm3yjmzz9aml0b2gl5c-python3.6-hdbscan-0.8.12.drv': 2 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/qf2g8l733swq4bm3yjmzz9aml0b2gl5c-python3.6-hdbscan-0.8.12.drv', '/nix/store/zn3mx7hvjjslbw2jzz4nw2pr708dzq89-python2.7-hdbscan-0.8.12.drv' failed
```
