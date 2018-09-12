From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.BTrees: fix build
Date: Wed, 12 Sep 2018 23:35:18 +0000
Message-ID: <46588.c420832918@nixpkgs.nixlore.dev>
In-Reply-To: <46588@nixpkgs.nixlore.dev>
References: <46588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46588#issuecomment-420832918
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46588&attempt_id=7e265ffd-1512-4a04-a06c-8a109f2e5125)

Attempted: python27Packages.BTrees, python36Packages.BTrees

Partial log (click to expand)
```
testBothNone (BTrees.tests.test_OIBTree.TestWeightedOIPy) ... ok
testIntersection (BTrees.tests.test_OIBTree.TestWeightedOIPy) ... ok
testLeftNone (BTrees.tests.test_OIBTree.TestWeightedOIPy) ... ok
testRightNone (BTrees.tests.test_OIBTree.TestWeightedOIPy) ... ok
testUnion (BTrees.tests.test_OIBTree.TestWeightedOIPy) ... ok

----------------------------------------------------------------------
Ran 4257 tests in 51.088s

OK (skipped=247)
```
