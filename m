From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sbcl: 1.4.7 -> 1.4.10
Date: Fri, 07 Sep 2018 16:27:46 +0000
Message-ID: <46319.c419493766@nixpkgs.nixlore.dev>
In-Reply-To: <46319@nixpkgs.nixlore.dev>
References: <46319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46319#issuecomment-419493766
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46319&attempt_id=7bb8bedd-4d4e-42ff-8ee6-20195c994304)

Attempted: lispPackages.iolib

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/7y84xb3q7a6rraf7bfk6w5i40dxbrgld-lisp-iolib-v0.8.3
shrinking /nix/store/7y84xb3q7a6rraf7bfk6w5i40dxbrgld-lisp-iolib-v0.8.3/lib/common-lisp/iolib/src/syscalls/ffi-types-unix
shrinking /nix/store/7y84xb3q7a6rraf7bfk6w5i40dxbrgld-lisp-iolib-v0.8.3/lib/common-lisp/iolib/src/os/ffi-types-unix
shrinking /nix/store/7y84xb3q7a6rraf7bfk6w5i40dxbrgld-lisp-iolib-v0.8.3/lib/common-lisp/iolib/src/sockets/grovel
patching script interpreter paths in /nix/store/7y84xb3q7a6rraf7bfk6w5i40dxbrgld-lisp-iolib-v0.8.3
/nix/store/7y84xb3q7a6rraf7bfk6w5i40dxbrgld-lisp-iolib-v0.8.3/bin/iolib-lisp-launcher.sh: interpreter directive changed from " /bin/sh" to "/nix/store/fqm2x6kiay1q4vg7pqp4wp17bdijlyc3-bash-4.4-p23/bin/sh"
/nix/store/7y84xb3q7a6rraf7bfk6w5i40dxbrgld-lisp-iolib-v0.8.3/lib/common-lisp/iolib/install-repo.bash: interpreter directive changed from "/bin/bash" to "/nix/store/fqm2x6kiay1q4vg7pqp4wp17bdijlyc3-bash-4.4-p23/bin/bash"
checking for references to /build in /nix/store/7y84xb3q7a6rraf7bfk6w5i40dxbrgld-lisp-iolib-v0.8.3...
/nix/store/7y84xb3q7a6rraf7bfk6w5i40dxbrgld-lisp-iolib-v0.8.3
```
