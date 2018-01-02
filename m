From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xkbmon: init at 0.1
Date: Tue, 02 Jan 2018 21:56:19 +0000
Message-ID: <33345.r86254820@nixpkgs.nixlore.dev>
In-Reply-To: <33345@nixpkgs.nixlore.dev>
References: <33345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33345#pullrequestreview-86254820
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure for system: x86_64-darwin

```
patching sources
configuring
no configure script, doing nothing
building
build flags: SHELL=/nix/store/hgsbnqhg7zr5vbjazb250ac4wnj3cfhy-bash-4.4-p12/bin/bash
gcc -Wall -O2 -std=c99 main.c -o xkbmon -lX11
/nix/store/hgsbnqhg7zr5vbjazb250ac4wnj3cfhy-bash-4.4-p12/bin/bash: gcc: command not found
make: *** [Makefile:2: xkbmon] Error 127
builder for '/nix/store/ip3ksrznd9vmvbl9nd9zs2iljxqdxhz0-xkbmon-0.1.drv' failed with exit code 2
error: build of '/nix/store/ip3ksrznd9vmvbl9nd9zs2iljxqdxhz0-xkbmon-0.1.drv' failed
```
