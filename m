From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] sqlite: 3.24.0 -> 3.25.3
Date: Sat, 13 Oct 2018 15:30:14 +0000
Message-ID: <46852.c429550906@nixpkgs.nixlore.dev>
In-Reply-To: <46852@nixpkgs.nixlore.dev>
References: <46852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46852#issuecomment-429550906
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rebased and bumped SQLAlchemy. Unfortunately, that didn't fix the failed test:

```
FAIL test/base/test_tutorials.py::DocTest::()::test_core
====== 1 failed, 7902 passed, 914 skipped, 1 deselected in 440.51 seconds ======
builder for '/nix/store/h190m2nwlm7q8h0j9d6z3a0dv9v6sv55-python2.7-SQLAlchemy-1.2.12.drv' failed with exit code 1
error: build of '/nix/store/h190m2nwlm7q8h0j9d6z3a0dv9v6sv55-python2.7-SQLAlchemy-1.2.12.drv' failed
```
