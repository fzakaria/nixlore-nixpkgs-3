From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sayonara: init at 1.0.0-git5-20180115
Date: Sun, 18 Feb 2018 12:45:32 +0000
Message-ID: <35046.c366513597@nixpkgs.nixlore.dev>
In-Reply-To: <35046@nixpkgs.nixlore.dev>
References: <35046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35046#issuecomment-366513597
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35046&attempt_id=68b0122b-897c-46ab-8b42-f1706ce166b4)

Partial log (click to expand)
```
shrinking /nix/store/hh4crnm5sc2y20ww9071ipcqrs3j6pyp-sayonara-player-1.0.0-git5-20180115/lib/sayonara/libsayonara_somafm.so
shrinking /nix/store/hh4crnm5sc2y20ww9071ipcqrs3j6pyp-sayonara-player-1.0.0-git5-20180115/lib/sayonara/libsayonara_soundcloud.so
shrinking /nix/store/hh4crnm5sc2y20ww9071ipcqrs3j6pyp-sayonara-player-1.0.0-git5-20180115/bin/sayonara
gzipping man pages under /nix/store/hh4crnm5sc2y20ww9071ipcqrs3j6pyp-sayonara-player-1.0.0-git5-20180115/share/man/
strip is /nix/store/skd6ix5ipkyhxzq7naylj4digawakl4j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/hh4crnm5sc2y20ww9071ipcqrs3j6pyp-sayonara-player-1.0.0-git5-20180115/lib  /nix/store/hh4crnm5sc2y20ww9071ipcqrs3j6pyp-sayonara-player-1.0.0-git5-20180115/bin
patching script interpreter paths in /nix/store/hh4crnm5sc2y20ww9071ipcqrs3j6pyp-sayonara-player-1.0.0-git5-20180115
checking for references to /build in /nix/store/hh4crnm5sc2y20ww9071ipcqrs3j6pyp-sayonara-player-1.0.0-git5-20180115...
postPatchMkspecs
/nix/store/hh4crnm5sc2y20ww9071ipcqrs3j6pyp-sayonara-player-1.0.0-git5-20180115
```
