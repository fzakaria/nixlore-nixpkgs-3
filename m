From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plex-media-player: init at 2.14.1
Date: Sat, 04 Aug 2018 19:41:05 +0000
Message-ID: <43839.c410473029@nixpkgs.nixlore.dev>
In-Reply-To: <43839@nixpkgs.nixlore.dev>
References: <43839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43839#issuecomment-410473029
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43839&attempt_id=12cbef5f-1143-4361-bdff-e1aac9b23d82)

Attempted: plex-media-player

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/ar8c78ljwi5nyz3cfw1y3ib5aiy5c89x-plex-media-player-2.14.1.880
shrinking /nix/store/ar8c78ljwi5nyz3cfw1y3ib5aiy5c89x-plex-media-player-2.14.1.880/bin/plexmediaplayer
shrinking /nix/store/ar8c78ljwi5nyz3cfw1y3ib5aiy5c89x-plex-media-player-2.14.1.880/bin/pmphelper
strip is /nix/store/1hi76hr87bd1y1q1qjk0lv8nmcjip1c8-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/ar8c78ljwi5nyz3cfw1y3ib5aiy5c89x-plex-media-player-2.14.1.880/bin
patching script interpreter paths in /nix/store/ar8c78ljwi5nyz3cfw1y3ib5aiy5c89x-plex-media-player-2.14.1.880
checking for references to /build in /nix/store/ar8c78ljwi5nyz3cfw1y3ib5aiy5c89x-plex-media-player-2.14.1.880...
postPatchMkspecs
/nix/store/ar8c78ljwi5nyz3cfw1y3ib5aiy5c89x-plex-media-player-2.14.1.880
```
