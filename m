From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bfs 1.2.2
Date: Wed, 27 Jun 2018 18:04:47 +0000
Message-ID: <42662.c400776969@nixpkgs.nixlore.dev>
In-Reply-To: <42662@nixpkgs.nixlore.dev>
References: <42662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42662#issuecomment-400776969
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42662&attempt_id=35b62a9a-cb1c-4299-a982-1f1bb8a5353a)

Attempted: bfs

Partial log (click to expand)
```
install -m644 bfs.1 /nix/store/ihg1xxc4ki8dr6k94l20ymwwlcdpr8zg-bfs-1.2.2/share/man/man1/bfs.1
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/ihg1xxc4ki8dr6k94l20ymwwlcdpr8zg-bfs-1.2.2
shrinking /nix/store/ihg1xxc4ki8dr6k94l20ymwwlcdpr8zg-bfs-1.2.2/bin/bfs
gzipping man pages under /nix/store/ihg1xxc4ki8dr6k94l20ymwwlcdpr8zg-bfs-1.2.2/share/man/
strip is /nix/store/0pjsgkxz0rp5baycq5sp2s72lrr5q9sg-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/ihg1xxc4ki8dr6k94l20ymwwlcdpr8zg-bfs-1.2.2/bin
patching script interpreter paths in /nix/store/ihg1xxc4ki8dr6k94l20ymwwlcdpr8zg-bfs-1.2.2
checking for references to /build in /nix/store/ihg1xxc4ki8dr6k94l20ymwwlcdpr8zg-bfs-1.2.2...
/nix/store/ihg1xxc4ki8dr6k94l20ymwwlcdpr8zg-bfs-1.2.2
```
