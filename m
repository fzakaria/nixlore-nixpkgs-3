From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] seafile-client: 6.2.2 -> 6.2.3
Date: Mon, 30 Jul 2018 23:12:05 +0000
Message-ID: <44247.c409041755@nixpkgs.nixlore.dev>
In-Reply-To: <44247@nixpkgs.nixlore.dev>
References: <44247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44247#issuecomment-409041755
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44247&attempt_id=26ee8dc6-4291-4941-a448-5cde464a09c4)

Attempted: seafile-client, seafile-shared

Partial log (click to expand)
```
[6905/16620] STAMP obj/third_party/webrtc/rtc_base/rtc_base_approved_generic.inputdeps.stamp
[6906/16620] STAMP obj/third_party/webrtc/rtc_base/rtc_base_generic.inputdeps.stamp
[6907/16620] CXX obj/third_party/webrtc/p2p/rtc_p2p/portallocator.o
[6908/16620] CXX obj/third_party/webrtc/p2p/rtc_p2p/relayport.o
[6909/16620] CXX obj/third_party/webrtc/pc/peerconnection/mediastreamobserver.o
[6910/16620] CXX obj/third_party/webrtc/pc/peerconnection/sctputils.o
[6911/16620] CXX obj/third_party/webrtc/p2p/rtc_p2p/tcpport.o
building of '/nix/store/3kd7fwwh5jbqajjir6q7zc1ra1c03qvy-qtwebengine-5.11.1.drv' timed out after 3600 seconds
cannot build derivation '/nix/store/j11da2qvs4x4izbrbvf2gp7vypk8q3a6-seafile-client-6.2.3.drv': 1 dependencies couldn't be built
error: build of '/nix/store/j11da2qvs4x4izbrbvf2gp7vypk8q3a6-seafile-client-6.2.3.drv' failed
```
