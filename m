From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] urh: 2.1.0 -> 2.1.1
Date: Sat, 23 Jun 2018 18:51:26 +0000
Message-ID: <42437.c399700765@nixpkgs.nixlore.dev>
In-Reply-To: <42437@nixpkgs.nixlore.dev>
References: <42437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42437#issuecomment-399700765
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42437&attempt_id=dde9b29f-d381-45eb-9ac0-0caa43004d6c)

Attempted: urh

Partial log (click to expand)
```
[6797/16620] CXX obj/third_party/webrtc/modules/video_coding/video_coding/protection_bitrate_calculator.o
[6798/16620] CXX obj/third_party/webrtc/modules/rtp_rtcp/rtp_rtcp_format/rtp_packet.o
[6799/16620] CXX obj/third_party/webrtc/p2p/rtc_p2p/pseudotcp.o
[6800/16620] CXX obj/third_party/re2/bundled_re2/dfa.o
[6801/16620] CXX obj/components/leveldb/lib/leveldb_mojo_proxy.o
building of '/nix/store/8wmgjbxvardfm2j4zznwlq7bg7ggvwh4-qtwebengine-5.11.0.drv' timed out after 3600 seconds
building of '/nix/store/myi7zvnlfnni7i4fssza16idhwvg8ypv-qtwebkit-5.212-alpha-01-26-2018.drv' timed out after 3600 seconds
cannot build derivation '/nix/store/kjyckq8js7jmk3zf2ilwca5zks72xa6c-python3.6-PyQt-5.10.1.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/7bn7hcnlj0sw78j1yniqsb5jmwzbanii-urh-2.1.1.drv': 2 dependencies couldn't be built
error: build of '/nix/store/7bn7hcnlj0sw78j1yniqsb5jmwzbanii-urh-2.1.1.drv' failed
```
