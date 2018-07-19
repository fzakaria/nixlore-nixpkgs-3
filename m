From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bfs: 1.2.2 -> 1.2.3
Date: Thu, 19 Jul 2018 01:04:19 +0000
Message-ID: <43793.c406121119@nixpkgs.nixlore.dev>
In-Reply-To: <43793@nixpkgs.nixlore.dev>
References: <43793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43793#issuecomment-406121119
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43793&attempt_id=f9478ac6-5712-4408-b636-a1406dca0acc)

Attempted: bfs

Partial log (click to expand)
```
install -m644 bfs.1 /nix/store/7xvf17df5zfaglyrkncbadjicxwgmakr-bfs-1.2.3/share/man/man1/bfs.1
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/7xvf17df5zfaglyrkncbadjicxwgmakr-bfs-1.2.3
shrinking /nix/store/7xvf17df5zfaglyrkncbadjicxwgmakr-bfs-1.2.3/bin/bfs
gzipping man pages under /nix/store/7xvf17df5zfaglyrkncbadjicxwgmakr-bfs-1.2.3/share/man/
strip is /nix/store/7iyn7gn33i7xxjgmwf25k20246y6nd9d-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/7xvf17df5zfaglyrkncbadjicxwgmakr-bfs-1.2.3/bin
patching script interpreter paths in /nix/store/7xvf17df5zfaglyrkncbadjicxwgmakr-bfs-1.2.3
checking for references to /build in /nix/store/7xvf17df5zfaglyrkncbadjicxwgmakr-bfs-1.2.3...
/nix/store/7xvf17df5zfaglyrkncbadjicxwgmakr-bfs-1.2.3
```
