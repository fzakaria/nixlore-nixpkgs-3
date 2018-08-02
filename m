From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tesseract: split outputs
Date: Thu, 02 Aug 2018 09:01:46 +0000
Message-ID: <43973.c409857851@nixpkgs.nixlore.dev>
In-Reply-To: <43973@nixpkgs.nixlore.dev>
References: <43973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43973#issuecomment-409857851
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43973&attempt_id=632ef7da-d3df-4487-a508-b400e645b365)

Attempted: python36Packages.pyocr

Partial log (click to expand)
```
pyocr.error.TesseractError: (-1, 'Unable to find output file last name tried: /build/tess_74qngg9m/output.hocr')

----------------------------------------------------------------------
Ran 65 tests in 94.406s

FAILED (errors=24)
Test failed: <unittest.runner.TextTestResult run=65 errors=24 failures=0>
error: Test failed: <unittest.runner.TextTestResult run=65 errors=24 failures=0>
builder for '/nix/store/g68sj0qh6x6m5bk97z6g0l6aq78gixa3-python3.6-pyocr-0.4.7.drv' failed with exit code 1
error: build of '/nix/store/g68sj0qh6x6m5bk97z6g0l6aq78gixa3-python3.6-pyocr-0.4.7.drv' failed
```
