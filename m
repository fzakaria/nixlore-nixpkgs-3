From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] asdf: 3.3.1 -> 3.3.2
Date: Mon, 07 May 2018 12:29:42 +0000
Message-ID: <40117.c387049398@nixpkgs.nixlore.dev>
In-Reply-To: <40117@nixpkgs.nixlore.dev>
References: <40117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40117#issuecomment-387049398
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40117&attempt_id=15df9c2a-b355-4b4e-9efa-2865d3667d6e)

Attempted: lispPackages.iolib

Partial log (click to expand)
```
; compilation finished in 0:00:00.106
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/ar5fbmiykslly2bc26k44asm2i0l8cg8-lisp-iolib-v0.8.3
shrinking /nix/store/ar5fbmiykslly2bc26k44asm2i0l8cg8-lisp-iolib-v0.8.3/lib/common-lisp/iolib/src/os/ffi-types-unix
shrinking /nix/store/ar5fbmiykslly2bc26k44asm2i0l8cg8-lisp-iolib-v0.8.3/lib/common-lisp/iolib/src/sockets/grovel
shrinking /nix/store/ar5fbmiykslly2bc26k44asm2i0l8cg8-lisp-iolib-v0.8.3/lib/common-lisp/iolib/src/syscalls/ffi-types-unix
patching script interpreter paths in /nix/store/ar5fbmiykslly2bc26k44asm2i0l8cg8-lisp-iolib-v0.8.3
/nix/store/ar5fbmiykslly2bc26k44asm2i0l8cg8-lisp-iolib-v0.8.3/bin/iolib-lisp-launcher.sh: interpreter directive changed from " /bin/sh" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/sh"
/nix/store/ar5fbmiykslly2bc26k44asm2i0l8cg8-lisp-iolib-v0.8.3/lib/common-lisp/iolib/install-repo.bash: interpreter directive changed from "/bin/bash" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/bash"
checking for references to /build in /nix/store/ar5fbmiykslly2bc26k44asm2i0l8cg8-lisp-iolib-v0.8.3...
```
