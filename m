From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] padthv1: 0.9.2 -> 0.9.3
Date: Mon, 19 Nov 2018 02:43:48 +0000
Message-ID: <50662.c439755441@nixpkgs.nixlore.dev>
In-Reply-To: <50662@nixpkgs.nixlore.dev>
References: <50662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50662#issuecomment-439755441
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50662&attempt_id=ae7b5b15-e58c-4132-ae84-3179ee03c115)

Attempted: padthv1

Partial log (click to expand)
```
shrinking /nix/store/4a9ydgdqmqjn4bz3mb01hy94v3idnj0j-padthv1-0.9.3/lib/lv2/padthv1.lv2/padthv1.so
shrinking /nix/store/4a9ydgdqmqjn4bz3mb01hy94v3idnj0j-padthv1-0.9.3/lib/libpadthv1_ui.so.0.9.3
shrinking /nix/store/4a9ydgdqmqjn4bz3mb01hy94v3idnj0j-padthv1-0.9.3/lib/libpadthv1.so.0.9.3
gzipping man pages under /nix/store/4a9ydgdqmqjn4bz3mb01hy94v3idnj0j-padthv1-0.9.3/share/man/
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/4a9ydgdqmqjn4bz3mb01hy94v3idnj0j-padthv1-0.9.3/lib  /nix/store/4a9ydgdqmqjn4bz3mb01hy94v3idnj0j-padthv1-0.9.3/bin
patching script interpreter paths in /nix/store/4a9ydgdqmqjn4bz3mb01hy94v3idnj0j-padthv1-0.9.3
checking for references to /build in /nix/store/4a9ydgdqmqjn4bz3mb01hy94v3idnj0j-padthv1-0.9.3...
postPatchMkspecs
/nix/store/4a9ydgdqmqjn4bz3mb01hy94v3idnj0j-padthv1-0.9.3
```
