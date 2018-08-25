From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] google-play-music-desktop-player: 4.5.0 -> 4.6.1
Date: Sat, 25 Aug 2018 07:39:42 +0000
Message-ID: <45612.c415949611@nixpkgs.nixlore.dev>
In-Reply-To: <45612@nixpkgs.nixlore.dev>
References: <45612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45612#issuecomment-415949611
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45612&attempt_id=9a2f3bd7-0d19-424f-915a-cbfa78bbe084)

Attempted: google-play-music-desktop-player

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/z0plcmj797i2djb4d538y7xi64hnp2wn-google-play-music-desktop-player-4.6.1
shrinking /nix/store/z0plcmj797i2djb4d538y7xi64hnp2wn-google-play-music-desktop-player-4.6.1/share/google-play-music-desktop-player/libffmpeg.so
shrinking /nix/store/z0plcmj797i2djb4d538y7xi64hnp2wn-google-play-music-desktop-player-4.6.1/share/google-play-music-desktop-player/libnode.so
shrinking /nix/store/z0plcmj797i2djb4d538y7xi64hnp2wn-google-play-music-desktop-player-4.6.1/share/google-play-music-desktop-player/Google Play Music Desktop Player
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/z0plcmj797i2djb4d538y7xi64hnp2wn-google-play-music-desktop-player-4.6.1/bin
patching script interpreter paths in /nix/store/z0plcmj797i2djb4d538y7xi64hnp2wn-google-play-music-desktop-player-4.6.1
checking for references to /build in /nix/store/z0plcmj797i2djb4d538y7xi64hnp2wn-google-play-music-desktop-player-4.6.1...
/nix/store/z0plcmj797i2djb4d538y7xi64hnp2wn-google-play-music-desktop-player-4.6.1
```
