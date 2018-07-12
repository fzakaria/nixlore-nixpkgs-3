From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openblas: "backport" another patch, fix crash w/Go and Octave
Date: Thu, 12 Jul 2018 18:10:40 +0000
Message-ID: <43423.c404601532@nixpkgs.nixlore.dev>
In-Reply-To: <43423@nixpkgs.nixlore.dev>
References: <43423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43423#issuecomment-404601532
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43423&attempt_id=cb155764-d9bf-4d62-a869-0e256ebe60ef)

Attempted: pkgsMusl.pythonPackages.numpy

Partial log (click to expand)
```
----------------------------------------------------------------------
Ran 6810 tests in 291.210s

FAILED (KNOWNFAIL=20, SKIP=15, errors=1, failures=29)
NumPy version 1.14.5
NumPy relaxed strides checking option: True
NumPy is installed in /nix/store/bfj24d7ckgz0a23mp1zdw7m2blw4qyfy-python2.7-numpy-1.14.5/lib/python2.7/site-packages/numpy
Python version 2.7.15 (default, Apr 29 2018, 23:18:59) [GCC 7.3.0]
nose version 1.3.7
/build/numpy-1.14.5
```
