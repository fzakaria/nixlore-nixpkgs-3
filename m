From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gdb: 8.1.1 -> 8.2, rework debug-info-from-env
Date: Thu, 06 Sep 2018 23:30:44 +0000
Message-ID: <46229.c419273898@nixpkgs.nixlore.dev>
In-Reply-To: <46229@nixpkgs.nixlore.dev>
References: <46229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46229#issuecomment-419273898
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46229&attempt_id=0f54dd47-0783-4d41-a18c-3cabc7788a24)

Attempted: gdb

Partial log (click to expand)
```
shrinking /nix/store/k6j8pasn78ahp5qgacvg6i8g4yl7pqqx-gdb-8.2/bin/gdb
shrinking /nix/store/k6j8pasn78ahp5qgacvg6i8g4yl7pqqx-gdb-8.2/bin/run
gzipping man pages under /nix/store/k6j8pasn78ahp5qgacvg6i8g4yl7pqqx-gdb-8.2/share/man/
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/k6j8pasn78ahp5qgacvg6i8g4yl7pqqx-gdb-8.2/lib  /nix/store/k6j8pasn78ahp5qgacvg6i8g4yl7pqqx-gdb-8.2/bin
patching script interpreter paths in /nix/store/k6j8pasn78ahp5qgacvg6i8g4yl7pqqx-gdb-8.2
/nix/store/k6j8pasn78ahp5qgacvg6i8g4yl7pqqx-gdb-8.2/bin/gdb-add-index: interpreter directive changed from " /bin/sh" to "/nix/store/fqm2x6kiay1q4vg7pqp4wp17bdijlyc3-bash-4.4-p23/bin/sh"
/nix/store/k6j8pasn78ahp5qgacvg6i8g4yl7pqqx-gdb-8.2/bin/gcore: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/fqm2x6kiay1q4vg7pqp4wp17bdijlyc3-bash-4.4-p23/bin/bash"
checking for references to /build in /nix/store/k6j8pasn78ahp5qgacvg6i8g4yl7pqqx-gdb-8.2...
/nix/store/k6j8pasn78ahp5qgacvg6i8g4yl7pqqx-gdb-8.2
```
