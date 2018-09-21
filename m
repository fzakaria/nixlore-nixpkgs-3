From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.hasktags: remove dontCheck
Date: Fri, 21 Sep 2018 17:09:56 +0000
Message-ID: <47111.c423608257@nixpkgs.nixlore.dev>
In-Reply-To: <47111@nixpkgs.nixlore.dev>
References: <47111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47111#issuecomment-423608257
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47111&attempt_id=b4e42c7e-3a38-4b4d-93e9-d7b5f77e14f4)

Attempted: haskellPackages.hasktags

Partial log (click to expand)
```
### Failure in: 21:16.hs:0:these were not found
tests/Test.hs:39
expected: ["t2","t3","t4","t5"]
 but got: []
Cases: 156  Tried: 156  Errors: 0  Failures: 1
Test suite testsuite: FAIL
Test suite logged to: dist/test/hasktags-0.70.1-testsuite.log
0 of 1 test suites (0 of 1 test cases) passed.
builder for '/nix/store/x0lljz9qj0gbmj7r09ban8pldrf1flw0-hasktags-0.70.1.drv' failed with exit code 1
error: build of '/nix/store/x0lljz9qj0gbmj7r09ban8pldrf1flw0-hasktags-0.70.1.drv' failed
```
