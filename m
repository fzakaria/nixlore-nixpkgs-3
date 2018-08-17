From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lynis: 2.6.6 -> 2.6.7
Date: Fri, 17 Aug 2018 05:08:30 +0000
Message-ID: <45188.c413759017@nixpkgs.nixlore.dev>
In-Reply-To: <45188@nixpkgs.nixlore.dev>
References: <45188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45188#issuecomment-413759017
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45188&attempt_id=5b5d63fe-e57d-4531-98dd-5cd4e3453d8c)

Attempted: lynis

Partial log (click to expand)
```
no configure script, doing nothing
building
no Makefile, doing nothing
installing
post-installation fixup
strip is /nix/store/251fvx4mx9q4zarbca5cciasmn66p668-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/5xqwh7miy4kykcxr9j5vvz7kdqww5n96-lynis-2.6.7/bin
patching script interpreter paths in /nix/store/5xqwh7miy4kykcxr9j5vvz7kdqww5n96-lynis-2.6.7
/nix/store/5xqwh7miy4kykcxr9j5vvz7kdqww5n96-lynis-2.6.7/bin/.lynis-wrapped: interpreter directive changed from "/bin/sh" to "/nix/store/hp9yq2m1i066irvasv20zr2lmj54fk9h-bash-4.4-p23/bin/sh"
/nix/store/5xqwh7miy4kykcxr9j5vvz7kdqww5n96-lynis-2.6.7
```
