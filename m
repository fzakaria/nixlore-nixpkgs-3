From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jackett: 0.9.1 -> 0.9.41
Date: Fri, 17 Aug 2018 08:50:39 +0000
Message-ID: <45209.c413801024@nixpkgs.nixlore.dev>
In-Reply-To: <45209@nixpkgs.nixlore.dev>
References: <45209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45209#issuecomment-413801024
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45209&attempt_id=40ba8095-b0c4-4157-bb46-21d98bd27c5f)

Attempted: jackett

Partial log (click to expand)
```
make[4]: *** [Makefile:51: profile-do--basic--all] Error 2
make[3]: *** [Makefile:47: profiles-do--all] Error 2
make[2]: *** [Makefile:614: all-local] Error 2
make[2]: Leaving directory '/build/mono-5.0.1.1/runtime'
make[1]: *** [Makefile:532: all-recursive] Error 1
make[1]: Leaving directory '/build/mono-5.0.1.1'
make: *** [Makefile:462: all] Error 2
builder for '/nix/store/ar4xdsy0wjjhsvbqpr1rssm61bwrjng5-mono-5.0.1.1.drv' failed with exit code 2
cannot build derivation '/nix/store/z55drpfk2bd68grc2df0cbaz7ry1wsng-jackett-0.9.41.drv': 1 dependencies couldn't be built
error: build of '/nix/store/z55drpfk2bd68grc2df0cbaz7ry1wsng-jackett-0.9.41.drv' failed
```
