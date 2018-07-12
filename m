From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] radare2-cutter: don't wrap, shouldn't be needed (and might be wrong)
Date: Thu, 12 Jul 2018 19:24:48 +0000
Message-ID: <43425.c404623411@nixpkgs.nixlore.dev>
In-Reply-To: <43425@nixpkgs.nixlore.dev>
References: <43425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43425#issuecomment-404623411
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43425&attempt_id=d6507297-b638-45e6-8e2d-eb99dd1a86a4)

Attempted: radare2-cutter

Partial log (click to expand)
```
[6972/16620] CXX obj/third_party/webrtc/rtc_base/rtc_base_generic/crc32.o
[6973/16620] CXX obj/third_party/webrtc/pc/rtc_pc_base/srtptransport.o
[6974/16620] CXX obj/third_party/webrtc/rtc_base/rtc_base_approved_generic/platform_thread.o
[6975/16620] STAMP obj/third_party/webrtc/rtc_base/sanitizer.stamp
[6976/16620] CXX obj/third_party/webrtc/rtc_base/rtc_base_approved_generic/file_posix.o
[6977/16620] CXX obj/third_party/webrtc/p2p/rtc_p2p/icetransportinternal.o
[6978/16620] CXX obj/third_party/webrtc/pc/rtc_pc_base/channelmanager.o
building of '/nix/store/9xhc0p79i75c1qbaf4mi9wz78b3x209c-qtwebengine-5.11.1.drv' timed out after 3600 seconds
cannot build derivation '/nix/store/2hj86vpkkkn44lz1kwg121w54b4bj0k0-radare2-cutter-1.5.drv': 1 dependencies couldn't be built
error: build of '/nix/store/2hj86vpkkkn44lz1kwg121w54b4bj0k0-radare2-cutter-1.5.drv' failed
```
