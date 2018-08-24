From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clipmenu: 5.4.0 -> 5.5.0
Date: Fri, 24 Aug 2018 19:39:30 +0000
Message-ID: <45604.c415862169@nixpkgs.nixlore.dev>
In-Reply-To: <45604@nixpkgs.nixlore.dev>
References: <45604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45604#issuecomment-415862169
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45604&attempt_id=5e856eb6-a5b1-4581-a1b2-0059eec3fe6a)

Attempted: clipmenu

Partial log (click to expand)
```
no Makefile, doing nothing
installing
post-installation fixup
strip is /nix/store/vvbmqsh5ikrxkiwj71dwfbzcwf4bfav8-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/mcff3v0pc9imxd17s2i2qs75bq7ngr6h-clipmenu-5.5.0/bin
patching script interpreter paths in /nix/store/mcff3v0pc9imxd17s2i2qs75bq7ngr6h-clipmenu-5.5.0
/nix/store/mcff3v0pc9imxd17s2i2qs75bq7ngr6h-clipmenu-5.5.0/bin/.clipdel-wrapped: interpreter directive changed from "/bin/bash" to "/nix/store/dmgydn3x7ayd7rpfdqw8nrw0z93w549d-bash-4.4-p23/bin/bash"
/nix/store/mcff3v0pc9imxd17s2i2qs75bq7ngr6h-clipmenu-5.5.0/bin/.clipmenu-wrapped: interpreter directive changed from "/bin/bash" to "/nix/store/dmgydn3x7ayd7rpfdqw8nrw0z93w549d-bash-4.4-p23/bin/bash"
/nix/store/mcff3v0pc9imxd17s2i2qs75bq7ngr6h-clipmenu-5.5.0/bin/.clipmenud-wrapped: interpreter directive changed from "/bin/bash" to "/nix/store/dmgydn3x7ayd7rpfdqw8nrw0z93w549d-bash-4.4-p23/bin/bash"
/nix/store/mcff3v0pc9imxd17s2i2qs75bq7ngr6h-clipmenu-5.5.0
```
