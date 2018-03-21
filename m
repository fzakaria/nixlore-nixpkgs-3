From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openrct2: 0.1.1 -> 0.1.2
Date: Wed, 21 Mar 2018 13:56:47 +0000
Message-ID: <37537.c374945253@nixpkgs.nixlore.dev>
In-Reply-To: <37537@nixpkgs.nixlore.dev>
References: <37537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37537#issuecomment-374945253
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37537&attempt_id=57c259c9-0498-4e7f-a5fe-ad329f00acd7)

Attempted: openrct2

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/z39a2xbwzxppd82ylivrrfr5541m4pbs-openrct2-0.1.2
shrinking /nix/store/z39a2xbwzxppd82ylivrrfr5541m4pbs-openrct2-0.1.2/bin/openrct2-cli
shrinking /nix/store/z39a2xbwzxppd82ylivrrfr5541m4pbs-openrct2-0.1.2/bin/openrct2
gzipping man pages under /nix/store/z39a2xbwzxppd82ylivrrfr5541m4pbs-openrct2-0.1.2/share/man/
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/z39a2xbwzxppd82ylivrrfr5541m4pbs-openrct2-0.1.2/lib  /nix/store/z39a2xbwzxppd82ylivrrfr5541m4pbs-openrct2-0.1.2/bin
patching script interpreter paths in /nix/store/z39a2xbwzxppd82ylivrrfr5541m4pbs-openrct2-0.1.2
checking for references to /build in /nix/store/z39a2xbwzxppd82ylivrrfr5541m4pbs-openrct2-0.1.2...
/nix/store/z39a2xbwzxppd82ylivrrfr5541m4pbs-openrct2-0.1.2
```
