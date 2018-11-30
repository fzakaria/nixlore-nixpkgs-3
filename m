From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencv4: init at 4.0.0
Date: Fri, 30 Nov 2018 22:19:53 +0000
Message-ID: <51027.c443356991@nixpkgs.nixlore.dev>
In-Reply-To: <51027@nixpkgs.nixlore.dev>
References: <51027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51027#issuecomment-443356991
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.51027&attempt_id=8ac30aeb-a7c8-4756-a96d-72d9b94af05b)

Attempted: pythonPackages.opencv4

Partial log (click to expand)
```
/nix/store/9msi5540bszwfxhydmp6bnlpbxmfn7fv-opencv-4.0.0/lib/libopencv_text.4.0.0.dylib: fixing dylib
/nix/store/9msi5540bszwfxhydmp6bnlpbxmfn7fv-opencv-4.0.0/lib/libopencv_tracking.4.0.0.dylib: fixing dylib
/nix/store/9msi5540bszwfxhydmp6bnlpbxmfn7fv-opencv-4.0.0/lib/libopencv_video.4.0.0.dylib: fixing dylib
/nix/store/9msi5540bszwfxhydmp6bnlpbxmfn7fv-opencv-4.0.0/lib/libopencv_videoio.4.0.0.dylib: fixing dylib
/nix/store/9msi5540bszwfxhydmp6bnlpbxmfn7fv-opencv-4.0.0/lib/libopencv_videostab.4.0.0.dylib: fixing dylib
/nix/store/9msi5540bszwfxhydmp6bnlpbxmfn7fv-opencv-4.0.0/lib/libopencv_xfeatures2d.4.0.0.dylib: fixing dylib
/nix/store/9msi5540bszwfxhydmp6bnlpbxmfn7fv-opencv-4.0.0/lib/libopencv_ximgproc.4.0.0.dylib: fixing dylib
/nix/store/9msi5540bszwfxhydmp6bnlpbxmfn7fv-opencv-4.0.0/lib/libopencv_xobjdetect.4.0.0.dylib: fixing dylib
/nix/store/9msi5540bszwfxhydmp6bnlpbxmfn7fv-opencv-4.0.0/lib/libopencv_xphoto.4.0.0.dylib: fixing dylib
/nix/store/9msi5540bszwfxhydmp6bnlpbxmfn7fv-opencv-4.0.0
```
