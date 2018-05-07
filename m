From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] asdf: 3.3.1 -> 3.3.2
Date: Mon, 07 May 2018 12:34:26 +0000
Message-ID: <40117.c387050487@nixpkgs.nixlore.dev>
In-Reply-To: <40117@nixpkgs.nixlore.dev>
References: <40117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40117#issuecomment-387050487
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40117&attempt_id=0a7c7190-e5bc-40cc-9688-952761376336)

Attempted: lispPackages.iolib

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/n60vczx98whvf6m4cavh9abj42v4xf7a-lisp-iolib-v0.8.3
shrinking /nix/store/n60vczx98whvf6m4cavh9abj42v4xf7a-lisp-iolib-v0.8.3/lib/common-lisp/iolib/src/syscalls/ffi-types-unix
shrinking /nix/store/n60vczx98whvf6m4cavh9abj42v4xf7a-lisp-iolib-v0.8.3/lib/common-lisp/iolib/src/sockets/grovel
shrinking /nix/store/n60vczx98whvf6m4cavh9abj42v4xf7a-lisp-iolib-v0.8.3/lib/common-lisp/iolib/src/os/ffi-types-unix
patching script interpreter paths in /nix/store/n60vczx98whvf6m4cavh9abj42v4xf7a-lisp-iolib-v0.8.3
/nix/store/n60vczx98whvf6m4cavh9abj42v4xf7a-lisp-iolib-v0.8.3/bin/iolib-lisp-launcher.sh: interpreter directive changed from " /bin/sh" to "/nix/store/a4qslf0yfs44mhnbagarn232sjnckhy0-bash-4.4-p19/bin/sh"
/nix/store/n60vczx98whvf6m4cavh9abj42v4xf7a-lisp-iolib-v0.8.3/lib/common-lisp/iolib/install-repo.bash: interpreter directive changed from "/bin/bash" to "/nix/store/a4qslf0yfs44mhnbagarn232sjnckhy0-bash-4.4-p19/bin/bash"
checking for references to /build in /nix/store/n60vczx98whvf6m4cavh9abj42v4xf7a-lisp-iolib-v0.8.3...
/nix/store/n60vczx98whvf6m4cavh9abj42v4xf7a-lisp-iolib-v0.8.3
```
