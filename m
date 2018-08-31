From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bro: 2.5.4 -> 2.5.5
Date: Fri, 31 Aug 2018 05:43:15 +0000
Message-ID: <45844.c417557997@nixpkgs.nixlore.dev>
In-Reply-To: <45844@nixpkgs.nixlore.dev>
References: <45844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45844#issuecomment-417557997
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45844&attempt_id=0e54d56e-34b0-4d4d-aa51-67e1c49a5b29)

Attempted: bro

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/lf8wg84fk9hpmyskl0lwqsgqay6zx1jm-bro-2.5.5
shrinking /nix/store/lf8wg84fk9hpmyskl0lwqsgqay6zx1jm-bro-2.5.5/bin/bro
shrinking /nix/store/lf8wg84fk9hpmyskl0lwqsgqay6zx1jm-bro-2.5.5/bin/binpac
gzipping man pages under /nix/store/lf8wg84fk9hpmyskl0lwqsgqay6zx1jm-bro-2.5.5/share/man/
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/lf8wg84fk9hpmyskl0lwqsgqay6zx1jm-bro-2.5.5/lib  /nix/store/lf8wg84fk9hpmyskl0lwqsgqay6zx1jm-bro-2.5.5/bin
patching script interpreter paths in /nix/store/lf8wg84fk9hpmyskl0lwqsgqay6zx1jm-bro-2.5.5
/nix/store/lf8wg84fk9hpmyskl0lwqsgqay6zx1jm-bro-2.5.5/bin/bro-config: interpreter directive changed from "/bin/sh" to "/nix/store/fqm2x6kiay1q4vg7pqp4wp17bdijlyc3-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/lf8wg84fk9hpmyskl0lwqsgqay6zx1jm-bro-2.5.5...
```
