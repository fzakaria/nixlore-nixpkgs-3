From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go2nix: 1.2.1 -> 1.3.0
Date: Fri, 19 Oct 2018 15:03:06 +0000
Message-ID: <48710.c431393826@nixpkgs.nixlore.dev>
In-Reply-To: <48710@nixpkgs.nixlore.dev>
References: <48710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48710#issuecomment-431393826
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48710&attempt_id=f0946675-bdcb-49e5-9a60-91e870e2cbce)

Attempted: go2nix

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/6wm35dhfpll1p48cirpsi3lc3xap1hwc-go2nix-1.3.0-bin/bin
patching script interpreter paths in /nix/store/6wm35dhfpll1p48cirpsi3lc3xap1hwc-go2nix-1.3.0-bin
checking for references to /build in /nix/store/6wm35dhfpll1p48cirpsi3lc3xap1hwc-go2nix-1.3.0-bin...
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
shrinking RPATHs of ELF executables and libraries in /nix/store/9lkdil99sq0x0p613pfrr4a12w0n15l5-go2nix-1.3.0-man
gzipping man pages under /nix/store/9lkdil99sq0x0p613pfrr4a12w0n15l5-go2nix-1.3.0-man/share/man/
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/9lkdil99sq0x0p613pfrr4a12w0n15l5-go2nix-1.3.0-man
checking for references to /build in /nix/store/9lkdil99sq0x0p613pfrr4a12w0n15l5-go2nix-1.3.0-man...
/nix/store/6wm35dhfpll1p48cirpsi3lc3xap1hwc-go2nix-1.3.0-bin
```
