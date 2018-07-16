From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ffmpeg, ffmpeg-full: enable libvpx on Darwin
Date: Mon, 16 Jul 2018 10:48:58 +0000
Message-ID: <43601.c405210348@nixpkgs.nixlore.dev>
In-Reply-To: <43601@nixpkgs.nixlore.dev>
References: <43601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43601#issuecomment-405210348
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43601&attempt_id=f6850bb0-0bd7-4fd6-90d1-60dae3b5dbc9)

Attempted: ffmpeg_4, ffmpeg-full

Partial log (click to expand)
```
/nix/store/pxi2fhdr2ywjc3d4h9kbc5ac9qkki69d-ffmpeg-full-4.0.1/lib/libavdevice.58.3.100.dylib: fixing dylib
/nix/store/pxi2fhdr2ywjc3d4h9kbc5ac9qkki69d-ffmpeg-full-4.0.1/lib/libavfilter.7.16.100.dylib: fixing dylib
/nix/store/pxi2fhdr2ywjc3d4h9kbc5ac9qkki69d-ffmpeg-full-4.0.1/lib/libavformat.58.12.100.dylib: fixing dylib
/nix/store/pxi2fhdr2ywjc3d4h9kbc5ac9qkki69d-ffmpeg-full-4.0.1/lib/libavresample.4.0.0.dylib: fixing dylib
/nix/store/pxi2fhdr2ywjc3d4h9kbc5ac9qkki69d-ffmpeg-full-4.0.1/lib/libavutil.56.14.100.dylib: fixing dylib
/nix/store/pxi2fhdr2ywjc3d4h9kbc5ac9qkki69d-ffmpeg-full-4.0.1/lib/libpostproc.55.1.100.dylib: fixing dylib
/nix/store/pxi2fhdr2ywjc3d4h9kbc5ac9qkki69d-ffmpeg-full-4.0.1/lib/libswresample.3.1.100.dylib: fixing dylib
/nix/store/pxi2fhdr2ywjc3d4h9kbc5ac9qkki69d-ffmpeg-full-4.0.1/lib/libswscale.5.1.100.dylib: fixing dylib
/nix/store/6jbdsjs37nhxc78akaxc14rsf531kylw-ffmpeg-4.0.1-bin
/nix/store/pxi2fhdr2ywjc3d4h9kbc5ac9qkki69d-ffmpeg-full-4.0.1
```
