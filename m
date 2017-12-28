From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yle-dl: 2.28 -> 2.30
Date: Thu, 28 Dec 2017 15:04:56 +0000
Message-ID: <33136.r85833476@nixpkgs.nixlore.dev>
In-Reply-To: <33136@nixpkgs.nixlore.dev>
References: <33136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33136#pullrequestreview-85833476
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure for system: aarch64-linux
```

----------------------------------------------------------------------
Ran 801 tests in 0.487s

FAILED (failures=2, errors=1, skipped=165)
Test failed: <unittest.runner.TextTestResult run=801 errors=1 failures=2>
error: Test failed: <unittest.runner.TextTestResult run=801 errors=1 failures=2>
builder for '/nix/store/6ilhv52h2fk12ad9zsr1fiab46irqzss-python2.7-PyAMF-0.8.0.drv' failed with exit code 1
cannot build derivation '/nix/store/s1miiwh8xjmrnkkrasqdkzrn2m3vgc5g-yle-dl-2.30.drv': 1 dependencies couldn't be built
error: build of '/nix/store/s1miiwh8xjmrnkkrasqdkzrn2m3vgc5g-yle-dl-2.30.drv' failed
```
