From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mopidy-iris: 3.17.1 -> 3.17.5
Date: Mon, 30 Apr 2018 21:28:55 +0000
Message-ID: <39755.c385534495@nixpkgs.nixlore.dev>
In-Reply-To: <39755@nixpkgs.nixlore.dev>
References: <39755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39755#issuecomment-385534495
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39755&attempt_id=0dbbc5b3-25ab-4db6-a071-07e1d8f4a62f)

Attempted: mopidy-iris

Partial log (click to expand)
```

----------------------------------------------------------------------
Ran 1 test in 0.000s

FAILED (errors=1)
Test failed: <unittest.runner.TextTestResult run=1 errors=1 failures=0>
error: Test failed: <unittest.runner.TextTestResult run=1 errors=1 failures=0>
builder for '/nix/store/7r69rslmr0g7pib443ymjkf867c8j09i-mopidy-local-images-1.0.0.drv' failed with exit code 1
cannot build derivation '/nix/store/dqcfh1p4k0akypbwdnabcisxfpvm1qvy-Mopidy-Iris-3.17.5.drv': 1 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/dqcfh1p4k0akypbwdnabcisxfpvm1qvy-Mopidy-Iris-3.17.5.drv' failed
```
