From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sieve-connect: Init at 0.89
Date: Tue, 24 Jul 2018 14:45:13 +0000
Message-ID: <43976.c407432934@nixpkgs.nixlore.dev>
In-Reply-To: <43976@nixpkgs.nixlore.dev>
References: <43976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43976#issuecomment-407432934
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43976&attempt_id=aa26ef74-b307-42f9-9e35-19e3017935ad)

Attempted: sieve-connect

Partial log (click to expand)
```
chmod +x "sieve-connect"
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/9lzimdlvh31rl6qdz0fdsz4hhxi8b7dk-sieve-connect-0.89
gzipping man pages under /nix/store/9lzimdlvh31rl6qdz0fdsz4hhxi8b7dk-sieve-connect-0.89/share/man/
strip is /nix/store/a245zacjzf3qw0davhvlfarihcy2yyrc-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/9lzimdlvh31rl6qdz0fdsz4hhxi8b7dk-sieve-connect-0.89/bin
patching script interpreter paths in /nix/store/9lzimdlvh31rl6qdz0fdsz4hhxi8b7dk-sieve-connect-0.89
checking for references to /build in /nix/store/9lzimdlvh31rl6qdz0fdsz4hhxi8b7dk-sieve-connect-0.89...
/nix/store/9lzimdlvh31rl6qdz0fdsz4hhxi8b7dk-sieve-connect-0.89
```
