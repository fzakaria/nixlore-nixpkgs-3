From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] cryptominisat: 5.0.1 -> 5.6.3, enable "full", run tests
Date: Mon, 16 Jul 2018 02:05:49 +0000
Message-ID: <43594.c405135617@nixpkgs.nixlore.dev>
In-Reply-To: <43594@nixpkgs.nixlore.dev>
References: <43594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43594#issuecomment-405135617
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43594&attempt_id=5307421d-ce58-4c0c-bc7a-631a599892e8)

Attempted: cryptominisat

Partial log (click to expand)
```
         18 - xorfinder_test (Child aborted)
         19 - comphandler_test (Child aborted)
         20 - dump_test (Child aborted)
         21 - searcher_test (Child aborted)
         22 - solver_test (Child aborted)
         23 - CNF (Failed)
Errors while running CTest
make: *** [Makefile:96: test] Error 8
builder for '/nix/store/3m765pfkqbvbz95birbfka5hfs4g3rir-cryptominisat-5.6.3.drv' failed with exit code 2
[31;1merror:[0m build of '/nix/store/3m765pfkqbvbz95birbfka5hfs4g3rir-cryptominisat-5.6.3.drv' failed
```
