From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python36Packages.exchangelib: 1.11.4 -> 1.12.0
Date: Fri, 09 Nov 2018 10:12:43 +0000
Message-ID: <50007.c437313468@nixpkgs.nixlore.dev>
In-Reply-To: <50007@nixpkgs.nixlore.dev>
References: <50007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50007#issuecomment-437313468
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50007&attempt_id=6055791f-edf2-4608-bdd0-621dbcd3b72c)

Attempted: python36Packages.exchangelib

Partial log (click to expand)
```

----------------------------------------------------------------------
Ran 5 tests in 0.001s

FAILED (errors=5)
Test failed: <unittest.runner.TextTestResult run=5 errors=5 failures=0>
error: Test failed: <unittest.runner.TextTestResult run=5 errors=5 failures=0>
builder for '/nix/store/n24bzswwbwwv1qkkvdgvpjm7cn8d190y-python3.6-requests-kerberos-0.12.0.drv' failed with exit code 1
cannot build derivation '/nix/store/pwhxh795aslbp9yx9r2vfs19ribml9jw-python3.6-exchangelib-1.12.0.drv': 1 dependencies couldn't be built
error: build of '/nix/store/pwhxh795aslbp9yx9r2vfs19ribml9jw-python3.6-exchangelib-1.12.0.drv' failed
```
