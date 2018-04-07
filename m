From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gdbm: 1.14 -> 1.14.1
Date: Sat, 07 Apr 2018 17:53:33 +0000
Message-ID: <38563.c379487428@nixpkgs.nixlore.dev>
In-Reply-To: <38563@nixpkgs.nixlore.dev>
References: <38563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38563#issuecomment-379487428
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38563&attempt_id=24013082-64ad-495e-889a-2ffac8ef2d30)

Attempted: gdbm

Partial log (click to expand)
```
shrinking /nix/store/3lcs8ncppjyvkps853v6bk4q0y6nnia5-gdbm-1.14.1/bin/gdbm_load
shrinking /nix/store/3lcs8ncppjyvkps853v6bk4q0y6nnia5-gdbm-1.14.1/bin/gdbmtool
shrinking /nix/store/3lcs8ncppjyvkps853v6bk4q0y6nnia5-gdbm-1.14.1/lib/libgdbm_compat.so.4.0.0
shrinking /nix/store/3lcs8ncppjyvkps853v6bk4q0y6nnia5-gdbm-1.14.1/lib/libgdbm.so.5.0.0
gzipping man pages under /nix/store/3lcs8ncppjyvkps853v6bk4q0y6nnia5-gdbm-1.14.1/share/man/
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/3lcs8ncppjyvkps853v6bk4q0y6nnia5-gdbm-1.14.1/lib  /nix/store/3lcs8ncppjyvkps853v6bk4q0y6nnia5-gdbm-1.14.1/bin
patching script interpreter paths in /nix/store/3lcs8ncppjyvkps853v6bk4q0y6nnia5-gdbm-1.14.1
checking for references to /build in /nix/store/3lcs8ncppjyvkps853v6bk4q0y6nnia5-gdbm-1.14.1...
/nix/store/3lcs8ncppjyvkps853v6bk4q0y6nnia5-gdbm-1.14.1
```
