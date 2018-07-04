From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jackett: 0.8.1138 -> 0.8.1209
Date: Wed, 04 Jul 2018 07:13:54 +0000
Message-ID: <42999.c402385947@nixpkgs.nixlore.dev>
In-Reply-To: <42999@nixpkgs.nixlore.dev>
References: <42999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42999#issuecomment-402385947
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42999&attempt_id=bf2828d0-2f9c-430b-a769-1deada76c269)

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
builder for '/nix/store/76fcgc1z1zi1l5cxkj10fb3lzr8k3j9m-mono-5.0.1.1.drv' failed with exit code 2
cannot build derivation '/nix/store/qlqps6x62wcjjy1rxkkdq8wa07igz54j-jackett-0.8.1209.drv': 1 dependencies couldn't be built
error: build of '/nix/store/qlqps6x62wcjjy1rxkkdq8wa07igz54j-jackett-0.8.1209.drv' failed
```
