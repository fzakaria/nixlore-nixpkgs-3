From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mediainfo-gui: 18.03.1 -> 18.05
Date: Fri, 11 May 2018 11:30:15 +0000
Message-ID: <40338.c388337939@nixpkgs.nixlore.dev>
In-Reply-To: <40338@nixpkgs.nixlore.dev>
References: <40338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40338#issuecomment-388337939
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40338&attempt_id=caa37d6a-1116-45bf-b206-bff65f2007d0)

Attempted: mediainfo-gui

Partial log (click to expand)
```
make[2]: Leaving directory '/build/MediaInfo/Project/GNU/GUI'
make[1]: Leaving directory '/build/MediaInfo/Project/GNU/GUI'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/agsjxmn5g5hznq1m3g7xfflfjwhrid08-mediainfo-gui-18.05
shrinking /nix/store/agsjxmn5g5hznq1m3g7xfflfjwhrid08-mediainfo-gui-18.05/bin/mediainfo-gui
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/agsjxmn5g5hznq1m3g7xfflfjwhrid08-mediainfo-gui-18.05/bin
patching script interpreter paths in /nix/store/agsjxmn5g5hznq1m3g7xfflfjwhrid08-mediainfo-gui-18.05
checking for references to /build in /nix/store/agsjxmn5g5hznq1m3g7xfflfjwhrid08-mediainfo-gui-18.05...
/nix/store/agsjxmn5g5hznq1m3g7xfflfjwhrid08-mediainfo-gui-18.05
```
