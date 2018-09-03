From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [18.09] Revert "arrow-cpp: 0.9.0 -> 0.10.0"
Date: Mon, 03 Sep 2018 19:42:44 +0000
Message-ID: <45991.c418183330@nixpkgs.nixlore.dev>
In-Reply-To: <45991@nixpkgs.nixlore.dev>
References: <45991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45991#issuecomment-418183330
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45991&attempt_id=25c75ace-b3c3-4d7c-91ae-cd8013260e72)

Attempted: arrow-cpp, python2Packages.pyarrow, python3Packages.pyarrow, parquet-cpp

Partial log (click to expand)
```


----------------------------------------------------------------------
Ran 1 test in 0.000s

FAILED (errors=1)
Test failed: <unittest.runner.TextTestResult run=1 errors=1 failures=0>
error: Test failed: <unittest.runner.TextTestResult run=1 errors=1 failures=0>
builder for '/nix/store/7g931lp1rj1fhcwppwrhm5jhnyp56jb1-python3.6-pyarrow-0.9.0.drv' failed with exit code 1
error: build of '/nix/store/7g931lp1rj1fhcwppwrhm5jhnyp56jb1-python3.6-pyarrow-0.9.0.drv', '/nix/store/bznmjssxzn2pbgcl7fsn7dhpdss388w1-python2.7-pyarrow-0.9.0.drv' failed
```
