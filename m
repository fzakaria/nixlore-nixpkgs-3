From: "maxigit" <maxigit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't install ghc-7.8.4 on Mac Os : Yosemite
Date: Wed, 14 Jan 2015 18:01:02 +0000
Message-ID: <5768.c69960852@nixpkgs.nixlore.dev>
In-Reply-To: <5768@nixpkgs.nixlore.dev>
References: <5768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5768#issuecomment-69960852
X-GitHub-Login: maxigit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's even worth :-( . If I try to install anything (nix or even hello) I fail with the following  message :
```
/nix/store/whv4q8ksxnyk57d0pg3iyy849pqvx3cq-clang-wrapper-9.9.9/bin/clang -O3 
-DNO_FSEEKO     -DNO_STRERROR -DNO_snprintf -DHAS_sprintf_void -DHAVE_HIDDEN -I. -c -o 
example.o test/example.c
In file included from test/example.c:8:
In file included from ./zlib.h:34:
./zconf.h:421:14: fatal error: 'sys/types.h' file not found
#    include <sys/types.h>      /* for off_t */
         ^
```
