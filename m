From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] openblas, numpy: fix w/musl
Date: Thu, 15 Mar 2018 02:56:08 +0000
Message-ID: <37047.c373244341@nixpkgs.nixlore.dev>
In-Reply-To: <37047@nixpkgs.nixlore.dev>
References: <37047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37047#issuecomment-373244341
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37047&attempt_id=6366d692-bd33-42ba-8ebe-67e42017bd95)

Attempted: python2Packages.numpy, python3Packages.numpy

Partial log (click to expand)
```
Ran 6813 tests in 40.631s

OK (KNOWNFAIL=14, SKIP=18)
Running unit tests for numpy
NumPy version 1.14.2
NumPy relaxed strides checking option: True
NumPy is installed in /nix/store/1i4ybw55kwl5wg062cyvhpsf4hchy4y9-python3.6-numpy-1.14.2/lib/python3.6/site-packages/numpy
Python version 3.6.4 (default, Dec 19 2017, 05:36:13) [GCC 7.3.0]
nose version 1.3.7
/tmp/nix-build-python3.6-numpy-1.14.2.drv-0/numpy-1.14.2
```
