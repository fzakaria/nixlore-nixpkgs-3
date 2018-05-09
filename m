From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-pin: 0.3.0 -> 0.3.1
Date: Wed, 09 May 2018 11:23:35 +0000
Message-ID: <40215.c387707713@nixpkgs.nixlore.dev>
In-Reply-To: <40215@nixpkgs.nixlore.dev>
References: <40215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40215#issuecomment-387707713
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40215&attempt_id=3e5f1132-c80f-4b71-89d7-d7b995507103)

Attempted: nix-pin

Partial log (click to expand)
```
no configure script, doing nothing
building
no Makefile, doing nothing
installing
post-installation fixup
strip is /nix/store/kdff2gim6417493yha769kh00n63lnrw-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/b9nwj013l5npg7qz9lrd14n14rq9dwsx-nix-pin-0.3.1/bin
patching script interpreter paths in /nix/store/b9nwj013l5npg7qz9lrd14n14rq9dwsx-nix-pin-0.3.1
/nix/store/b9nwj013l5npg7qz9lrd14n14rq9dwsx-nix-pin-0.3.1/bin/.nix-pin-wrapped: interpreter directive changed from "/usr/bin/env python3" to "/nix/store/sm6n6vgc3gy064nnvc49b5g8a6n2cn8h-python3-3.6.5/bin/python3"
/nix/store/b9nwj013l5npg7qz9lrd14n14rq9dwsx-nix-pin-0.3.1
```
