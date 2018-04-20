From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jackett: 0.8.823 -> 0.8.886
Date: Fri, 20 Apr 2018 12:10:35 +0000
Message-ID: <39220.c383076222@nixpkgs.nixlore.dev>
In-Reply-To: <39220@nixpkgs.nixlore.dev>
References: <39220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39220#issuecomment-383076222
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39220&attempt_id=c1534f42-b907-4801-abab-d9c74021493e)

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
builder for '/nix/store/pnb01rl1kxljh11p59j2933ynmqjvplk-mono-5.0.1.1.drv' failed with exit code 2
cannot build derivation '/nix/store/wdb9bxfwccplbbh30g48zgbii931ypmp-jackett-0.8.886.drv': 1 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/wdb9bxfwccplbbh30g48zgbii931ypmp-jackett-0.8.886.drv' failed
```
