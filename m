From: "MP2E" <MP2E@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: libsigsegv fails 2 tests
Date: Tue, 03 Feb 2015 21:31:53 +0000
Message-ID: <6129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6129
X-GitHub-Login: MP2E
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
/nix/store/ysmyi3fafm9ngnq7hpzg6pkag4k8bi3h-bootstrap-tools/bin/sh: line 5: 18428 Bus error               ${dir}$tst
FAIL: stackoverflow1
/nix/store/ysmyi3fafm9ngnq7hpzg6pkag4k8bi3h-bootstrap-tools/bin/sh: line 5: 18452 Bus error               ${dir}$tst
FAIL: stackoverflow2
===================
2 of 5 tests failed
===================
make[2]: *** [check-TESTS] Error 1
make[2]: Leaving directory `/tmp/nix-build-libsigsegv-2.10.drv-0/libsigsegv-2.10/tests'
make[1]: *** [check-am] Error 2
make[1]: Leaving directory `/tmp/nix-build-libsigsegv-2.10.drv-0/libsigsegv-2.10/tests'
make: *** [check-recursive] Error 1
builder for ‘/nix/store/p5nrsbpq04cfdbn0ffwx13ld4nqrzjls-libsigsegv-2.10.drv’ failed with exit code 2
cannot build derivation ‘/nix/store/lg6phvkvazj26alfl2h5p9z3cbnxlihk-stdenv.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/kc8nmhjqjr2b1hy0dsxlbv4z3nrq63cz-chromium-binary-plugins.drv’: 1 dependencies couldn't be built
error: build of ‘/nix/store/kc8nmhjqjr2b1hy0dsxlbv4z3nrq63cz-chromium-binary-plugins.drv’ failed
(use ‘--show-trace’ to show detailed location information)
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/6129
