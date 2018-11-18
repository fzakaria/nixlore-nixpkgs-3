From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python36Packages.transaction: 2.3.0 -> 2.4.0
Date: Sun, 18 Nov 2018 13:56:43 +0000
Message-ID: <50586.c439694718@nixpkgs.nixlore.dev>
In-Reply-To: <50586@nixpkgs.nixlore.dev>
References: <50586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50586#issuecomment-439694718
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50586&attempt_id=9f1bc4c4-5aff-4617-89c9-4af44ba3c46f)

Attempted: python36Packages.transaction

Partial log (click to expand)
```
test_run_stop_on_success (transaction.tests.test__manager.TransactionManagerTests) ... ok
test_savepoint_default (transaction.tests.test__manager.TransactionManagerTests) ... ok
test_savepoint_explicit (transaction.tests.test__manager.TransactionManagerTests) ... ok
test_unregisterSynch (transaction.tests.test__manager.TransactionManagerTests) ... ok
test_unregisterSynch_on_transaction_manager_from_serparate_thread (transaction.tests.test__manager.TransactionManagerTests) ... ok

----------------------------------------------------------------------
Ran 194 tests in 0.106s

OK
```
