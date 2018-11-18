From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python36Packages.transaction: 2.3.0 -> 2.4.0
Date: Sun, 18 Nov 2018 22:42:03 +0000
Message-ID: <50586.c439732647@nixpkgs.nixlore.dev>
In-Reply-To: <50586@nixpkgs.nixlore.dev>
References: <50586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50586#issuecomment-439732647
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50586&attempt_id=424fe313-2c57-4c15-8e22-3862bbd514df)

Attempted: python2Packages.BTrees, python3Packages.BTrees

Partial log (click to expand)
```
test32 (BTrees.tests.testBTrees.FamilyTest) ... ok
test64 (BTrees.tests.testBTrees.FamilyTest) ... ok
testFoo (BTrees.tests.testBTrees.TestCmpError) ... ok

----------------------------------------------------------------------
Ran 4257 tests in 95.097s

OK (skipped=247)
/nix/store/vnkzig9r23hwj2v8n5fwhgzn2g074z0f-python2.7-BTrees-4.5.1
/nix/store/7mls0la322bw35hnhck5qn5cyi1600f9-python3.6-BTrees-4.5.1
```
