From: "sanbor" <sanbor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Error installing python2.7-pandas-0.16.2 package
Date: Tue, 11 Aug 2015 20:32:56 +0000
Message-ID: <9207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9207
X-GitHub-Login: sanbor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can't install pandas in OSX.

```
test_dict_deprecate_kwarg (pandas.tests.test_util.TestDecorators) ... ok
test_missing_deprecate_kwarg (pandas.tests.test_util.TestDecorators) ... ok
test_locale (pandas.tests.test_util.TestTesting) ... ERROR

======================================================================
ERROR: test_locale (pandas.tests.test_util.TestTesting)
----------------------------------------------------------------------
Traceback (most recent call last):
  File "/private/var/folders/t9/l93xftz95gx9y9gq8zvq9wc00000gn/T/nix-build-python2.7-pandas-0.16.2.drv-0/pandas-0.16.2/pandas/tests/test_util.py", line 89, in test_locale
    self.assertTrue(len(locales) >= 1)
TypeError: object of type 'NoneType' has no len()

----------------------------------------------------------------------
Ran 7018 tests in 505.474s

FAILED (SKIP=341, errors=1)
builder for ‘/nix/store/gcfcm6dr4zrng9f8v778z1z7im8w78cx-python2.7-pandas-0.16.2.drv’ failed with exit code 1
error: build of ‘/nix/store/gcfcm6dr4zrng9f8v778z1z7im8w78cx-python2.7-pandas-0.16.2.drv’ failed
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/9207
