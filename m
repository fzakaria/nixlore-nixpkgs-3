From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cgal: 4.11.1 -> 4.12
Date: Thu, 26 Apr 2018 19:33:52 +0000
Message-ID: <39554.c384763697@nixpkgs.nixlore.dev>
In-Reply-To: <39554@nixpkgs.nixlore.dev>
References: <39554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39554#issuecomment-384763697
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39554&attempt_id=f412f359-9b07-4e99-8ac7-e045b70b5791)

Attempted: cgal

Partial log (click to expand)
```
shrinking /nix/store/7py5j9ixfljnic4dr3ij97msnj0wahv6-cgal-4.12/lib/libCGAL_Core.so.13.0.2
shrinking /nix/store/7py5j9ixfljnic4dr3ij97msnj0wahv6-cgal-4.12/lib/libCGAL_ImageIO.so.13.0.2
gzipping man pages under /nix/store/7py5j9ixfljnic4dr3ij97msnj0wahv6-cgal-4.12/share/man/
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/7py5j9ixfljnic4dr3ij97msnj0wahv6-cgal-4.12/lib  /nix/store/7py5j9ixfljnic4dr3ij97msnj0wahv6-cgal-4.12/bin
patching script interpreter paths in /nix/store/7py5j9ixfljnic4dr3ij97msnj0wahv6-cgal-4.12
/nix/store/7py5j9ixfljnic4dr3ij97msnj0wahv6-cgal-4.12/bin/cgal_create_CMakeLists: interpreter directive changed from "/bin/bash" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/bash"
/nix/store/7py5j9ixfljnic4dr3ij97msnj0wahv6-cgal-4.12/bin/cgal_create_cmake_script: interpreter directive changed from "/bin/bash" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/bash"
/nix/store/7py5j9ixfljnic4dr3ij97msnj0wahv6-cgal-4.12/bin/cgal_make_macosx_app: interpreter directive changed from "/bin/sh" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/7py5j9ixfljnic4dr3ij97msnj0wahv6-cgal-4.12...
```
