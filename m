From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aravis: init at 0.5.13
Date: Tue, 27 Nov 2018 21:42:48 +0000
Message-ID: <45274.c442228131@nixpkgs.nixlore.dev>
In-Reply-To: <45274@nixpkgs.nixlore.dev>
References: <45274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45274#issuecomment-442228131
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45274&attempt_id=085d3b36-be85-49f6-8a52-30870e1d783f)

Attempted: aravis

Partial log (click to expand)
```
patching script interpreter paths in /nix/store/vahblzcd364ypk3p5pjkj1msf9h8b8fg-aravis-0.5.13
checking for references to /build in /nix/store/vahblzcd364ypk3p5pjkj1msf9h8b8fg-aravis-0.5.13...
shrinking RPATHs of ELF executables and libraries in /nix/store/m5b5982l8c4h4l8x582vf6pf8hjw1pm5-aravis-0.5.13-lib
shrinking /nix/store/m5b5982l8c4h4l8x582vf6pf8hjw1pm5-aravis-0.5.13-lib/lib/libaravis-0.6.so.0.0.0
shrinking /nix/store/m5b5982l8c4h4l8x582vf6pf8hjw1pm5-aravis-0.5.13-lib/lib/gstreamer-1.0/libgstaravis-0.6.so
strip is /nix/store/n4hb93w6j076xcjw5pm09rdmc09s075b-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/m5b5982l8c4h4l8x582vf6pf8hjw1pm5-aravis-0.5.13-lib/lib
patching script interpreter paths in /nix/store/m5b5982l8c4h4l8x582vf6pf8hjw1pm5-aravis-0.5.13-lib
checking for references to /build in /nix/store/m5b5982l8c4h4l8x582vf6pf8hjw1pm5-aravis-0.5.13-lib...
/nix/store/ff4w305k538j6k90d3y8z4aprvz9r1rk-aravis-0.5.13-bin
```
