From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tesseract: split outputs
Date: Thu, 02 Aug 2018 08:50:32 +0000
Message-ID: <43973.c409854735@nixpkgs.nixlore.dev>
In-Reply-To: <43973@nixpkgs.nixlore.dev>
References: <43973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43973#issuecomment-409854735
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43973&attempt_id=4ec9268f-750f-44c9-bd1a-8c9686e067f0)

Attempted: python36Packages.pyocr

Partial log (click to expand)
```
AssertionError: False is not true : English training does not appear to be installed. (required for the tests)

----------------------------------------------------------------------
Ran 65 tests in 40.159s

FAILED (failures=1, errors=32)
Test failed: <unittest.runner.TextTestResult run=65 errors=32 failures=1>
error: Test failed: <unittest.runner.TextTestResult run=65 errors=32 failures=1>
builder for '/nix/store/8ig3kv77idrw8aqqpjghjhcwl6p61xpg-python3.6-pyocr-0.4.7.drv' failed with exit code 1
error: build of '/nix/store/8ig3kv77idrw8aqqpjghjhcwl6p61xpg-python3.6-pyocr-0.4.7.drv' failed
```
