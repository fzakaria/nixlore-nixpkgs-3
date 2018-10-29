From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pythonPackages.sh: 1.11 -> 1.12.14
Date: Mon, 29 Oct 2018 13:06:11 +0000
Message-ID: <48892.c433902457@nixpkgs.nixlore.dev>
In-Reply-To: <48892@nixpkgs.nixlore.dev>
References: <48892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48892#issuecomment-433902457
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48892&attempt_id=87e52997-fa6a-4a20-9509-6aad5ccd66ad)

Attempted: python2.pkgs.sh, python3.pkgs.sh

Partial log (click to expand)
```


----------------------------------------------------------------------
Ran 156 tests in 44.960s

FAILED (errors=2, skipped=2)
Test failed: <unittest.runner.TextTestResult run=156 errors=2 failures=0>
error: Test failed: <unittest.runner.TextTestResult run=156 errors=2 failures=0>
builder for '/nix/store/rahc98r5xahc3kqinrwka5ryci996v8r-python3.6-sh-1.12.14.drv' failed with exit code 1
error: build of '/nix/store/4id5h3wyijxph7w3b3v8g2k4sgcjb6c3-python2.7-sh-1.12.14.drv', '/nix/store/rahc98r5xahc3kqinrwka5ryci996v8r-python3.6-sh-1.12.14.drv' failed
```
