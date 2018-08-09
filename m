From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gdb: 8.1 -> 8.1.1
Date: Thu, 09 Aug 2018 00:34:33 +0000
Message-ID: <44780.c411598642@nixpkgs.nixlore.dev>
In-Reply-To: <44780@nixpkgs.nixlore.dev>
References: <44780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44780#issuecomment-411598642
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44780&attempt_id=aca66323-0b8c-4932-b21a-597e911ff63c)

Attempted: gdb

Partial log (click to expand)
```
shrinking /nix/store/5dq7gm8k2bcfvapmvda7l47i2wi3kacc-gdb-8.1.1/bin/gdbserver
shrinking /nix/store/5dq7gm8k2bcfvapmvda7l47i2wi3kacc-gdb-8.1.1/bin/gdb
shrinking /nix/store/5dq7gm8k2bcfvapmvda7l47i2wi3kacc-gdb-8.1.1/bin/run
gzipping man pages under /nix/store/5dq7gm8k2bcfvapmvda7l47i2wi3kacc-gdb-8.1.1/share/man/
strip is /nix/store/zrs21zqcchgyabjf4xfimncdq16njizc-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/5dq7gm8k2bcfvapmvda7l47i2wi3kacc-gdb-8.1.1/lib  /nix/store/5dq7gm8k2bcfvapmvda7l47i2wi3kacc-gdb-8.1.1/bin
patching script interpreter paths in /nix/store/5dq7gm8k2bcfvapmvda7l47i2wi3kacc-gdb-8.1.1
/nix/store/5dq7gm8k2bcfvapmvda7l47i2wi3kacc-gdb-8.1.1/bin/gcore: interpreter directive changed from "/bin/sh" to "/nix/store/6vqgi9d49smsbr2qxra52yhipg0yxf9f-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/5dq7gm8k2bcfvapmvda7l47i2wi3kacc-gdb-8.1.1...
/nix/store/5dq7gm8k2bcfvapmvda7l47i2wi3kacc-gdb-8.1.1
```
