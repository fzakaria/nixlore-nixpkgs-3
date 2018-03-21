From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xmlrpc_c: 1.33.17 -> 1.39.12
Date: Wed, 21 Mar 2018 17:08:22 +0000
Message-ID: <37584.c375021021@nixpkgs.nixlore.dev>
In-Reply-To: <37584@nixpkgs.nixlore.dev>
References: <37584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37584#issuecomment-375021021
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37584&attempt_id=5c1cd323-a1df-4e15-a0db-3aeef0ca16da)

Attempted: xmlrpc_c

Partial log (click to expand)
```
shrinking /nix/store/p9gh77r9w6iaxz2vigml22d8naqrjb01-xmlrpc-c-1.39.12/lib/libxmlrpc_abyss.so.3.39
shrinking /nix/store/p9gh77r9w6iaxz2vigml22d8naqrjb01-xmlrpc-c-1.39.12/lib/libxmlrpc_util++.so.8.39
shrinking /nix/store/p9gh77r9w6iaxz2vigml22d8naqrjb01-xmlrpc-c-1.39.12/lib/libxmlrpc_util.so.3.39
gzipping man pages under /nix/store/p9gh77r9w6iaxz2vigml22d8naqrjb01-xmlrpc-c-1.39.12/share/man/
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/p9gh77r9w6iaxz2vigml22d8naqrjb01-xmlrpc-c-1.39.12/lib  /nix/store/p9gh77r9w6iaxz2vigml22d8naqrjb01-xmlrpc-c-1.39.12/bin
patching script interpreter paths in /nix/store/p9gh77r9w6iaxz2vigml22d8naqrjb01-xmlrpc-c-1.39.12
/nix/store/p9gh77r9w6iaxz2vigml22d8naqrjb01-xmlrpc-c-1.39.12/bin/xmlrpc-c-config: interpreter directive changed from " /bin/sh" to "/nix/store/3gg2p6n4kv2f0lsxd41f5iz1ivkbzyzr-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/p9gh77r9w6iaxz2vigml22d8naqrjb01-xmlrpc-c-1.39.12...
/nix/store/p9gh77r9w6iaxz2vigml22d8naqrjb01-xmlrpc-c-1.39.12
```
