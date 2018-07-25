From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpv: build and install macOS App Bundle
Date: Wed, 25 Jul 2018 20:34:39 +0000
Message-ID: <43612.c407886573@nixpkgs.nixlore.dev>
In-Reply-To: <43612@nixpkgs.nixlore.dev>
References: <43612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43612#issuecomment-407886573
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43612&attempt_id=4d7f25ca-89ad-4850-9ff3-1545a6bf14d6)

Attempted: mpv

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/ffqp98gm7n9pcp8sxpkxykp66f5zripd-mpv-0.29.0
shrinking /nix/store/ffqp98gm7n9pcp8sxpkxykp66f5zripd-mpv-0.29.0/lib/libmpv.so.1.101.0
shrinking /nix/store/ffqp98gm7n9pcp8sxpkxykp66f5zripd-mpv-0.29.0/bin/.mpv-wrapped
gzipping man pages under /nix/store/ffqp98gm7n9pcp8sxpkxykp66f5zripd-mpv-0.29.0/share/man/
strip is /nix/store/a3nk8z2i7m7wa3jdckgv710n7j3yx4b5-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/ffqp98gm7n9pcp8sxpkxykp66f5zripd-mpv-0.29.0/lib  /nix/store/ffqp98gm7n9pcp8sxpkxykp66f5zripd-mpv-0.29.0/bin
patching script interpreter paths in /nix/store/ffqp98gm7n9pcp8sxpkxykp66f5zripd-mpv-0.29.0
checking for references to /build in /nix/store/ffqp98gm7n9pcp8sxpkxykp66f5zripd-mpv-0.29.0...
/nix/store/ffqp98gm7n9pcp8sxpkxykp66f5zripd-mpv-0.29.0
```
