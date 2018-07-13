From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jackett: 0.8.1209 -> 0.9.1
Date: Fri, 13 Jul 2018 10:20:05 +0000
Message-ID: <43467.c404792080@nixpkgs.nixlore.dev>
In-Reply-To: <43467@nixpkgs.nixlore.dev>
References: <43467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43467#issuecomment-404792080
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43467&attempt_id=84bbc468-7244-4f15-ba83-b0b8ca01fae6)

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
builder for '/nix/store/91zvvrpydq9d4n2j9nqf59dm7kspknks-mono-5.0.1.1.drv' failed with exit code 2
cannot build derivation '/nix/store/m8lx3ccnydj81ajnqmbwsb3qm3dij5ai-jackett-0.9.1.drv': 1 dependencies couldn't be built
error: build of '/nix/store/m8lx3ccnydj81ajnqmbwsb3qm3dij5ai-jackett-0.9.1.drv' failed
```
