From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.BTrees: fix build
Date: Wed, 12 Sep 2018 23:39:46 +0000
Message-ID: <46588.c420833715@nixpkgs.nixlore.dev>
In-Reply-To: <46588@nixpkgs.nixlore.dev>
References: <46588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46588#issuecomment-420833715
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46588&attempt_id=890d63bc-2bab-410c-a329-8cedbc5a64eb)

Attempted: python27Packages.BTrees, python36Packages.BTrees

Partial log (click to expand)
```
test32 (BTrees.tests.testBTrees.FamilyTest) ... ok
test64 (BTrees.tests.testBTrees.FamilyTest) ... ok
testFoo (BTrees.tests.testBTrees.TestCmpError) ... ok

----------------------------------------------------------------------
Ran 4257 tests in 258.726s

OK (skipped=247)
/nix/store/p1g77rlz39nag3mmqdr8mvhcbqsjgzjd-python2.7-BTrees-4.5.1
/nix/store/9rf0xr4c2x9fj3wy0y9hbhkfbgjjd9n6-python3.6-BTrees-4.5.1
```
