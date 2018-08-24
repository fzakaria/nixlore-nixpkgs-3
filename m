From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt5ct: 0.35 -> 0.36
Date: Fri, 24 Aug 2018 04:36:57 +0000
Message-ID: <45542.c415648609@nixpkgs.nixlore.dev>
In-Reply-To: <45542@nixpkgs.nixlore.dev>
References: <45542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45542#issuecomment-415648609
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45542&attempt_id=6b65f2b6-ede6-46e5-bcd2-bd6881c6b764)

Attempted: qt5ct

Partial log (click to expand)
```
shrinking /nix/store/8x8m4vfmahpfhyv2pjc5rrkf3c17b88x-qt5ct-0.36/bin/qt5ct
shrinking /nix/store/8x8m4vfmahpfhyv2pjc5rrkf3c17b88x-qt5ct-0.36/lib/qt-5.11/plugins/styles/libqt5ct-style.so
shrinking /nix/store/8x8m4vfmahpfhyv2pjc5rrkf3c17b88x-qt5ct-0.36/lib/qt-5.11/plugins/platformthemes/libqt5ct.so
/nix/store/8wl4dykwswy42wxj671b6k7vk2ydxg86-binutils-2.30/bin/strip is /nix/store/8wl4dykwswy42wxj671b6k7vk2ydxg86-binutils-2.30/bin/strip
stripping (with command /nix/store/8wl4dykwswy42wxj671b6k7vk2ydxg86-binutils-2.30/bin/strip and flags -S) in /nix/store/8x8m4vfmahpfhyv2pjc5rrkf3c17b88x-qt5ct-0.36/lib  /nix/store/8x8m4vfmahpfhyv2pjc5rrkf3c17b88x-qt5ct-0.36/bin
patching script interpreter paths in /nix/store/8x8m4vfmahpfhyv2pjc5rrkf3c17b88x-qt5ct-0.36
checking for references to /build in /nix/store/8x8m4vfmahpfhyv2pjc5rrkf3c17b88x-qt5ct-0.36...
postPatchMkspecs
postPatchMkspecs
/nix/store/8x8m4vfmahpfhyv2pjc5rrkf3c17b88x-qt5ct-0.36
```
