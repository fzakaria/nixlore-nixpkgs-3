From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] sqlite: 3.24.0 -> 3.25.3
Date: Wed, 07 Nov 2018 08:39:59 +0000
Message-ID: <46852.c436546737@nixpkgs.nixlore.dev>
In-Reply-To: <46852@nixpkgs.nixlore.dev>
References: <46852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46852#issuecomment-436546737
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46852&attempt_id=b8e73ea0-ea92-4224-b762-15eae1059b76)

Attempted: pythonPackages.sqlalchemy, python3Packages.sqlalchemy

Partial log (click to expand)
```
SKIP [1] /nix/store/z9wazczwi0zf753f2apb0kvf7dr1g85b-python2.7-SQLAlchemy-1.2.13/lib/python2.7/site-packages/sqlalchemy/testing/config.py:101: 'TupleTest' unsupported on any DB implementation 'sqlite(3.25.3)+pysqlite'
SKIP [1] /nix/store/z9wazczwi0zf753f2apb0kvf7dr1g85b-python2.7-SQLAlchemy-1.2.13/lib/python2.7/site-packages/sqlalchemy/testing/config.py:101: 'test_no_defaults_second_table' : Multi table update
SKIP [7] /nix/store/z9wazczwi0zf753f2apb0kvf7dr1g85b-python2.7-SQLAlchemy-1.2.13/lib/python2.7/site-packages/sqlalchemy/testing/config.py:101: 'DateTimeTZRangeRoundTripTest' unsupported on any DB implementation 'sqlite(3.25.3)+pysqlite'custom function
SKIP [1] /nix/store/z9wazczwi0zf753f2apb0kvf7dr1g85b-python2.7-SQLAlchemy-1.2.13/lib/python2.7/site-packages/sqlalchemy/testing/config.py:101: 'test_reverse_eng_name' : foo
SKIP [1] /nix/store/z9wazczwi0zf753f2apb0kvf7dr1g85b-python2.7-SQLAlchemy-1.2.13/lib/python2.7/site-packages/sqlalchemy/testing/config.py:101: 'test_direct_params_returning' : sqlite doesn't support 'returning'
SKIP [1] /nix/store/z9wazczwi0zf753f2apb0kvf7dr1g85b-python2.7-SQLAlchemy-1.2.13/lib/python2.7/site-packages/sqlalchemy/testing/config.py:101: 'test_bad_freetds_warning' : not mssql+pymssql
FAIL test/base/test_tutorials.py::DocTest::()::test_core
===== 1 failed, 7913 passed, 915 skipped, 1 deselected in 1027.78 seconds ======
builder for '/nix/store/jfn3wcx503gcnz3gn2jkq1mm1rqdlkxp-python2.7-SQLAlchemy-1.2.13.drv' failed with exit code 1
error: build of '/nix/store/iskgqfbhmhdfwiggrxpy75nldgyiyvqf-python3.7-SQLAlchemy-1.2.13.drv', '/nix/store/jfn3wcx503gcnz3gn2jkq1mm1rqdlkxp-python2.7-SQLAlchemy-1.2.13.drv' failed
```
