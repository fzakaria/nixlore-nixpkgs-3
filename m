From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jackett: 0.8.953 -> 0.8.997
Date: Mon, 21 May 2018 01:01:16 +0000
Message-ID: <40853.c390527393@nixpkgs.nixlore.dev>
In-Reply-To: <40853@nixpkgs.nixlore.dev>
References: <40853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40853#issuecomment-390527393
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40853&attempt_id=0a0c0c37-b9d2-4bd8-9fee-9126d1290dc4)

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
builder for '/nix/store/8ialnp6ldaa6pcyklspbaxq595sdrri5-mono-5.0.1.1.drv' failed with exit code 2
cannot build derivation '/nix/store/0lyp5mr8vnwaklilbyng78cf79rx8zhi-jackett-0.8.997.drv': 1 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/0lyp5mr8vnwaklilbyng78cf79rx8zhi-jackett-0.8.997.drv' failed
```
