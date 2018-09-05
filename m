From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python.pkgs.nipype: Futures is python 2 only. Also fix building.
Date: Wed, 05 Sep 2018 23:16:15 +0000
Message-ID: <46125.c418911496@nixpkgs.nixlore.dev>
In-Reply-To: <46125@nixpkgs.nixlore.dev>
References: <46125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46125#issuecomment-418911496
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46125&attempt_id=f63e4640-255c-48cf-a9b1-912310c6096e)

Attempted: python.pkgs.nipype, python3.pkgs.nipype

Partial log (click to expand)
```

----------------------------------------------------------------------
Ran 9 tests in 0.758s

FAILED (errors=6)
Test failed: <unittest.runner.TextTestResult run=9 errors=6 failures=0>
error: Test failed: <unittest.runner.TextTestResult run=9 errors=6 failures=0>
builder for '/nix/store/1s6lghb4dgfplnc6fd2yr7ql6bjdh3y8-python3.6-xvfbwrapper-0.2.9.drv' failed with exit code 1
cannot build derivation '/nix/store/6igway5pnda4dv1a31gq5yyyq6n08f1f-python3.6-nipype-1.1.2.drv': 1 dependencies couldn't be built
error: build of '/nix/store/4v9nv86znkyv9pc8i10a8w8i2kk72gk3-python2.7-nipype-1.1.2.drv', '/nix/store/6igway5pnda4dv1a31gq5yyyq6n08f1f-python3.6-nipype-1.1.2.drv' failed
```
