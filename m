From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] openblas, numpy: fix w/musl
Date: Mon, 19 Mar 2018 16:57:22 +0000
Message-ID: <37047.c374286147@nixpkgs.nixlore.dev>
In-Reply-To: <37047@nixpkgs.nixlore.dev>
References: <37047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37047#issuecomment-374286147
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37047&attempt_id=1b3dff7c-51b3-4516-8c26-98acec7fc694)

Attempted: python2Packages.numpy, python3Packages.numpy

Partial log (click to expand)
```
Ran 6813 tests in 206.234s

FAILED (KNOWNFAIL=20, SKIP=18, failures=21)
Running unit tests for numpy
NumPy version 1.14.2
NumPy relaxed strides checking option: True
NumPy is installed in /nix/store/k7ajfl4r575v1m2b2cx9hhwpg9nz10gj-python3.6-numpy-1.14.2/lib/python3.6/site-packages/numpy
Python version 3.6.4 (default, Dec 19 2017, 05:36:13) [GCC 7.3.0]
nose version 1.3.7
/build/numpy-1.14.2
```
