From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libwacom: 0.26 -> 0.28
Date: Tue, 27 Feb 2018 06:15:49 +0000
Message-ID: <35814.c368759612@nixpkgs.nixlore.dev>
In-Reply-To: <35814@nixpkgs.nixlore.dev>
References: <35814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35814#issuecomment-368759612
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35814&attempt_id=da3fc3f0-fdb4-4e67-82d4-4fb22b8cd0d5)

Partial log (click to expand)
```
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/05b7z8ylxn0aczql93l2kghmic6yvasw-libwacom-0.28
shrinking /nix/store/05b7z8ylxn0aczql93l2kghmic6yvasw-libwacom-0.28/bin/libwacom-list-local-devices
shrinking /nix/store/05b7z8ylxn0aczql93l2kghmic6yvasw-libwacom-0.28/lib/libwacom.so.2.6.1
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/05b7z8ylxn0aczql93l2kghmic6yvasw-libwacom-0.28/lib  /nix/store/05b7z8ylxn0aczql93l2kghmic6yvasw-libwacom-0.28/bin
patching script interpreter paths in /nix/store/05b7z8ylxn0aczql93l2kghmic6yvasw-libwacom-0.28
checking for references to /build in /nix/store/05b7z8ylxn0aczql93l2kghmic6yvasw-libwacom-0.28...
/nix/store/05b7z8ylxn0aczql93l2kghmic6yvasw-libwacom-0.28
```
