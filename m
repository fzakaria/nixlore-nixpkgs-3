From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gdb: 8.1 -> 8.1.1
Date: Fri, 17 Aug 2018 10:57:16 +0000
Message-ID: <45235.c413830590@nixpkgs.nixlore.dev>
In-Reply-To: <45235@nixpkgs.nixlore.dev>
References: <45235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45235#issuecomment-413830590
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45235&attempt_id=0e8c8d24-c88e-488e-83db-e801143b08d3)

Attempted: gdb

Partial log (click to expand)
```
shrinking /nix/store/98pa9pmxg8526hpqfwxqjg2xjhv71vfw-gdb-8.1.1/bin/gdbserver
shrinking /nix/store/98pa9pmxg8526hpqfwxqjg2xjhv71vfw-gdb-8.1.1/bin/gdb
shrinking /nix/store/98pa9pmxg8526hpqfwxqjg2xjhv71vfw-gdb-8.1.1/bin/run
gzipping man pages under /nix/store/98pa9pmxg8526hpqfwxqjg2xjhv71vfw-gdb-8.1.1/share/man/
strip is /nix/store/ah0va6j4cnwj9nx4j6rwcfc8nh785jwm-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/98pa9pmxg8526hpqfwxqjg2xjhv71vfw-gdb-8.1.1/lib  /nix/store/98pa9pmxg8526hpqfwxqjg2xjhv71vfw-gdb-8.1.1/bin
patching script interpreter paths in /nix/store/98pa9pmxg8526hpqfwxqjg2xjhv71vfw-gdb-8.1.1
/nix/store/98pa9pmxg8526hpqfwxqjg2xjhv71vfw-gdb-8.1.1/bin/gcore: interpreter directive changed from "/bin/sh" to "/nix/store/7q3ayirslrcva28wava6zpjcflcz1h3b-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/98pa9pmxg8526hpqfwxqjg2xjhv71vfw-gdb-8.1.1...
/nix/store/98pa9pmxg8526hpqfwxqjg2xjhv71vfw-gdb-8.1.1
```
