From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xfontsel: 1.0.5 -> 1.0.6
Date: Fri, 16 Mar 2018 03:29:03 +0000
Message-ID: <37145.c373592890@nixpkgs.nixlore.dev>
In-Reply-To: <37145@nixpkgs.nixlore.dev>
References: <37145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37145#issuecomment-373592890
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37145&attempt_id=e533fcf6-f05e-47e0-b049-a8eaf387245a)

Attempted: xfontsel

Partial log (click to expand)
```
make[1]: Leaving directory '/build/xfontsel-1.0.6'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/673i7hnnc6kprrjalvxc16jj98qsrs2m-xfontsel-1.0.6
shrinking /nix/store/673i7hnnc6kprrjalvxc16jj98qsrs2m-xfontsel-1.0.6/bin/.xfontsel-wrapped
gzipping man pages under /nix/store/673i7hnnc6kprrjalvxc16jj98qsrs2m-xfontsel-1.0.6/share/man/
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/673i7hnnc6kprrjalvxc16jj98qsrs2m-xfontsel-1.0.6/bin
patching script interpreter paths in /nix/store/673i7hnnc6kprrjalvxc16jj98qsrs2m-xfontsel-1.0.6
checking for references to /build in /nix/store/673i7hnnc6kprrjalvxc16jj98qsrs2m-xfontsel-1.0.6...
/nix/store/673i7hnnc6kprrjalvxc16jj98qsrs2m-xfontsel-1.0.6
```
