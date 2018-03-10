From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xvkbd: 3.8 -> 3.9
Date: Sat, 10 Mar 2018 03:26:48 +0000
Message-ID: <36725.c371998956@nixpkgs.nixlore.dev>
In-Reply-To: <36725@nixpkgs.nixlore.dev>
References: <36725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36725#issuecomment-371998956
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36725&attempt_id=362e2979-9c4f-45e8-9f16-b8fc98746029)

Partial log (click to expand)
```
post-installation fixup
moving /nix/store/35vm2vpqpbqc7lkz4845qdifhdyi89c1-xvkbd-3.9/man to /nix/store/35vm2vpqpbqc7lkz4845qdifhdyi89c1-xvkbd-3.9/share/man
shrinking RPATHs of ELF executables and libraries in /nix/store/35vm2vpqpbqc7lkz4845qdifhdyi89c1-xvkbd-3.9
shrinking /nix/store/35vm2vpqpbqc7lkz4845qdifhdyi89c1-xvkbd-3.9/bin/xvkbd
gzipping man pages under /nix/store/35vm2vpqpbqc7lkz4845qdifhdyi89c1-xvkbd-3.9/share/man/
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/35vm2vpqpbqc7lkz4845qdifhdyi89c1-xvkbd-3.9/bin
patching script interpreter paths in /nix/store/35vm2vpqpbqc7lkz4845qdifhdyi89c1-xvkbd-3.9
checking for references to /build in /nix/store/35vm2vpqpbqc7lkz4845qdifhdyi89c1-xvkbd-3.9...
/nix/store/35vm2vpqpbqc7lkz4845qdifhdyi89c1-xvkbd-3.9
```
