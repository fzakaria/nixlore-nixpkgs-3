From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [18.09] lxd 3.0.0 -> 3.0.2
Date: Sat, 10 Nov 2018 02:11:00 +0000
Message-ID: <49491.c437550083@nixpkgs.nixlore.dev>
In-Reply-To: <49491@nixpkgs.nixlore.dev>
References: <49491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49491#issuecomment-437550083
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49491&attempt_id=065ae9b4-e78d-4e34-b8dd-bd782f9ac3af)

Attempted: sqlite-replication, dqlite

The following builds were skipped because they don't evaluate on x86_64-darwin: lxd

Partial log (click to expand)
```
In file included from src/stmt.h:51:
src/message.h:5:10: fatal error: 'endian.h' file not found
#include <endian.h>
         ^~~~~~~~~~
1 error generated.
make[1]: *** [Makefile:1021: src/conn.lo] Error 1
make[1]: Leaving directory '/private/tmp/nix-build-dqlite-0.2.4.drv-0/source'
make: *** [Makefile:736: all] Error 2
builder for '/nix/store/pr8cs14096b341pyyn7vdj0q3wpsxqb9-dqlite-0.2.4.drv' failed with exit code 2
error: build of '/nix/store/pr8cs14096b341pyyn7vdj0q3wpsxqb9-dqlite-0.2.4.drv' failed
```
