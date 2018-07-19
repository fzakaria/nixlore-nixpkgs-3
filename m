From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bfs: 1.2.2 -> 1.2.3
Date: Thu, 19 Jul 2018 01:02:26 +0000
Message-ID: <43793.c406120833@nixpkgs.nixlore.dev>
In-Reply-To: <43793@nixpkgs.nixlore.dev>
References: <43793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43793#issuecomment-406120833
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43793&attempt_id=995ff47f-2dfc-41b1-85b0-c5e5d37d6ddd)

Attempted: bfs

Partial log (click to expand)
```
mkdir -p /nix/store/fdpgcbh2y1i08rvdg9grmi3s6qgv9kni-bfs-1.2.3/share/man/man1
install -m644 bfs.1 /nix/store/fdpgcbh2y1i08rvdg9grmi3s6qgv9kni-bfs-1.2.3/share/man/man1/bfs.1
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/fdpgcbh2y1i08rvdg9grmi3s6qgv9kni-bfs-1.2.3
shrinking /nix/store/fdpgcbh2y1i08rvdg9grmi3s6qgv9kni-bfs-1.2.3/bin/bfs
gzipping man pages under /nix/store/fdpgcbh2y1i08rvdg9grmi3s6qgv9kni-bfs-1.2.3/share/man/
strip is /nix/store/90vmpr41dzsx350k5argycaf693hnl1l-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/fdpgcbh2y1i08rvdg9grmi3s6qgv9kni-bfs-1.2.3/bin
patching script interpreter paths in /nix/store/fdpgcbh2y1i08rvdg9grmi3s6qgv9kni-bfs-1.2.3
checking for references to /build in /nix/store/fdpgcbh2y1i08rvdg9grmi3s6qgv9kni-bfs-1.2.3...
```
