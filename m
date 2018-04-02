From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sbcl: 1.4.4 -> 1.4.6
Date: Mon, 02 Apr 2018 15:48:16 +0000
Message-ID: <38338.c377960347@nixpkgs.nixlore.dev>
In-Reply-To: <38338@nixpkgs.nixlore.dev>
References: <38338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38338#issuecomment-377960347
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38338&attempt_id=6c5d4c13-a3e8-4391-8040-24c6eb6a9368)

Attempted: maxima, lispPackages.iolib

Partial log (click to expand)
```
; compilation finished in 0:00:00.108
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/7b500dz44bzsfxvyad9w0i6fqf120dgr-lisp-iolib-v0.8.3
shrinking /nix/store/7b500dz44bzsfxvyad9w0i6fqf120dgr-lisp-iolib-v0.8.3/lib/common-lisp/iolib/src/os/ffi-types-unix
shrinking /nix/store/7b500dz44bzsfxvyad9w0i6fqf120dgr-lisp-iolib-v0.8.3/lib/common-lisp/iolib/src/sockets/grovel
shrinking /nix/store/7b500dz44bzsfxvyad9w0i6fqf120dgr-lisp-iolib-v0.8.3/lib/common-lisp/iolib/src/syscalls/ffi-types-unix
patching script interpreter paths in /nix/store/7b500dz44bzsfxvyad9w0i6fqf120dgr-lisp-iolib-v0.8.3
/nix/store/7b500dz44bzsfxvyad9w0i6fqf120dgr-lisp-iolib-v0.8.3/lib/common-lisp/iolib/install-repo.bash: interpreter directive changed from "/bin/bash" to "/nix/store/q1g0rl8zfmz7r371fp5p42p4acmv297d-bash-4.4-p19/bin/bash"
/nix/store/7b500dz44bzsfxvyad9w0i6fqf120dgr-lisp-iolib-v0.8.3/bin/iolib-lisp-launcher.sh: interpreter directive changed from " /bin/sh" to "/nix/store/q1g0rl8zfmz7r371fp5p42p4acmv297d-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/7b500dz44bzsfxvyad9w0i6fqf120dgr-lisp-iolib-v0.8.3...
```
