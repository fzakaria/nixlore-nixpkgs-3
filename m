From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] menu-cache: 1.0.2 -> 1.1.0
Date: Tue, 27 Feb 2018 15:25:41 +0000
Message-ID: <35869.c368915299@nixpkgs.nixlore.dev>
In-Reply-To: <35869@nixpkgs.nixlore.dev>
References: <35869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35869#issuecomment-368915299
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35869&attempt_id=182af18c-849b-4c4e-956f-386b9c6caf2d)

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/4ffpnfrp66c8caishcddzppbddr8kx35-menu-cache-1.1.0
shrinking /nix/store/4ffpnfrp66c8caishcddzppbddr8kx35-menu-cache-1.1.0/libexec/menu-cache/menu-cache-gen
shrinking /nix/store/4ffpnfrp66c8caishcddzppbddr8kx35-menu-cache-1.1.0/libexec/menu-cache/menu-cached
shrinking /nix/store/4ffpnfrp66c8caishcddzppbddr8kx35-menu-cache-1.1.0/lib/libmenu-cache.so.3.2.0
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/4ffpnfrp66c8caishcddzppbddr8kx35-menu-cache-1.1.0/lib  /nix/store/4ffpnfrp66c8caishcddzppbddr8kx35-menu-cache-1.1.0/libexec 
patching script interpreter paths in /nix/store/4ffpnfrp66c8caishcddzppbddr8kx35-menu-cache-1.1.0
checking for references to /tmp/nix-build-menu-cache-1.1.0.drv-0 in /nix/store/4ffpnfrp66c8caishcddzppbddr8kx35-menu-cache-1.1.0...
/nix/store/4ffpnfrp66c8caishcddzppbddr8kx35-menu-cache-1.1.0
```
