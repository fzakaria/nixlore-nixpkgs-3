From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cue2pops: init at git-2018-01-04
Date: Wed, 21 Feb 2018 10:07:34 +0000
Message-ID: <35145.c367274889@nixpkgs.nixlore.dev>
In-Reply-To: <35145@nixpkgs.nixlore.dev>
References: <35145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35145#issuecomment-367274889
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35145&attempt_id=c327a471-899b-46e1-a44c-63f606fc9614)

Partial log (click to expand)
```
patching sources
configuring
no configure script, doing nothing
building
build flags: SHELL=/nix/store/19cc89zq5n68ibr53izy4zgcr5qg2rza-bash-4.4-p12/bin/bash
gcc -Wall -Wextra cue2pops.c -o cue2pops
/nix/store/19cc89zq5n68ibr53izy4zgcr5qg2rza-bash-4.4-p12/bin/bash: gcc: command not found
make: *** [Makefile:20: cue2pops] Error 127
builder for '/nix/store/z27bjirb4wahpy76cbcyvyspdqw5pxnr-cue2pops-git-2018-01-04.drv' failed with exit code 2
error: build of '/nix/store/z27bjirb4wahpy76cbcyvyspdqw5pxnr-cue2pops-git-2018-01-04.drv' failed
```
