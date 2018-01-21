From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Update hy to latest version
Date: Sun, 21 Jan 2018 22:37:59 +0000
Message-ID: <34116.r90347385@nixpkgs.nixlore.dev>
In-Reply-To: <34116@nixpkgs.nixlore.dev>
References: <34116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34116#pullrequestreview-90347385
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure for system: x86_64-linux
```

----------------------------------------------------------------------
Ran 34 tests in 21.944s

FAILED (errors=2, skipped=1)
Test failed: <unittest.runner.TextTestResult run=34 errors=2 failures=0>
error: Test failed: <unittest.runner.TextTestResult run=34 errors=2 failures=0>
builder for ‘/nix/store/cxbhq1r565yhqx7q7q3dvd08dvzc20lr-python2.7-astor-0.6.2.drv’ failed with exit code 1
cannot build derivation ‘/nix/store/ljd3l276hijmnjdzdmk8pd4baxqkisbl-hy-0.13.1.drv’: 1 dependencies couldn't be built
error: build of ‘/nix/store/ljd3l276hijmnjdzdmk8pd4baxqkisbl-hy-0.13.1.drv’ failed
```
