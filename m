From: "nomosyn" <nomosyn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Darwin: Incompatible library version: libnatspec.0.dylib requires version 8.0.0 or later
Date: Thu, 30 Apr 2015 14:28:17 +0000
Message-ID: <7646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7646
X-GitHub-Login: nomosyn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

![capture d ecran 2015-03-20 a 19 44 18](https://cloud.githubusercontent.com/assets/2693150/6758603/8c764e60-cf39-11e4-9e8a-ecab4b2e8136.png)

```
$ cd .../nixpkgs

$ git rev-parse HEAD
4cdb4a4fef93b54dd41aab93d333c703df4d5803

$ nix-env -u

... [lots of stuff] ...
Cases: 7  Tried: 7  Errors: 1  Failures: 0
Test suite test-zip-archive: FAIL
Test suite logged to: dist/test/zip-archive-0.2.3.7-test-zip-archive.log
0 of 1 test suites (0 of 1 test cases) passed.
builder for ‘/nix/store/02sq40ds8vj3v9z2d1lrglr6qi214j49-haskell-zip-archive-0.2.3.7.drv’ failed with exit code 1
cannot build derivation ‘/nix/store/nln8dljnm2w1cykx5zx1i2zxd6vw9vhx-pandoc-1.13.2.1.drv’: 1 dependencies couldn't be built
error: build of ‘/nix/store/nln8dljnm2w1cykx5zx1i2zxd6vw9vhx-pandoc-1.13.2.1.drv’ failed
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/7646
