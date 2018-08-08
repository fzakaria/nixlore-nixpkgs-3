From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qjackctl: 0.5.2 -> 0.5.3
Date: Wed, 08 Aug 2018 10:36:12 +0000
Message-ID: <44704.c411362554@nixpkgs.nixlore.dev>
In-Reply-To: <44704@nixpkgs.nixlore.dev>
References: <44704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44704#issuecomment-411362554
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44704&attempt_id=7f246683-7d51-46c6-beed-33f36b33725c)

Attempted: qjackctl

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
cannot build derivation '/nix/store/4jwibcac1z5gbazgigb56kaq386kjp7d-qjackctl-0.5.3.drv': 1 dependencies couldn't be built
error: build of '/nix/store/4jwibcac1z5gbazgigb56kaq386kjp7d-qjackctl-0.5.3.drv' failed
```
