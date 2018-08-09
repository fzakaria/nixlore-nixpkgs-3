From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gdb: 8.1 -> 8.1.1
Date: Thu, 09 Aug 2018 00:25:49 +0000
Message-ID: <44780.c411597112@nixpkgs.nixlore.dev>
In-Reply-To: <44780@nixpkgs.nixlore.dev>
References: <44780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44780#issuecomment-411597112
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44780&attempt_id=b06bbd0d-d2c6-49f9-a0ba-ab1c62c20e74)

Attempted: gdb

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/gg6d9pm3bzrcsxjjrr0v4s2py7xsz2js-gdb-8.1.1
shrinking /nix/store/gg6d9pm3bzrcsxjjrr0v4s2py7xsz2js-gdb-8.1.1/bin/gdb
shrinking /nix/store/gg6d9pm3bzrcsxjjrr0v4s2py7xsz2js-gdb-8.1.1/bin/gdbserver
shrinking /nix/store/gg6d9pm3bzrcsxjjrr0v4s2py7xsz2js-gdb-8.1.1/lib/libinproctrace.so
gzipping man pages under /nix/store/gg6d9pm3bzrcsxjjrr0v4s2py7xsz2js-gdb-8.1.1/share/man/
strip is /nix/store/1hi76hr87bd1y1q1qjk0lv8nmcjip1c8-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/gg6d9pm3bzrcsxjjrr0v4s2py7xsz2js-gdb-8.1.1/lib  /nix/store/gg6d9pm3bzrcsxjjrr0v4s2py7xsz2js-gdb-8.1.1/bin
patching script interpreter paths in /nix/store/gg6d9pm3bzrcsxjjrr0v4s2py7xsz2js-gdb-8.1.1
/nix/store/gg6d9pm3bzrcsxjjrr0v4s2py7xsz2js-gdb-8.1.1/bin/gcore: interpreter directive changed from "/bin/sh" to "/nix/store/dkh7l9a4sx7zqh8riqbj3z21sz25p8xy-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/gg6d9pm3bzrcsxjjrr0v4s2py7xsz2js-gdb-8.1.1...
```
