From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cgal: 4.12.1 -> 4.13
Date: Wed, 03 Oct 2018 22:37:06 +0000
Message-ID: <47826.c426826635@nixpkgs.nixlore.dev>
In-Reply-To: <47826@nixpkgs.nixlore.dev>
References: <47826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47826#issuecomment-426826635
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47826&attempt_id=6fc0ba99-3fdb-47c3-9e26-520eda739a5c)

Attempted: cgal

Partial log (click to expand)
```
shrinking /nix/store/jh7wgz4caxgxybi7m4w8qmb5jd4mqrbs-cgal-4.13/lib/libCGAL_Core.so.13.0.2
shrinking /nix/store/jh7wgz4caxgxybi7m4w8qmb5jd4mqrbs-cgal-4.13/lib/libCGAL.so.13.0.2
gzipping man pages under /nix/store/jh7wgz4caxgxybi7m4w8qmb5jd4mqrbs-cgal-4.13/share/man/
strip is /nix/store/428gs2z4b8f9byvghzlpbjwjb3a7jwxx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/jh7wgz4caxgxybi7m4w8qmb5jd4mqrbs-cgal-4.13/lib  /nix/store/jh7wgz4caxgxybi7m4w8qmb5jd4mqrbs-cgal-4.13/bin
patching script interpreter paths in /nix/store/jh7wgz4caxgxybi7m4w8qmb5jd4mqrbs-cgal-4.13
/nix/store/jh7wgz4caxgxybi7m4w8qmb5jd4mqrbs-cgal-4.13/bin/cgal_make_macosx_app: interpreter directive changed from "/bin/sh" to "/nix/store/017xymp5i03qzigafnfx7sgf6602gmzq-bash-4.4-p23/bin/sh"
/nix/store/jh7wgz4caxgxybi7m4w8qmb5jd4mqrbs-cgal-4.13/bin/cgal_create_cmake_script: interpreter directive changed from "/bin/bash" to "/nix/store/017xymp5i03qzigafnfx7sgf6602gmzq-bash-4.4-p23/bin/bash"
/nix/store/jh7wgz4caxgxybi7m4w8qmb5jd4mqrbs-cgal-4.13/bin/cgal_create_CMakeLists: interpreter directive changed from "/bin/bash" to "/nix/store/017xymp5i03qzigafnfx7sgf6602gmzq-bash-4.4-p23/bin/bash"
checking for references to /build in /nix/store/jh7wgz4caxgxybi7m4w8qmb5jd4mqrbs-cgal-4.13...
```
