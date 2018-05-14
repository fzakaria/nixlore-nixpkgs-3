From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] keepass: 2.39 -> 2.39.1
Date: Mon, 14 May 2018 11:06:45 +0000
Message-ID: <40488.c388779921@nixpkgs.nixlore.dev>
In-Reply-To: <40488@nixpkgs.nixlore.dev>
References: <40488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40488#issuecomment-388779921
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40488&attempt_id=ea4ccb3e-6885-477d-9a41-6055cd0561be)

Attempted: keepass

Partial log (click to expand)
```
make[3]: *** [Makefile:49: profiles-do--all] Error 2
make[2]: *** [Makefile:636: all-local] Error 2
make[2]: Leaving directory '/build/mono-5.8.0.108/runtime'
make[1]: *** [Makefile:549: all-recursive] Error 1
make[1]: Leaving directory '/build/mono-5.8.0.108'
make: *** [Makefile:479: all] Error 2
builder for '/nix/store/yr3zyqq05s4vwh8vyiqsbz45bazr2mwa-mono-5.8.0.108.drv' failed with exit code 2
cannot build derivation '/nix/store/qaza4h08dqxjj15qsi8a5pvfg12gdsv9-dotnetbuildhelpers.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/wl0f879rcqcj6dz39cc2r8j6dsn6248k-keepass-2.39.1.drv': 2 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/wl0f879rcqcj6dz39cc2r8j6dsn6248k-keepass-2.39.1.drv' failed
```
