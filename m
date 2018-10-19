From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] valgrind: 3.13.0 -> 3.14.0
Date: Fri, 19 Oct 2018 02:24:58 +0000
Message-ID: <48173.c431224456@nixpkgs.nixlore.dev>
In-Reply-To: <48173@nixpkgs.nixlore.dev>
References: <48173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48173#issuecomment-431224456
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48173&attempt_id=9638fe6b-a718-417d-8b92-b36d5b81d738)

Attempted: valgrind-light

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/iz4rh0mnz0v8gz43xz7kxbfvws58k32b-valgrind-3.14.0-man
gzipping man pages under /nix/store/iz4rh0mnz0v8gz43xz7kxbfvws58k32b-valgrind-3.14.0-man/share/man/
patching script interpreter paths in /nix/store/iz4rh0mnz0v8gz43xz7kxbfvws58k32b-valgrind-3.14.0-man
checking for references to /build in /nix/store/iz4rh0mnz0v8gz43xz7kxbfvws58k32b-valgrind-3.14.0-man...
shrinking RPATHs of ELF executables and libraries in /nix/store/55vh2b0j3mbf7a4y3kdikvgxfra22lyw-valgrind-3.14.0-doc
patching script interpreter paths in /nix/store/55vh2b0j3mbf7a4y3kdikvgxfra22lyw-valgrind-3.14.0-doc
checking for references to /build in /nix/store/55vh2b0j3mbf7a4y3kdikvgxfra22lyw-valgrind-3.14.0-doc...
shrinking RPATHs of ELF executables and libraries in /nix/store/x7sxgf56az6fkfsg4lzxdx8k6x82izf4-valgrind-3.14.0-debug
patching script interpreter paths in /nix/store/x7sxgf56az6fkfsg4lzxdx8k6x82izf4-valgrind-3.14.0-debug
checking for references to /build in /nix/store/x7sxgf56az6fkfsg4lzxdx8k6x82izf4-valgrind-3.14.0-debug...
```
