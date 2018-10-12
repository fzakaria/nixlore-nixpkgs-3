From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] valgrind: 3.13.0 -> 3.14.0
Date: Fri, 12 Oct 2018 08:39:09 +0000
Message-ID: <48173.c429250412@nixpkgs.nixlore.dev>
In-Reply-To: <48173@nixpkgs.nixlore.dev>
References: <48173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48173#issuecomment-429250412
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48173&attempt_id=44b2e4ae-ab27-4c65-81b1-d015da53e576)

Attempted: valgrind-light

Partial log (click to expand)
```
gzipping man pages under /nix/store/iz4rh0mnz0v8gz43xz7kxbfvws58k32b-valgrind-3.14.0-man/share/man/
patching script interpreter paths in /nix/store/iz4rh0mnz0v8gz43xz7kxbfvws58k32b-valgrind-3.14.0-man
checking for references to /build in /nix/store/iz4rh0mnz0v8gz43xz7kxbfvws58k32b-valgrind-3.14.0-man...
shrinking RPATHs of ELF executables and libraries in /nix/store/55vh2b0j3mbf7a4y3kdikvgxfra22lyw-valgrind-3.14.0-doc
patching script interpreter paths in /nix/store/55vh2b0j3mbf7a4y3kdikvgxfra22lyw-valgrind-3.14.0-doc
checking for references to /build in /nix/store/55vh2b0j3mbf7a4y3kdikvgxfra22lyw-valgrind-3.14.0-doc...
shrinking RPATHs of ELF executables and libraries in /nix/store/x7sxgf56az6fkfsg4lzxdx8k6x82izf4-valgrind-3.14.0-debug
patching script interpreter paths in /nix/store/x7sxgf56az6fkfsg4lzxdx8k6x82izf4-valgrind-3.14.0-debug
checking for references to /build in /nix/store/x7sxgf56az6fkfsg4lzxdx8k6x82izf4-valgrind-3.14.0-debug...
/nix/store/csrkb8z3q949a6jf33xlvj7ayjjz9j33-valgrind-3.14.0
```
