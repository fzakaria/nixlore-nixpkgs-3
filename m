From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hdaps-gl: init at 0.0.5
Date: Mon, 03 Sep 2018 22:25:08 +0000
Message-ID: <45986.c418199930@nixpkgs.nixlore.dev>
In-Reply-To: <45986@nixpkgs.nixlore.dev>
References: <45986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45986#issuecomment-418199930
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45986&attempt_id=3d1f35a1-1078-478e-9d19-c06741bc7062)

Attempted: hdaps-gl

Partial log (click to expand)
```
gcc -O2 -W -Wall -Wshadow -Waggregate-return -Wbad-function-cast -Wpointer-arith -Wmissing-prototypes -Wmissing-declarations -Wcast-align -Wdisabled-optimization -Wstrict-prototypes -Wcast-qual -Wwrite-strings -Wredundant-decls -L/usr/X11R6/lib -lglut -lGL -lGLU -lm -o hdaps-gl hdaps-gl.c
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/zgrz85r9spxn4i5rh9vmnp522mfzfmpv-hdaps-gl-0.0.5
shrinking /nix/store/zgrz85r9spxn4i5rh9vmnp522mfzfmpv-hdaps-gl-0.0.5/bin/hdaps-gl
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/zgrz85r9spxn4i5rh9vmnp522mfzfmpv-hdaps-gl-0.0.5/bin
patching script interpreter paths in /nix/store/zgrz85r9spxn4i5rh9vmnp522mfzfmpv-hdaps-gl-0.0.5
checking for references to /build in /nix/store/zgrz85r9spxn4i5rh9vmnp522mfzfmpv-hdaps-gl-0.0.5...
/nix/store/zgrz85r9spxn4i5rh9vmnp522mfzfmpv-hdaps-gl-0.0.5
```
