From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencv3: don't download ippicv if not enabled
Date: Sun, 25 Mar 2018 13:37:51 +0000
Message-ID: <37765.c375971186@nixpkgs.nixlore.dev>
In-Reply-To: <37765@nixpkgs.nixlore.dev>
References: <37765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37765#issuecomment-375971186
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37765&attempt_id=bf564c81-e513-48a1-9735-f388d4342693)

Attempted: opencv3, python3Packages.opencv3

Partial log (click to expand)
```
shrinking /nix/store/17b79brz5zgd7j34ws2hrcal1f2lbm4h-opencv-3.4.1/lib/libopencv_imgproc.so.3.4.1
shrinking /nix/store/17b79brz5zgd7j34ws2hrcal1f2lbm4h-opencv-3.4.1/lib/libopencv_hdf.so.3.4.1
shrinking /nix/store/17b79brz5zgd7j34ws2hrcal1f2lbm4h-opencv-3.4.1/lib/libopencv_flann.so.3.4.1
shrinking /nix/store/17b79brz5zgd7j34ws2hrcal1f2lbm4h-opencv-3.4.1/lib/libopencv_core.so.3.4.1
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/17b79brz5zgd7j34ws2hrcal1f2lbm4h-opencv-3.4.1/lib  /nix/store/17b79brz5zgd7j34ws2hrcal1f2lbm4h-opencv-3.4.1/bin
patching script interpreter paths in /nix/store/17b79brz5zgd7j34ws2hrcal1f2lbm4h-opencv-3.4.1
checking for references to /build in /nix/store/17b79brz5zgd7j34ws2hrcal1f2lbm4h-opencv-3.4.1...
/nix/store/rigq51dm2jxph5cd7zyjyicchfkdjp7w-opencv-3.4.1
/nix/store/17b79brz5zgd7j34ws2hrcal1f2lbm4h-opencv-3.4.1
```
