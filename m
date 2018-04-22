From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] Initial VDR integration
Date: Sun, 22 Apr 2018 18:05:10 +0000
Message-ID: <32050.c383400509@nixpkgs.nixlore.dev>
In-Reply-To: <32050@nixpkgs.nixlore.dev>
References: <32050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32050#issuecomment-383400509
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.32050&attempt_id=4cbe9bb9-1e98-4da7-80f7-9d22431a0ba1)

Attempted: vdr

Partial log (click to expand)
```
        __bos (__s), __fmt, __va_arg_pack ());
                                            ^
ar rv libsi.a util.o si.o section.o descriptor.o
ar: creating libsi.a
a - util.o
a - si.o
a - section.o
a - descriptor.o
builder for '/nix/store/jcpyzqd46df75av5h6ad85891g1xciff-vdr-2.2.0.drv' failed with exit code 2
[31;1merror:[0m build of '/nix/store/jcpyzqd46df75av5h6ad85891g1xciff-vdr-2.2.0.drv' failed
```
