From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hdaps-gl: init at 0.0.5
Date: Mon, 03 Sep 2018 22:24:51 +0000
Message-ID: <45986.c418199903@nixpkgs.nixlore.dev>
In-Reply-To: <45986@nixpkgs.nixlore.dev>
References: <45986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45986#issuecomment-418199903
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45986&attempt_id=f14875ad-95a8-4514-9fc6-f707a887444c)

Attempted: hdaps-gl

Partial log (click to expand)
```
gcc -O2 -W -Wall -Wshadow -Waggregate-return -Wbad-function-cast -Wpointer-arith -Wmissing-prototypes -Wmissing-declarations -Wcast-align -Wdisabled-optimization -Wstrict-prototypes -Wcast-qual -Wwrite-strings -Wredundant-decls -L/usr/X11R6/lib -lglut -lGL -lGLU -lm -o hdaps-gl hdaps-gl.c
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/y6axzz14sg79ghsrl50gb1q577d8fp51-hdaps-gl-0.0.5
shrinking /nix/store/y6axzz14sg79ghsrl50gb1q577d8fp51-hdaps-gl-0.0.5/bin/hdaps-gl
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/y6axzz14sg79ghsrl50gb1q577d8fp51-hdaps-gl-0.0.5/bin
patching script interpreter paths in /nix/store/y6axzz14sg79ghsrl50gb1q577d8fp51-hdaps-gl-0.0.5
checking for references to /build in /nix/store/y6axzz14sg79ghsrl50gb1q577d8fp51-hdaps-gl-0.0.5...
/nix/store/y6axzz14sg79ghsrl50gb1q577d8fp51-hdaps-gl-0.0.5
```
