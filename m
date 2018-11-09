From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python36Packages.plyvel: 0.9 -> 1.0.5
Date: Fri, 09 Nov 2018 06:10:45 +0000
Message-ID: <49987.c437260927@nixpkgs.nixlore.dev>
In-Reply-To: <49987@nixpkgs.nixlore.dev>
References: <49987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49987#issuecomment-437260927
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49987&attempt_id=c8106761-1c6a-4867-88e0-cdb929b14712)

Attempted: python36Packages.plyvel

Partial log (click to expand)
```


----------------------------------------------------------------------
Ran 3 tests in 0.001s

FAILED (errors=3)
Test failed: <unittest.runner.TextTestResult run=3 errors=3 failures=0>
error: Test failed: <unittest.runner.TextTestResult run=3 errors=3 failures=0>
builder for '/nix/store/s6szf4nbb6p40vbjrn2swqx0gqrm163h-python3.6-plyvel-1.0.5.drv' failed with exit code 1
error: build of '/nix/store/s6szf4nbb6p40vbjrn2swqx0gqrm163h-python3.6-plyvel-1.0.5.drv' failed
```
