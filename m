From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cgal: 4.11 -> 4.11.1
Date: Fri, 16 Mar 2018 13:01:04 +0000
Message-ID: <37169.c373706140@nixpkgs.nixlore.dev>
In-Reply-To: <37169@nixpkgs.nixlore.dev>
References: <37169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37169#issuecomment-373706140
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37169&attempt_id=64f2c744-fd1c-43c9-b28e-bc790bb446ff)

Attempted: cgal

Partial log (click to expand)
```
-- Installing: /nix/store/in2dw9y970v0njjfm52anb9paivn2ivb-cgal-4.11.1/lib/CGAL/CGAL_ImageIOExports-release.cmake
-- Installing: /nix/store/in2dw9y970v0njjfm52anb9paivn2ivb-cgal-4.11.1/lib/CGAL/CGAL_ImageIOLibConfig.cmake
post-installation fixup
gzipping man pages under /nix/store/in2dw9y970v0njjfm52anb9paivn2ivb-cgal-4.11.1/share/man/
strip is /nix/store/vb6mgjqgd9h11nbv60fvrp1ls9nxck2y-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/in2dw9y970v0njjfm52anb9paivn2ivb-cgal-4.11.1/lib  /nix/store/in2dw9y970v0njjfm52anb9paivn2ivb-cgal-4.11.1/bin
patching script interpreter paths in /nix/store/in2dw9y970v0njjfm52anb9paivn2ivb-cgal-4.11.1
/nix/store/in2dw9y970v0njjfm52anb9paivn2ivb-cgal-4.11.1/bin/cgal_create_cmake_script: interpreter directive changed from "/bin/bash" to "/nix/store/8hdxjv3m14jgdnawi5l0mz2h59qkk2g9-bash-4.4-p19/bin/bash"
/nix/store/in2dw9y970v0njjfm52anb9paivn2ivb-cgal-4.11.1/bin/cgal_create_CMakeLists: interpreter directive changed from "/bin/bash" to "/nix/store/8hdxjv3m14jgdnawi5l0mz2h59qkk2g9-bash-4.4-p19/bin/bash"
/nix/store/in2dw9y970v0njjfm52anb9paivn2ivb-cgal-4.11.1/bin/cgal_make_macosx_app: interpreter directive changed from "/bin/sh" to "/nix/store/8hdxjv3m14jgdnawi5l0mz2h59qkk2g9-bash-4.4-p19/bin/sh"
```
