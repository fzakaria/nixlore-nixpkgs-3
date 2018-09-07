From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kdecoration-viewer: Fixes build
Date: Fri, 07 Sep 2018 23:37:29 +0000
Message-ID: <46339.c419592949@nixpkgs.nixlore.dev>
In-Reply-To: <46339@nixpkgs.nixlore.dev>
References: <46339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46339#issuecomment-419592949
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46339&attempt_id=99d1a895-ec31-48f9-8136-8ea270ef45af)

Attempted: kdecoration-viewer

Partial log (click to expand)
```
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/pxdj0lrm9sp1vr8isymlcp15adm2f74j-kdecoration-viewer-2018-07-24
shrinking /nix/store/pxdj0lrm9sp1vr8isymlcp15adm2f74j-kdecoration-viewer-2018-07-24/bin/kdecorationviewer
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/pxdj0lrm9sp1vr8isymlcp15adm2f74j-kdecoration-viewer-2018-07-24/bin
patching script interpreter paths in /nix/store/pxdj0lrm9sp1vr8isymlcp15adm2f74j-kdecoration-viewer-2018-07-24
checking for references to /build in /nix/store/pxdj0lrm9sp1vr8isymlcp15adm2f74j-kdecoration-viewer-2018-07-24...
postPatchMkspecs
/nix/store/pxdj0lrm9sp1vr8isymlcp15adm2f74j-kdecoration-viewer-2018-07-24
```
