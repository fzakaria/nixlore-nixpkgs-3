From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python36Packages.flask_migrate: 2.2.1 -> 2.3.0
Date: Mon, 29 Oct 2018 11:04:10 +0000
Message-ID: <49020.c433870540@nixpkgs.nixlore.dev>
In-Reply-To: <49020@nixpkgs.nixlore.dev>
References: <49020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49020#issuecomment-433870540
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49020&attempt_id=11d76fbb-52ca-4629-be15-850a3358b5fa)

Attempted: python27Packages.flask_migrate, python36Packages.flask_migrate

Partial log (click to expand)
```
test_compare_type (tests.test_migrate.TestMigrate) ... ok
test_custom_directory (tests.test_migrate.TestMigrate) ... ok
test_migrate_upgrade (tests.test_migrate.TestMigrate) ... ok

----------------------------------------------------------------------
Ran 10 tests in 53.102s

OK
/nix/store/2jbsizj41ci3fl7nh3349xrrps2b3xnm-python2.7-Flask-Migrate-2.3.0
/nix/store/75pap0j59q7a532kwdlvv7jqyj1y3dsm-python3.6-Flask-Migrate-2.3.0
```
