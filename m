From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cadence: fix wrong wrappings
Date: Sun, 25 Nov 2018 18:59:26 +0000
Message-ID: <50610.c441463603@nixpkgs.nixlore.dev>
In-Reply-To: <50610@nixpkgs.nixlore.dev>
References: <50610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50610#issuecomment-441463603
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50610&attempt_id=9104dcf7-441a-433d-b9e9-fded2edb26db)

Attempted: cadence

Partial log (click to expand)
```
make[3]: Leaving directory '/build/qtwebengine-everywhere-src-5.11.1/src/core'
make[2]: *** [Makefile:80: sub-gn_run-pro-make_first] Error 2
make[2]: Leaving directory '/build/qtwebengine-everywhere-src-5.11.1/src/core'
make[1]: *** [Makefile:79: sub-core-make_first] Error 2
make[1]: Leaving directory '/build/qtwebengine-everywhere-src-5.11.1/src'
make: *** [Makefile:47: sub-src-make_first] Error 2
builder for '/nix/store/280x803mp96p5yyrg5lv83644g62v2ya-qtwebengine-5.11.1.drv' failed with exit code 2
cannot build derivation '/nix/store/2cypxvzsv9i7n6j3zsm9varz0sdcv8dl-python3.7-PyQt-5.10.1.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/p0w40c750hg5nkbwk8wbal7jxc1q9nf8-cadence.drv': 1 dependencies couldn't be built
error: build of '/nix/store/p0w40c750hg5nkbwk8wbal7jxc1q9nf8-cadence.drv' failed
```
