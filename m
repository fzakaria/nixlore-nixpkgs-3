From: "simendsjo" <simendsjo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot compile haskellPackages.reflex
Date: Sun, 06 Nov 2016 11:06:48 +0000
Message-ID: <20200.c258673944@nixpkgs.nixlore.dev>
In-Reply-To: <20200@nixpkgs.nixlore.dev>
References: <20200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20200#issuecomment-258673944
X-GitHub-Login: simendsjo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm getting the same kind of error when trying to install hoogle-index too
```
building path(s) ‘/nix/store/x596rbhqab6lv393ad7hrhg07jymygsq-hoogle-index-0.4.4’
setupCompilerEnvironmentPhase
Build with /nix/store/2gibm58q01bigb6xxbnyw9fv871qaxc9-ghc-8.0.1.
unpacking sources
unpacking source archive /nix/store/ia9k9v6jgcdc468wr4y2a6mgd53qjc3g-hoogle-index-0.4.4.tar.gz
source root is hoogle-index-0.4.4
setting SOURCE_DATE_EPOCH to timestamp 1460557361 of file hoogle-index-0.4.4/Setup.hs
patching sources
compileBuildDriverPhase
setupCompileFlags: -package-db=/tmp/nix-build-hoogle-index-0.4.4.drv-0/package.conf.d -j1 -threaded
[1 of 1] Compiling Main             ( Setup.hs, /tmp/nix-build-hoogle-index-0.4.4.drv-0/Main.o )
Linking Setup ...
configuring
configureFlags: --verbose --prefix=/nix/store/x596rbhqab6lv393ad7hrhg07jymygsq-hoogle-index-0.4.4 --libdir=$prefix/lib/$compiler --libsubdir=$pkgid --with-gcc=gcc --package-db=/tmp/nix-build-hoogle-index-0.4.4.drv-0/package.conf.d --ghc-option=-optl=-Wl,-rpath=/nix/store/x596rbhqab6lv393ad7hrhg07jymygsq-hoogle-index-0.4.4/lib/ghc-8.0.1/hoogle-index-0.4.4 --ghc-option=-j1 --enable-split-objs --disable-library-profiling --disable-profiling --enable-shared --enable-library-vanilla --enable-executable-dynamic --enable-tests
Configuring hoogle-index-0.4.4...
Setup: Encountered missing dependencies:
Cabal >=1.20 && <1.23, hoogle ==4.2.*
builder for ‘/nix/store/ll1h1fbfc66q188k1wb4hm0fd39n1l4y-hoogle-index-0.4.4.drv’ failed with exit code 1
cannot build derivation ‘/nix/store/plnin30iz26smhnf5qx82s0yb3b8kqb6-system-path.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/frn7dwmxsvhb8akb6627njb6nx0aiszx-nixos-system-simendsjo-macbook-16.09.931.33c38c4.drv’: 1 dependencies couldn't be built
error: build of ‘/nix/store/frn7dwmxsvhb8akb6627njb6nx0aiszx-nixos-system-simendsjo-macbook-16.09.931.33c38c4.drv’ failed
```
