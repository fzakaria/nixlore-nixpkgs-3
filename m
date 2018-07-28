From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] grv: 0.1.2 -> 0.2.0
Date: Sat, 28 Jul 2018 08:47:54 +0000
Message-ID: <44137.c408593105@nixpkgs.nixlore.dev>
In-Reply-To: <44137@nixpkgs.nixlore.dev>
References: <44137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44137#issuecomment-408593105
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44137&attempt_id=9665ced1-c669-4ebf-8ab0-00444feb78f7)

Attempted: julia_05, gitAndTools.grv, blsd, expect, julia, time

The following builds were skipped because they don't evaluate on x86_64-linux: (I, to, out...)

Partial log (click to expand)
```
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/w6xblzhl2xj224hh5g8ank5z7jqnrxhy-grv-0.2.0-bin
shrinking /nix/store/w6xblzhl2xj224hh5g8ank5z7jqnrxhy-grv-0.2.0-bin/bin/grv
strip is /nix/store/a3nk8z2i7m7wa3jdckgv710n7j3yx4b5-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/w6xblzhl2xj224hh5g8ank5z7jqnrxhy-grv-0.2.0-bin/bin
patching script interpreter paths in /nix/store/w6xblzhl2xj224hh5g8ank5z7jqnrxhy-grv-0.2.0-bin
checking for references to /build in /nix/store/w6xblzhl2xj224hh5g8ank5z7jqnrxhy-grv-0.2.0-bin...
strip is /nix/store/a3nk8z2i7m7wa3jdckgv710n7j3yx4b5-binutils-2.30/bin/strip
error: build of '/nix/store/hg28sfm1hwfdnqzhgk2xpkpjfgl85x86-julia-0.5.2.drv' failed
```
