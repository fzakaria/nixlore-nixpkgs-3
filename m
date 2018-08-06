From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gdb: 8.1 -> 8.1.1
Date: Mon, 06 Aug 2018 18:37:32 +0000
Message-ID: <44564.c410809161@nixpkgs.nixlore.dev>
In-Reply-To: <44564@nixpkgs.nixlore.dev>
References: <44564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44564#issuecomment-410809161
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44564&attempt_id=f6997cea-20e1-435b-95b9-8e8d6649d7f2)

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
