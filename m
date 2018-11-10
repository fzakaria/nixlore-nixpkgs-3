From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [18.09] lxd 3.0.0 -> 3.0.2
Date: Sat, 10 Nov 2018 02:13:43 +0000
Message-ID: <49491.c437550274@nixpkgs.nixlore.dev>
In-Reply-To: <49491@nixpkgs.nixlore.dev>
References: <49491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49491#issuecomment-437550274
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49491&attempt_id=9bf3e17c-e4cd-4c76-9b39-f7dfd042a21a)

Attempted: sqlite-replication, dqlite, lxd

Partial log (click to expand)
```
shrinking /nix/store/pvaxd71wnpgvwrvqv5s8k0661ih122rw-lxd-3.0.2-bin/bin/lxc
shrinking /nix/store/pvaxd71wnpgvwrvqv5s8k0661ih122rw-lxd-3.0.2-bin/bin/.lxd-wrapped
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/pvaxd71wnpgvwrvqv5s8k0661ih122rw-lxd-3.0.2-bin/bin
patching script interpreter paths in /nix/store/pvaxd71wnpgvwrvqv5s8k0661ih122rw-lxd-3.0.2-bin
checking for references to /build in /nix/store/pvaxd71wnpgvwrvqv5s8k0661ih122rw-lxd-3.0.2-bin...
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
/nix/store/m8hxgy68w32kqvpdjjmlhabkf5znr67k-sqlite-3.24.0+replication3-bin
/nix/store/x5647lwd5p7kja4ra0d6ivm1zjh7caj2-dqlite-0.2.4
/nix/store/pvaxd71wnpgvwrvqv5s8k0661ih122rw-lxd-3.0.2-bin
```
