From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] [wip] codesigning on Darwin
Date: Mon, 09 Apr 2018 00:08:46 +0000
Message-ID: <38624.c379594001@nixpkgs.nixlore.dev>
In-Reply-To: <38624@nixpkgs.nixlore.dev>
References: <38624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38624#issuecomment-379594001
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38624&attempt_id=a1f910aa-90e0-4c5d-ba6c-b8d9ca626a1a)

Attempted: pbzx, xcbuild

The following builds were skipped because they don't evaluate on aarch64-linux: antlr

Partial log (click to expand)
```
building '/nix/store/r2wqaif8xr61hqqgg22lli2dv395w7md-xcbuild-wrapper-0.1.2-pre.drv'...
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/wbwrwbwilp98wcpz8cnmh2s9fakdwc0i-xcbuild-wrapper-0.1.2-pre
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/wbwrwbwilp98wcpz8cnmh2s9fakdwc0i-xcbuild-wrapper-0.1.2-pre/bin
patching script interpreter paths in /nix/store/wbwrwbwilp98wcpz8cnmh2s9fakdwc0i-xcbuild-wrapper-0.1.2-pre
checking for references to /build in /nix/store/wbwrwbwilp98wcpz8cnmh2s9fakdwc0i-xcbuild-wrapper-0.1.2-pre...
/nix/store/apdz1inay8js5lir4n0iwypvvvxq6nhp-pbzx-1.0.2
/nix/store/wbwrwbwilp98wcpz8cnmh2s9fakdwc0i-xcbuild-wrapper-0.1.2-pre
```
