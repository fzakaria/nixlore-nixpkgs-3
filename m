From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pypy3: remove runtime-wrapper
Date: Sun, 23 Dec 2018 09:54:12 +0000
Message-ID: <52635.c449625685@nixpkgs.nixlore.dev>
In-Reply-To: <52635@nixpkgs.nixlore.dev>
References: <52635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52635#issuecomment-449625685
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry I could not test your change.
The following test keeps failing for me on different machines:
```
test_reorganize (test.test_dbm_gnu.TestGdbm) ... FAIL

======================================================================
FAIL: test_reorganize (test.test_dbm_gnu.TestGdbm)
----------------------------------------------------------------------
Traceback (most recent call last):
  File "/build/pypy-pypy-fdd60ed87e94/lib-python/3/test/test_dbm_gnu.py", line 74, in test_reorganize
    self.assertTrue(size0 < size1)
AssertionError: False is not true

----------------------------------------------------------------------
Ran 5 tests in 0.415s

FAILED (failures=1)
1 test failed:
    test_dbm_gnu
test test_dbm_gnu failed

=========================== short test summary info ============================
FAIL lib-python/3/test/test_dbm_gnu.py::unmodified
```
