From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python36Packages.python-sql: 0.9 -> 1.0.0
Date: Wed, 24 Oct 2018 04:11:27 +0000
Message-ID: <48936.c432506170@nixpkgs.nixlore.dev>
In-Reply-To: <48936@nixpkgs.nixlore.dev>
References: <48936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48936#issuecomment-432506170
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48936&attempt_id=153978db-ddd9-4947-b6c6-6385578160fb)

Attempted: python36Packages.python-sql

Partial log (click to expand)
```
test_update2 (sql.tests.test_update.TestUpdate) ... ok
test_update_returning (sql.tests.test_update.TestUpdate) ... ok
test_update_returning_select (sql.tests.test_update.TestUpdate) ... ok
test_update_subselect (sql.tests.test_update.TestUpdate) ... ok
test_with (sql.tests.test_update.TestUpdate) ... ok

----------------------------------------------------------------------
Ran 152 tests in 0.056s

OK
```
