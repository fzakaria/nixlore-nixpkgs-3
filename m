From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] miniupnpc_2: 2.0.20171212 -> 2.0.20180222
Date: Wed, 21 Mar 2018 01:02:46 +0000
Message-ID: <37511.c374807627@nixpkgs.nixlore.dev>
In-Reply-To: <37511@nixpkgs.nixlore.dev>
References: <37511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37511#issuecomment-374807627
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37511&attempt_id=e0bd82a4-5a5f-4973-84a6-9c384e98e6d0)

Attempted: miniupnpc_2

Partial log (click to expand)
```
  "_strupnperror", referenced from:
      _main in upnpc.o
      _SetRedirectAndTest in upnpc.o
  "_upnpDiscover", referenced from:
      _main in upnpc.o
ld: symbol(s) not found for architecture x86_64
clang-5.0: error: linker command failed with exit code 1 (use -v to see invocation)
make: *** [Makefile:305: upnpc-static] Error 1
builder for '/nix/store/l4n1qvnx8xqyz54fiq8zv996jkci7m9b-miniupnpc-2.0.20180222.drv' failed with exit code 2
error: build of '/nix/store/l4n1qvnx8xqyz54fiq8zv996jkci7m9b-miniupnpc-2.0.20180222.drv' failed
```
