From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] parity: 1.10.7 -> 1.10.8
Date: Fri, 29 Jun 2018 10:42:47 +0000
Message-ID: <42760.c401318574@nixpkgs.nixlore.dev>
In-Reply-To: <42760@nixpkgs.nixlore.dev>
References: <42760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42760#issuecomment-401318574
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42760&attempt_id=e843e26c-0f2a-417f-8b1c-23673ebf4cf2)

Attempted: parity

Partial log (click to expand)
```
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/z3l2nca0v4l1dbyn69vnfnlzybmi0vad-parity-1.10.8
shrinking /nix/store/z3l2nca0v4l1dbyn69vnfnlzybmi0vad-parity-1.10.8/bin/librlp_derive.so
shrinking /nix/store/z3l2nca0v4l1dbyn69vnfnlzybmi0vad-parity-1.10.8/bin/parity
strip is /nix/store/0pjsgkxz0rp5baycq5sp2s72lrr5q9sg-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/z3l2nca0v4l1dbyn69vnfnlzybmi0vad-parity-1.10.8/bin
patching script interpreter paths in /nix/store/z3l2nca0v4l1dbyn69vnfnlzybmi0vad-parity-1.10.8
checking for references to /build in /nix/store/z3l2nca0v4l1dbyn69vnfnlzybmi0vad-parity-1.10.8...
/nix/store/z3l2nca0v4l1dbyn69vnfnlzybmi0vad-parity-1.10.8
```
