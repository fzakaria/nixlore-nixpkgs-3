From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python36Packages.transaction: 2.2.1 -> 2.3.0
Date: Wed, 24 Oct 2018 05:22:34 +0000
Message-ID: <48946.c432516788@nixpkgs.nixlore.dev>
In-Reply-To: <48946@nixpkgs.nixlore.dev>
References: <48946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48946#issuecomment-432516788
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48946&attempt_id=0de94840-38d0-4ea0-8e52-cba16e0435ad)

Attempted: python36Packages.transaction

Partial log (click to expand)
```
test_basic_abort (transaction.tests.test_register_compat.BBBTests) ... ok
test_basic_commit (transaction.tests.test_register_compat.BBBTests) ... ok
test_tpc_error (transaction.tests.test_register_compat.BBBTests) ... ok
testRollbackRollsbackDataManagersThatJoinedLater (transaction.tests.test_savepoint.SavepointTests) ... ok
test_commit_after_rollback_for_dm_that_joins_after_savepoint (transaction.tests.test_savepoint.SavepointTests) ... ok

----------------------------------------------------------------------
Ran 189 tests in 0.094s

OK
```
