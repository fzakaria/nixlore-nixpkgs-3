From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] sqlite: 3.24.0 -> 3.25.3
Date: Fri, 16 Nov 2018 09:14:19 +0000
Message-ID: <46852.c439329985@nixpkgs.nixlore.dev>
In-Reply-To: <46852@nixpkgs.nixlore.dev>
References: <46852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46852#issuecomment-439329985
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46852&attempt_id=55d22ae7-8194-47f0-b235-aaa4db1e9ea8)

Attempted: python3Packages.sqlalchemy, pythonPackages.sqlalchemy

Partial log (click to expand)
```
SKIP [5] /nix/store/qj2qqaqsi09zaihsj3pvsia6zdw1bkkm-python2.7-SQLAlchemy-1.2.13/lib/python2.7/site-packages/sqlalchemy/testing/config.py:101: 'CTEDefaultTest' unsupported on any DB implementation 'sqlite(3.25.3)+pysqlite'custom function and not postgresql and not mssql and not oracle
SKIP [1] /nix/store/qj2qqaqsi09zaihsj3pvsia6zdw1bkkm-python2.7-SQLAlchemy-1.2.13/lib/python2.7/site-packages/sqlalchemy/testing/config.py:101: 'test_with_implicit_returning' : sqlite doesn't support 'returning'
SKIP [1] /nix/store/qj2qqaqsi09zaihsj3pvsia6zdw1bkkm-python2.7-SQLAlchemy-1.2.13/lib/python2.7/site-packages/sqlalchemy/testing/config.py:101: 'test_begin_begin_nested_rollback_commit' : savepoints not supported
SKIP [1] /nix/store/qj2qqaqsi09zaihsj3pvsia6zdw1bkkm-python2.7-SQLAlchemy-1.2.13/lib/python2.7/site-packages/sqlalchemy/testing/config.py:101: 'test_rollback_on_invalid_savepoint' : savepoints not supported
SKIP [7] /nix/store/qj2qqaqsi09zaihsj3pvsia6zdw1bkkm-python2.7-SQLAlchemy-1.2.13/lib/python2.7/site-packages/sqlalchemy/testing/config.py:101: 'PassiveDeletesTest' unsupported on any DB implementation 'sqlite(3.25.3)+pysqlite'not supported by database

=========== 7914 passed, 915 skipped, 1 deselected in 986.85 seconds ===========
pytestcachePhase
/nix/store/1pp72mbg84ii77rnv2m4l9p66knbykwn-python3.7-SQLAlchemy-1.2.13
/nix/store/qj2qqaqsi09zaihsj3pvsia6zdw1bkkm-python2.7-SQLAlchemy-1.2.13
```
