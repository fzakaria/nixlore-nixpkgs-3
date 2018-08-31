From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnustep.system_preferences: 1.1.0 -> 1.2.0
Date: Fri, 31 Aug 2018 01:12:53 +0000
Message-ID: <45832.c417517648@nixpkgs.nixlore.dev>
In-Reply-To: <45832@nixpkgs.nixlore.dev>
References: <45832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45832#issuecomment-417517648
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45832&attempt_id=d34f9294-7208-4767-9a10-e7f839b75576)

Attempted: gnustep.system_preferences

Partial log (click to expand)
```
[100%] Linking C executable PropertyIntrospectionTest2_optimised
[100%] Built target PropertyIntrospectionTest2_optimised
make: *** [Makefile:163: all] Error 2
builder for '/nix/store/galkfv9d5amamjqczd4aw8sg4qzaci1c-libobjc2-1.8.1.drv' failed with exit code 2
cannot build derivation '/nix/store/9d00ch676z99hbcpw5j6dlnngm1khywi-gnustep-make-2.7.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/rpx8fswhzv72j4gfv0f5jxy5lxvy82b3-gnustep-base-1.25.1.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/6fm91nq2gq0paxkn628rfhbshf6ihi33-gnustep-gui-0.26.2.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/8w7l36c1lxhn2rxi4a219fz7wq90n5wj-gnustep-back-0.26.2.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/sfdsfaabwypzq0ab5nwnznsv7ln9n210-system_preferences-1.2.0.drv': 4 dependencies couldn't be built
error: build of '/nix/store/sfdsfaabwypzq0ab5nwnznsv7ln9n210-system_preferences-1.2.0.drv' failed
```
