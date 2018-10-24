From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python36Packages.flask_migrate: 2.2.1 -> 2.3.0
Date: Wed, 24 Oct 2018 14:59:40 +0000
Message-ID: <49020.c432694837@nixpkgs.nixlore.dev>
In-Reply-To: <49020@nixpkgs.nixlore.dev>
References: <49020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49020#issuecomment-432694837
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49020&attempt_id=1a16cbe5-7086-4575-afee-a6a6386029b8)

Attempted: python36Packages.flask_migrate

Partial log (click to expand)
```
test_compare_type (tests.test_migrate.TestMigrate) ... ok
test_custom_directory (tests.test_migrate.TestMigrate) ... ok
test_migrate_upgrade (tests.test_migrate.TestMigrate) ... ok
test_multidb_migrate_upgrade (tests.test_multidb_migrate.TestMigrate) ... ok

----------------------------------------------------------------------
Ran 10 tests in 29.563s

OK
/nix/store/4nd1hxg5a2bdp4lnfkj1kyxw4xhs3a7n-python3.6-Flask-Migrate-2.3.0
```
