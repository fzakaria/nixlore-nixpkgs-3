From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] sqlite: 3.24.0 -> 3.25.3
Date: Fri, 16 Nov 2018 09:10:25 +0000
Message-ID: <46852.c439328957@nixpkgs.nixlore.dev>
In-Reply-To: <46852@nixpkgs.nixlore.dev>
References: <46852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46852#issuecomment-439328957
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46852&attempt_id=d4681826-fca6-47dd-a56b-47791d68f539)

Attempted: python3Packages.sqlalchemy, pythonPackages.sqlalchemy

Partial log (click to expand)
```
SKIP [1] /nix/store/qxg41pgsfq36rag93ibphdikqr2mknjj-python3.7-SQLAlchemy-1.2.13/lib/python3.7/site-packages/sqlalchemy/testing/config.py:101: 'test_safe_reraise_py2k_warning' : Python version 2.xx is required.
SKIP [1] /nix/store/qxg41pgsfq36rag93ibphdikqr2mknjj-python3.7-SQLAlchemy-1.2.13/lib/python3.7/site-packages/sqlalchemy/testing/config.py:101: 'test_sql_expr_w_mods_bump' : sqlite doesn't support 'returning'
SKIP [1] /nix/store/qxg41pgsfq36rag93ibphdikqr2mknjj-python3.7-SQLAlchemy-1.2.13/lib/python3.7/site-packages/sqlalchemy/testing/config.py:101: 'test_versioncheck_for_update' : no FOR UPDATE NOWAIT support
SKIP [1] /nix/store/qxg41pgsfq36rag93ibphdikqr2mknjj-python3.7-SQLAlchemy-1.2.13/lib/python3.7/site-packages/sqlalchemy/testing/config.py:101: 'test_versioncheck_for_update_legacy' : no FOR UPDATE NOWAIT support
SKIP [2] /nix/store/qxg41pgsfq36rag93ibphdikqr2mknjj-python3.7-SQLAlchemy-1.2.13/lib/python3.7/site-packages/sqlalchemy/testing/config.py:101: 'ZooMarkTest' unsupported on any DB implementation 'sqlite(3.25.3)+pysqlite'

=========== 7912 passed, 912 skipped, 1 deselected in 387.10 seconds ===========
pytestcachePhase
/nix/store/qxg41pgsfq36rag93ibphdikqr2mknjj-python3.7-SQLAlchemy-1.2.13
/nix/store/ryrnf6v29f541rkdh61pagjrp6asjqf0-python2.7-SQLAlchemy-1.2.13
```
