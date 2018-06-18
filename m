From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] c-blosc: 1.11.3 -> 1.14.3
Date: Mon, 18 Jun 2018 21:40:51 +0000
Message-ID: <42036.c398204756@nixpkgs.nixlore.dev>
In-Reply-To: <42036@nixpkgs.nixlore.dev>
References: <42036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42036#issuecomment-398204756
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42036&attempt_id=e17b4934-d4a0-4460-b371-49ae3cb60662)

Attempted: python27Packages.tables, python36Packages.tables

The following builds were skipped because they don't evaluate on x86_64-darwin: openvdb

Partial log (click to expand)
```
/nix/store/3kavlsz7ipwcay3hklf50578mgnfc55y-python2.7-numpy-1.14.3/lib/python2.7/site-packages/numpy/core/include/numpy/npy_1_7_deprecated_api.h:15:2: warning: "Using deprecated NumPy API, disable it by "          "#defining NPY_NO_DEPRECATED_API NPY_1_7_API_VERSION" [-W#warnings]
#warning "Using deprecated NumPy API, disable it by " \
 ^
1 warning generated.
building of '/nix/store/k56z4laliqk5af37vmc89qlz61c290z2-python2.7-Cython-0.28.3.drv' timed out after 1800 seconds
clang-5.0: warning: argument unused during compilation: '-fno-strict-overflow' [-Wunused-command-line-argument]
building of '/nix/store/hmbdgrcp2l8j9rakbvbv1xbb3gcqw1ik-python3.6-Cython-0.28.3.drv' timed out after 1800 seconds
cannot build derivation '/nix/store/gjixi6k195sdzwq6ii4hylf8awy76q6b-python2.7-tables-3.4.3.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/s17v0q99zhrg8bz2b7nqga7jx13iv9aq-python3.6-tables-3.4.3.drv': 1 dependencies couldn't be built
error: build of '/nix/store/gjixi6k195sdzwq6ii4hylf8awy76q6b-python2.7-tables-3.4.3.drv', '/nix/store/s17v0q99zhrg8bz2b7nqga7jx13iv9aq-python3.6-tables-3.4.3.drv' failed
```
