From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python36Packages.python-sql: 0.9 -> 1.0.0
Date: Wed, 24 Oct 2018 04:11:44 +0000
Message-ID: <48936.c432506204@nixpkgs.nixlore.dev>
In-Reply-To: <48936@nixpkgs.nixlore.dev>
References: <48936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48936#issuecomment-432506204
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48936&attempt_id=453ec46b-b3ce-42e6-98f6-4d2c083df6a9)

Attempted: python36Packages.python-sql

Partial log (click to expand)
```
test_select_union (sql.tests.test_select.TestSelect) ... ok
test_select_union_order (sql.tests.test_select.TestSelect) ... ok
test_select_without_from (sql.tests.test_select.TestSelect) ... ok
test_window (sql.tests.test_select.TestSelect) ... ok
test_with (sql.tests.test_select.TestSelect) ... ok

----------------------------------------------------------------------
Ran 152 tests in 0.109s

OK
```
