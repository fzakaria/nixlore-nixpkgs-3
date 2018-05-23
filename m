From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fplll: 5.2.0 -> 5.2.1, pythonPackages.fpylll: 0.3.0dev -> 0.4.0dev
Date: Wed, 23 May 2018 16:18:29 +0000
Message-ID: <40995.c391408184@nixpkgs.nixlore.dev>
In-Reply-To: <40995@nixpkgs.nixlore.dev>
References: <40995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40995#issuecomment-391408184
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40995&attempt_id=c0b2d690-680a-4da4-ba57-206a10b3e2b3)

Attempted: python2Packages.fpylll, python3Packages.fpylll

Partial log (click to expand)
```
/nix/store/6p0715xklf0qr64ia3jqaav47j31ds2j-python2.7-numpy-1.14.2/lib/python2.7/site-packages/numpy/core/include/numpy/npy_1_7_deprecated_api.h:15:2: warning: #warning "Using deprecated NumPy API, disable it by " "#defining NPY_NO_DEPRECATED_API NPY_1_7_API_VERSION" [-Wcpp]
 #warning "Using deprecated NumPy API, disable it by " \
  ^~~~~~~
building of '/nix/store/xpg1zk3gwmlapnsvlmvw3p3zizs7c3ky-python2.7-Cython-0.28.1.drv' timed out after 3600 seconds
cannot build derivation '/nix/store/i9ixr29088pfvf859bg98b21p173dig5-python2.7-cysignals-1.7.1.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/4h4hpd4n82x7m7jjgamgyljvh8rdjz5m-python2.7-fpylll-0.4.0dev.drv': 2 dependencies couldn't be built
building of '/nix/store/xpci0kq0rbsvj7ag9an298cy2z34skhy-python3.6-Cython-0.28.1.drv' timed out after 3600 seconds
cannot build derivation '/nix/store/qp0q7gwpwbqmblldjki2y8xh2qd4f48n-python3.6-cysignals-1.7.1.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/7vb33x30xj0jkkqpbv3gac4hfcjfqfky-python3.6-fpylll-0.4.0dev.drv': 2 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/4h4hpd4n82x7m7jjgamgyljvh8rdjz5m-python2.7-fpylll-0.4.0dev.drv', '/nix/store/7vb33x30xj0jkkqpbv3gac4hfcjfqfky-python3.6-fpylll-0.4.0dev.drv' failed
```
