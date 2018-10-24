From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python36Packages.flask_migrate: 2.2.1 -> 2.3.0
Date: Wed, 24 Oct 2018 14:59:34 +0000
Message-ID: <49020.c432694788@nixpkgs.nixlore.dev>
In-Reply-To: <49020@nixpkgs.nixlore.dev>
References: <49020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49020#issuecomment-432694788
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49020&attempt_id=6be24bcb-bb8b-475f-9403-e6db803c311a)

Attempted: python36Packages.flask_migrate

Partial log (click to expand)
```
test_alembic_version (tests.test_migrate.TestMigrate) ... ok
test_compare_type (tests.test_migrate.TestMigrate) ... ok
test_custom_directory (tests.test_migrate.TestMigrate) ... ok
test_migrate_upgrade (tests.test_migrate.TestMigrate) ... ok

----------------------------------------------------------------------
Ran 10 tests in 52.539s

OK
/nix/store/75pap0j59q7a532kwdlvv7jqyj1y3dsm-python3.6-Flask-Migrate-2.3.0
```
