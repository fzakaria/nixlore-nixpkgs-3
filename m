From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kde-gtk-config: Set path for GSettings schemas
Date: Sun, 13 May 2018 01:55:00 +0000
Message-ID: <40420.c388595414@nixpkgs.nixlore.dev>
In-Reply-To: <40420@nixpkgs.nixlore.dev>
References: <40420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40420#issuecomment-388595414
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40420&attempt_id=7f05cc0e-962e-4475-9341-630a790fc7d3)

Attempted: kde-gtk-config

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/j9s7azkbwyzq6bilf5annajsjdr85xp8-kde-gtk-config-5.12.4
shrinking /nix/store/j9s7azkbwyzq6bilf5annajsjdr85xp8-kde-gtk-config-5.12.4/lib/qt-5.10/plugins/kcm_kdegtkconfig.so
shrinking /nix/store/j9s7azkbwyzq6bilf5annajsjdr85xp8-kde-gtk-config-5.12.4/lib/libexec/reload_gtk_apps
shrinking /nix/store/j9s7azkbwyzq6bilf5annajsjdr85xp8-kde-gtk-config-5.12.4/lib/libexec/gtk_preview
shrinking /nix/store/j9s7azkbwyzq6bilf5annajsjdr85xp8-kde-gtk-config-5.12.4/lib/libexec/gtk3_preview
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/j9s7azkbwyzq6bilf5annajsjdr85xp8-kde-gtk-config-5.12.4/lib
patching script interpreter paths in /nix/store/j9s7azkbwyzq6bilf5annajsjdr85xp8-kde-gtk-config-5.12.4
checking for references to /build in /nix/store/j9s7azkbwyzq6bilf5annajsjdr85xp8-kde-gtk-config-5.12.4...
postPatchMkspecs
```
