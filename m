From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bfs 1.2.2
Date: Wed, 27 Jun 2018 18:12:27 +0000
Message-ID: <42662.c400779130@nixpkgs.nixlore.dev>
In-Reply-To: <42662@nixpkgs.nixlore.dev>
References: <42662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42662#issuecomment-400779130
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42662&attempt_id=4b71dc55-cfa2-4915-80c7-b58b9b47c14f)

Attempted: bfs

Partial log (click to expand)
```
mkdir -p /nix/store/71vfbaa8a9xjjpv7vch1sri1mixsk74w-bfs-1.2.2/share/man/man1
install -m644 bfs.1 /nix/store/71vfbaa8a9xjjpv7vch1sri1mixsk74w-bfs-1.2.2/share/man/man1/bfs.1
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/71vfbaa8a9xjjpv7vch1sri1mixsk74w-bfs-1.2.2
shrinking /nix/store/71vfbaa8a9xjjpv7vch1sri1mixsk74w-bfs-1.2.2/bin/bfs
gzipping man pages under /nix/store/71vfbaa8a9xjjpv7vch1sri1mixsk74w-bfs-1.2.2/share/man/
strip is /nix/store/4qvrxzxa535y8304mk195x50b6p9607d-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/71vfbaa8a9xjjpv7vch1sri1mixsk74w-bfs-1.2.2/bin
patching script interpreter paths in /nix/store/71vfbaa8a9xjjpv7vch1sri1mixsk74w-bfs-1.2.2
checking for references to /build in /nix/store/71vfbaa8a9xjjpv7vch1sri1mixsk74w-bfs-1.2.2...
```
