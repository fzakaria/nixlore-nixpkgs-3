From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tesseract: make tessdata a fixed output derivation
Date: Mon, 18 Jun 2018 22:00:15 +0000
Message-ID: <41227.c398209434@nixpkgs.nixlore.dev>
In-Reply-To: <41227@nixpkgs.nixlore.dev>
References: <41227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41227#issuecomment-398209434
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41227&attempt_id=815dbc93-ad4e-40aa-b45d-adf230584c27)

Attempted: python36Packages.pyocr

Partial log (click to expand)
```
AssertionError: False is not true : English training does not appear to be installed. (required for the tests)

----------------------------------------------------------------------
Ran 65 tests in 124.530s

FAILED (failures=1, errors=1)
Test failed: <unittest.runner.TextTestResult run=65 errors=1 failures=1>
error: Test failed: <unittest.runner.TextTestResult run=65 errors=1 failures=1>
builder for '/nix/store/yg7irp6alqm47v197vwcd4sj18kh0j99-python3.6-pyocr-0.4.7.drv' failed with exit code 1
error: build of '/nix/store/yg7irp6alqm47v197vwcd4sj18kh0j99-python3.6-pyocr-0.4.7.drv' failed
```
