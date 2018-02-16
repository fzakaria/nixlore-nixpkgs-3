From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sayonara: init at 1.0.0-git5-20180115
Date: Fri, 16 Feb 2018 19:52:54 +0000
Message-ID: <35046.c366341166@nixpkgs.nixlore.dev>
In-Reply-To: <35046@nixpkgs.nixlore.dev>
References: <35046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35046#issuecomment-366341166
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35046&attempt_id=8db58fe1-32e3-4e22-bd68-81f5420daec8)

Partial log (click to expand)
```
shrinking /nix/store/mb53xs3frahjq56wh7nkrqib76b2569v-sayonara-player-1.0.0-git5-20180115/lib/sayonara/libsayonara_somafm.so
shrinking /nix/store/mb53xs3frahjq56wh7nkrqib76b2569v-sayonara-player-1.0.0-git5-20180115/lib/sayonara/libsayonara_soundcloud.so
shrinking /nix/store/mb53xs3frahjq56wh7nkrqib76b2569v-sayonara-player-1.0.0-git5-20180115/bin/sayonara
gzipping man pages under /nix/store/mb53xs3frahjq56wh7nkrqib76b2569v-sayonara-player-1.0.0-git5-20180115/share/man/
strip is /nix/store/skd6ix5ipkyhxzq7naylj4digawakl4j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/mb53xs3frahjq56wh7nkrqib76b2569v-sayonara-player-1.0.0-git5-20180115/lib  /nix/store/mb53xs3frahjq56wh7nkrqib76b2569v-sayonara-player-1.0.0-git5-20180115/bin
patching script interpreter paths in /nix/store/mb53xs3frahjq56wh7nkrqib76b2569v-sayonara-player-1.0.0-git5-20180115
checking for references to /build in /nix/store/mb53xs3frahjq56wh7nkrqib76b2569v-sayonara-player-1.0.0-git5-20180115...
postPatchMkspecs
/nix/store/mb53xs3frahjq56wh7nkrqib76b2569v-sayonara-player-1.0.0-git5-20180115
```
