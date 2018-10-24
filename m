From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python36Packages.nipy: 0.4.0 -> 0.4.2
Date: Wed, 24 Oct 2018 09:18:24 +0000
Message-ID: <48973.c432580489@nixpkgs.nixlore.dev>
In-Reply-To: <48973@nixpkgs.nixlore.dev>
References: <48973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48973#issuecomment-432580489
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Timed out, unknown build status on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48973&attempt_id=91681d96-2b36-405b-a003-cf256fefae30)

Attempted: python36Packages.nipy

Partial log (click to expand)
```
../numpy/lib/tests/test_format.py::test_large_header <- ../../../../nix/store/wd6nr3a4am08clb3jizca9451dhbkr09-python3.6-numpy-1.15.2/lib/python3.6/site-packages/numpy/lib/tests/test_format.py PASSED [ 52%]
../numpy/lib/tests/test_format.py::test_read_array_header_1_0 <- ../../../../nix/store/wd6nr3a4am08clb3jizca9451dhbkr09-python3.6-numpy-1.15.2/lib/python3.6/site-packages/numpy/lib/tests/test_format.py PASSED [ 52%]
../numpy/lib/tests/test_format.py::test_read_array_header_2_0 <- ../../../../nix/store/wd6nr3a4am08clb3jizca9451dhbkr09-python3.6-numpy-1.15.2/lib/python3.6/site-packages/numpy/lib/tests/test_format.py PASSED [ 52%]
../numpy/lib/tests/test_format.py::test_bad_header <- ../../../../nix/store/wd6nr3a4am08clb3jizca9451dhbkr09-python3.6-numpy-1.15.2/lib/python3.6/site-packages/numpy/lib/tests/test_format.py PASSED [ 52%]
building of '/nix/store/a325qb4rsb6w30pp2l9qzxdasry14zi9-python3.6-numpy-1.15.2.drv' timed out after 1800 seconds
cannot build derivation '/nix/store/mbfywgl1sh5532k7i1g0l59zfsnsjffy-python3.6-matplotlib-2.2.3.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/frq1cpwrrzw6szj10y1xyh01v7la4jbn-python3.6-nibabel-2.3.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/5dm1i908szra6mr8bwwbhrv81isbcjx5-python3.6-scipy-1.1.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/1x99ajkqs8wrsppzg24xn7ys8pqranar-python3.6-nipy-0.4.2.drv': 4 dependencies couldn't be built
error: build of '/nix/store/1x99ajkqs8wrsppzg24xn7ys8pqranar-python3.6-nipy-0.4.2.drv' failed
```
