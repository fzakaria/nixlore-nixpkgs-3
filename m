From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nftables: 0.8.3 -> 0.8.5
Date: Thu, 31 May 2018 17:44:31 +0000
Message-ID: <41288.c393615657@nixpkgs.nixlore.dev>
In-Reply-To: <41288@nixpkgs.nixlore.dev>
References: <41288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41288#issuecomment-393615657
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41288&attempt_id=809caa11-5324-4a5c-83a5-49ffbb21940d)

Attempted: nftables

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/k4gbg52hrir6j4krsa3iky2phrbaqail-nftables-0.8.5
shrinking /nix/store/k4gbg52hrir6j4krsa3iky2phrbaqail-nftables-0.8.5/lib/libnftables.so.0.0.0
shrinking /nix/store/k4gbg52hrir6j4krsa3iky2phrbaqail-nftables-0.8.5/sbin/nft
gzipping man pages under /nix/store/k4gbg52hrir6j4krsa3iky2phrbaqail-nftables-0.8.5/share/man/
strip is /nix/store/92d2ifxcni4n3zx9s8wnkcjlvnx5ajlc-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/k4gbg52hrir6j4krsa3iky2phrbaqail-nftables-0.8.5/lib  /nix/store/k4gbg52hrir6j4krsa3iky2phrbaqail-nftables-0.8.5/sbin
patching script interpreter paths in /nix/store/k4gbg52hrir6j4krsa3iky2phrbaqail-nftables-0.8.5
checking for references to /build in /nix/store/k4gbg52hrir6j4krsa3iky2phrbaqail-nftables-0.8.5...
moving /nix/store/k4gbg52hrir6j4krsa3iky2phrbaqail-nftables-0.8.5/sbin/* to /nix/store/k4gbg52hrir6j4krsa3iky2phrbaqail-nftables-0.8.5/bin
```
