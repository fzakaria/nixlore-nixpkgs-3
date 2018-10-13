From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zstd: 1.3.5 -> 1.3.6
Date: Sat, 13 Oct 2018 23:15:36 +0000
Message-ID: <48341.c429582977@nixpkgs.nixlore.dev>
In-Reply-To: <48341@nixpkgs.nixlore.dev>
References: <48341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48341#issuecomment-429582977
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48341&attempt_id=6d1968fd-8d31-4d54-8948-e6afc5b449f0)

Attempted: zstd

Partial log (click to expand)
```
shrinking /nix/store/zy78sxh6xkd2km21gwirrkwy6xirg7nc-zstd-1.3.6/bin/zstd
shrinking /nix/store/zy78sxh6xkd2km21gwirrkwy6xirg7nc-zstd-1.3.6/lib/libzstd.so.1.3.6
gzipping man pages under /nix/store/zy78sxh6xkd2km21gwirrkwy6xirg7nc-zstd-1.3.6/share/man/
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/zy78sxh6xkd2km21gwirrkwy6xirg7nc-zstd-1.3.6/lib  /nix/store/zy78sxh6xkd2km21gwirrkwy6xirg7nc-zstd-1.3.6/bin
patching script interpreter paths in /nix/store/zy78sxh6xkd2km21gwirrkwy6xirg7nc-zstd-1.3.6
/nix/store/zy78sxh6xkd2km21gwirrkwy6xirg7nc-zstd-1.3.6/bin/zstdgrep: interpreter directive changed from "/bin/sh" to "/nix/store/dsyc1z7ck08ga7l0b1jcxx35wj69qcii-bash-4.4-p23/bin/sh"
/nix/store/zy78sxh6xkd2km21gwirrkwy6xirg7nc-zstd-1.3.6/bin/zstdless: interpreter directive changed from "/bin/sh" to "/nix/store/dsyc1z7ck08ga7l0b1jcxx35wj69qcii-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/zy78sxh6xkd2km21gwirrkwy6xirg7nc-zstd-1.3.6...
/nix/store/zy78sxh6xkd2km21gwirrkwy6xirg7nc-zstd-1.3.6
```
