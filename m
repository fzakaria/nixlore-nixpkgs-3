From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] simgrid: 3.17 -> 3.19.1
Date: Mon, 28 May 2018 13:43:39 +0000
Message-ID: <41178.c392530485@nixpkgs.nixlore.dev>
In-Reply-To: <41178@nixpkgs.nixlore.dev>
References: <41178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41178#issuecomment-392530485
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41178&attempt_id=69f07c83-3dd2-406f-a7a2-61c6bc5ad148)

Attempted: simgrid

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/cqda4zmhkahlxqnhqcfqznf3gh33svr6-simgrid-3.19.1
shrinking /nix/store/cqda4zmhkahlxqnhqcfqznf3gh33svr6-simgrid-3.19.1/bin/smpimain
shrinking /nix/store/cqda4zmhkahlxqnhqcfqznf3gh33svr6-simgrid-3.19.1/bin/graphicator
shrinking /nix/store/cqda4zmhkahlxqnhqcfqznf3gh33svr6-simgrid-3.19.1/lib/libsimgrid.so.3.19.1
gzipping man pages under /nix/store/cqda4zmhkahlxqnhqcfqznf3gh33svr6-simgrid-3.19.1/share/man/
strip is /nix/store/92d2ifxcni4n3zx9s8wnkcjlvnx5ajlc-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/cqda4zmhkahlxqnhqcfqznf3gh33svr6-simgrid-3.19.1/lib  /nix/store/cqda4zmhkahlxqnhqcfqznf3gh33svr6-simgrid-3.19.1/bin
patching script interpreter paths in /nix/store/cqda4zmhkahlxqnhqcfqznf3gh33svr6-simgrid-3.19.1
checking for references to /build in /nix/store/cqda4zmhkahlxqnhqcfqznf3gh33svr6-simgrid-3.19.1...
/nix/store/cqda4zmhkahlxqnhqcfqznf3gh33svr6-simgrid-3.19.1
```
