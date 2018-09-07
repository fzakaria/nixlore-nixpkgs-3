From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sbcl: 1.4.7 -> 1.4.10
Date: Fri, 07 Sep 2018 16:17:49 +0000
Message-ID: <46319.c419490915@nixpkgs.nixlore.dev>
In-Reply-To: <46319@nixpkgs.nixlore.dev>
References: <46319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46319#issuecomment-419490915
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46319&attempt_id=99fc3bc9-ec94-4852-a9bb-1a30a8e0def7)

Attempted: lispPackages.iolib

Partial log (click to expand)
```
; compilation finished in 0:00:00.114
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/2r02vy0qfv586fz9is1rpabvg3jn7yh9-lisp-iolib-v0.8.3
shrinking /nix/store/2r02vy0qfv586fz9is1rpabvg3jn7yh9-lisp-iolib-v0.8.3/lib/common-lisp/iolib/src/sockets/grovel
shrinking /nix/store/2r02vy0qfv586fz9is1rpabvg3jn7yh9-lisp-iolib-v0.8.3/lib/common-lisp/iolib/src/os/ffi-types-unix
shrinking /nix/store/2r02vy0qfv586fz9is1rpabvg3jn7yh9-lisp-iolib-v0.8.3/lib/common-lisp/iolib/src/syscalls/ffi-types-unix
patching script interpreter paths in /nix/store/2r02vy0qfv586fz9is1rpabvg3jn7yh9-lisp-iolib-v0.8.3
/nix/store/2r02vy0qfv586fz9is1rpabvg3jn7yh9-lisp-iolib-v0.8.3/lib/common-lisp/iolib/install-repo.bash: interpreter directive changed from "/bin/bash" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/bash"
/nix/store/2r02vy0qfv586fz9is1rpabvg3jn7yh9-lisp-iolib-v0.8.3/bin/iolib-lisp-launcher.sh: interpreter directive changed from " /bin/sh" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/2r02vy0qfv586fz9is1rpabvg3jn7yh9-lisp-iolib-v0.8.3...
```
