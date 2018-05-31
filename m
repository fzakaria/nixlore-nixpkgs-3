From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Switch Nixpkgs to using more NetBSD stuff for MUSL
Date: Thu, 31 May 2018 18:25:47 +0000
Message-ID: <41320.c393628627@nixpkgs.nixlore.dev>
In-Reply-To: <41320@nixpkgs.nixlore.dev>
References: <41320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41320#issuecomment-393628627
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41320&attempt_id=fc20e90c-28d3-44dc-9eb6-8a6463f8a9e2)

Attempted: mg

Partial log (click to expand)
```
                ^~~~~~~~
                strtou
tags.c:11:10: fatal error: sys/tree.h: No such file or directory
 #include <sys/tree.h>
          ^~~~~~~~~~~~
compilation terminated.
make: *** [GNUmakefile:63: tags.o] Error 1
make: *** Waiting for unfinished jobs....
builder for '/nix/store/9jigxr2y1b5cwbzi50rvqkkj0kx6pfdd-mg-20171014.drv' failed with exit code 2
error: build of '/nix/store/9jigxr2y1b5cwbzi50rvqkkj0kx6pfdd-mg-20171014.drv' failed
```
