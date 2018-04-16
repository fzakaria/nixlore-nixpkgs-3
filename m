From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] borgbackup: add blake2 library to build inputs
Date: Mon, 16 Apr 2018 07:33:33 +0000
Message-ID: <38977.c381506306@nixpkgs.nixlore.dev>
In-Reply-To: <38977@nixpkgs.nixlore.dev>
References: <38977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38977#issuecomment-381506306
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38977&attempt_id=64fae664-b715-4330-8058-07420e0b54b1)

Attempted: borgbackup

Partial log (click to expand)
```
                 from /nix/store/i8py6fv0irvkl3s3kndqpw8szl1rzcic-python3.6-numpy-1.14.2/lib/python3.6/site-packages/numpy/core/include/numpy/arrayobject.h:4,
                 from memoryviewattrs.cpp:580:
/nix/store/i8py6fv0irvkl3s3kndqpw8szl1rzcic-python3.6-numpy-1.14.2/lib/python3.6/site-packages/numpy/core/include/numpy/npy_1_7_deprecated_api.h:15:2: warning: #warning "Using deprecated NumPy API, disable it by " "#defining NPY_NO_DEPRECATED_API NPY_1_7_API_VERSION" [-Wcpp]
 #warning "Using deprecated NumPy API, disable it by " \
  ^~~~~~~
acquired default
acquired Global_A
building of '/nix/store/l60jan1mgs2yd0lnkmsprzjapx4rynv9-python3.6-Cython-0.28.1.drv' timed out after 3600 seconds
cannot build derivation '/nix/store/0qkg6akvym1mpvfhg6zisn03dm3havin-borgbackup-1.1.5.drv': 2 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/0qkg6akvym1mpvfhg6zisn03dm3havin-borgbackup-1.1.5.drv' failed
```
