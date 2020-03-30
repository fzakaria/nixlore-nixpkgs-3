From: "dasj19" <dasj19@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] boost17x: 1.7.1 -> 1.7.2
Date: Mon, 30 Mar 2020 18:01:12 +0000
Message-ID: <83419.c606152111@nixpkgs.nixlore.dev>
In-Reply-To: <83419@nixpkgs.nixlore.dev>
References: <83419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83419#issuecomment-606152111
X-GitHub-Login: dasj19
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I get this... but I may say I have a very dirty local nixpkgs repo
```
uilder for '/nix/store/95k9n64x5h9zwlf8pa56irqvy6syq428-rippled-validator-keys-tool-20180927-d7774bc.drv' failed with exit code 2; last 10 log lines:
  -- Build files have been written to: /build/validator-keys-tool-d7774bc/build
  cmake: enabled parallel building
  building
  build flags: -j8 -l8 SHELL=/nix/store/z4ajipns0l1s8b2lrgpy6nng4cys7h99-bash-4.4-p23/bin/bash
  Scanning dependencies of target validator-keys
  [ 20%] Building CXX object CMakeFiles/validator-keys.dir/src/ValidatorKeys.cpp.o
  make[2]: *** No rule to make target '/nix/store/l30vvmj1qaldlnckkvd04lr5yrpia8ix-boost-1.72.0-dev/lib/libboost_coroutine-mt-x64.so.1.72.0', needed by 'validator-keys'.  Stop.
  make[2]: *** Waiting for unfinished jobs....
  make[1]: *** [CMakeFiles/Makefile2:76: CMakeFiles/validator-keys.dir/all] Error 2
  make: *** [Makefile:84: all] Error 2
cannot build derivation '/nix/store/l7gphfwmwnjkp1hi1c74mgxs1w0c29pb-env.drv': 1 dependencies couldn't be built
[0 built (1 failed), 0.0 MiB DL]
error: build of '/nix/store/l7gphfwmwnjkp1hi1c74mgxs1w0c29pb-env.drv' failed
https://github.com/NixOS/nixpkgs/pull/83419
1 package failed to build:
rippled-validator-keys-tool

3 package built:
boost172 qmediathekview zcash

```
