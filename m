From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unittest-cpp: 1.6.1 -> 2.0.0
Date: Wed, 28 Feb 2018 21:31:46 +0000
Message-ID: <36077.c369390028@nixpkgs.nixlore.dev>
In-Reply-To: <36077@nixpkgs.nixlore.dev>
References: <36077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36077#issuecomment-369390028
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36077&attempt_id=de6f04d5-33d0-4719-9bff-58f17a10c024)

Partial log (click to expand)
```
[5110/17378] CC obj/third_party/libvpx/bundled_libvpx/vp9_quantize_neon.o
[5111/17378] CC obj/third_party/ffmpeg/ffmpeg_internal/dv_profile.o
[5112/17378] CC obj/third_party/ffmpeg/ffmpeg_internal/avpacket.o
[5113/17378] CC obj/third_party/libvpx/bundled_libvpx/idct32x32_1_add_neon.o
[5114/17378] CXX obj/third_party/libyuv/libyuv_internal/convert_to_i420.o
[5115/17378] CC obj/third_party/ffmpeg/ffmpeg_internal/dirac.o
building of '/nix/store/pwq8dpxp76ka2jri87bdhn2hclq3l5q7-qtwebengine-5.10.1.drv' timed out after 3600 seconds
cannot build derivation '/nix/store/krr0hsccgripd50gxfr4lznn5qdlnlgr-python3.6-PyQt-5.10.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/1ra360lfrs2hs8np9yjm75lhakfhj31k-openshot-qt-2.4.1.drv': 2 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/1ra360lfrs2hs8np9yjm75lhakfhj31k-openshot-qt-2.4.1.drv' failed
```
