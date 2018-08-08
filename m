From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libsForQt5.qtkeychain: 0.8.0 -> 0.9.0
Date: Wed, 08 Aug 2018 10:27:54 +0000
Message-ID: <44703.c411360647@nixpkgs.nixlore.dev>
In-Reply-To: <44703@nixpkgs.nixlore.dev>
References: <44703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44703#issuecomment-411360647
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44703&attempt_id=8dbcfa8a-9ab6-4810-91e8-f56b5106bc79)

Attempted: libsForQt5.qtkeychain

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/rm9d91bg7gllrnchdy0gbibrflrs5wig-qtkeychain-qt5-0.9.0
shrinking /nix/store/rm9d91bg7gllrnchdy0gbibrflrs5wig-qtkeychain-qt5-0.9.0/lib/libqt5keychain.so.0.9.0
strip is /nix/store/1hi76hr87bd1y1q1qjk0lv8nmcjip1c8-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/rm9d91bg7gllrnchdy0gbibrflrs5wig-qtkeychain-qt5-0.9.0/lib
patching script interpreter paths in /nix/store/rm9d91bg7gllrnchdy0gbibrflrs5wig-qtkeychain-qt5-0.9.0
checking for references to /build in /nix/store/rm9d91bg7gllrnchdy0gbibrflrs5wig-qtkeychain-qt5-0.9.0...
postPatchMkspecs
postPatchMkspecs
/nix/store/rm9d91bg7gllrnchdy0gbibrflrs5wig-qtkeychain-qt5-0.9.0
```
