From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libsForQt5.qtkeychain: 0.8.0 -> 0.9.0
Date: Wed, 08 Aug 2018 10:31:54 +0000
Message-ID: <44703.c411361526@nixpkgs.nixlore.dev>
In-Reply-To: <44703@nixpkgs.nixlore.dev>
References: <44703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44703#issuecomment-411361526
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44703&attempt_id=72c5d23d-27be-45af-8682-0d2c5aa206ff)

Attempted: libsForQt5.qtkeychain

Partial log (click to expand)
```
make[3]: Leaving directory '/build/qttools-everywhere-src-5.11.1/src/designer/src'
make[2]: *** [Makefile:45: sub-src-make_first] Error 2
make[2]: Leaving directory '/build/qttools-everywhere-src-5.11.1/src/designer'
make[1]: *** [Makefile:103: sub-designer-make_first] Error 2
make[1]: Leaving directory '/build/qttools-everywhere-src-5.11.1/src'
make: *** [Makefile:47: sub-src-make_first] Error 2
builder for '/nix/store/1fdhzvm1188f2sckjhwwiw6kiwm3ppi7-qttools-5.11.1.drv' failed with exit code 2
note: build failure may have been caused by lack of free disk space
cannot build derivation '/nix/store/m5pnrczh494rkcfzvcs20kwzvszjwdl4-qtkeychain-qt5-0.9.0.drv': 1 dependencies couldn't be built
error: build of '/nix/store/m5pnrczh494rkcfzvcs20kwzvszjwdl4-qtkeychain-qt5-0.9.0.drv' failed
```
