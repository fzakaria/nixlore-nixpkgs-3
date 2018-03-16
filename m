From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cgal: 4.11 -> 4.11.1
Date: Fri, 16 Mar 2018 13:59:30 +0000
Message-ID: <37169.c373721514@nixpkgs.nixlore.dev>
In-Reply-To: <37169@nixpkgs.nixlore.dev>
References: <37169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37169#issuecomment-373721514
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37169&attempt_id=f6d8c5bf-0235-4319-a8b7-57c314640d2f)

Attempted: openscad

Partial log (click to expand)
```
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/dlx4a702m5km1zy7pakwhg9rdzd3vdlj-openscad-2015.03-3
shrinking /nix/store/dlx4a702m5km1zy7pakwhg9rdzd3vdlj-openscad-2015.03-3/bin/openscad
gzipping man pages under /nix/store/dlx4a702m5km1zy7pakwhg9rdzd3vdlj-openscad-2015.03-3/share/man/
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/dlx4a702m5km1zy7pakwhg9rdzd3vdlj-openscad-2015.03-3/bin
patching script interpreter paths in /nix/store/dlx4a702m5km1zy7pakwhg9rdzd3vdlj-openscad-2015.03-3
checking for references to /build in /nix/store/dlx4a702m5km1zy7pakwhg9rdzd3vdlj-openscad-2015.03-3...
/nix/store/dlx4a702m5km1zy7pakwhg9rdzd3vdlj-openscad-2015.03-3
```
