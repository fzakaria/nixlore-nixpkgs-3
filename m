From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.BTrees: fix build
Date: Wed, 12 Sep 2018 23:49:13 +0000
Message-ID: <46588.c420835553@nixpkgs.nixlore.dev>
In-Reply-To: <46588@nixpkgs.nixlore.dev>
References: <46588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46588#issuecomment-420835553
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46588&attempt_id=918bbc24-49e1-43a5-863e-fe4109e6b241)

Attempted: vulnix

Partial log (click to expand)
```

----------------------------------------------------------------------
Ran 1164 tests in 106.344s

FAILED (failures=3)
Test failed: <unittest.runner.TextTestResult run=1164 errors=0 failures=3>
error: Test failed: <unittest.runner.TextTestResult run=1164 errors=0 failures=3>
builder for '/nix/store/w90zq9arqkfsf3yvaxs0h9p1qi9s2a48-python3.6-ZODB-5.4.0.drv' failed with exit code 1
cannot build derivation '/nix/store/sa2bg1g7vjcdnzdjsa878iv2hkb6sf45-vulnix-1.7.1.drv': 1 dependencies couldn't be built
error: build of '/nix/store/sa2bg1g7vjcdnzdjsa878iv2hkb6sf45-vulnix-1.7.1.drv' failed
```
