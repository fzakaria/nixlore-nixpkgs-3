From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mopidy-iris: 3.17.1 -> 3.17.5
Date: Mon, 30 Apr 2018 21:29:39 +0000
Message-ID: <39755.c385534659@nixpkgs.nixlore.dev>
In-Reply-To: <39755@nixpkgs.nixlore.dev>
References: <39755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39755#issuecomment-385534659
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39755&attempt_id=0e96c419-83a2-4d74-8bf1-1f2df97f1050)

Attempted: mopidy-iris

Partial log (click to expand)
```
/build/Mopidy-Iris-3.17.5
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/gqvff9j5x8lkwnrd17yrmaah31bz6fnx-Mopidy-Iris-3.17.5
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/gqvff9j5x8lkwnrd17yrmaah31bz6fnx-Mopidy-Iris-3.17.5/lib
patching script interpreter paths in /nix/store/gqvff9j5x8lkwnrd17yrmaah31bz6fnx-Mopidy-Iris-3.17.5
/nix/store/gqvff9j5x8lkwnrd17yrmaah31bz6fnx-Mopidy-Iris-3.17.5/lib/python2.7/site-packages/mopidy_iris/system.sh: interpreter directive changed from "/bin/bash" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/bash"
checking for references to /build in /nix/store/gqvff9j5x8lkwnrd17yrmaah31bz6fnx-Mopidy-Iris-3.17.5...
/nix/store/gqvff9j5x8lkwnrd17yrmaah31bz6fnx-Mopidy-Iris-3.17.5
```
