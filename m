From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qsynth: 0.5.1 -> 0.5.2
Date: Wed, 08 Aug 2018 10:19:41 +0000
Message-ID: <44701.c411358408@nixpkgs.nixlore.dev>
In-Reply-To: <44701@nixpkgs.nixlore.dev>
References: <44701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44701#issuecomment-411358408
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44701&attempt_id=14852048-9457-4a35-bc2f-ae4852ba524c)

Attempted: qsynth

Partial log (click to expand)
```
make[3]: *** [Makefile:150: sub-designer-make_first] Error 2
make[3]: Leaving directory '/build/qttools-everywhere-src-5.11.1/src/designer/src'
make[2]: *** [Makefile:45: sub-src-make_first] Error 2
make[2]: Leaving directory '/build/qttools-everywhere-src-5.11.1/src/designer'
make[1]: *** [Makefile:103: sub-designer-make_first] Error 2
make[1]: Leaving directory '/build/qttools-everywhere-src-5.11.1/src'
make: *** [Makefile:47: sub-src-make_first] Error 2
builder for '/nix/store/1fdhzvm1188f2sckjhwwiw6kiwm3ppi7-qttools-5.11.1.drv' failed with exit code 2
cannot build derivation '/nix/store/bm7qhc294n0pxxx7qilyfv8fjwys9xli-qsynth-0.5.2.drv': 1 dependencies couldn't be built
error: build of '/nix/store/bm7qhc294n0pxxx7qilyfv8fjwys9xli-qsynth-0.5.2.drv' failed
```
