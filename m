From: "j-keck" <j-keck@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: c2hs doesn't build under 32bit
Date: Sat, 14 Feb 2015 21:00:47 +0000
Message-ID: <6343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6343
X-GitHub-Login: j-keck
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
nix-env -iA nixos.pkgs.haskellngPackages.c2hs
installing ‘c2hs-0.22.1’
...
         Test Cases   Total       
 Passed  41           41          
 Failed  2            2           
 Total   43           43          
Test suite test-bugs: FAIL
Test suite logged to: dist/test/c2hs-0.22.1-test-bugs.log
Test suite test-system: RUNNING...
Test suite test-system: PASS
Test suite logged to: dist/test/c2hs-0.22.1-test-system.log
1 of 2 test suites (1 of 2 test cases) passed.
builder for ‘/nix/store/v3218rmf7qb1s0afl5hb4008b456i0aa-c2hs-0.22.1.drv’ failed with exit code 1
error: build of ‘/nix/store/v3218rmf7qb1s0afl5hb4008b456i0aa-c2hs-0.22.1.drv’ failed
```

System: Linux nixos 3.14.29 #1-NixOS SMP Thu Jan 1 00:00:01 UTC 1970 i686 GNU/Linux

upstream issue: haskell/c2hs#121, upstream pr: haskell/c2hs#122

---
GitHub: https://github.com/NixOS/nixpkgs/issues/6343
