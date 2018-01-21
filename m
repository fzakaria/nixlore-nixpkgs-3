From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Update hy to latest version
Date: Sun, 21 Jan 2018 22:38:48 +0000
Message-ID: <34116.r90347425@nixpkgs.nixlore.dev>
In-Reply-To: <34116@nixpkgs.nixlore.dev>
References: <34116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34116#pullrequestreview-90347425
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure for system: aarch64-linux
```

----------------------------------------------------------------------
Ran 34 tests in 80.648s

FAILED (errors=2, skipped=1)
Test failed: <unittest.runner.TextTestResult run=34 errors=2 failures=0>
error: Test failed: <unittest.runner.TextTestResult run=34 errors=2 failures=0>
builder for '/nix/store/qn1ngp1a3ysn67km59srqv10pxj8iqca-python2.7-astor-0.6.2.drv' failed with exit code 1
cannot build derivation '/nix/store/9hayfa2bmj9pl1hc3nd8mrfbbjxk2kv8-hy-0.13.1.drv': 1 dependencies couldn't be built
error: build of '/nix/store/9hayfa2bmj9pl1hc3nd8mrfbbjxk2kv8-hy-0.13.1.drv' failed
```
