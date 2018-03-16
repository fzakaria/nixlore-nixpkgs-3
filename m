From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cgal: 4.11 -> 4.11.1
Date: Fri, 16 Mar 2018 13:01:56 +0000
Message-ID: <37169.c373706335@nixpkgs.nixlore.dev>
In-Reply-To: <37169@nixpkgs.nixlore.dev>
References: <37169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37169#issuecomment-373706335
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37169&attempt_id=37871ee4-26d5-4c89-a6a5-875a3c0dc8fa)

Attempted: cgal

Partial log (click to expand)
```
shrinking /nix/store/0vj7brb4vjci0ybppb721m7vm2nfpnjk-cgal-4.11.1/lib/libCGAL_Core.so.13.0.1
shrinking /nix/store/0vj7brb4vjci0ybppb721m7vm2nfpnjk-cgal-4.11.1/lib/libCGAL.so.13.0.1
gzipping man pages under /nix/store/0vj7brb4vjci0ybppb721m7vm2nfpnjk-cgal-4.11.1/share/man/
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/0vj7brb4vjci0ybppb721m7vm2nfpnjk-cgal-4.11.1/lib  /nix/store/0vj7brb4vjci0ybppb721m7vm2nfpnjk-cgal-4.11.1/bin
patching script interpreter paths in /nix/store/0vj7brb4vjci0ybppb721m7vm2nfpnjk-cgal-4.11.1
/nix/store/0vj7brb4vjci0ybppb721m7vm2nfpnjk-cgal-4.11.1/bin/cgal_make_macosx_app: interpreter directive changed from "/bin/sh" to "/nix/store/3gg2p6n4kv2f0lsxd41f5iz1ivkbzyzr-bash-4.4-p19/bin/sh"
/nix/store/0vj7brb4vjci0ybppb721m7vm2nfpnjk-cgal-4.11.1/bin/cgal_create_cmake_script: interpreter directive changed from "/bin/bash" to "/nix/store/3gg2p6n4kv2f0lsxd41f5iz1ivkbzyzr-bash-4.4-p19/bin/bash"
/nix/store/0vj7brb4vjci0ybppb721m7vm2nfpnjk-cgal-4.11.1/bin/cgal_create_CMakeLists: interpreter directive changed from "/bin/bash" to "/nix/store/3gg2p6n4kv2f0lsxd41f5iz1ivkbzyzr-bash-4.4-p19/bin/bash"
checking for references to /build in /nix/store/0vj7brb4vjci0ybppb721m7vm2nfpnjk-cgal-4.11.1...
```
