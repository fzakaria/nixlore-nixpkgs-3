From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] eureka-editor: Init at 1.21
Date: Mon, 06 Aug 2018 15:21:58 +0000
Message-ID: <44171.c410745848@nixpkgs.nixlore.dev>
In-Reply-To: <44171@nixpkgs.nixlore.dev>
References: <44171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44171#issuecomment-410745848
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44171&attempt_id=74bfe5f2-33b3-4cfd-96b0-9570ee0a9d59)

Attempted: eureka-editor

Partial log (click to expand)
```
typedef struct Sector  *SPtr;
        ^~~~~~
        class
src/main.cc:55:10: fatal error: 'OSXCalls.h' file not found
#include "OSXCalls.h"
         ^~~~~~~~~~~~
5 warnings and 1 error generated.
make: *** [Makefile:120: obj_linux/main.o] Error 1
builder for '/nix/store/5b36601j7jra216spzlcbz89zrl9j6qr-eureka-editor-1.21.drv' failed with exit code 2
error: build of '/nix/store/5b36601j7jra216spzlcbz89zrl9j6qr-eureka-editor-1.21.drv' failed
```
