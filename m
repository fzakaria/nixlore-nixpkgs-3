From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: package update: papis
Date: Mon, 28 Jan 2019 16:59:00 +0000
Message-ID: <54821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/54821
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
I was really excited to discover another option than mendeley/zotero: papis but couldn't install it on nixos-unstable bcause of the following error...

### Steps to reproduce
```
note: keeping build directory '/tmp/nix-build-python3.7-dateparser-0.7.0.drv-0'
builder for '/nix/store/c30nlyv9wjwzizd7x37hvh4cmqn4k8ma-python3.7-dateparser-0.7.0.drv' failed with exit code 1; last 10 log lines:
  - M
  + Miércoles 31 Diciembre 2014
  
  
  ----------------------------------------------------------------------
  Ran 23161 tests in 436.774s
  
  FAILED (failures=3, skipped=7)
  Test failed: <unittest.runner.TextTestResult run=23161 errors=0 failures=3>
  error: Test failed: <unittest.runner.TextTestResult run=23161 errors=0 failures=3>
cannot build derivation '/nix/store/dpvjy2zrn6px51j9kg64vrpnpi32ljgq-python3.7-maya-0.3.3.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/d1pmqfwddlw0627vgi2hli14168d6x5g-python3.7-Flask-Common-0.3.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/r6w3vdf98wbwd4b67x1cqbbj62d0c1lq-python3.7-httpbin-0.6.2.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/c24lh992njn2534iv57ykkmknii7wayf-python3.7-pytest-httpbin-0.3.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/p6lhmcprvvh6smy4hy3cnk7vr46lmlkw-python3.7-vcrpy-2.0.1.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/afk0dgp0khpd3qkxlgmv6f5sx78420x7-python3.7-habanero-0.6.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/4c4cxz0vw15qbqi8hsksam6gpbrmly3a-papis-0.6.drv': 1 dependencies couldn't be built

```
@nico202 would it be possible to bump the package please ? seems like 0.6 is old (0.7.4 available)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/54821
