From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nextcloud-client: 2.3.3 -> 2.5.0
Date: Thu, 22 Nov 2018 11:15:10 +0000
Message-ID: <50463.c440997863@nixpkgs.nixlore.dev>
In-Reply-To: <50463@nixpkgs.nixlore.dev>
References: <50463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50463#issuecomment-440997863
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50463&attempt_id=c3342115-259a-42a5-9d83-a1b6e591ab02)

Attempted: nextcloud-client

Partial log (click to expand)
```
make[3]: *** [Makefile.gn_run:336: run_ninja] Error 1
make[3]: Leaving directory '/build/qtwebengine-everywhere-src-5.11.1/src/core'
make[2]: *** [Makefile:80: sub-gn_run-pro-make_first] Error 2
make[2]: Leaving directory '/build/qtwebengine-everywhere-src-5.11.1/src/core'
make[1]: *** [Makefile:79: sub-core-make_first] Error 2
make[1]: Leaving directory '/build/qtwebengine-everywhere-src-5.11.1/src'
make: *** [Makefile:47: sub-src-make_first] Error 2
builder for '/nix/store/lvnnhvf1s95qdmirhmgqwa2pnai71sd7-qtwebengine-5.11.1.drv' failed with exit code 2
cannot build derivation '/nix/store/d539ic5hsgm7xgchb1gvy1k5y60isr4l-nextcloud-client-2.5.0.drv': 1 dependencies couldn't be built
error: build of '/nix/store/d539ic5hsgm7xgchb1gvy1k5y60isr4l-nextcloud-client-2.5.0.drv' failed
```
