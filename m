From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tsung: Add package tsung version 1.7.0
Date: Sun, 16 Sep 2018 19:46:56 +0000
Message-ID: <46577.c421820948@nixpkgs.nixlore.dev>
In-Reply-To: <46577@nixpkgs.nixlore.dev>
References: <46577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46577#issuecomment-421820948
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46577&attempt_id=389acab4-135c-4245-9e2e-6a4ecd2ca324)

Attempted: tsung

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/ahrx0kh244xxrgysg59j1bkx3ni71l1n-tsung-1.7.0
gzipping man pages under /nix/store/ahrx0kh244xxrgysg59j1bkx3ni71l1n-tsung-1.7.0/share/man/
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/ahrx0kh244xxrgysg59j1bkx3ni71l1n-tsung-1.7.0/lib  /nix/store/ahrx0kh244xxrgysg59j1bkx3ni71l1n-tsung-1.7.0/bin
patching script interpreter paths in /nix/store/ahrx0kh244xxrgysg59j1bkx3ni71l1n-tsung-1.7.0
/nix/store/ahrx0kh244xxrgysg59j1bkx3ni71l1n-tsung-1.7.0/bin/tsung: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/bash"
/nix/store/ahrx0kh244xxrgysg59j1bkx3ni71l1n-tsung-1.7.0/bin/tsung-recorder: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/bash"
checking for references to /build in /nix/store/ahrx0kh244xxrgysg59j1bkx3ni71l1n-tsung-1.7.0...
/nix/store/ahrx0kh244xxrgysg59j1bkx3ni71l1n-tsung-1.7.0
```
