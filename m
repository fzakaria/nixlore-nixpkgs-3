From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] valgrind: disable parallel building on Darwin
Date: Mon, 26 Nov 2018 17:23:37 +0000
Message-ID: <51066.c441723812@nixpkgs.nixlore.dev>
In-Reply-To: <51066@nixpkgs.nixlore.dev>
References: <51066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51066#issuecomment-441723812
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.51066&attempt_id=5bb4741b-a6cf-400d-b95e-6f7780c6b218)

Attempted: valgrind

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/h6lr87bb4sjjrcrw8k3x0ccg9jk2zsc2-valgrind-3.14.0-man
gzipping man pages under /nix/store/h6lr87bb4sjjrcrw8k3x0ccg9jk2zsc2-valgrind-3.14.0-man/share/man/
patching script interpreter paths in /nix/store/h6lr87bb4sjjrcrw8k3x0ccg9jk2zsc2-valgrind-3.14.0-man
checking for references to /build in /nix/store/h6lr87bb4sjjrcrw8k3x0ccg9jk2zsc2-valgrind-3.14.0-man...
shrinking RPATHs of ELF executables and libraries in /nix/store/bdn08fb7ckhbpxh2c5khmb8lq0d4ypd9-valgrind-3.14.0-doc
patching script interpreter paths in /nix/store/bdn08fb7ckhbpxh2c5khmb8lq0d4ypd9-valgrind-3.14.0-doc
checking for references to /build in /nix/store/bdn08fb7ckhbpxh2c5khmb8lq0d4ypd9-valgrind-3.14.0-doc...
shrinking RPATHs of ELF executables and libraries in /nix/store/sln97md1yjzydxl0j6x3x59jhw3w1scv-valgrind-3.14.0-debug
patching script interpreter paths in /nix/store/sln97md1yjzydxl0j6x3x59jhw3w1scv-valgrind-3.14.0-debug
checking for references to /build in /nix/store/sln97md1yjzydxl0j6x3x59jhw3w1scv-valgrind-3.14.0-debug...
```
