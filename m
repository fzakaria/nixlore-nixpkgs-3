From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python36Packages.transaction: 2.3.0 -> 2.4.0
Date: Sun, 18 Nov 2018 13:56:35 +0000
Message-ID: <50586.c439694707@nixpkgs.nixlore.dev>
In-Reply-To: <50586@nixpkgs.nixlore.dev>
References: <50586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50586#issuecomment-439694707
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50586&attempt_id=1a1ca0b4-124c-4a00-8e1e-138ae088fc30)

Attempted: python36Packages.transaction

Partial log (click to expand)
```
test_user_w_none (transaction.tests.test__transaction.TransactionTests) ... /build/transaction-2.4.0/transaction/tests/test__transaction.py:1066: DeprecationWarning: Expected text
  txn.user = b'phreddy'
ok
test_verifyImplements_ITransaction (transaction.tests.test__transaction.TransactionTests) ... ok
test_verifyProvides_ITransaction (transaction.tests.test__transaction.TransactionTests) ... ok

----------------------------------------------------------------------
Ran 194 tests in 0.068s

OK
```
