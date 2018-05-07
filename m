From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] keepass: 2.38 -> 2.39
Date: Mon, 07 May 2018 11:19:03 +0000
Message-ID: <40104.c387034657@nixpkgs.nixlore.dev>
In-Reply-To: <40104@nixpkgs.nixlore.dev>
References: <40104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40104#issuecomment-387034657
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40104&attempt_id=7b8b07f1-5b2f-40dd-a8ce-033cd119f0da)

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
cannot build derivation '/nix/store/84gf4nsray93m7scc8gnj53n2dqxryk1-keepass-2.39.drv': 2 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/84gf4nsray93m7scc8gnj53n2dqxryk1-keepass-2.39.drv' failed
```
