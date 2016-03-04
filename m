From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pgadmin 1.20.0 -> 1.22.1
Date: Fri, 04 Mar 2016 01:35:48 +0000
Message-ID: <13659.c192050140@nixpkgs.nixlore.dev>
In-Reply-To: <13659@nixpkgs.nixlore.dev>
References: <13659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13659#issuecomment-192050140
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
db/keywords.c:33:27: fatal error: parser/kwlist.h: No such file or directory
 #include <parser/kwlist.h>

                           ^
compilation terminated.
Makefile:5536: recipe for target 'db/keywords.o' failed
make[3]: *** [db/keywords.o] Error 1
make[3]: Leaving directory '/tmp/nix-build-pgadmin3-1.22.1.drv-0/pgadmin3-1.22.1/pgadmin'
Makefile:3568: recipe for target 'all' failed
```
