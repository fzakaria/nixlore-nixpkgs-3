From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flacon: 2.1.1 -> 4.0.0
Date: Mon, 26 Feb 2018 07:12:38 +0000
Message-ID: <35645.c368409950@nixpkgs.nixlore.dev>
In-Reply-To: <35645@nixpkgs.nixlore.dev>
References: <35645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35645#issuecomment-368409950
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35645&attempt_id=725c7410-6e68-4270-a818-d5563fdb273b)

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/b5yd1bwrr46rl1z63myrqmcnydyncy1i-flacon-4.0.0
shrinking /nix/store/b5yd1bwrr46rl1z63myrqmcnydyncy1i-flacon-4.0.0/bin/.flacon-wrapped
gzipping man pages under /nix/store/b5yd1bwrr46rl1z63myrqmcnydyncy1i-flacon-4.0.0/share/man/
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/b5yd1bwrr46rl1z63myrqmcnydyncy1i-flacon-4.0.0/bin
patching script interpreter paths in /nix/store/b5yd1bwrr46rl1z63myrqmcnydyncy1i-flacon-4.0.0
checking for references to /build in /nix/store/b5yd1bwrr46rl1z63myrqmcnydyncy1i-flacon-4.0.0...
postPatchMkspecs
postPatchMkspecs
/nix/store/b5yd1bwrr46rl1z63myrqmcnydyncy1i-flacon-4.0.0
```
