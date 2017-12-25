From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] ghc prebuilt: Add 7.8.4, 7.10.3 and 8.2.1, and make consistent style
Date: Mon, 25 Dec 2017 22:41:50 +0000
Message-ID: <33054.r85497334@nixpkgs.nixlore.dev>
In-Reply-To: <33054@nixpkgs.nixlore.dev>
References: <33054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33054#pullrequestreview-85497334
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure for system: x86_64-darwin

```
ranlib: file: /nix/store/5irffzrfc513a6hlkcffnpafpszi8bhr-ghc-7.8.4-binary/lib/ghc-7.8.4/rts-1.0/libCffi_thr_p.a(ffi.o) has no symbols
ranlib: file: /nix/store/5irffzrfc513a6hlkcffnpafpszi8bhr-ghc-7.8.4-binary/lib/ghc-7.8.4/rts-1.0/libCffi_thr_p.a(darwin.o) has no symbols
"utils/ghc-cabal/dist-install/build/tmp/ghc-cabal-bindist" copy libraries/ghc-prim dist-install "strip" '' '/nix/store/5irffzrfc513a6hlkcffnpafpszi8bhr-ghc-7.8.4-binary' '/nix/store/5irffzrfc513a6hlkcffnpafpszi8bhr-ghc-7.8.4-binary/lib/ghc-7.8.4' '/nix/store/5irffzrfc513a6hlkcffnpafpszi8bhr-ghc-7.8.4-binary/share/doc/ghc/html/libraries' 'v p dyn'
Installing library in
/nix/store/5irffzrfc513a6hlkcffnpafpszi8bhr-ghc-7.8.4-binary/lib/ghc-7.8.4/ghc-prim-0.3.1.0
ghc-cabal: /usr/bin/ranlib: permission denied
make[1]: *** [ghc.mk:907: install_packages] Error 1
make: *** [Makefile:24: install] Error 2
builder for '/nix/store/3bq3qykc8m5h4z3qyd1w5q4akappqal8-ghc-7.8.4-binary.drv' failed with exit code 2
error: build of '/nix/store/3bq3qykc8m5h4z3qyd1w5q4akappqal8-ghc-7.8.4-binary.drv', '/nix/store/3s5s5bapwic00qjm9z373bvv42b9rgwz-ghc-8.2.1-binary.drv' failed
```
