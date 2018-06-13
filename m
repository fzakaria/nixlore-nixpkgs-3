From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] catch: add separate derivation for the catch2 branch
Date: Wed, 13 Jun 2018 17:28:38 +0000
Message-ID: <41488.c397020380@nixpkgs.nixlore.dev>
In-Reply-To: <41488@nixpkgs.nixlore.dev>
References: <41488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41488#issuecomment-397020380
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41488&attempt_id=6a1e17af-fc0d-414f-8e16-74e2137eaaa1)

Attempted: catch, cpp-gsl

The following builds were skipped because they don't evaluate on x86_64-darwin: libjson-rpc-cpp

Partial log (click to expand)
```

Total Test time (real) =   1.03 sec

The following tests FAILED:
          8 - ApprovalTests (Failed)
Errors while running CTest
make: *** [Makefile:119: test] Error 8
builder for '/nix/store/1mwk1ds0fd8x87gqfqqss14cpcwgdfzd-catch-2.2.3.drv' failed with exit code 2
cannot build derivation '/nix/store/hcf5qg5jz6g9aild47n6gkbhf3d29api-GSL-unstable-2017-02-15.drv': 1 dependencies couldn't be built
error: build of '/nix/store/1mwk1ds0fd8x87gqfqqss14cpcwgdfzd-catch-2.2.3.drv', '/nix/store/hcf5qg5jz6g9aild47n6gkbhf3d29api-GSL-unstable-2017-02-15.drv' failed
```
