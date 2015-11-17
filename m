From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gnucash test suite failure after staging merge
Date: Tue, 17 Nov 2015 10:16:40 +0000
Message-ID: <11084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11084
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Citing from http://hydra.cryp.to/build/1365143/log/raw:
```
TEST: test-qof... (pid=8603)
* 15:25:26 OTHER <GLib> duplicate test case path: /qof/qofbook
FAIL: test-qof
/nix/store/gb2dwphbdjk56h0lbbyma32rlid022ad-bash-4.3-p42/bin/bash: line 1:  8602 Terminated              gtester --verbose test-qof
Makefile:778: recipe for target 'test' failed
make[5]: *** [test] Error 143
make[5]: Leaving directory '/tmp/nix-build-gnucash-2.4.15.drv-0/gnucash-2.4.15/src/libqof/qof/test'
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/11084
