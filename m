From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] virglrenderer: fix missing include
Date: Mon, 26 Mar 2018 20:54:49 +0000
Message-ID: <37892.c376308404@nixpkgs.nixlore.dev>
In-Reply-To: <37892@nixpkgs.nixlore.dev>
References: <37892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37892#issuecomment-376308404
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37892&attempt_id=460a9f08-f41a-4307-8c8a-dd5e1a7ab553)

Attempted: virglrenderer, qemu_test

Partial log (click to expand)
```
patching script interpreter paths in /nix/store/ars74v66dqqbmihfssg8f1i7qzb8dlkh-SDL2-2.0.8
checking for references to /build in /nix/store/ars74v66dqqbmihfssg8f1i7qzb8dlkh-SDL2-2.0.8...
shrinking RPATHs of ELF executables and libraries in /nix/store/px60rsj02ra1z1y3f46ggvcj3biw31q0-SDL2-2.0.8-dev
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/px60rsj02ra1z1y3f46ggvcj3biw31q0-SDL2-2.0.8-dev/lib  /nix/store/px60rsj02ra1z1y3f46ggvcj3biw31q0-SDL2-2.0.8-dev/bin
patching script interpreter paths in /nix/store/px60rsj02ra1z1y3f46ggvcj3biw31q0-SDL2-2.0.8-dev
/nix/store/px60rsj02ra1z1y3f46ggvcj3biw31q0-SDL2-2.0.8-dev/bin/sdl2-config: interpreter directive changed from "/bin/sh" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/px60rsj02ra1z1y3f46ggvcj3biw31q0-SDL2-2.0.8-dev...
cannot build derivation '/nix/store/g02fcf0d7ni3nvyb41qaic99i65w44fg-qemu-host-cpu-only-for-vm-tests-2.11.1.drv': 1 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/g02fcf0d7ni3nvyb41qaic99i65w44fg-qemu-host-cpu-only-for-vm-tests-2.11.1.drv' failed
```
