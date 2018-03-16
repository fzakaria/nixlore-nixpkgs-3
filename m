From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cgal: 4.11 -> 4.11.1
Date: Fri, 16 Mar 2018 13:01:28 +0000
Message-ID: <37169.c373706256@nixpkgs.nixlore.dev>
In-Reply-To: <37169@nixpkgs.nixlore.dev>
References: <37169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37169#issuecomment-373706256
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37169&attempt_id=0e43de66-449c-4314-973d-34148e6ae0bf)

Attempted: cgal

Partial log (click to expand)
```
shrinking /nix/store/prp059sdh2cfi1n6m1y43w7hf33ixs7x-cgal-4.11.1/lib/libCGAL.so.13.0.1
shrinking /nix/store/prp059sdh2cfi1n6m1y43w7hf33ixs7x-cgal-4.11.1/lib/libCGAL_Core.so.13.0.1
gzipping man pages under /nix/store/prp059sdh2cfi1n6m1y43w7hf33ixs7x-cgal-4.11.1/share/man/
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/prp059sdh2cfi1n6m1y43w7hf33ixs7x-cgal-4.11.1/lib  /nix/store/prp059sdh2cfi1n6m1y43w7hf33ixs7x-cgal-4.11.1/bin
patching script interpreter paths in /nix/store/prp059sdh2cfi1n6m1y43w7hf33ixs7x-cgal-4.11.1
/nix/store/prp059sdh2cfi1n6m1y43w7hf33ixs7x-cgal-4.11.1/bin/cgal_create_CMakeLists: interpreter directive changed from "/bin/bash" to "/nix/store/q1g0rl8zfmz7r371fp5p42p4acmv297d-bash-4.4-p19/bin/bash"
/nix/store/prp059sdh2cfi1n6m1y43w7hf33ixs7x-cgal-4.11.1/bin/cgal_make_macosx_app: interpreter directive changed from "/bin/sh" to "/nix/store/q1g0rl8zfmz7r371fp5p42p4acmv297d-bash-4.4-p19/bin/sh"
/nix/store/prp059sdh2cfi1n6m1y43w7hf33ixs7x-cgal-4.11.1/bin/cgal_create_cmake_script: interpreter directive changed from "/bin/bash" to "/nix/store/q1g0rl8zfmz7r371fp5p42p4acmv297d-bash-4.4-p19/bin/bash"
checking for references to /build in /nix/store/prp059sdh2cfi1n6m1y43w7hf33ixs7x-cgal-4.11.1...
```
