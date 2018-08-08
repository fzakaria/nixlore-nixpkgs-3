From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] setbfree: 0.8.5 -> 0.8.7
Date: Wed, 08 Aug 2018 09:14:57 +0000
Message-ID: <44691.c411341432@nixpkgs.nixlore.dev>
In-Reply-To: <44691@nixpkgs.nixlore.dev>
References: <44691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44691#issuecomment-411341432
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44691&attempt_id=9484952c-1ffd-4495-a472-211620dd4451)

Attempted: setbfree

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/43i1qzbr4yrx4bfb26g17nq49bgd702x-setbfree-0.8.7
shrinking /nix/store/43i1qzbr4yrx4bfb26g17nq49bgd702x-setbfree-0.8.7/lib/lv2/b_whirl/b_whirl.so
shrinking /nix/store/43i1qzbr4yrx4bfb26g17nq49bgd702x-setbfree-0.8.7/lib/lv2/b_synth/b_synth.so
shrinking /nix/store/43i1qzbr4yrx4bfb26g17nq49bgd702x-setbfree-0.8.7/bin/setBfree
strip is /nix/store/1hi76hr87bd1y1q1qjk0lv8nmcjip1c8-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/43i1qzbr4yrx4bfb26g17nq49bgd702x-setbfree-0.8.7/lib  /nix/store/43i1qzbr4yrx4bfb26g17nq49bgd702x-setbfree-0.8.7/bin
patching script interpreter paths in /nix/store/43i1qzbr4yrx4bfb26g17nq49bgd702x-setbfree-0.8.7
checking for references to /build in /nix/store/43i1qzbr4yrx4bfb26g17nq49bgd702x-setbfree-0.8.7...
/nix/store/43i1qzbr4yrx4bfb26g17nq49bgd702x-setbfree-0.8.7
```
