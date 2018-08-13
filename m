From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vips: 8.6.4 -> 8.6.5
Date: Mon, 13 Aug 2018 00:08:26 +0000
Message-ID: <44683.c412381230@nixpkgs.nixlore.dev>
In-Reply-To: <44683@nixpkgs.nixlore.dev>
References: <44683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44683#issuecomment-412381230
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44683&attempt_id=709d6fae-07a1-49b5-8791-6043b7d72c69)

Attempted: nip2, vips, photoflow

Partial log (click to expand)
```
-- Installing: /nix/store/6khv5m1cwhz2p54gxpvipgr4axmxlf36-photoflow-unstable-2018-03-06/./share/icons/hicolor/scalable/apps/photoflow.svg
glibPreFixupPhase
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/6khv5m1cwhz2p54gxpvipgr4axmxlf36-photoflow-unstable-2018-03-06
shrinking /nix/store/6khv5m1cwhz2p54gxpvipgr4axmxlf36-photoflow-unstable-2018-03-06/bin/photoflow
strip is /nix/store/gpc2wld1s0c6qzx9326cwn1wcx29xzsj-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/6khv5m1cwhz2p54gxpvipgr4axmxlf36-photoflow-unstable-2018-03-06/bin
patching script interpreter paths in /nix/store/6khv5m1cwhz2p54gxpvipgr4axmxlf36-photoflow-unstable-2018-03-06
checking for references to /build in /nix/store/6khv5m1cwhz2p54gxpvipgr4axmxlf36-photoflow-unstable-2018-03-06...
```
