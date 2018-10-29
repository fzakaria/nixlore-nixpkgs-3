From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python36Packages.flask_migrate: 2.2.1 -> 2.3.0
Date: Mon, 29 Oct 2018 11:03:56 +0000
Message-ID: <49020.c433870473@nixpkgs.nixlore.dev>
In-Reply-To: <49020@nixpkgs.nixlore.dev>
References: <49020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49020#issuecomment-433870473
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49020&attempt_id=de9aa3a0-ed3c-4b7c-b933-55f74be57026)

Attempted: python27Packages.flask_migrate, python36Packages.flask_migrate

Partial log (click to expand)
```
test_custom_directory (tests.test_migrate.TestMigrate) ... ok
test_migrate_upgrade (tests.test_migrate.TestMigrate) ... ok
test_multidb_migrate_upgrade (tests.test_multidb_migrate.TestMigrate) ... ok

----------------------------------------------------------------------
Ran 10 tests in 13.588s

OK
/nix/store/b41jyw71y745v4p6cbmfgqd9z8y1hgm1-python2.7-Flask-Migrate-2.3.0
/nix/store/4nd1hxg5a2bdp4lnfkj1kyxw4xhs3a7n-python3.6-Flask-Migrate-2.3.0
```
