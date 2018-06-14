From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mopidy-iris: 3.20.0 -> 3.21.1
Date: Thu, 14 Jun 2018 09:05:28 +0000
Message-ID: <41982.c397225475@nixpkgs.nixlore.dev>
In-Reply-To: <41982@nixpkgs.nixlore.dev>
References: <41982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41982#issuecomment-397225475
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41982&attempt_id=f52c8d31-1cd9-4c7f-9977-c2d4368aa255)

Attempted: mopidy-iris

Partial log (click to expand)
```

----------------------------------------------------------------------
Ran 1 test in 0.000s

FAILED (errors=1)
Test failed: <unittest.runner.TextTestResult run=1 errors=1 failures=0>
error: Test failed: <unittest.runner.TextTestResult run=1 errors=1 failures=0>
builder for '/nix/store/zasfw0pi55alq4fh3d24d2m3zbdl5qri-mopidy-local-images-1.0.0.drv' failed with exit code 1
cannot build derivation '/nix/store/rkxgslg4hfssvfzw79g2sy1fn8kv6pzr-Mopidy-Iris-3.21.1.drv': 1 dependencies couldn't be built
error: build of '/nix/store/rkxgslg4hfssvfzw79g2sy1fn8kv6pzr-Mopidy-Iris-3.21.1.drv' failed
```
