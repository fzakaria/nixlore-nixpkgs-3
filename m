From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openrct2: 0.1.1 -> 0.1.2
Date: Wed, 21 Mar 2018 06:45:45 +0000
Message-ID: <37537.c374846225@nixpkgs.nixlore.dev>
In-Reply-To: <37537@nixpkgs.nixlore.dev>
References: <37537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37537#issuecomment-374846225
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37537&attempt_id=aec0e8b0-2e4b-4f90-a6cd-3e9b87a5d2dc)

Attempted: openrct2

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/5z10m2drqnjq0c6yvwy33inplwi118f2-openrct2-0.1.2
shrinking /nix/store/5z10m2drqnjq0c6yvwy33inplwi118f2-openrct2-0.1.2/bin/openrct2-cli
shrinking /nix/store/5z10m2drqnjq0c6yvwy33inplwi118f2-openrct2-0.1.2/bin/openrct2
gzipping man pages under /nix/store/5z10m2drqnjq0c6yvwy33inplwi118f2-openrct2-0.1.2/share/man/
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/5z10m2drqnjq0c6yvwy33inplwi118f2-openrct2-0.1.2/lib  /nix/store/5z10m2drqnjq0c6yvwy33inplwi118f2-openrct2-0.1.2/bin
patching script interpreter paths in /nix/store/5z10m2drqnjq0c6yvwy33inplwi118f2-openrct2-0.1.2
checking for references to /build in /nix/store/5z10m2drqnjq0c6yvwy33inplwi118f2-openrct2-0.1.2...
/nix/store/5z10m2drqnjq0c6yvwy33inplwi118f2-openrct2-0.1.2
```
