From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.cysignals: 1.6.9 -> 1.7.1
Date: Fri, 27 Apr 2018 17:57:56 +0000
Message-ID: <39614.c385047359@nixpkgs.nixlore.dev>
In-Reply-To: <39614@nixpkgs.nixlore.dev>
References: <39614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39614#issuecomment-385047359
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39614&attempt_id=0a5caf4b-ddd4-4cf9-ae32-8be30195f4ea)

Attempted: python2.pkgs.cysignals, python3.pkgs.cysignals

Partial log (click to expand)
```
/nix/store/savp4vc8d7i9nmb7wcsdx3prakp37vgv-python2.7-numpy-1.14.2/lib/python2.7/site-packages/numpy/core/include/numpy/npy_1_7_deprecated_api.h:15:2: warning: #warning "Using deprecated NumPy API, disable it by " "#defining NPY_NO_DEPRECATED_API NPY_1_7_API_VERSION" [-Wcpp]
 #warning "Using deprecated NumPy API, disable it by " \
  ^~~~~~~
acquired default
acquired Global_A
building of '/nix/store/g9ccyb85m5kxbfb3gy26840d90qxsf9k-python2.7-Cython-0.28.1.drv' timed out after 3600 seconds
building of '/nix/store/l60jan1mgs2yd0lnkmsprzjapx4rynv9-python3.6-Cython-0.28.1.drv' timed out after 3600 seconds
cannot build derivation '/nix/store/f2kg4k3168r7f9i6q7vz90vxqkq3g2yd-python2.7-cysignals-1.7.1.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/gjip6g1q3q32lp0r9r23dn924wgh67f3-python3.6-cysignals-1.7.1.drv': 1 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/f2kg4k3168r7f9i6q7vz90vxqkq3g2yd-python2.7-cysignals-1.7.1.drv', '/nix/store/gjip6g1q3q32lp0r9r23dn924wgh67f3-python3.6-cysignals-1.7.1.drv' failed
```
