From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] openblas, numpy: fix w/musl
Date: Thu, 15 Mar 2018 02:58:42 +0000
Message-ID: <37047.c373244805@nixpkgs.nixlore.dev>
In-Reply-To: <37047@nixpkgs.nixlore.dev>
References: <37047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37047#issuecomment-373244805
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37047&attempt_id=8dbeb8ed-10ea-4664-b959-c83ad4d68b4c)

Attempted: python2Packages.numpy, python3Packages.numpy

Partial log (click to expand)
```
Ran 6804 tests in 1108.116s

FAILED (KNOWNFAIL=19, SKIP=28, failures=21)
Running unit tests for numpy
NumPy version 1.14.2
NumPy relaxed strides checking option: True
NumPy is installed in /nix/store/f0czp4vxa0jyvsv75g5wwpvv5ri44vsf-python2.7-numpy-1.14.2/lib/python2.7/site-packages/numpy
Python version 2.7.14 (default, Sep 16 2017, 17:49:51) [GCC 7.3.0]
nose version 1.3.7
/build/numpy-1.14.2
```
