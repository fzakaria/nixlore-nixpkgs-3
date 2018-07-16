From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] cryptominisat: 5.0.1 -> 5.6.3, enable "full", run tests
Date: Mon, 16 Jul 2018 15:10:08 +0000
Message-ID: <43594.c405280269@nixpkgs.nixlore.dev>
In-Reply-To: <43594@nixpkgs.nixlore.dev>
References: <43594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43594#issuecomment-405280269
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43594&attempt_id=bffe40c4-a68d-44f4-8c5e-934850cae5bb)

Attempted: cryptominisat

Partial log (click to expand)
```
96% tests passed, 1 tests failed out of 25

Total Test time (real) =   2.77 sec

The following tests FAILED:
         23 - CNF (Failed)
Errors while running CTest
make: *** [Makefile:96: test] Error 8
builder for '/nix/store/i06nmff3kd00k4ma9chz9i7ff54az56d-cryptominisat-5.6.3.drv' failed with exit code 2
[31;1merror:[0m build of '/nix/store/i06nmff3kd00k4ma9chz9i7ff54az56d-cryptominisat-5.6.3.drv' failed
```
