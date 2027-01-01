From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: python3Packages.tensorboard: vendors bleach, webendcodings
Date: Fri, 01 Jan 2027 23:45:15 +0000
Message-ID: <610359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/610359
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20270101234515.xTgMHTZJWXO2-CJfgdWIvbki0i4Glg8D8G5SMhuP0Dk@z>

```
$ ls tensorboard/_vendor
bleach  __init__.py  webencodings
```
 
* bleach is no longer maintained: https://github.com/NixOS/nixpkgs/pull/599526
* the vendored version of bleach is 6.2.0 but some vulnerabilities were fixed in 6.4.0: https://github.com/mozilla/bleach/blob/main/CHANGES

cc @GaetanLepage

---
GitHub: https://github.com/NixOS/nixpkgs/issues/610359
