From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mopidy-iris: 3.17.5 -> 3.18.0
Date: Fri, 11 May 2018 11:19:01 +0000
Message-ID: <40336.c388335881@nixpkgs.nixlore.dev>
In-Reply-To: <40336@nixpkgs.nixlore.dev>
References: <40336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40336#issuecomment-388335881
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40336&attempt_id=e7689363-862a-46f2-a151-e673587b57dc)

Attempted: mopidy-iris

Partial log (click to expand)
```

----------------------------------------------------------------------
Ran 1 test in 0.000s

FAILED (errors=1)
Test failed: <unittest.runner.TextTestResult run=1 errors=1 failures=0>
error: Test failed: <unittest.runner.TextTestResult run=1 errors=1 failures=0>
builder for '/nix/store/f9z8kn8zpffvzdxnapvq1xpil2a793yw-mopidy-local-images-1.0.0.drv' failed with exit code 1
cannot build derivation '/nix/store/ay3qvfwbcdkw9zwwa2wg9xnvadi1y97j-Mopidy-Iris-3.18.0.drv': 1 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/ay3qvfwbcdkw9zwwa2wg9xnvadi1y97j-Mopidy-Iris-3.18.0.drv' failed
```
