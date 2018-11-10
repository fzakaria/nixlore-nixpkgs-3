From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deepin.deepin-wm: 1.9.32 -> 1.9.33
Date: Sat, 10 Nov 2018 09:47:20 +0000
Message-ID: <50150.c437571844@nixpkgs.nixlore.dev>
In-Reply-To: <50150@nixpkgs.nixlore.dev>
References: <50150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50150#issuecomment-437571844
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50150&attempt_id=0e612c9a-6126-40fa-8cad-2551d2a3ecef)

Attempted: deepin.deepin-wm

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/fjx8av292lx62gvqzn8a8k7aqnfx8b7z-deepin-wm-1.9.33
shrinking /nix/store/fjx8av292lx62gvqzn8a8k7aqnfx8b7z-deepin-wm-1.9.33/bin/deepin-wm
shrinking /nix/store/fjx8av292lx62gvqzn8a8k7aqnfx8b7z-deepin-wm-1.9.33/lib/deepin-wm/plugins/libgala-zoom.so
shrinking /nix/store/fjx8av292lx62gvqzn8a8k7aqnfx8b7z-deepin-wm-1.9.33/lib/libdeepin-wm.so.0.0.0
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/fjx8av292lx62gvqzn8a8k7aqnfx8b7z-deepin-wm-1.9.33/lib  /nix/store/fjx8av292lx62gvqzn8a8k7aqnfx8b7z-deepin-wm-1.9.33/bin
patching script interpreter paths in /nix/store/fjx8av292lx62gvqzn8a8k7aqnfx8b7z-deepin-wm-1.9.33
checking for references to /build in /nix/store/fjx8av292lx62gvqzn8a8k7aqnfx8b7z-deepin-wm-1.9.33...
/nix/store/fjx8av292lx62gvqzn8a8k7aqnfx8b7z-deepin-wm-1.9.33
```
