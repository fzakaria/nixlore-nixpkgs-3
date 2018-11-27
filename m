From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Adding xnd packages: libndtypes, ndtypes, libxnd, xnd, libgumath, gumath
Date: Tue, 27 Nov 2018 23:42:40 +0000
Message-ID: <51151.c442261425@nixpkgs.nixlore.dev>
In-Reply-To: <51151@nixpkgs.nixlore.dev>
References: <51151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51151#issuecomment-442261425
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.51151&attempt_id=012c8665-7d55-4258-8ef6-78f033c2d9e1)

Attempted: libgumath, libndtypes, libxnd, python3Packages.ndtypes, python3Packages.xnd, python3Packages.gumath

Partial log (click to expand)
```
  File "python/test_gumath.py", line 392, in test_acos_opt
    self.assertEqual(y, b)
AssertionError: xnd([1.5707963267948966, 1.47062890563333[101 chars]t64') != [1.5707963267948966, 1.4706289056333368, [85 chars]None]

----------------------------------------------------------------------
Ran 27 tests in 2.594s

FAILED (failures=1)
builder for '/nix/store/dypkzap71wlwf2zj2q90xxpv6wv0pg69-python3.7-gumath-unstable-2018-11-27.drv' failed with exit code 1
error: build of '/nix/store/dypkzap71wlwf2zj2q90xxpv6wv0pg69-python3.7-gumath-unstable-2018-11-27.drv' failed
```
