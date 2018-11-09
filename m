From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nss_wrapper: 1.1.3 -> 1.1.5
Date: Fri, 09 Nov 2018 14:17:10 +0000
Message-ID: <50023.c437372199@nixpkgs.nixlore.dev>
In-Reply-To: <50023@nixpkgs.nixlore.dev>
References: <50023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50023#issuecomment-437372199
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50023&attempt_id=c7d420f3-8614-415e-96ec-ee0e5062edb8)

Attempted: nss_wrapper

Partial log (click to expand)
```
-- Installing: /nix/store/i003hwf83m7gqnx9n2zncs9bn518a8d3-nss_wrapper-1.1.5/share/man/man1/nss_wrapper.1
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/i003hwf83m7gqnx9n2zncs9bn518a8d3-nss_wrapper-1.1.5
shrinking /nix/store/i003hwf83m7gqnx9n2zncs9bn518a8d3-nss_wrapper-1.1.5/lib/libnss_wrapper.so.0.2.5
gzipping man pages under /nix/store/i003hwf83m7gqnx9n2zncs9bn518a8d3-nss_wrapper-1.1.5/share/man/
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/i003hwf83m7gqnx9n2zncs9bn518a8d3-nss_wrapper-1.1.5/lib  /nix/store/i003hwf83m7gqnx9n2zncs9bn518a8d3-nss_wrapper-1.1.5/bin
patching script interpreter paths in /nix/store/i003hwf83m7gqnx9n2zncs9bn518a8d3-nss_wrapper-1.1.5
checking for references to /build in /nix/store/i003hwf83m7gqnx9n2zncs9bn518a8d3-nss_wrapper-1.1.5...
/nix/store/i003hwf83m7gqnx9n2zncs9bn518a8d3-nss_wrapper-1.1.5
```
