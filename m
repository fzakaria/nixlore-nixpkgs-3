From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] virglrenderer: fix missing include
Date: Mon, 26 Mar 2018 21:07:14 +0000
Message-ID: <37892.c376311909@nixpkgs.nixlore.dev>
In-Reply-To: <37892@nixpkgs.nixlore.dev>
References: <37892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37892#issuecomment-376311909
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37892&attempt_id=8478eadf-cb47-425f-b08b-d7c822c03a62)

Attempted: virglrenderer, qemu_test

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/ihln27jmvsm5xh0j1ya9pfxg96pyx55j-virglrenderer-0.6.0
shrinking /nix/store/ihln27jmvsm5xh0j1ya9pfxg96pyx55j-virglrenderer-0.6.0/bin/virgl_test_server
shrinking /nix/store/ihln27jmvsm5xh0j1ya9pfxg96pyx55j-virglrenderer-0.6.0/lib/libvirglrenderer.so.0.2.0
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/ihln27jmvsm5xh0j1ya9pfxg96pyx55j-virglrenderer-0.6.0/lib  /nix/store/ihln27jmvsm5xh0j1ya9pfxg96pyx55j-virglrenderer-0.6.0/bin
patching script interpreter paths in /nix/store/ihln27jmvsm5xh0j1ya9pfxg96pyx55j-virglrenderer-0.6.0
checking for references to /tmp/nix-build-virglrenderer-0.6.0.drv-0 in /nix/store/ihln27jmvsm5xh0j1ya9pfxg96pyx55j-virglrenderer-0.6.0...
cannot build derivation ‘/nix/store/d87jfs0rbn0s12vn15b0ipywjanm1d88-qemu-host-cpu-only-for-vm-tests-2.11.1.drv’: 1 dependencies couldn't be built
error: build of ‘/nix/store/d87jfs0rbn0s12vn15b0ipywjanm1d88-qemu-host-cpu-only-for-vm-tests-2.11.1.drv’ failed
```
