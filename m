From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bowtie2: 2.3.4.1 -> 2.3.4.2
Date: Fri, 17 Aug 2018 14:06:27 +0000
Message-ID: <45263.c413877048@nixpkgs.nixlore.dev>
In-Reply-To: <45263@nixpkgs.nixlore.dev>
References: <45263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45263#issuecomment-413877048
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45263&attempt_id=c59b3651-062b-42f5-a67b-ac82f6862835)

Attempted: bowtie2

Partial log (click to expand)
```
configuring
no configure script, doing nothing
building
build flags: SHELL=/nix/store/7q3ayirslrcva28wava6zpjcflcz1h3b-bash-4.4-p23/bin/bash
/nix/store/7q3ayirslrcva28wava6zpjcflcz1h3b-bash-4.4-p23/bin/bash: which: command not found
dirname: missing operand
Try 'dirname --help' for more information.
Makefile:184: *** bowtie2 compilation requires a 64-bit platform .  Stop.
builder for '/nix/store/cfxm7d50mkxrk1pd7dfwwjpfqzwirkvd-bowtie2-2.3.4.2.drv' failed with exit code 2
error: build of '/nix/store/cfxm7d50mkxrk1pd7dfwwjpfqzwirkvd-bowtie2-2.3.4.2.drv' failed
```
