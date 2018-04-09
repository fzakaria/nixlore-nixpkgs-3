From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] [wip] codesigning on Darwin
Date: Mon, 09 Apr 2018 04:06:47 +0000
Message-ID: <38624.c379624571@nixpkgs.nixlore.dev>
In-Reply-To: <38624@nixpkgs.nixlore.dev>
References: <38624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38624#issuecomment-379624571
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38624&attempt_id=ca77f7d9-629d-4c9a-8cc2-5beda72ac0dd)

Attempted: gdb, lldb, pbzx, xcbuild

The following builds were skipped because they don't evaluate on aarch64-linux: antlr

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/w38vaa3rhn0ikq5g2s1dvr7cxp3c09ci-xcbuild-wrapper-0.1.2-pre
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/w38vaa3rhn0ikq5g2s1dvr7cxp3c09ci-xcbuild-wrapper-0.1.2-pre/bin
patching script interpreter paths in /nix/store/w38vaa3rhn0ikq5g2s1dvr7cxp3c09ci-xcbuild-wrapper-0.1.2-pre
checking for references to /build in /nix/store/w38vaa3rhn0ikq5g2s1dvr7cxp3c09ci-xcbuild-wrapper-0.1.2-pre...
/nix/store/9wp8kivp1yp8x9gkzx7r4mry9gksn0ak-gdb-8.1
/nix/store/pi9bxcsx5m2jfgn2q2m6zkvijw7dfsb6-lldb-5.0.1
/nix/store/apdz1inay8js5lir4n0iwypvvvxq6nhp-pbzx-1.0.2
/nix/store/w38vaa3rhn0ikq5g2s1dvr7cxp3c09ci-xcbuild-wrapper-0.1.2-pre
```
