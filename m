From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] paperwork: 1.2.2 -> 1.2.4
Date: Sat, 15 Sep 2018 12:57:31 +0000
Message-ID: <46695.c421566527@nixpkgs.nixlore.dev>
In-Reply-To: <46695@nixpkgs.nixlore.dev>
References: <46695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46695#issuecomment-421566527
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46695&attempt_id=97dfd1ee-81cb-4049-aa8a-4508116a303e)

Attempted: paperwork

Partial log (click to expand)
```
----------------------------------------------------------------------
Ran 65 tests in 101.565s

FAILED (failures=1, errors=1)
Test failed: <unittest.runner.TextTestResult run=65 errors=1 failures=1>
error: Test failed: <unittest.runner.TextTestResult run=65 errors=1 failures=1>
builder for '/nix/store/xzlzcfnk0gabchly7rh8rn1w1l1w4svs-python3.6-pyocr-0.4.7.drv' failed with exit code 1
cannot build derivation '/nix/store/azyadlzvx752bn427qzp0vv4bdvmgqva-python3.6-paperwork-backend-1.2.4.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/hqhri55dmvgidaqyqkv9c1h3pvaj727k-paperwork-1.2.4.drv': 1 dependencies couldn't be built
error: build of '/nix/store/hqhri55dmvgidaqyqkv9c1h3pvaj727k-paperwork-1.2.4.drv' failed
```
