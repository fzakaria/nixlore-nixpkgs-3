From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tribler: 7.0.0-rc3 -> 7.0.1
Date: Wed, 28 Feb 2018 23:31:59 +0000
Message-ID: <36065.c369420799@nixpkgs.nixlore.dev>
In-Reply-To: <36065@nixpkgs.nixlore.dev>
References: <36065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36065#issuecomment-369420799
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36065&attempt_id=580e13c9-aefb-4456-b65d-26c10da8cf13)

Partial log (click to expand)
```
[5086/17378] CXX obj/third_party/icu/bundled_icuuc/charstr.o
[5087/17378] CXX obj/third_party/icu/bundled_icuuc/resbund_cnv.o
[5088/17378] CC obj/third_party/openmax_dl/dl/dl/omxSP_FFTInv_CToC_FC32.o
[5089/17378] CC obj/third_party/openmax_dl/dl/dl/armSP_FFT_S32TwiddleTable.o
[5090/17378] CC obj/third_party/libvpx/bundled_libvpx/idct32x32_1_add_neon.o
[5091/17378] CXX obj/third_party/libyuv/libyuv_internal/row_common.o
building of '/nix/store/pwq8dpxp76ka2jri87bdhn2hclq3l5q7-qtwebengine-5.10.1.drv' timed out after 3600 seconds
cannot build derivation '/nix/store/41ydmq7dpjjdkzli60ba95bly8nyydg6-python2.7-PyQt-5.10.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/4irscbn0s4sgivjg8pi2cnpc7j6jm10k-tribler-7.0.1.drv': 2 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/4irscbn0s4sgivjg8pi2cnpc7j6jm10k-tribler-7.0.1.drv' failed
```
