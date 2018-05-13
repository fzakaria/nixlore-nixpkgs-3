From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sasview: fix build
Date: Sun, 13 May 2018 15:26:13 +0000
Message-ID: <40433.c388634967@nixpkgs.nixlore.dev>
In-Reply-To: <40433@nixpkgs.nixlore.dev>
References: <40433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40433#issuecomment-388634967
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40433&attempt_id=f9a7a8dd-9308-48f0-b983-1b298d9f6a2c)

Attempted: sasview

Partial log (click to expand)
```
                 from memoryviewattrs.cpp:580:
/nix/store/9ib9731m2av0dxpnj36gdwr48c6qmzvd-python2.7-numpy-1.14.2/lib/python2.7/site-packages/numpy/core/include/numpy/npy_1_7_deprecated_api.h:15:2: warning: #warning "Using deprecated NumPy API, disable it by " "#defining NPY_NO_DEPRECATED_API NPY_1_7_API_VERSION" [-Wcpp]
 #warning "Using deprecated NumPy API, disable it by " \
  ^~~~~~~
acquired default
acquired Global_A
building of '/nix/store/57yvs2z6ji0i3j7hmap49l1irn9kfc79-python2.7-Cython-0.28.1.drv' timed out after 3600 seconds
cannot build derivation '/nix/store/q71h6yqffh2a9pl7ifsf21yhcn6h1dqp-python2.7-h5py-2.7.1.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/gybldkhspfw3yhp8k7mq51a9x33drpw4-sasview-unstable-2018-05-05.drv': 1 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/gybldkhspfw3yhp8k7mq51a9x33drpw4-sasview-unstable-2018-05-05.drv' failed
```
