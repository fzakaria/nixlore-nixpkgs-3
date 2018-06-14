From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jackett: 0.8.1014 -> 0.8.1070
Date: Thu, 14 Jun 2018 13:45:16 +0000
Message-ID: <42007.c397301176@nixpkgs.nixlore.dev>
In-Reply-To: <42007@nixpkgs.nixlore.dev>
References: <42007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42007#issuecomment-397301176
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42007&attempt_id=2301dc1a-b5b8-4b2f-854b-d668049d1c74)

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
builder for '/nix/store/k532cvpq0qcn7g7kihlajg7kzmq9sfhi-mono-5.0.1.1.drv' failed with exit code 2
cannot build derivation '/nix/store/s4s3g2qkmc4qng9ik5p7gbyfyrf3hzdy-jackett-0.8.1070.drv': 1 dependencies couldn't be built
error: build of '/nix/store/s4s3g2qkmc4qng9ik5p7gbyfyrf3hzdy-jackett-0.8.1070.drv' failed
```
