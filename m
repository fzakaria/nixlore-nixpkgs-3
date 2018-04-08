From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cppcheck: 1.82 -> 1.83
Date: Sun, 08 Apr 2018 01:17:56 +0000
Message-ID: <38583.c379511057@nixpkgs.nixlore.dev>
In-Reply-To: <38583@nixpkgs.nixlore.dev>
References: <38583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38583#issuecomment-379511057
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38583&attempt_id=6fa6a396-37ff-4a10-920a-b791c5874311)

Attempted: cppcheck

Partial log (click to expand)
```
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/y9shqxbgyq6g7v5vx76f69901yb8sj06-cppcheck-1.83/bin
patching script interpreter paths in /nix/store/y9shqxbgyq6g7v5vx76f69901yb8sj06-cppcheck-1.83
checking for references to /build in /nix/store/y9shqxbgyq6g7v5vx76f69901yb8sj06-cppcheck-1.83...
shrinking RPATHs of ELF executables and libraries in /nix/store/xqrf09949bhqjjg9apfh46nnjh6vpm72-cppcheck-1.83-man
gzipping man pages under /nix/store/xqrf09949bhqjjg9apfh46nnjh6vpm72-cppcheck-1.83-man/share/man/
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
patching script interpreter paths in /nix/store/xqrf09949bhqjjg9apfh46nnjh6vpm72-cppcheck-1.83-man
checking for references to /build in /nix/store/xqrf09949bhqjjg9apfh46nnjh6vpm72-cppcheck-1.83-man...
/nix/store/y9shqxbgyq6g7v5vx76f69901yb8sj06-cppcheck-1.83
```
