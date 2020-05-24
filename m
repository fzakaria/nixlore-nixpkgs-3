From: "eadwu" <eadwu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python27Packages.sqlalchemy-utils: 0.36.3 -> 0.36.5
Date: Sun, 24 May 2020 18:05:51 +0000
Message-ID: <88752.r417379245@nixpkgs.nixlore.dev>
In-Reply-To: <88752@nixpkgs.nixlore.dev>
References: <88752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88752#pullrequestreview-417379245
X-GitHub-Login: eadwu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

```
builder for '/nix/store/nlnppfb1gxmzl1ddvpraijp3a15ip28s-python3.8-apache-airflow-1.10.5.drv' failed with exit code 1; last 10 log lines:
  airflow.models.dagbag.DagBag: DEBUG: Importing /build/source/airflow/example_dags/example_branch_operator.py
  airflow.models.dagbag.DagBag: DEBUG: Loaded DAG <DAG: example_branch_operator>
  airflow.models.dagbag.DagBag: DEBUG: Importing /build/source/airflow/example_dags/subdags/subdag.py
  --------------------- >> end captured logging << ---------------------

  ----------------------------------------------------------------------
  Ran 56 tests in 20.703s

  FAILED (errors=3, failures=1)
  [2020-05-24 18:02:33,173] {settings.py:238} DEBUG - Disposing DB connection pool (PID 457)
cannot build derivation '/nix/store/1dxxyynb4idxa603hk5s5bwgxxl2b146-env.drv': 1 dependencies couldn't be built
[32 built (1 failed), 276 copied (505.1 MiB), 106.2 MiB DL]
error: build of '/nix/store/1dxxyynb4idxa603hk5s5bwgxxl2b146-env.drv' failed
https://github.com/NixOS/nixpkgs/pull/88752
1 package failed to build:
python38Packages.apache-airflow

15 packages built:
apache-airflow python27Packages.sqlalchemy-utils python37Packages.flask-appbuilder python37Packages.sqlalchemy-utils python38Packages.flask-appbuilder python38Packages.sqlalchemy-utils sourcehut.buildsrht sourcehut.dispatchsrht sourcehut.gitsrht sourcehut.hgsrht sourcehut.listssrht sourcehut.mansrht sourcehut.metasrht sourcehut.pastesrht sourcehut.todosrht
```

Reviewed-by: eadwu <eadwu@users.noreply.github.com>
