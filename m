From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bfs: 1.2.3 -> 1.2.4
Date: Thu, 04 Oct 2018 06:15:34 +0000
Message-ID: <47849.c426897748@nixpkgs.nixlore.dev>
In-Reply-To: <47849@nixpkgs.nixlore.dev>
References: <47849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47849#issuecomment-426897748
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47849&attempt_id=26c2865c-8e6e-4e7b-9d1f-07497f08f6ac)

Attempted: bfs

Partial log (click to expand)
```
mkdir -p /nix/store/jmshh3pzfq7k39w5ix14csvrnqkqbmj5-bfs-1.2.4/share/man/man1
install -m644 bfs.1 /nix/store/jmshh3pzfq7k39w5ix14csvrnqkqbmj5-bfs-1.2.4/share/man/man1/bfs.1
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/jmshh3pzfq7k39w5ix14csvrnqkqbmj5-bfs-1.2.4
shrinking /nix/store/jmshh3pzfq7k39w5ix14csvrnqkqbmj5-bfs-1.2.4/bin/bfs
gzipping man pages under /nix/store/jmshh3pzfq7k39w5ix14csvrnqkqbmj5-bfs-1.2.4/share/man/
strip is /nix/store/428gs2z4b8f9byvghzlpbjwjb3a7jwxx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/jmshh3pzfq7k39w5ix14csvrnqkqbmj5-bfs-1.2.4/bin
patching script interpreter paths in /nix/store/jmshh3pzfq7k39w5ix14csvrnqkqbmj5-bfs-1.2.4
checking for references to /build in /nix/store/jmshh3pzfq7k39w5ix14csvrnqkqbmj5-bfs-1.2.4...
```
