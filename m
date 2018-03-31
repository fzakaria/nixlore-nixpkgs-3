From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libevdev: 1.5.8 -> 1.5.9
Date: Sat, 31 Mar 2018 13:45:52 +0000
Message-ID: <38211.c377694173@nixpkgs.nixlore.dev>
In-Reply-To: <38211@nixpkgs.nixlore.dev>
References: <38211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38211#issuecomment-377694173
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38211&attempt_id=98e8912a-d95b-4fde-8fe7-33ec9a085c57)

Attempted: libevdev

Partial log (click to expand)
```
shrinking /nix/store/78swr25zwhbvgs2fjv4vgcr6krfdq59m-libevdev-1.5.9/lib/libevdev.so.2.1.21
shrinking /nix/store/78swr25zwhbvgs2fjv4vgcr6krfdq59m-libevdev-1.5.9/bin/touchpad-edge-detector
shrinking /nix/store/78swr25zwhbvgs2fjv4vgcr6krfdq59m-libevdev-1.5.9/bin/mouse-dpi-tool
shrinking /nix/store/78swr25zwhbvgs2fjv4vgcr6krfdq59m-libevdev-1.5.9/bin/libevdev-tweak-device
gzipping man pages under /nix/store/78swr25zwhbvgs2fjv4vgcr6krfdq59m-libevdev-1.5.9/share/man/
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/78swr25zwhbvgs2fjv4vgcr6krfdq59m-libevdev-1.5.9/lib  /nix/store/78swr25zwhbvgs2fjv4vgcr6krfdq59m-libevdev-1.5.9/bin
patching script interpreter paths in /nix/store/78swr25zwhbvgs2fjv4vgcr6krfdq59m-libevdev-1.5.9
checking for references to /build in /nix/store/78swr25zwhbvgs2fjv4vgcr6krfdq59m-libevdev-1.5.9...
/nix/store/78swr25zwhbvgs2fjv4vgcr6krfdq59m-libevdev-1.5.9
```
