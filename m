From: "datakurre" <datakurre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: darwin: python: pandas 0.17.1 broken on darwin (sandbox)
Date: Fri, 11 Dec 2015 06:21:31 +0000
Message-ID: <11623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11623
X-GitHub-Login: datakurre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Probably only broken when darwin build sandbox is enabled. 

```
test_locale (pandas.tests.test_testing.TestLocale) ... ERROR

======================================================================
ERROR: test_locale (pandas.tests.test_testing.TestLocale)
----------------------------------------------------------------------
Traceback (most recent call last):
  File "/private/var/folders/y6/2zdynm9x3nv6sq5p6780dwdc0000gn/T/nix-build-python2.7-pandas-0.17.1.drv-0/pandas-0.17.1/pandas/tests/test_testing.py", line 628, in test_locale
    self.assertTrue(len(locales) >= 1)
TypeError: object of type 'NoneType' has no len()

----------------------------------------------------------------------
Ran 6595 tests in 1920.533s
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/11623
