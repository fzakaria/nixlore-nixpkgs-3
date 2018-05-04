From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] various: {upgrade,drop} GStreamer 0.10 dependency
Date: Fri, 04 May 2018 19:39:07 +0000
Message-ID: <39985.c386711461@nixpkgs.nixlore.dev>
In-Reply-To: <39985@nixpkgs.nixlore.dev>
References: <39985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39985#issuecomment-386711461
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39985&attempt_id=740c22fc-6d56-4729-a2ef-41f1d5666dd3)

Attempted: opencv

The following builds were skipped because they don't evaluate on x86_64-darwin: libcanberra

Partial log (click to expand)
```
/nix/store/nslclfc12a613a6dcg307ssg0666kdis-opencv-2.4.13/lib/libopencv_ocl.2.4.13.dylib: fixing dylib
/nix/store/nslclfc12a613a6dcg307ssg0666kdis-opencv-2.4.13/lib/libopencv_photo.2.4.13.dylib: fixing dylib
/nix/store/nslclfc12a613a6dcg307ssg0666kdis-opencv-2.4.13/lib/libopencv_stitching.2.4.13.dylib: fixing dylib
/nix/store/nslclfc12a613a6dcg307ssg0666kdis-opencv-2.4.13/lib/libopencv_superres.2.4.13.dylib: fixing dylib
/nix/store/nslclfc12a613a6dcg307ssg0666kdis-opencv-2.4.13/lib/libopencv_video.2.4.13.dylib: fixing dylib
/nix/store/nslclfc12a613a6dcg307ssg0666kdis-opencv-2.4.13/lib/libopencv_videostab.2.4.13.dylib: fixing dylib
strip is /nix/store/kdff2gim6417493yha769kh00n63lnrw-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/n6lm79cgs9rzwjm0qdfyd9wb89wjkn3x-opencv-2.4.13-dev/lib
patching script interpreter paths in /nix/store/n6lm79cgs9rzwjm0qdfyd9wb89wjkn3x-opencv-2.4.13-dev
/nix/store/nslclfc12a613a6dcg307ssg0666kdis-opencv-2.4.13
```
