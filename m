From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] qutebrowser: 1.2.0 -> 1.3.1
Date: Sun, 03 Jun 2018 21:43:00 +0000
Message-ID: <41427.c394193770@nixpkgs.nixlore.dev>
In-Reply-To: <41427@nixpkgs.nixlore.dev>
References: <41427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41427#issuecomment-394193770
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41427&attempt_id=9471323b-2207-48fa-9d53-221f2299dd36)

Attempted: qutebrowser

Partial log (click to expand)
```
[5048/17378] STAMP obj/third_party/opus/gen_opus_shim.stamp
[5049/17378] CC obj/third_party/openmax_dl/dl/dl/omxSP_FFTInit_C_FC32.o
[5050/17378] STAMP obj/third_party/ffmpeg/ffmpeg_internal.inputdeps.stamp
[5051/17378] STAMP obj/third_party/opus/opus_shim.stamp
[5052/17378] CXX obj/third_party/icu/bundled_icuuc/unormcmp.o
[5053/17378] CXX obj/third_party/libyuv/libyuv_internal/rotate_gcc.o
building of '/nix/store/x2zm97hvgz0zz0mcvl4m0nx0bd2vj4ik-qtwebengine-5.10.1.drv' timed out after 3600 seconds
cannot build derivation '/nix/store/b6f2qqc38bbnk5xzphmvzn8rm60ckbfa-python3.6-PyQt-5.10.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/hcg65hzqlriwjp8xai92dxnfb1nzcbd2-qutebrowser-1.3.1.drv': 1 dependencies couldn't be built
error: build of '/nix/store/hcg65hzqlriwjp8xai92dxnfb1nzcbd2-qutebrowser-1.3.1.drv' failed
```
