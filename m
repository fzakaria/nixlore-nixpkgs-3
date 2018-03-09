From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sbcl: 1.4.4 -> 1.4.5
Date: Fri, 09 Mar 2018 19:28:04 +0000
Message-ID: <36682.c371920811@nixpkgs.nixlore.dev>
In-Reply-To: <36682@nixpkgs.nixlore.dev>
References: <36682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36682#issuecomment-371920811
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36682&attempt_id=ec994083-f426-4952-9dab-91c84f11f322)

Partial log (click to expand)
```
; compilation finished in 0:00:00.414
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/mlg8ssns2av57xrd0bqy6zb1fwai7vn1-lisp-iolib-v0.8.3
shrinking /nix/store/mlg8ssns2av57xrd0bqy6zb1fwai7vn1-lisp-iolib-v0.8.3/lib/common-lisp/iolib/src/sockets/grovel
shrinking /nix/store/mlg8ssns2av57xrd0bqy6zb1fwai7vn1-lisp-iolib-v0.8.3/lib/common-lisp/iolib/src/syscalls/ffi-types-unix
shrinking /nix/store/mlg8ssns2av57xrd0bqy6zb1fwai7vn1-lisp-iolib-v0.8.3/lib/common-lisp/iolib/src/os/ffi-types-unix
patching script interpreter paths in /nix/store/mlg8ssns2av57xrd0bqy6zb1fwai7vn1-lisp-iolib-v0.8.3
/nix/store/mlg8ssns2av57xrd0bqy6zb1fwai7vn1-lisp-iolib-v0.8.3/bin/iolib-lisp-launcher.sh: interpreter directive changed from " /bin/sh" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/sh"
/nix/store/mlg8ssns2av57xrd0bqy6zb1fwai7vn1-lisp-iolib-v0.8.3/lib/common-lisp/iolib/install-repo.bash: interpreter directive changed from "/bin/bash" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/bash"
checking for references to /tmp/nix-build-lisp-iolib-v0.8.3.drv-0 in /nix/store/mlg8ssns2av57xrd0bqy6zb1fwai7vn1-lisp-iolib-v0.8.3...
```
