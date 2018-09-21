From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cgal: 4.12 -> 4.12.1
Date: Fri, 21 Sep 2018 00:59:56 +0000
Message-ID: <47088.c423380537@nixpkgs.nixlore.dev>
In-Reply-To: <47088@nixpkgs.nixlore.dev>
References: <47088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47088#issuecomment-423380537
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47088&attempt_id=ef12babf-95a7-4826-844a-7543f469a8af)

Attempted: cgal

Partial log (click to expand)
```
shrinking /nix/store/di4x5jlqz0lwyvb2zz77f6w84r04sllj-cgal-4.12.1/lib/libCGAL_Core.so.13.0.2
shrinking /nix/store/di4x5jlqz0lwyvb2zz77f6w84r04sllj-cgal-4.12.1/lib/libCGAL.so.13.0.2
gzipping man pages under /nix/store/di4x5jlqz0lwyvb2zz77f6w84r04sllj-cgal-4.12.1/share/man/
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/di4x5jlqz0lwyvb2zz77f6w84r04sllj-cgal-4.12.1/lib  /nix/store/di4x5jlqz0lwyvb2zz77f6w84r04sllj-cgal-4.12.1/bin
patching script interpreter paths in /nix/store/di4x5jlqz0lwyvb2zz77f6w84r04sllj-cgal-4.12.1
/nix/store/di4x5jlqz0lwyvb2zz77f6w84r04sllj-cgal-4.12.1/bin/cgal_make_macosx_app: interpreter directive changed from "/bin/sh" to "/nix/store/fqm2x6kiay1q4vg7pqp4wp17bdijlyc3-bash-4.4-p23/bin/sh"
/nix/store/di4x5jlqz0lwyvb2zz77f6w84r04sllj-cgal-4.12.1/bin/cgal_create_cmake_script: interpreter directive changed from "/bin/bash" to "/nix/store/fqm2x6kiay1q4vg7pqp4wp17bdijlyc3-bash-4.4-p23/bin/bash"
/nix/store/di4x5jlqz0lwyvb2zz77f6w84r04sllj-cgal-4.12.1/bin/cgal_create_CMakeLists: interpreter directive changed from "/bin/bash" to "/nix/store/fqm2x6kiay1q4vg7pqp4wp17bdijlyc3-bash-4.4-p23/bin/bash"
checking for references to /build in /nix/store/di4x5jlqz0lwyvb2zz77f6w84r04sllj-cgal-4.12.1...
```
