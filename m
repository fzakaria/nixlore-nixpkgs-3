From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dbus: 1.10.24 -> 1.12.6
Date: Sun, 08 Apr 2018 01:54:31 +0000
Message-ID: <38581.c379512695@nixpkgs.nixlore.dev>
In-Reply-To: <38581@nixpkgs.nixlore.dev>
References: <38581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38581#issuecomment-379512695
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38581&attempt_id=0d8d1ce1-7611-47f0-bc52-6d00e00ffb50)

Attempted: dbus

Partial log (click to expand)
```
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/ahv6l7ki1yvf7py52vw48qslj4rw2yjk-dbus-1.12.6-lib/lib
patching script interpreter paths in /nix/store/ahv6l7ki1yvf7py52vw48qslj4rw2yjk-dbus-1.12.6-lib
checking for references to /build in /nix/store/ahv6l7ki1yvf7py52vw48qslj4rw2yjk-dbus-1.12.6-lib...
shrinking RPATHs of ELF executables and libraries in /nix/store/a0bmbrj2w2yv1d1m7nqnda3kgm1gabwr-dbus-1.12.6-doc
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/a0bmbrj2w2yv1d1m7nqnda3kgm1gabwr-dbus-1.12.6-doc
checking for references to /build in /nix/store/a0bmbrj2w2yv1d1m7nqnda3kgm1gabwr-dbus-1.12.6-doc...
Moving /nix/store/hhjczq774zj3r82vbz8np271474wy45k-dbus-1.12.6/bin/dbus-launch to /nix/store/ahv6l7ki1yvf7py52vw48qslj4rw2yjk-dbus-1.12.6-lib/bin/dbus-launch
rmdir: failed to remove '/nix/store/hhjczq774zj3r82vbz8np271474wy45k-dbus-1.12.6/bin': Directory not empty
```
