From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python36Packages.qtconsole: 4.4.1 -> 4.4.2
Date: Fri, 09 Nov 2018 01:27:47 +0000
Message-ID: <49963.c437217613@nixpkgs.nixlore.dev>
In-Reply-To: <49963@nixpkgs.nixlore.dev>
References: <49963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49963#issuecomment-437217613
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49963&attempt_id=9cbddb8f-3b0f-4d5e-9c9e-8f26628a58ab)

Attempted: python36Packages.qtconsole

Partial log (click to expand)
```
make[3]: Leaving directory '/build/qtwebengine-everywhere-src-5.11.1/src/core'
make[2]: *** [Makefile:80: sub-gn_run-pro-make_first] Error 2
make[2]: Leaving directory '/build/qtwebengine-everywhere-src-5.11.1/src/core'
make[1]: *** [Makefile:79: sub-core-make_first] Error 2
make[1]: Leaving directory '/build/qtwebengine-everywhere-src-5.11.1/src'
make: *** [Makefile:47: sub-src-make_first] Error 2
builder for '/nix/store/n2g2xds1a1gg2c6naizmh11wm7f51rag-qtwebengine-5.11.1.drv' failed with exit code 2
cannot build derivation '/nix/store/19hlsmbn7qjnalal8fmnncl1vkc0194q-python3.6-PyQt-5.10.1.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/pbncgmdzm5xfjzmsmazjsvm24ih7mg7c-python3.6-qtconsole-4.4.2.drv': 1 dependencies couldn't be built
error: build of '/nix/store/pbncgmdzm5xfjzmsmazjsvm24ih7mg7c-python3.6-qtconsole-4.4.2.drv' failed
```
