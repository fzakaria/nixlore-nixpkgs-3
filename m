From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cgal: 4.11.1 -> 4.12
Date: Thu, 26 Apr 2018 14:31:55 +0000
Message-ID: <39554.c384662405@nixpkgs.nixlore.dev>
In-Reply-To: <39554@nixpkgs.nixlore.dev>
References: <39554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39554#issuecomment-384662405
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39554&attempt_id=29624e36-c37a-47db-9e25-96ec93ed7b7f)

Attempted: cgal

Partial log (click to expand)
```
-- Installing: /nix/store/cjcjfnbp8n2b9vbf8q7g62xlj3z1kdjh-cgal-4.12/lib/cmake/CGAL/CGAL_ImageIOExports-release.cmake
-- Installing: /nix/store/cjcjfnbp8n2b9vbf8q7g62xlj3z1kdjh-cgal-4.12/lib/cmake/CGAL/CGAL_ImageIOLibConfig.cmake
post-installation fixup
gzipping man pages under /nix/store/cjcjfnbp8n2b9vbf8q7g62xlj3z1kdjh-cgal-4.12/share/man/
strip is /nix/store/kdff2gim6417493yha769kh00n63lnrw-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/cjcjfnbp8n2b9vbf8q7g62xlj3z1kdjh-cgal-4.12/lib  /nix/store/cjcjfnbp8n2b9vbf8q7g62xlj3z1kdjh-cgal-4.12/bin
patching script interpreter paths in /nix/store/cjcjfnbp8n2b9vbf8q7g62xlj3z1kdjh-cgal-4.12
/nix/store/cjcjfnbp8n2b9vbf8q7g62xlj3z1kdjh-cgal-4.12/bin/cgal_create_cmake_script: interpreter directive changed from "/bin/bash" to "/nix/store/r8bx3qf1bpncb14i9gzma4vr089pc3pv-bash-4.4-p19/bin/bash"
/nix/store/cjcjfnbp8n2b9vbf8q7g62xlj3z1kdjh-cgal-4.12/bin/cgal_create_CMakeLists: interpreter directive changed from "/bin/bash" to "/nix/store/r8bx3qf1bpncb14i9gzma4vr089pc3pv-bash-4.4-p19/bin/bash"
/nix/store/cjcjfnbp8n2b9vbf8q7g62xlj3z1kdjh-cgal-4.12/bin/cgal_make_macosx_app: interpreter directive changed from "/bin/sh" to "/nix/store/r8bx3qf1bpncb14i9gzma4vr089pc3pv-bash-4.4-p19/bin/sh"
```
