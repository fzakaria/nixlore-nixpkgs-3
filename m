From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] browserpass: 2.0.17 -> 2.0.18
Date: Sat, 31 Mar 2018 15:55:37 +0000
Message-ID: <38180.c377702792@nixpkgs.nixlore.dev>
In-Reply-To: <38180@nixpkgs.nixlore.dev>
References: <38180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38180#issuecomment-377702792
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38180&attempt_id=4fea0aaf-4958-4753-8d90-11ac3e3bd943)

Attempted: browserpass

Partial log (click to expand)
```
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/78afklrmzj6fxr275b1m4glaabs8qirh-browserpass-2.0.18-bin/lib  /nix/store/78afklrmzj6fxr275b1m4glaabs8qirh-browserpass-2.0.18-bin/bin
patching script interpreter paths in /nix/store/78afklrmzj6fxr275b1m4glaabs8qirh-browserpass-2.0.18-bin
checking for references to /build in /nix/store/78afklrmzj6fxr275b1m4glaabs8qirh-browserpass-2.0.18-bin...
shrinking RPATHs of ELF executables and libraries in /nix/store/l0bp29n1zfkmr0ryj0ml6d3akfaf10mw-browserpass-2.0.18
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
patching script interpreter paths in /nix/store/l0bp29n1zfkmr0ryj0ml6d3akfaf10mw-browserpass-2.0.18
/nix/store/l0bp29n1zfkmr0ryj0ml6d3akfaf10mw-browserpass-2.0.18/share/go/src/github.com/dannyvankooten/browserpass/install.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/3gg2p6n4kv2f0lsxd41f5iz1ivkbzyzr-bash-4.4-p19/bin/bash"
checking for references to /build in /nix/store/l0bp29n1zfkmr0ryj0ml6d3akfaf10mw-browserpass-2.0.18...
/nix/store/78afklrmzj6fxr275b1m4glaabs8qirh-browserpass-2.0.18-bin
```
