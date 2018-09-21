From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.hasktags: remove dontCheck
Date: Fri, 21 Sep 2018 17:03:44 +0000
Message-ID: <47111.c423606437@nixpkgs.nixlore.dev>
In-Reply-To: <47111@nixpkgs.nixlore.dev>
References: <47111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47111#issuecomment-423606437
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47111&attempt_id=5e935bc1-ff75-4247-b69d-efa1e498be1b)

Attempted: haskellPackages.hasktags

Partial log (click to expand)
```
### Failure in: 6:16.hs:0:these were not found
tests/Test.hs:39
expected: ["t2","t3","t4","t5"]
 but got: []
Cases: 156  Tried: 156  Errors: 0  Failures: 1
Test suite testsuite: FAIL
Test suite logged to: dist/test/hasktags-0.70.1-testsuite.log
0 of 1 test suites (0 of 1 test cases) passed.
builder for '/nix/store/pcy1yb2xd05wxsvyv3z7v9raws6cm3f7-hasktags-0.70.1.drv' failed with exit code 1
error: build of '/nix/store/pcy1yb2xd05wxsvyv3z7v9raws6cm3f7-hasktags-0.70.1.drv' failed
```
