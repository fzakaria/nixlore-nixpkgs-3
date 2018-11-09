From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libevdev: 1.5.9 -> 1.6.0
Date: Fri, 09 Nov 2018 21:04:09 +0000
Message-ID: <50068.c437494606@nixpkgs.nixlore.dev>
In-Reply-To: <50068@nixpkgs.nixlore.dev>
References: <50068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50068#issuecomment-437494606
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50068&attempt_id=662a49a7-32ae-4336-8290-8b5090bb7055)

Attempted: libevdev

Partial log (click to expand)
```
shrinking /nix/store/3jm4vnlw9fif0hdflylbr6ybndk9zl8h-libevdev-1.6.0/bin/libevdev-tweak-device
shrinking /nix/store/3jm4vnlw9fif0hdflylbr6ybndk9zl8h-libevdev-1.6.0/bin/mouse-dpi-tool
shrinking /nix/store/3jm4vnlw9fif0hdflylbr6ybndk9zl8h-libevdev-1.6.0/bin/touchpad-edge-detector
shrinking /nix/store/3jm4vnlw9fif0hdflylbr6ybndk9zl8h-libevdev-1.6.0/lib/libevdev.so.2.2.0
gzipping man pages under /nix/store/3jm4vnlw9fif0hdflylbr6ybndk9zl8h-libevdev-1.6.0/share/man/
strip is /nix/store/426i2d272x6c8j4shwl1377xj2cf1ijj-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/3jm4vnlw9fif0hdflylbr6ybndk9zl8h-libevdev-1.6.0/lib  /nix/store/3jm4vnlw9fif0hdflylbr6ybndk9zl8h-libevdev-1.6.0/bin
patching script interpreter paths in /nix/store/3jm4vnlw9fif0hdflylbr6ybndk9zl8h-libevdev-1.6.0
checking for references to /build in /nix/store/3jm4vnlw9fif0hdflylbr6ybndk9zl8h-libevdev-1.6.0...
/nix/store/3jm4vnlw9fif0hdflylbr6ybndk9zl8h-libevdev-1.6.0
```
