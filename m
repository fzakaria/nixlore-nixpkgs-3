From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] amarok: 2.8.91-20170228 -> 2.9.0-20180618
Date: Wed, 27 Jun 2018 05:43:36 +0000
Message-ID: <42639.c400549568@nixpkgs.nixlore.dev>
In-Reply-To: <42639@nixpkgs.nixlore.dev>
References: <42639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42639#issuecomment-400549568
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42639&attempt_id=f45321d3-d33e-4a5a-9c83-1fe7e3a4f75a)

Attempted: amarok

Partial log (click to expand)
```
[6772/16620] CXX obj/third_party/webrtc/modules/audio_coding/isac_common/locked_bandwidth_info.o
[6773/16620] CXX obj/third_party/webrtc/modules/video_processing/video_processing/denoiser_filter.o
[6774/16620] CXX obj/third_party/webrtc/modules/video_coding/webrtc_vp8/default_temporal_layers.o
[6775/16620] CXX obj/third_party/webrtc/modules/video_coding/webrtc_vp9/vp9_impl.o
[6776/16620] STAMP obj/third_party/webrtc/pc/rtc_pc_base.inputdeps.stamp
[6777/16620] CXX obj/third_party/webrtc/modules/video_processing/video_processing/denoiser_filter_c.o
[6778/16620] CXX obj/third_party/webrtc/modules/video_processing/video_processing/noise_estimation.o
building of '/nix/store/dpmlnvn2i8w2mw96can6k08pdbp4444c-qtwebengine-5.11.0.drv' timed out after 3600 seconds
cannot build derivation '/nix/store/lf62xkmfdqg3k9kqbs93d3v16894sy55-amarok-2.9.0-20180618.drv': 1 dependencies couldn't be built
error: build of '/nix/store/lf62xkmfdqg3k9kqbs93d3v16894sy55-amarok-2.9.0-20180618.drv' failed
```
