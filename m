From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libtins: init at 3.5
Date: Sat, 17 Mar 2018 12:47:03 +0000
Message-ID: <37189.c373917542@nixpkgs.nixlore.dev>
In-Reply-To: <37189@nixpkgs.nixlore.dev>
References: <37189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37189#issuecomment-373917542
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37189&attempt_id=c696d36a-4d0a-475e-9a89-6bd20559ba86)

Attempted: libtins

Partial log (click to expand)
```
-- Installing: /nix/store/5hh4l0yk1q563pgbj01l1gd8dfxw6s75-libtins-3.5/lib/libtins.so.3.5
-- Installing: /nix/store/5hh4l0yk1q563pgbj01l1gd8dfxw6s75-libtins-3.5/lib/libtins.so
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/5hh4l0yk1q563pgbj01l1gd8dfxw6s75-libtins-3.5
shrinking /nix/store/5hh4l0yk1q563pgbj01l1gd8dfxw6s75-libtins-3.5/lib/libtins.so.3.5
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/5hh4l0yk1q563pgbj01l1gd8dfxw6s75-libtins-3.5/lib
patching script interpreter paths in /nix/store/5hh4l0yk1q563pgbj01l1gd8dfxw6s75-libtins-3.5
checking for references to /build in /nix/store/5hh4l0yk1q563pgbj01l1gd8dfxw6s75-libtins-3.5...
/nix/store/5hh4l0yk1q563pgbj01l1gd8dfxw6s75-libtins-3.5
```
