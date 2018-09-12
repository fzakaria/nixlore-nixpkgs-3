From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.BTrees: fix build
Date: Wed, 12 Sep 2018 23:48:23 +0000
Message-ID: <46588.c420835396@nixpkgs.nixlore.dev>
In-Reply-To: <46588@nixpkgs.nixlore.dev>
References: <46588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46588#issuecomment-420835396
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46588&attempt_id=ae71b71f-6877-4653-a38e-50285d4c8f00)

Attempted: vulnix

Partial log (click to expand)
```

----------------------------------------------------------------------
Ran 1164 tests in 110.859s

FAILED (failures=3)
Test failed: <unittest.runner.TextTestResult run=1164 errors=0 failures=3>
error: Test failed: <unittest.runner.TextTestResult run=1164 errors=0 failures=3>
builder for '/nix/store/kgainmgnw2jj0wmwlpzvy0chnvdqk6rq-python3.6-ZODB-5.4.0.drv' failed with exit code 1
cannot build derivation '/nix/store/jz65z70rvaixqa0ijsj1555r6ss63l66-vulnix-1.7.1.drv': 1 dependencies couldn't be built
error: build of '/nix/store/jz65z70rvaixqa0ijsj1555r6ss63l66-vulnix-1.7.1.drv' failed
```
