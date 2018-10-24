From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python36Packages.transaction: 2.2.1 -> 2.3.0
Date: Wed, 24 Oct 2018 05:22:34 +0000
Message-ID: <48946.c432516790@nixpkgs.nixlore.dev>
In-Reply-To: <48946@nixpkgs.nixlore.dev>
References: <48946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48946#issuecomment-432516790
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48946&attempt_id=b4d93417-5c5a-4076-8c5f-1bb6004b9997)

Attempted: python36Packages.transaction

Partial log (click to expand)
```
test_run_retries_but_gives_up (transaction.tests.test__manager.TransactionManagerTests) ... ok
test_run_stop_on_success (transaction.tests.test__manager.TransactionManagerTests) ... ok
test_savepoint_default (transaction.tests.test__manager.TransactionManagerTests) ... ok
test_savepoint_explicit (transaction.tests.test__manager.TransactionManagerTests) ... ok
test_unregisterSynch (transaction.tests.test__manager.TransactionManagerTests) ... ok

----------------------------------------------------------------------
Ran 189 tests in 0.105s

OK
```
