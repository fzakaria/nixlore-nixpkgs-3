From: "periklis" <periklis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pew: broken build
Date: Sun, 25 Nov 2018 17:16:17 +0000
Message-ID: <51034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/51034
X-GitHub-Login: periklis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
```
building '/nix/store/7xhmjy8hxp340hr2z2qql25c727ppiy1-pew-1.1.2.drv'...
builder for '/nix/store/7xhmjy8hxp340hr2z2qql25c727ppiy1-pew-1.1.2.drv' failed with exit code 1; last 10 log lines:
      raise ValueError('unknown locale: %s' % localename)
  ValueError: unknown locale: UTF-8


  ----------------------------------------------------------------------
  Ran 1 test in 0.000s

  FAILED (errors=1)
  Test failed: <unittest.runner.TextTestResult run=1 errors=1 failures=0>
  error: Test failed: <unittest.runner.TextTestResult run=1 errors=1 failures=0>
```
cc @berdario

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
GitHub: https://github.com/NixOS/nixpkgs/issues/51034
