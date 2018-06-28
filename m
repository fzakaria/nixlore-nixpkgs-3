From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lit: 0.5.1 -> 0.6.0
Date: Thu, 28 Jun 2018 13:21:16 +0000
Message-ID: <42727.c401032254@nixpkgs.nixlore.dev>
In-Reply-To: <42727@nixpkgs.nixlore.dev>
References: <42727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42727#issuecomment-401032254
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42727&attempt_id=27b71982-42e9-481f-b011-c46186b2c639)

Attempted: lit

Partial log (click to expand)
```
Successfully installed lit-0.6.0
/build/lit-0.6.0
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/hhri2vxydp5qnnd97s0996snvwmphdqc-lit-0.6.0
strip is /nix/store/0pjsgkxz0rp5baycq5sp2s72lrr5q9sg-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/hhri2vxydp5qnnd97s0996snvwmphdqc-lit-0.6.0/lib  /nix/store/hhri2vxydp5qnnd97s0996snvwmphdqc-lit-0.6.0/bin
patching script interpreter paths in /nix/store/hhri2vxydp5qnnd97s0996snvwmphdqc-lit-0.6.0
checking for references to /build in /nix/store/hhri2vxydp5qnnd97s0996snvwmphdqc-lit-0.6.0...
wrapping `/nix/store/hhri2vxydp5qnnd97s0996snvwmphdqc-lit-0.6.0/bin/lit'...
/nix/store/hhri2vxydp5qnnd97s0996snvwmphdqc-lit-0.6.0
```
