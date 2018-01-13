From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mblaze: 0.2 -> 0.3
Date: Sat, 13 Jan 2018 04:58:43 +0000
Message-ID: <33802.r88649164@nixpkgs.nixlore.dev>
In-Reply-To: <33802@nixpkgs.nixlore.dev>
References: <33802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33802#pullrequestreview-88649164
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure for system: x86_64-darwin
```
1 warning generated.
clang -Wall -Wno-switch -Wextra -g -O2 -fstack-protector-strong -D_FORTIFY_SOURCE=2   -c -o slurp.o slurp.c
clang -Wall -Wno-switch -Wextra -g -O2 -fstack-protector-strong -D_FORTIFY_SOURCE=2   -c -o rfc2047.o rfc2047.c
rfc2047.c:2:10: fatal error: 'iconv.h' file not found
#include <iconv.h>
         ^~~~~~~~~
1 error generated.
make: *** [<builtin>: rfc2047.o] Error 1
builder for '/nix/store/hgcsxbxn2z55jpm85w9yd24s7plgk8l3-mblaze-0.3.drv' failed with exit code 2
error: build of '/nix/store/hgcsxbxn2z55jpm85w9yd24s7plgk8l3-mblaze-0.3.drv' failed
```
