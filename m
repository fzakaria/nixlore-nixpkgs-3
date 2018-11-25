From: "periklis" <periklis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: vulnix: broken on unstable for darwin
Date: Sun, 25 Nov 2018 09:23:15 +0000
Message-ID: <51016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/51016
X-GitHub-Login: periklis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
```
builder for '/nix/store/vqq9f25s8w5q4lz4bs9rgi6ai737r64k-python3.7-manuel-1.8.0.drv' failed with exit code 1; last 10 log lines:
  Got:
      <re.Match object; span=(70, 84), match='three: 3, 5, 1'>


  ----------------------------------------------------------------------
  Ran 60 tests in 0.437s

  FAILED (failures=1)
  Test failed: <unittest.runner.TextTestResult run=60 errors=0 failures=1>
  error: Test failed: <unittest.runner.TextTestResult run=60 errors=0 failures=1>
cannot build derivation '/nix/store/zqv93rx0yj02g06b1gs74ra4lf285b7i-python3.7-ZODB-5.4.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/lr6xbq2144bli4r19f1vn1w1d7swpj83-vulnix-1.7.1.drv': 1 dependencies couldn't be built
```
@ckauhaus

### Steps to reproduce

## Technical details
```
- system: `"x86_64-darwin"`
 - host os: `Darwin 18.0.0, macOS 10.14`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.1.3`
 - channels(root): `"nixpkgs-18.09pre149107.3878342ef02"`
 - nixpkgs: `/Users/username/path/to/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/51016
