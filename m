From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] testssl: 2.9.5-3 -> 2.9.5-4
Date: Mon, 09 Apr 2018 18:12:26 +0000
Message-ID: <38654.c379843866@nixpkgs.nixlore.dev>
In-Reply-To: <38654@nixpkgs.nixlore.dev>
References: <38654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38654#issuecomment-379843866
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38654&attempt_id=19b04ba7-f9b4-4b1d-baf3-018b9346959c)

Attempted: testssl

Partial log (click to expand)
```
no Makefile, doing nothing
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/7vlf91gxizsmf3yhgxswp0g3ln3kinc9-testssl.sh-2.9.5-4
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/7vlf91gxizsmf3yhgxswp0g3ln3kinc9-testssl.sh-2.9.5-4/bin
patching script interpreter paths in /nix/store/7vlf91gxizsmf3yhgxswp0g3ln3kinc9-testssl.sh-2.9.5-4
/nix/store/7vlf91gxizsmf3yhgxswp0g3ln3kinc9-testssl.sh-2.9.5-4/bin/testssl.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/3gg2p6n4kv2f0lsxd41f5iz1ivkbzyzr-bash-4.4-p19/bin/bash"
checking for references to /build in /nix/store/7vlf91gxizsmf3yhgxswp0g3ln3kinc9-testssl.sh-2.9.5-4...
/nix/store/7vlf91gxizsmf3yhgxswp0g3ln3kinc9-testssl.sh-2.9.5-4
```
