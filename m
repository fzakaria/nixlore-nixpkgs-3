From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] remotebox: 2.4 -> 2.5
Date: Wed, 02 May 2018 17:22:43 +0000
Message-ID: <39868.c386054892@nixpkgs.nixlore.dev>
In-Reply-To: <39868@nixpkgs.nixlore.dev>
References: <39868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39868#issuecomment-386054892
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39868&attempt_id=0b8b69e4-8a23-44bc-946e-d3958634ef10)

Attempted: remotebox

Partial log (click to expand)
```
'share/remotebox/rbox_lists.pl' -> '/nix/store/lqc90dpw05j8jvi8n0klma3cipg70h6l-remotebox-2.5/share/remotebox/rbox_lists.pl'
mkdir: created directory '/nix/store/lqc90dpw05j8jvi8n0klma3cipg70h6l-remotebox-2.5/share/applications'
'packagers-readme/remotebox.desktop' -> '/nix/store/lqc90dpw05j8jvi8n0klma3cipg70h6l-remotebox-2.5/share/applications/remotebox.desktop'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/lqc90dpw05j8jvi8n0klma3cipg70h6l-remotebox-2.5
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/lqc90dpw05j8jvi8n0klma3cipg70h6l-remotebox-2.5/bin
patching script interpreter paths in /nix/store/lqc90dpw05j8jvi8n0klma3cipg70h6l-remotebox-2.5
/nix/store/lqc90dpw05j8jvi8n0klma3cipg70h6l-remotebox-2.5/bin/.remotebox-wrapped: interpreter directive changed from "/usr/bin/env perl" to "/nix/store/cxdmh98g0lvl1dyq304c1lq7f90dh01f-perl-5.24.3/bin/perl"
checking for references to /build in /nix/store/lqc90dpw05j8jvi8n0klma3cipg70h6l-remotebox-2.5...
```
