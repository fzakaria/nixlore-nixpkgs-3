From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] arrow-cpp: init at 0.8.0
Date: Wed, 21 Mar 2018 00:14:43 +0000
Message-ID: <37196.c374800371@nixpkgs.nixlore.dev>
In-Reply-To: <37196@nixpkgs.nixlore.dev>
References: <37196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37196#issuecomment-374800371
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37196&attempt_id=46880323-5132-4db9-9b3d-173878531131)

Attempted: python2Packages.pyarrow

Partial log (click to expand)
```
/nix/store/1kh0j9dww7wl7d7rj8qkqv2qxn77wp1s-python2.7-numpy-1.14.1/lib/python2.7/site-packages/numpy/core/include/numpy/npy_1_7_deprecated_api.h:15:2: warning: #warning "Using deprecated NumPy API, disable it by " "#defining NPY_NO_DEPRECATED_API NPY_1_7_API_VERSION" [-Wcpp]
 #warning "Using deprecated NumPy API, disable it by " \
  ^~~~~~~
In file included from pandas/_libs/tslibs/strptime.c:529:0:
/nix/store/7phlwa2vs0vlxr2w9gvyr3bhl2a032ii-python-2.7.14/include/python2.7/datetime.h:188:25: warning: ‘PyDateTimeAPI’ defined but not used [-Wunused-variable]
 static PyDateTime_CAPI *PyDateTimeAPI = NULL;
                         ^~~~~~~~~~~~~
building of '/nix/store/rc8nf3sl2vr780kdalllkgfkcsgbn8a9-python2.7-pandas-0.22.0.drv' timed out after 3600 seconds
cannot build derivation '/nix/store/xigk7195llxd78k7y9fp1d833j5672mq-python2.7-pyarrow-0.8.0.drv': 1 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/xigk7195llxd78k7y9fp1d833j5672mq-python2.7-pyarrow-0.8.0.drv' failed
```
