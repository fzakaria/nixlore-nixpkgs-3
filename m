From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gdb: 8.1.1 -> 8.2, rework debug-info-from-env
Date: Thu, 06 Sep 2018 23:22:16 +0000
Message-ID: <46229.c419272565@nixpkgs.nixlore.dev>
In-Reply-To: <46229@nixpkgs.nixlore.dev>
References: <46229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46229#issuecomment-419272565
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46229&attempt_id=bfb10783-ee77-4319-88e4-029a6369f14c)

Attempted: gdb

Partial log (click to expand)
```
shrinking /nix/store/q94j7g9xjnrkv4mzpvic0bh4scjqlqah-gdb-8.2/bin/gdbserver
shrinking /nix/store/q94j7g9xjnrkv4mzpvic0bh4scjqlqah-gdb-8.2/bin/gdb
shrinking /nix/store/q94j7g9xjnrkv4mzpvic0bh4scjqlqah-gdb-8.2/lib/libinproctrace.so
gzipping man pages under /nix/store/q94j7g9xjnrkv4mzpvic0bh4scjqlqah-gdb-8.2/share/man/
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/q94j7g9xjnrkv4mzpvic0bh4scjqlqah-gdb-8.2/lib  /nix/store/q94j7g9xjnrkv4mzpvic0bh4scjqlqah-gdb-8.2/bin
patching script interpreter paths in /nix/store/q94j7g9xjnrkv4mzpvic0bh4scjqlqah-gdb-8.2
/nix/store/q94j7g9xjnrkv4mzpvic0bh4scjqlqah-gdb-8.2/bin/gcore: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/bash"
/nix/store/q94j7g9xjnrkv4mzpvic0bh4scjqlqah-gdb-8.2/bin/gdb-add-index: interpreter directive changed from " /bin/sh" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/q94j7g9xjnrkv4mzpvic0bh4scjqlqah-gdb-8.2...
```
