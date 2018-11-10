From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deepin.deepin-icon-theme: 15.12.59 -> 15.12.60
Date: Sat, 10 Nov 2018 10:14:30 +0000
Message-ID: <50153.c437573255@nixpkgs.nixlore.dev>
In-Reply-To: <50153@nixpkgs.nixlore.dev>
References: <50153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50153#issuecomment-437573255
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50153&attempt_id=9fa69973-db7c-4184-a8af-c4fc5daea30c)

Attempted: deepin.deepin-icon-theme

Partial log (click to expand)
```
create link /nix/store/yh2rv69s2ggsgm2nw6762kxr5pskrvyb-deepin-icon-theme-15.12.60/share/icons/deepin/apps/48/media-player.svg to //nix/store/yh2rv69s2ggsgm2nw6762kxr5pskrvyb-deepin-icon-theme-15.12.60/share/icons/hicolor/48x48/apps/media-player.svg
Fix icon files permission
find /nix/store/yh2rv69s2ggsgm2nw6762kxr5pskrvyb-deepin-icon-theme-15.12.60/share/icons -type f -exec chmod 644 {} \;
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/yh2rv69s2ggsgm2nw6762kxr5pskrvyb-deepin-icon-theme-15.12.60
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/yh2rv69s2ggsgm2nw6762kxr5pskrvyb-deepin-icon-theme-15.12.60
checking for references to /build in /nix/store/yh2rv69s2ggsgm2nw6762kxr5pskrvyb-deepin-icon-theme-15.12.60...
/nix/store/yh2rv69s2ggsgm2nw6762kxr5pskrvyb-deepin-icon-theme-15.12.60
```
