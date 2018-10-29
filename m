From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python36Packages.flask_migrate: 2.2.1 -> 2.3.0
Date: Mon, 29 Oct 2018 11:03:48 +0000
Message-ID: <49020.c433870442@nixpkgs.nixlore.dev>
In-Reply-To: <49020@nixpkgs.nixlore.dev>
References: <49020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49020#issuecomment-433870442
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49020&attempt_id=60a0f0b3-a13f-485d-9af3-7050393356d0)

Attempted: python27Packages.flask_migrate, python36Packages.flask_migrate

Partial log (click to expand)
```
test_migrate_upgrade (tests.test_migrate_flaskcli.TestMigrate) ... ok
test_multidb_migrate_upgrade (tests.test_multidb_migrate.TestMigrate) ... ok
test_multidb_migrate_upgrade (tests.test_multidb_migrate_flaskcli.TestMigrate) ... ok

----------------------------------------------------------------------
Ran 10 tests in 27.409s

OK
/nix/store/0mxjn5av8l2gnkxsibz5aghgh7d9zyc6-python2.7-Flask-Migrate-2.3.0
/nix/store/yvvzz8z53nzfbdxz0ajng157rrbxk3bk-python3.6-Flask-Migrate-2.3.0
```
