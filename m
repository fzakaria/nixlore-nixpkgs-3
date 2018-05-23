From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gmsh: gfortran -> nativeBuildInputs (fix #40976)
Date: Wed, 23 May 2018 11:47:02 +0000
Message-ID: <40984.c391317878@nixpkgs.nixlore.dev>
In-Reply-To: <40984@nixpkgs.nixlore.dev>
References: <40984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40984#issuecomment-391317878
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40984&attempt_id=bc395869-4d92-4962-8042-edd66d33bc1c)

Attempted: gmsh

Partial log (click to expand)
```
shrinking /nix/store/6pajjamimpg102p4qq2ygk5sy4xjhxw0-fltk-1.3.4/lib/libfltk.so.1.3
shrinking /nix/store/6pajjamimpg102p4qq2ygk5sy4xjhxw0-fltk-1.3.4/bin/fluid
gzipping man pages under /nix/store/6pajjamimpg102p4qq2ygk5sy4xjhxw0-fltk-1.3.4/share/man/
strip is /nix/store/jk6j4lh9v5mvjdbdc35sj0zffhhf6s56-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/6pajjamimpg102p4qq2ygk5sy4xjhxw0-fltk-1.3.4/lib  /nix/store/6pajjamimpg102p4qq2ygk5sy4xjhxw0-fltk-1.3.4/bin
patching script interpreter paths in /nix/store/6pajjamimpg102p4qq2ygk5sy4xjhxw0-fltk-1.3.4
/nix/store/6pajjamimpg102p4qq2ygk5sy4xjhxw0-fltk-1.3.4/bin/fltk-config: interpreter directive changed from "/bin/sh" to "/nix/store/l4w7xwjy2nmk31fl5kgyy7gg8z7l9n8z-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/6pajjamimpg102p4qq2ygk5sy4xjhxw0-fltk-1.3.4...
cannot build derivation '/nix/store/0cz8x7qsr9fk13q9x76jj5dsh43cajag-gmsh-3.0.6.drv': 1 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/0cz8x7qsr9fk13q9x76jj5dsh43cajag-gmsh-3.0.6.drv' failed
```
