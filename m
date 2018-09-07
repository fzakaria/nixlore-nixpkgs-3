From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kdecoration-viewer: Fixes build
Date: Fri, 07 Sep 2018 23:37:03 +0000
Message-ID: <46339.c419592902@nixpkgs.nixlore.dev>
In-Reply-To: <46339@nixpkgs.nixlore.dev>
References: <46339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46339#issuecomment-419592902
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46339&attempt_id=e6d47794-d1c7-409f-a443-bc5072f443c3)

Attempted: kdecoration-viewer

Partial log (click to expand)
```
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/dxsm574q68dv54y0c3ydbas60n2vipla-kdecoration-viewer-2018-07-24
shrinking /nix/store/dxsm574q68dv54y0c3ydbas60n2vipla-kdecoration-viewer-2018-07-24/bin/kdecorationviewer
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/dxsm574q68dv54y0c3ydbas60n2vipla-kdecoration-viewer-2018-07-24/bin
patching script interpreter paths in /nix/store/dxsm574q68dv54y0c3ydbas60n2vipla-kdecoration-viewer-2018-07-24
checking for references to /build in /nix/store/dxsm574q68dv54y0c3ydbas60n2vipla-kdecoration-viewer-2018-07-24...
postPatchMkspecs
/nix/store/dxsm574q68dv54y0c3ydbas60n2vipla-kdecoration-viewer-2018-07-24
```
