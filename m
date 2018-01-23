From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bowtie2: 2.3.3.1 -> 2.3.4
Date: Tue, 23 Jan 2018 13:07:40 +0000
Message-ID: <34141.r90814661@nixpkgs.nixlore.dev>
In-Reply-To: <34141@nixpkgs.nixlore.dev>
References: <34141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34141#pullrequestreview-90814661
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure for system: aarch64-linux

```
configuring
no configure script, doing nothing
building
build flags: SHELL=/nix/store/rc78viijga8i0m4imrnqk8d1csyqr8yx-bash-4.4-p12/bin/bash
/nix/store/rc78viijga8i0m4imrnqk8d1csyqr8yx-bash-4.4-p12/bin/bash: which: command not found
dirname: missing operand
Try 'dirname --help' for more information.
Makefile:184: *** bowtie2 compilation requires a 64-bit platform .  Stop.
builder for '/nix/store/lgfc3pd4lg2dfs4bz51jxbkk9amyly6f-bowtie2-2.3.4.drv' failed with exit code 2
error: build of '/nix/store/lgfc3pd4lg2dfs4bz51jxbkk9amyly6f-bowtie2-2.3.4.drv' failed
```
