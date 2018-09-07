From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ibus-engines.table: 1.9.20 -> 1.9.21
Date: Fri, 07 Sep 2018 02:50:55 +0000
Message-ID: <46265.c419304878@nixpkgs.nixlore.dev>
In-Reply-To: <46265@nixpkgs.nixlore.dev>
References: <46265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46265#issuecomment-419304878
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46265&attempt_id=6d348422-7392-4e09-8091-87ba243aa92e)

Attempted: ibus-engines.table

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/vjh5jcqvhplxg5hzc3ay4zk7yb06v565-ibus-table-1.9.21
gzipping man pages under /nix/store/vjh5jcqvhplxg5hzc3ay4zk7yb06v565-ibus-table-1.9.21/share/man/
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/vjh5jcqvhplxg5hzc3ay4zk7yb06v565-ibus-table-1.9.21/lib  /nix/store/vjh5jcqvhplxg5hzc3ay4zk7yb06v565-ibus-table-1.9.21/libexec  /nix/store/vjh5jcqvhplxg5hzc3ay4zk7yb06v565-ibus-table-1.9.21/bin
patching script interpreter paths in /nix/store/vjh5jcqvhplxg5hzc3ay4zk7yb06v565-ibus-table-1.9.21
/nix/store/vjh5jcqvhplxg5hzc3ay4zk7yb06v565-ibus-table-1.9.21/libexec/ibus-setup-table: interpreter directive changed from "/bin/sh" to "/nix/store/fqm2x6kiay1q4vg7pqp4wp17bdijlyc3-bash-4.4-p23/bin/sh"
/nix/store/vjh5jcqvhplxg5hzc3ay4zk7yb06v565-ibus-table-1.9.21/libexec/ibus-engine-table: interpreter directive changed from "/bin/sh" to "/nix/store/fqm2x6kiay1q4vg7pqp4wp17bdijlyc3-bash-4.4-p23/bin/sh"
/nix/store/vjh5jcqvhplxg5hzc3ay4zk7yb06v565-ibus-table-1.9.21/bin/ibus-table-createdb: interpreter directive changed from "/bin/sh" to "/nix/store/fqm2x6kiay1q4vg7pqp4wp17bdijlyc3-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/vjh5jcqvhplxg5hzc3ay4zk7yb06v565-ibus-table-1.9.21...
/nix/store/vjh5jcqvhplxg5hzc3ay4zk7yb06v565-ibus-table-1.9.21
```
