From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tvheadend: 4.2.4 -> 4.2.5
Date: Wed, 28 Feb 2018 04:54:46 +0000
Message-ID: <36072.c369121445@nixpkgs.nixlore.dev>
In-Reply-To: <36072@nixpkgs.nixlore.dev>
References: <36072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36072#issuecomment-369121445
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36072&attempt_id=6877e9d0-0618-4a51-974b-3d2cc88cf281)

Partial log (click to expand)
```
In file included from src/uuid.c:20:
In file included from /private/tmp/nix-build-tvheadend-4.2.5.drv-0/source/src/tvheadend.h:41:
In file included from /private/tmp/nix-build-tvheadend-4.2.5.drv-0/source/src/tvhlog.h:33:
/private/tmp/nix-build-tvheadend-4.2.5.drv-0/source/src/clock.h:29:2: error: "Platforms without monotonic clocks are not supported!"
#error "Platforms without monotonic clocks are not supported!"
 ^
1 error generated.
make: *** [Makefile:635: /private/tmp/nix-build-tvheadend-4.2.5.drv-0/source/build.darwin/src/uuid.o] Error 1
builder for '/nix/store/rh9nng5x6yfjfig8vmr7grmnnq5yfipp-tvheadend-4.2.5.drv' failed with exit code 2
error: build of '/nix/store/rh9nng5x6yfjfig8vmr7grmnnq5yfipp-tvheadend-4.2.5.drv' failed
```
