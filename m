From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hash_extender: init at 2017-04-10
Date: Sun, 28 Jan 2018 23:14:34 +0000
Message-ID: <33253.r92069977@nixpkgs.nixlore.dev>
In-Reply-To: <33253@nixpkgs.nixlore.dev>
References: <33253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33253#pullrequestreview-92069977
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.gsc.io/?key=nixos/nixpkgs.33253)

Partial log (click to expand)
```
patching sources
configuring
no configure script, doing nothing
building
build flags: SHELL=/nix/store/4cvvpbqdkrb0hr4p47q3s9l2a6k04y1g-bash-4.4-p12/bin/bash
[CC] formats.o
/nix/store/4cvvpbqdkrb0hr4p47q3s9l2a6k04y1g-bash-4.4-p12/bin/bash: gcc: command not found
make: *** [Makefile:39: formats.o] Error 127
builder for '/nix/store/lphf0h5s1w778q4z0fvipgm4y8rqsv2a-hash_extender-2017-04-10.drv' failed with exit code 2
error: build of '/nix/store/lphf0h5s1w778q4z0fvipgm4y8rqsv2a-hash_extender-2017-04-10.drv' failed
```
