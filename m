From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Update tryton 4.8
Date: Wed, 22 Aug 2018 20:49:57 +0000
Message-ID: <45471.c415174972@nixpkgs.nixlore.dev>
In-Reply-To: <45471@nixpkgs.nixlore.dev>
References: <45471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45471#issuecomment-415174972
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45471&attempt_id=7de1ebf8-088c-41d5-a4d1-29cd1fe15ebf)

Attempted: tryton, trytond

Partial log (click to expand)
```
Test write one2many remove ... ok
test_write_write (trytond.tests.test_field_one2many.FieldOne2ManyReferenceTestCase)
Test write one2many write ... ok

----------------------------------------------------------------------
Ran 795 tests in 352.595s

OK (skipped=10)
/nix/store/qkmva1y03y3xwbpr4avk5dq06aq360j3-tryton-4.8.5
/nix/store/qq4z8hnawdgh5jkalyljx0msapfpjd87-trytond-4.8.4
```
