From: "DamienCassou" <DamienCassou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] pythonPackages.keyring: 3.3 -> 8.4.1
Date: Wed, 17 Feb 2016 12:35:29 +0000
Message-ID: <13065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13065
X-GitHub-Login: DamienCassou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This won't build, but I don't understand why. Can somebody please help me? Error message is:

```
[...]
============================= test session starts ==============================
platform linux -- Python 3.4.4, pytest-2.8.6, py-1.4.31, pluggy-0.3.1
rootdir: /tmp/nix-build-python3.4-keyring-8.4.1.drv-6/keyring-8.4.1, inifile: pytest.ini
collected 40 items / 1 errors

keyring/core.py .
keyring/py33compat.py .
keyring/backends/fail.py .
keyring/tests/backends/test_OS_X.py ssssssss.
keyring/tests/backends/test_SecretService.py ssssssss.
keyring/tests/backends/test_Windows.py ssssssss
keyring/tests/backends/test_kwallet.py ssssssss
keyring/util/__init__.py .
keyring/util/properties.py ..

==================================== ERRORS ====================================
______________________ ERROR collecting nix_run_setup.py _______________________
/nix/store/7gwsaqlkznlss7krpka08d1mf2w8zinb-python3.4-py-1.4.31/lib/python3.4/site-packages/py/_path/local.py:668: in pyimport
    raise self.ImportMismatchError(modname, modfile, self)
E   py._path.local.ImportMismatchError: ('nix_run_setup', 'setup.py', local('/tmp/nix-build-python3.4-keyring-8.4.1.drv-6/keyring-8.4.1/nix_run_setup.py'))
================ 8 passed, 32 skipped, 1 error in 0.22 seconds =================
note: keeping build directory ‘/tmp/nix-build-python3.4-keyring-8.4.1.drv-6’
builder for ‘/nix/store/kipch2wpsz4rks3xy6r1xi4b19xvrl1w-python3.4-keyring-8.4.1.drv’ failed with exit code 1
error: build of ‘/nix/store/kipch2wpsz4rks3xy6r1xi4b19xvrl1w-python3.4-keyring-8.4.1.drv’ failed
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/13065
base-commit: 800fdcfa11650d8699e8466e87fa2e0566f0d1f8
