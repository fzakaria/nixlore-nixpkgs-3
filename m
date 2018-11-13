From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.arelle: 2017-08-24 -> 18.3
Date: Tue, 13 Nov 2018 13:38:07 +0000
Message-ID: <50308.c438268407@nixpkgs.nixlore.dev>
In-Reply-To: <50308@nixpkgs.nixlore.dev>
References: <50308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50308#issuecomment-438268407
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50308&attempt_id=106b8dca-0e99-4a80-b55a-7e7b34dde43a)

Attempted: python3.pkgs.arelle

Partial log (click to expand)
```

----------------------------------------------------------------------
Ran 1 test in 0.001s

FAILED (errors=1)
Test failed: <unittest.runner.TextTestResult run=1 errors=1 failures=0>
see log in c:\temp\testLog.txt
error: Test failed: <unittest.runner.TextTestResult run=1 errors=1 failures=0>
builder for '/nix/store/l6ps598pxw38zd42b90nys2lpjx6fdn7-python3.6-arelle-18.3.drv' failed with exit code 1
error: build of '/nix/store/l6ps598pxw38zd42b90nys2lpjx6fdn7-python3.6-arelle-18.3.drv' failed
```
