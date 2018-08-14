From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] libimobiledevice updates
Date: Tue, 14 Aug 2018 12:43:47 +0000
Message-ID: <44966.c412858550@nixpkgs.nixlore.dev>
In-Reply-To: <44966@nixpkgs.nixlore.dev>
References: <44966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44966#issuecomment-412858550
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44966&attempt_id=47cb724e-b681-4552-a1cb-aa69e94597b0)

Attempted: usbmuxd, libusbmuxd, libimobiledevice, ifuse, gtkpod

Partial log (click to expand)
```
rmdir: failed to remove '/nix/store/7gx7jjp4a0bc16iw7jjdvg6cppcyfd34-libgpod-0.8.3/share': Directory not empty
shrinking RPATHs of ELF executables and libraries in /nix/store/7gx7jjp4a0bc16iw7jjdvg6cppcyfd34-libgpod-0.8.3
shrinking /nix/store/7gx7jjp4a0bc16iw7jjdvg6cppcyfd34-libgpod-0.8.3/bin/ipod-read-sysinfo-extended
shrinking /nix/store/7gx7jjp4a0bc16iw7jjdvg6cppcyfd34-libgpod-0.8.3/lib/udev/iphone-set-info
shrinking /nix/store/7gx7jjp4a0bc16iw7jjdvg6cppcyfd34-libgpod-0.8.3/lib/udev/ipod-set-info
shrinking /nix/store/7gx7jjp4a0bc16iw7jjdvg6cppcyfd34-libgpod-0.8.3/lib/libgpod.so.4.3.2
patching script interpreter paths in /nix/store/7gx7jjp4a0bc16iw7jjdvg6cppcyfd34-libgpod-0.8.3
checking for references to /build in /nix/store/7gx7jjp4a0bc16iw7jjdvg6cppcyfd34-libgpod-0.8.3...
cannot build derivation '/nix/store/kx1i0cf3ag33xjzp1nbj0y1apbbyjvcx-gtkpod-2.1.5.drv': 1 dependencies couldn't be built
error: build of '/nix/store/kx1i0cf3ag33xjzp1nbj0y1apbbyjvcx-gtkpod-2.1.5.drv' failed
```
