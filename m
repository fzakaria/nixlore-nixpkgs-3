From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lsof: 4.90 -> 4.91
Date: Wed, 25 Apr 2018 18:04:03 +0000
Message-ID: <39497.c384380067@nixpkgs.nixlore.dev>
In-Reply-To: <39497@nixpkgs.nixlore.dev>
References: <39497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39497#issuecomment-384380067
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39497&attempt_id=e4a61dbe-d149-438c-a5ec-6d1fedb6c045)

Attempted: lsof

Partial log (click to expand)
```
clang  -DHASIPv6 -mdynamic-no-pic -DHASUTMPX -DDARWINV=1200 -DHAS_STRFTIME -DLSOF_VSTR=\"17.3.0\" -I/nix/store/12yshvbpz9hjn7khzzf0ar67kaw6g7f7-Libsystem-osx-10.11.6/include  -I/nix/store/12yshvbpz9hjn7khzzf0ar67kaw6g7f7-Libsystem-osx-10.11.6/include -O   -c -o util.o util.c
clang -o lsof  -DHASIPv6 -mdynamic-no-pic -DHASUTMPX -DDARWINV=1200 -DHAS_STRFTIME -DLSOF_VSTR=\"17.3.0\" -I/nix/store/12yshvbpz9hjn7khzzf0ar67kaw6g7f7-Libsystem-osx-10.11.6/include  -I/nix/store/12yshvbpz9hjn7khzzf0ar67kaw6g7f7-Libsystem-osx-10.11.6/include -O ddev.o dfile.o dmnt.o dproc.o dsock.o dstore.o arg.o main.o misc.o node.o print.o proc.o store.o usage.o util.o -L./lib -llsof  -lncurses
installing
post-installation fixup
moving /nix/store/8qlkp61bq8bg1k2n86mnvrdz9zs8id10-lsof-4.91/man to /nix/store/8qlkp61bq8bg1k2n86mnvrdz9zs8id10-lsof-4.91/share/man
gzipping man pages under /nix/store/8qlkp61bq8bg1k2n86mnvrdz9zs8id10-lsof-4.91/share/man/
strip is /nix/store/kdff2gim6417493yha769kh00n63lnrw-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/8qlkp61bq8bg1k2n86mnvrdz9zs8id10-lsof-4.91/bin
patching script interpreter paths in /nix/store/8qlkp61bq8bg1k2n86mnvrdz9zs8id10-lsof-4.91
/nix/store/8qlkp61bq8bg1k2n86mnvrdz9zs8id10-lsof-4.91
```
