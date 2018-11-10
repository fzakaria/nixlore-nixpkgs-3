From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deepin.deepin-icon-theme: 15.12.59 -> 15.12.60
Date: Sat, 10 Nov 2018 10:12:37 +0000
Message-ID: <50153.c437573133@nixpkgs.nixlore.dev>
In-Reply-To: <50153@nixpkgs.nixlore.dev>
References: <50153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50153#issuecomment-437573133
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50153&attempt_id=6f5ab923-0994-43f9-827e-a549f3ee6a65)

Attempted: deepin.deepin-icon-theme

Partial log (click to expand)
```
create link /nix/store/4gvgqf08vbrpjr1cz9g8qyjfxyhhf5x1-deepin-icon-theme-15.12.60/share/icons/deepin/apps/48/media-player.svg to //nix/store/4gvgqf08vbrpjr1cz9g8qyjfxyhhf5x1-deepin-icon-theme-15.12.60/share/icons/hicolor/48x48/apps/media-player.svg
Fix icon files permission
find /nix/store/4gvgqf08vbrpjr1cz9g8qyjfxyhhf5x1-deepin-icon-theme-15.12.60/share/icons -type f -exec chmod 644 {} \;
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/4gvgqf08vbrpjr1cz9g8qyjfxyhhf5x1-deepin-icon-theme-15.12.60
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/4gvgqf08vbrpjr1cz9g8qyjfxyhhf5x1-deepin-icon-theme-15.12.60
checking for references to /build in /nix/store/4gvgqf08vbrpjr1cz9g8qyjfxyhhf5x1-deepin-icon-theme-15.12.60...
/nix/store/4gvgqf08vbrpjr1cz9g8qyjfxyhhf5x1-deepin-icon-theme-15.12.60
```
