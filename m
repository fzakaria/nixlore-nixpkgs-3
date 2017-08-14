From: "chris-martin" <chris-martin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Package 'yi' is broken
Date: Mon, 14 Aug 2017 00:25:12 +0000
Message-ID: <28248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28248
X-GitHub-Login: chris-martin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

    nix-env -i yi

Unstable:

```
configuring
configureFlags: --verbose --prefix=/nix/store/552v9wmqci5dkk9vmljl8xp7vc8c01iq-yi-0.14.1 --libdir=$prefix/lib/$compiler --libsubdir=$pkgid --docdir=/nix/store/7i4fjxrj22gpcmpjdvx0p10nl1shv7jv-yi-0.14.1-doc/share/doc --with-gcc=gcc --package-db=/tmp/nix-build-yi-0.14.1.drv-0/package.conf.d --ghc-option=-optl=-Wl,-rpath=/nix/store/552v9wmqci5dkk9vmljl8xp7vc8c01iq-yi-0.14.1/lib/ghc-8.0.2/yi-0.14.1 --ghc-option=-j1 --disable-split-objs --disable-library-profiling --disable-profiling --enable-shared --disable-coverage --enable-library-vanilla --enable-executable-dynamic --enable-tests --ghc-option=-split-sections -fpango -fvty
Configuring yi-0.14.1...
Setup: Encountered missing dependencies:
yi-core >=0.14.1,
yi-misc-modes >=0.14.1,
yi-mode-haskell >=0.14.1,
yi-mode-javascript >=0.14.1
builder for ‘/nix/store/xv0g9bwnpkkj061nz651pbzh38w2pc0k-yi-0.14.1.drv’ failed with exit code 1
cannot build derivation ‘/nix/store/2spv7379wvxgf5mgm8aphp97kjx2rkb9-yi-custom.drv’: 1 dependencies couldn't be built
error: build of ‘/nix/store/2spv7379wvxgf5mgm8aphp97kjx2rkb9-yi-custom.drv’ failed
```

17.03:

```
configuring
configureFlags: --verbose --prefix=/nix/store/d642y8j935rlkpa5zb2786y49bhbfrdm-yi-0.14.0 --libdir=$prefix/lib/$compiler --libsubdir=$pkgid --with-gcc=gcc --package-db=/tmp/nix-build-yi-0.14.0.drv-0/package.conf.d --ghc-option=-optl=-Wl,-rpath=/nix/store/d642y8j935rlkpa5zb2786y49bhbfrdm-yi-0.14.0/lib/ghc-8.0.2/yi-0.14.0 --ghc-option=-j1 --disable-split-objs --disable-library-profiling --disable-profiling --enable-shared --disable-coverage --enable-library-vanilla --enable-executable-dynamic --enable-tests --ghc-option=-split-sections -fpango -fvty
Configuring yi-0.14.0...
Setup: Encountered missing dependencies:
yi-core >=0.14.0,
yi-misc-modes >=0.14.0,
yi-mode-haskell >=0.14.0,
yi-mode-javascript >=0.14.0
builder for ‘/nix/store/1d4akgb89m1jrmcs1dkmjbzl5j7cghqg-yi-0.14.0.drv’ failed with exit code 1
cannot build derivation ‘/nix/store/bj1whah4sg57gzynaviy4adikwfki66g-yi-custom.drv’: 1 dependencies couldn't be built
error: build of ‘/nix/store/bj1whah4sg57gzynaviy4adikwfki66g-yi-custom.drv’ failed
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/28248
