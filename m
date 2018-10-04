From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bfs: 1.2.3 -> 1.2.4
Date: Thu, 04 Oct 2018 06:15:30 +0000
Message-ID: <47849.c426897743@nixpkgs.nixlore.dev>
In-Reply-To: <47849@nixpkgs.nixlore.dev>
References: <47849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47849#issuecomment-426897743
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47849&attempt_id=124c4a78-ce47-4be1-ae61-24570aaa6ef7)

Attempted: bfs

Partial log (click to expand)
```
mkdir -p /nix/store/1hi9wki925r5cqkiccdm5si5mgg24jx6-bfs-1.2.4/share/man/man1
install -m644 bfs.1 /nix/store/1hi9wki925r5cqkiccdm5si5mgg24jx6-bfs-1.2.4/share/man/man1/bfs.1
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/1hi9wki925r5cqkiccdm5si5mgg24jx6-bfs-1.2.4
shrinking /nix/store/1hi9wki925r5cqkiccdm5si5mgg24jx6-bfs-1.2.4/bin/bfs
gzipping man pages under /nix/store/1hi9wki925r5cqkiccdm5si5mgg24jx6-bfs-1.2.4/share/man/
strip is /nix/store/dxf1m7dhc4qb655bdljc1fsd74v1nag3-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/1hi9wki925r5cqkiccdm5si5mgg24jx6-bfs-1.2.4/bin
patching script interpreter paths in /nix/store/1hi9wki925r5cqkiccdm5si5mgg24jx6-bfs-1.2.4
checking for references to /build in /nix/store/1hi9wki925r5cqkiccdm5si5mgg24jx6-bfs-1.2.4...
```
