From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Security Update: pythonPackages.moinmoin: 1.9.9 -> 1.9.10
Date: Wed, 17 Oct 2018 17:48:38 +0000
Message-ID: <48589.c430724104@nixpkgs.nixlore.dev>
In-Reply-To: <48589@nixpkgs.nixlore.dev>
References: <48589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48589#issuecomment-430724104
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48589&attempt_id=c7cc7370-fd76-4290-b419-b3b4f3843dcc)

Attempted: python27Packages.moinmoin

Partial log (click to expand)
```


----------------------------------------------------------------------
Ran 9 tests in 0.001s

FAILED (errors=9)
Test failed: <unittest.runner.TextTestResult run=9 errors=9 failures=0>
error: Test failed: <unittest.runner.TextTestResult run=9 errors=9 failures=0>
builder for '/nix/store/yafdvsi8bvr4pxsnpdch3zvqfgy5clpn-python2.7-moinmoin-1.9.10.drv' failed with exit code 1
error: build of '/nix/store/yafdvsi8bvr4pxsnpdch3zvqfgy5clpn-python2.7-moinmoin-1.9.10.drv' failed
```
