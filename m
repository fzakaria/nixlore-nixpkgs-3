From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cgal: 4.12 -> 4.12.1
Date: Fri, 21 Sep 2018 00:58:24 +0000
Message-ID: <47088.c423380327@nixpkgs.nixlore.dev>
In-Reply-To: <47088@nixpkgs.nixlore.dev>
References: <47088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47088#issuecomment-423380327
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47088&attempt_id=d5604473-7e6c-4ccb-b557-8e5affbb2853)

Attempted: cgal

Partial log (click to expand)
```
-- Installing: /nix/store/my76gfnxa721kmfl247ddv4brf3cdyb6-cgal-4.12.1/lib/cmake/CGAL/CGAL_ImageIOExports-release.cmake
-- Installing: /nix/store/my76gfnxa721kmfl247ddv4brf3cdyb6-cgal-4.12.1/lib/cmake/CGAL/CGAL_ImageIOLibConfig.cmake
post-installation fixup
gzipping man pages under /nix/store/my76gfnxa721kmfl247ddv4brf3cdyb6-cgal-4.12.1/share/man/
strip is /nix/store/df6k4mgdjxciy0f637lryp7c9ln7n1m3-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/my76gfnxa721kmfl247ddv4brf3cdyb6-cgal-4.12.1/lib  /nix/store/my76gfnxa721kmfl247ddv4brf3cdyb6-cgal-4.12.1/bin
patching script interpreter paths in /nix/store/my76gfnxa721kmfl247ddv4brf3cdyb6-cgal-4.12.1
/nix/store/my76gfnxa721kmfl247ddv4brf3cdyb6-cgal-4.12.1/bin/cgal_create_cmake_script: interpreter directive changed from "/bin/bash" to "/nix/store/cblfnvb5rmhd2z231mqasn0brzh1hhv4-bash-4.4-p23/bin/bash"
/nix/store/my76gfnxa721kmfl247ddv4brf3cdyb6-cgal-4.12.1/bin/cgal_make_macosx_app: interpreter directive changed from "/bin/sh" to "/nix/store/cblfnvb5rmhd2z231mqasn0brzh1hhv4-bash-4.4-p23/bin/sh"
/nix/store/my76gfnxa721kmfl247ddv4brf3cdyb6-cgal-4.12.1/bin/cgal_create_CMakeLists: interpreter directive changed from "/bin/bash" to "/nix/store/cblfnvb5rmhd2z231mqasn0brzh1hhv4-bash-4.4-p23/bin/bash"
```
