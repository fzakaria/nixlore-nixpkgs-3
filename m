From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] archiveopteryx: fix build w/gcc7
Date: Sun, 18 Mar 2018 01:05:18 +0000
Message-ID: <37264.c373964730@nixpkgs.nixlore.dev>
In-Reply-To: <37264@nixpkgs.nixlore.dev>
References: <37264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37264#issuecomment-373964730
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37264&attempt_id=bc6910eb-205d-41d8-804c-81fbaa4b3995)

Attempted: archiveopteryx

Partial log (click to expand)
```
shrinking /nix/store/k4qsdpq9wi0ifzx0bz0cmr9s1af3mrbc-archiveopteryx-3.2.0/bin/aoxexport
shrinking /nix/store/k4qsdpq9wi0ifzx0bz0cmr9s1af3mrbc-archiveopteryx-3.2.0/lib/installer
gzipping man pages under /nix/store/k4qsdpq9wi0ifzx0bz0cmr9s1af3mrbc-archiveopteryx-3.2.0/share/man/
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/k4qsdpq9wi0ifzx0bz0cmr9s1af3mrbc-archiveopteryx-3.2.0/lib  /nix/store/k4qsdpq9wi0ifzx0bz0cmr9s1af3mrbc-archiveopteryx-3.2.0/bin
patching script interpreter paths in /nix/store/k4qsdpq9wi0ifzx0bz0cmr9s1af3mrbc-archiveopteryx-3.2.0
/nix/store/k4qsdpq9wi0ifzx0bz0cmr9s1af3mrbc-archiveopteryx-3.2.0/lib/contrib/rrdglue: interpreter directive changed from "/bin/sh" to "/nix/store/q1g0rl8zfmz7r371fp5p42p4acmv297d-bash-4.4-p19/bin/sh"
/nix/store/k4qsdpq9wi0ifzx0bz0cmr9s1af3mrbc-archiveopteryx-3.2.0/lib/archiveopteryx: interpreter directive changed from "/bin/sh" to "/nix/store/q1g0rl8zfmz7r371fp5p42p4acmv297d-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/k4qsdpq9wi0ifzx0bz0cmr9s1af3mrbc-archiveopteryx-3.2.0...
/nix/store/k4qsdpq9wi0ifzx0bz0cmr9s1af3mrbc-archiveopteryx-3.2.0
```
