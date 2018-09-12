From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.BTrees: fix build
Date: Wed, 12 Sep 2018 23:36:03 +0000
Message-ID: <46588.c420833054@nixpkgs.nixlore.dev>
In-Reply-To: <46588@nixpkgs.nixlore.dev>
References: <46588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46588#issuecomment-420833054
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46588&attempt_id=f15d9453-b728-44fd-9292-4c99d3de3a87)

Attempted: python27Packages.BTrees, python36Packages.BTrees

Partial log (click to expand)
```
test_itervalues_filled_no_args (BTrees.tests.test__base.TreeTests) ... ok
test_itervalues_filled_w_args (BTrees.tests.test__base.TreeTests) ... ok
test_values_empty_no_args (BTrees.tests.test__base.TreeTests) ... ok
test_values_filled_no_args (BTrees.tests.test__base.TreeTests) ... ok
test_values_filled_w_args (BTrees.tests.test__base.TreeTests) ... ok

----------------------------------------------------------------------
Ran 4257 tests in 43.112s

OK (skipped=247)
```
