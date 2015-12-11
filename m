From: "datakurre" <datakurre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: darwin: perl: libwww build tests fail on darwin (sandbox)
Date: Fri, 11 Dec 2015 06:59:22 +0000
Message-ID: <11624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11624
X-GitHub-Login: datakurre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Build passes when sandbox is disabled.

```
Test Summary Report
-------------------
t/local/get.t         (Wstat: 0 Tests: 1 Failed: 1)
  Failed test:  1
  Parse errors: Bad plan.  You planned 0 tests but ran 1.
Files=16, Tests=130, 17 wallclock secs ( 0.11 usr  0.05 sys +  2.31 cusr  0.90 csys =  3.37 CPU)
Result: FAIL
Failed 1/16 test programs. 1/130 subtests failed.
Makefile:1067: recipe for target 'test_dynamic' failed
make: *** [test_dynamic] Error 255
builder for ‘/nix/store/av7q9k2lx8z5w82q5dsyrjk57rlmbmy9-perl-libwww-perl-6.13.drv’ failed with exit code 2
``
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/11624
