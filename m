From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] cryptominisat: 5.0.1 -> 5.6.3, enable "full", run tests
Date: Mon, 16 Jul 2018 13:14:26 +0000
Message-ID: <43594.c405243148@nixpkgs.nixlore.dev>
In-Reply-To: <43594@nixpkgs.nixlore.dev>
References: <43594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43594#issuecomment-405243148
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43594&attempt_id=250c01fc-9b8f-4659-afd0-d3f6dc76042c)

Attempted: cryptominisat

Partial log (click to expand)
```
96% tests passed, 1 tests failed out of 25

Total Test time (real) =   2.76 sec

The following tests FAILED:
         23 - CNF (Failed)
Errors while running CTest
make: *** [Makefile:96: test] Error 8
builder for '/nix/store/g0z0wyfv6qr1by1m9j27q0kviscnjiq9-cryptominisat-5.6.3.drv' failed with exit code 2
[31;1merror:[0m build of '/nix/store/g0z0wyfv6qr1by1m9j27q0kviscnjiq9-cryptominisat-5.6.3.drv' failed
```
