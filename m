From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencv3: don't download ippicv if not enabled
Date: Sun, 25 Mar 2018 13:43:41 +0000
Message-ID: <37765.c375971573@nixpkgs.nixlore.dev>
In-Reply-To: <37765@nixpkgs.nixlore.dev>
References: <37765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37765#issuecomment-375971573
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37765&attempt_id=1cbe3b8b-d354-4f75-a721-80606669f9f3)

Attempted: opencv3, python3Packages.opencv3

Partial log (click to expand)
```
/nix/store/hgqx927b7ayw418s4mcw9gznm7a0fwc1-opencv-3.4.1/lib/libopencv_tracking.3.4.1.dylib: fixing dylib
/nix/store/hgqx927b7ayw418s4mcw9gznm7a0fwc1-opencv-3.4.1/lib/libopencv_video.3.4.1.dylib: fixing dylib
/nix/store/hgqx927b7ayw418s4mcw9gznm7a0fwc1-opencv-3.4.1/lib/libopencv_videoio.3.4.1.dylib: fixing dylib
/nix/store/hgqx927b7ayw418s4mcw9gznm7a0fwc1-opencv-3.4.1/lib/libopencv_videostab.3.4.1.dylib: fixing dylib
/nix/store/hgqx927b7ayw418s4mcw9gznm7a0fwc1-opencv-3.4.1/lib/libopencv_xfeatures2d.3.4.1.dylib: fixing dylib
/nix/store/hgqx927b7ayw418s4mcw9gznm7a0fwc1-opencv-3.4.1/lib/libopencv_ximgproc.3.4.1.dylib: fixing dylib
/nix/store/hgqx927b7ayw418s4mcw9gznm7a0fwc1-opencv-3.4.1/lib/libopencv_xobjdetect.3.4.1.dylib: fixing dylib
/nix/store/hgqx927b7ayw418s4mcw9gznm7a0fwc1-opencv-3.4.1/lib/libopencv_xphoto.3.4.1.dylib: fixing dylib
/nix/store/hgqx927b7ayw418s4mcw9gznm7a0fwc1-opencv-3.4.1
/nix/store/5nc2pskqkyqaw3cjyzx4gk7z7n2csi36-opencv-3.4.1
```
