From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Update tryton 4.8
Date: Wed, 22 Aug 2018 20:45:29 +0000
Message-ID: <45471.c415173702@nixpkgs.nixlore.dev>
In-Reply-To: <45471@nixpkgs.nixlore.dev>
References: <45471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45471#issuecomment-415173702
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45471&attempt_id=b1a76fb4-25a7-488c-a99f-bf86a7201c8c)

Attempted: tryton, trytond

Partial log (click to expand)
```
Test set_multivalue extra pattern ... ok
test_set_multivalue_match_none (trytond.tests.test_multivalue.MultiValueTestCase)
Test set_multivalue matches None ... ok

----------------------------------------------------------------------
Ran 795 tests in 47.593s

OK (skipped=10)
/nix/store/06hk4pv72krsz36bdm4ibl5xk57f8bmc-tryton-4.8.5
/nix/store/389bpvlzv69mqrxdl2pkq0cfdpmjvh9n-trytond-4.8.4
```
