From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] trytond: 4.2.1 -> 4.6.2
Date: Wed, 28 Feb 2018 18:47:46 +0000
Message-ID: <36067.c369341567@nixpkgs.nixlore.dev>
In-Reply-To: <36067@nixpkgs.nixlore.dev>
References: <36067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36067#issuecomment-369341567
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36067&attempt_id=4365762f-6fc4-46e5-87e4-03c4020aa52d)

Partial log (click to expand)
```
test_null_ordering (trytond.tests.test_modelsql.ModelSQLTestCase)
Test NULL ordering ... ok
test_required_field_missing (trytond.tests.test_modelsql.ModelSQLTestCase)
Test error message when a required field is missing ... skipped 'SQLite not concerned because tryton don\'t set "NOT NULL"constraint: "ALTER TABLE" don\'t support NOT NULL constraintwithout default value'

----------------------------------------------------------------------
Ran 266 tests in 3267.359s

OK (skipped=5)
/nix/store/zi3mc8ypy6bv57jycmrq22s61ab5zpdp-trytond-4.6.2
```
