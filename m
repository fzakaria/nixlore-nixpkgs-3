From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] frostwire-bin: 6.7.0 -> 6.7.1
Date: Fri, 17 Aug 2018 10:21:42 +0000
Message-ID: <45232.c413823375@nixpkgs.nixlore.dev>
In-Reply-To: <45232@nixpkgs.nixlore.dev>
References: <45232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45232#issuecomment-413823375
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45232&attempt_id=6529f7e4-d88a-46a1-8f02-fa26d15679cf)

Attempted: frostwire-bin

Partial log (click to expand)
```
no configure script, doing nothing
building
no Makefile, doing nothing
installing
post-installation fixup
strip is /nix/store/251fvx4mx9q4zarbca5cciasmn66p668-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/64g1yhq5f3l8mywnsw6jmpwp1ng6gvd8-frostwire-6.7.1/bin
patching script interpreter paths in /nix/store/64g1yhq5f3l8mywnsw6jmpwp1ng6gvd8-frostwire-6.7.1
/nix/store/64g1yhq5f3l8mywnsw6jmpwp1ng6gvd8-frostwire-6.7.1/share/java/frostwire: interpreter directive changed from "/bin/bash" to "/nix/store/hp9yq2m1i066irvasv20zr2lmj54fk9h-bash-4.4-p23/bin/bash"
/nix/store/64g1yhq5f3l8mywnsw6jmpwp1ng6gvd8-frostwire-6.7.1
```
