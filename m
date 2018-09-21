From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cgal: 4.12 -> 4.12.1
Date: Fri, 21 Sep 2018 00:58:28 +0000
Message-ID: <47088.c423380336@nixpkgs.nixlore.dev>
In-Reply-To: <47088@nixpkgs.nixlore.dev>
References: <47088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47088#issuecomment-423380336
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47088&attempt_id=1bb04801-5fec-4a37-9fe2-aaa7f8f74ab4)

Attempted: cgal

Partial log (click to expand)
```
shrinking /nix/store/w1bjc4cg96l8iy8prh084j1f8ci5dn5f-cgal-4.12.1/lib/libCGAL.so.13.0.2
shrinking /nix/store/w1bjc4cg96l8iy8prh084j1f8ci5dn5f-cgal-4.12.1/lib/libCGAL_ImageIO.so.13.0.2
gzipping man pages under /nix/store/w1bjc4cg96l8iy8prh084j1f8ci5dn5f-cgal-4.12.1/share/man/
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/w1bjc4cg96l8iy8prh084j1f8ci5dn5f-cgal-4.12.1/lib  /nix/store/w1bjc4cg96l8iy8prh084j1f8ci5dn5f-cgal-4.12.1/bin
patching script interpreter paths in /nix/store/w1bjc4cg96l8iy8prh084j1f8ci5dn5f-cgal-4.12.1
/nix/store/w1bjc4cg96l8iy8prh084j1f8ci5dn5f-cgal-4.12.1/bin/cgal_create_cmake_script: interpreter directive changed from "/bin/bash" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/bash"
/nix/store/w1bjc4cg96l8iy8prh084j1f8ci5dn5f-cgal-4.12.1/bin/cgal_make_macosx_app: interpreter directive changed from "/bin/sh" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/sh"
/nix/store/w1bjc4cg96l8iy8prh084j1f8ci5dn5f-cgal-4.12.1/bin/cgal_create_CMakeLists: interpreter directive changed from "/bin/bash" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/bash"
checking for references to /build in /nix/store/w1bjc4cg96l8iy8prh084j1f8ci5dn5f-cgal-4.12.1...
```
