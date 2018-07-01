From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] SDL2: do not propagate private dependencies
Date: Sun, 01 Jul 2018 23:23:55 +0000
Message-ID: <41902.c401640348@nixpkgs.nixlore.dev>
In-Reply-To: <41902@nixpkgs.nixlore.dev>
References: <41902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41902#issuecomment-401640348
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41902&attempt_id=a73e4848-b0c4-42e0-9e96-eeec640d2692)

Attempted: wesnoth

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/fx2llk6w4y167gkljfpc3q51sxrayabg-wesnoth-1.14.3
shrinking /nix/store/fx2llk6w4y167gkljfpc3q51sxrayabg-wesnoth-1.14.3/bin/wesnothd
shrinking /nix/store/fx2llk6w4y167gkljfpc3q51sxrayabg-wesnoth-1.14.3/bin/wesnoth
gzipping man pages under /nix/store/fx2llk6w4y167gkljfpc3q51sxrayabg-wesnoth-1.14.3/share/man/
strip is /nix/store/0pjsgkxz0rp5baycq5sp2s72lrr5q9sg-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/fx2llk6w4y167gkljfpc3q51sxrayabg-wesnoth-1.14.3/bin
patching script interpreter paths in /nix/store/fx2llk6w4y167gkljfpc3q51sxrayabg-wesnoth-1.14.3
/nix/store/fx2llk6w4y167gkljfpc3q51sxrayabg-wesnoth-1.14.3/share/wesnoth/data/tools/unit_tree/update-wmlunits: interpreter directive changed from "/bin/bash" to "/nix/store/p0vy17dp9jk2mvqsxsqnb14s3797lay7-bash-4.4-p23/bin/bash"
checking for references to /build in /nix/store/fx2llk6w4y167gkljfpc3q51sxrayabg-wesnoth-1.14.3...
/nix/store/fx2llk6w4y167gkljfpc3q51sxrayabg-wesnoth-1.14.3
```
