From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Minor upstream update Tryton 4 8
Date: Thu, 02 Aug 2018 01:32:23 +0000
Message-ID: <43604.c409776308@nixpkgs.nixlore.dev>
In-Reply-To: <43604@nixpkgs.nixlore.dev>
References: <43604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43604#issuecomment-409776308
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43604&attempt_id=e9527a5b-a4c2-4516-8a09-8ceb99677e8d)

Attempted: tryton, trytond

Partial log (click to expand)
```
Test write integer ... ok
test_write_non_integer (trytond.tests.test_field_integer.FieldIntegerTestCase)
Test write integer with non integer ... ok

----------------------------------------------------------------------
Ran 795 tests in 296.155s

OK (skipped=10)
/nix/store/f3883ydsq2n22g0z5qb02pls3rfvvh5k-tryton-4.8.3
/nix/store/qc48d77krvr79w9xfqjrywvyali0qhp3-trytond-4.8.2
```
