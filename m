From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flexget: 2.14.9 -> 2.14.16
Date: Fri, 24 Aug 2018 18:21:57 +0000
Message-ID: <45594.c415841874@nixpkgs.nixlore.dev>
In-Reply-To: <45594@nixpkgs.nixlore.dev>
References: <45594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45594#issuecomment-415841874
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45594&attempt_id=ca54c3a2-2fd1-4ab6-bb6e-8693b6fca381)

Attempted: flexget

Partial log (click to expand)
```

=============================== warnings summary ===============================
test/dialect/test_sqlite.py::TestTypes::()::test_native_datetime
  /nix/store/dbpy69gc0b28vnxg1n050m8csfrxxj2m-python2.7-SQLAlchemy-1.1.10/lib/python2.7/site-packages/sqlalchemy/testing/engines.py:43: UserWarning: testing_reaper couldn't rollback/close connection: Cannot operate on a closed database.
    "rollback/close connection: %s" % e)

-- Docs: http://doc.pytest.org/en/latest/warnings.html
==== 7202 passed, 878 skipped, 1 deselected, 1 warnings in 2551.80 seconds =====
cannot build derivation '/nix/store/mh2l0b0xqwa4c919nhgdxn00vkiddkz1-FlexGet-2.14.16.drv': 1 dependencies couldn't be built
error: build of '/nix/store/mh2l0b0xqwa4c919nhgdxn00vkiddkz1-FlexGet-2.14.16.drv' failed
```
