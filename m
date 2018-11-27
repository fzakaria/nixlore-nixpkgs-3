From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aravis: init at 0.5.13
Date: Tue, 27 Nov 2018 21:50:35 +0000
Message-ID: <45274.c442230578@nixpkgs.nixlore.dev>
In-Reply-To: <45274@nixpkgs.nixlore.dev>
References: <45274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45274#issuecomment-442230578
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45274&attempt_id=a49e9e35-5df3-4b22-af8a-493d882b4067)

Attempted: aravis

Partial log (click to expand)
```
patching script interpreter paths in /nix/store/3dari3sjh3baww5wl07wh7xr5fdh357s-aravis-0.5.13
checking for references to /build in /nix/store/3dari3sjh3baww5wl07wh7xr5fdh357s-aravis-0.5.13...
shrinking RPATHs of ELF executables and libraries in /nix/store/icmbdadpizin8wlsj83px07lv02hwiiv-aravis-0.5.13-lib
shrinking /nix/store/icmbdadpizin8wlsj83px07lv02hwiiv-aravis-0.5.13-lib/lib/gstreamer-1.0/libgstaravis-0.6.so
shrinking /nix/store/icmbdadpizin8wlsj83px07lv02hwiiv-aravis-0.5.13-lib/lib/libaravis-0.6.so.0.0.0
strip is /nix/store/qjrnv0qw44bw1hc23zhfh26xd1c25dfs-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/icmbdadpizin8wlsj83px07lv02hwiiv-aravis-0.5.13-lib/lib
patching script interpreter paths in /nix/store/icmbdadpizin8wlsj83px07lv02hwiiv-aravis-0.5.13-lib
checking for references to /build in /nix/store/icmbdadpizin8wlsj83px07lv02hwiiv-aravis-0.5.13-lib...
/nix/store/ax0pr77d0sbxcwgkr40nzm9085lsxszf-aravis-0.5.13-bin
```
