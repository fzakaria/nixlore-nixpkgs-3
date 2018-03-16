From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cgal: 4.11 -> 4.11.1
Date: Fri, 16 Mar 2018 14:15:28 +0000
Message-ID: <37169.c373726313@nixpkgs.nixlore.dev>
In-Reply-To: <37169@nixpkgs.nixlore.dev>
References: <37169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37169#issuecomment-373726313
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37169&attempt_id=1d0e4d54-efe4-4499-a404-3d8519696f31)

Attempted: openscad

Partial log (click to expand)
```
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/ys6r726vgcxdkw17xng0vd3b754511im-openscad-2015.03-3
shrinking /nix/store/ys6r726vgcxdkw17xng0vd3b754511im-openscad-2015.03-3/bin/openscad
gzipping man pages under /nix/store/ys6r726vgcxdkw17xng0vd3b754511im-openscad-2015.03-3/share/man/
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/ys6r726vgcxdkw17xng0vd3b754511im-openscad-2015.03-3/bin
patching script interpreter paths in /nix/store/ys6r726vgcxdkw17xng0vd3b754511im-openscad-2015.03-3
checking for references to /build in /nix/store/ys6r726vgcxdkw17xng0vd3b754511im-openscad-2015.03-3...
/nix/store/ys6r726vgcxdkw17xng0vd3b754511im-openscad-2015.03-3
```
