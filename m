From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.zodb: fix tests
Date: Thu, 13 Sep 2018 11:43:25 +0000
Message-ID: <46602.c420977880@nixpkgs.nixlore.dev>
In-Reply-To: <46602@nixpkgs.nixlore.dev>
References: <46602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46602#issuecomment-420977880
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46602&attempt_id=8109d418-ec90-4fdb-967a-5a008694f8fe)

Attempted: python36Packages.zodb, python27Packages.zodb, vulnix

Partial log (click to expand)
```
checkSavepointRollbackAndReadCurrent (ZODB.tests.testZODB.ZODBTests) ... ok
checkTxnBeginImpliesAbort (ZODB.tests.testZODB.ZODBTests) ... ok

----------------------------------------------------------------------
Ran 1164 tests in 110.385s

OK
/nix/store/p8iydlqj7j7sanrg1kikp39q4hcxqdvm-python3.6-ZODB-5.4.0
/nix/store/n1d9hvkn4fy8ap9ks2fk8m7k0ccq5shp-python2.7-ZODB-5.4.0
/nix/store/01nx4mjndjp165wwv0gdqg7c7cp05gww-vulnix-1.7.1
```
