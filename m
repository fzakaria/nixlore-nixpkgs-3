From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tesseract: 3.05.00 -> 3.05.01
Date: Sat, 13 Jan 2018 18:52:44 +0000
Message-ID: <33705.r88664529@nixpkgs.nixlore.dev>
In-Reply-To: <33705@nixpkgs.nixlore.dev>
References: <33705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33705#pullrequestreview-88664529
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure for system: aarch64-linux
```
AssertionError: False is not true : English training does not appear to be installed. (required for the tests)

----------------------------------------------------------------------
Ran 65 tests in 103.533s

FAILED (failures=7, errors=1)
Test failed: <unittest.runner.TextTestResult run=65 errors=1 failures=7>
error: Test failed: <unittest.runner.TextTestResult run=65 errors=1 failures=7>
builder for '/nix/store/rkwv0n930a09rxihhiq9fk55qrmndv0f-python3.6-pyocr-0.4.7.drv' failed with exit code 1
error: build of '/nix/store/rkwv0n930a09rxihhiq9fk55qrmndv0f-python3.6-pyocr-0.4.7.drv' failed
```
