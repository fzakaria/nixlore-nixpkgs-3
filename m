From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cgal: 4.12.1 -> 4.13
Date: Wed, 03 Oct 2018 22:36:52 +0000
Message-ID: <47826.c426826583@nixpkgs.nixlore.dev>
In-Reply-To: <47826@nixpkgs.nixlore.dev>
References: <47826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47826#issuecomment-426826583
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47826&attempt_id=c179af2d-41e7-46fb-bdbe-654e3d7f7422)

Attempted: cgal

Partial log (click to expand)
```
-- Installing: /nix/store/az31g464mfbj7izr9hv7fyrviapz3ymr-cgal-4.13/lib/cmake/CGAL/CGAL_ImageIOExports-release.cmake
-- Installing: /nix/store/az31g464mfbj7izr9hv7fyrviapz3ymr-cgal-4.13/lib/cmake/CGAL/CGAL_ImageIOLibConfig.cmake
post-installation fixup
gzipping man pages under /nix/store/az31g464mfbj7izr9hv7fyrviapz3ymr-cgal-4.13/share/man/
strip is /nix/store/9xjkb4xz0b5lmizij9ppxy7lkxdxhx6b-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/az31g464mfbj7izr9hv7fyrviapz3ymr-cgal-4.13/lib  /nix/store/az31g464mfbj7izr9hv7fyrviapz3ymr-cgal-4.13/bin
patching script interpreter paths in /nix/store/az31g464mfbj7izr9hv7fyrviapz3ymr-cgal-4.13
/nix/store/az31g464mfbj7izr9hv7fyrviapz3ymr-cgal-4.13/bin/cgal_create_cmake_script: interpreter directive changed from "/bin/bash" to "/nix/store/f2lp21azk4w88f17zgf4mji64agb18ga-bash-4.4-p23/bin/bash"
/nix/store/az31g464mfbj7izr9hv7fyrviapz3ymr-cgal-4.13/bin/cgal_create_CMakeLists: interpreter directive changed from "/bin/bash" to "/nix/store/f2lp21azk4w88f17zgf4mji64agb18ga-bash-4.4-p23/bin/bash"
/nix/store/az31g464mfbj7izr9hv7fyrviapz3ymr-cgal-4.13/bin/cgal_make_macosx_app: interpreter directive changed from "/bin/sh" to "/nix/store/f2lp21azk4w88f17zgf4mji64agb18ga-bash-4.4-p23/bin/sh"
```
