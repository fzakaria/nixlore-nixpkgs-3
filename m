From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] translate-shell: 0.9.6.6 -> 0.9.6.7, fix packaging
Date: Sun, 25 Mar 2018 11:57:24 +0000
Message-ID: <37742.c375964853@nixpkgs.nixlore.dev>
In-Reply-To: <37742@nixpkgs.nixlore.dev>
References: <37742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37742#issuecomment-375964853
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37742&attempt_id=11f0c42e-53e0-4fa8-b3d0-658b988e4d46)

Attempted: translate-shell

Partial log (click to expand)
```
[OK] translate-shell installed.
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/ppb1n2vb0gi1a100r0726w9h36a6cwh2-translate-shell-0.9.6.7
gzipping man pages under /nix/store/ppb1n2vb0gi1a100r0726w9h36a6cwh2-translate-shell-0.9.6.7/share/man/
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/ppb1n2vb0gi1a100r0726w9h36a6cwh2-translate-shell-0.9.6.7/bin
patching script interpreter paths in /nix/store/ppb1n2vb0gi1a100r0726w9h36a6cwh2-translate-shell-0.9.6.7
/nix/store/ppb1n2vb0gi1a100r0726w9h36a6cwh2-translate-shell-0.9.6.7/bin/.trans-wrapped: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/3gg2p6n4kv2f0lsxd41f5iz1ivkbzyzr-bash-4.4-p19/bin/bash"
checking for references to /build in /nix/store/ppb1n2vb0gi1a100r0726w9h36a6cwh2-translate-shell-0.9.6.7...
/nix/store/ppb1n2vb0gi1a100r0726w9h36a6cwh2-translate-shell-0.9.6.7
```
