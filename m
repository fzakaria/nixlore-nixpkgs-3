From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cadence: init at 0.9.0
Date: Wed, 01 Aug 2018 02:59:05 +0000
Message-ID: <44281.c409433553@nixpkgs.nixlore.dev>
In-Reply-To: <44281@nixpkgs.nixlore.dev>
References: <44281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44281#issuecomment-409433553
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44281&attempt_id=67c38c7e-a04a-4917-ad0f-f141360331f3)

Attempted: cadence

Partial log (click to expand)
```
[6893/16620] CXX obj/third_party/webrtc/p2p/libstunprober/stunprober.o
[6894/16620] CXX obj/third_party/webrtc/p2p/rtc_p2p/stun.o
[6895/16620] CXX obj/third_party/webrtc/p2p/rtc_p2p/stunrequest.o
[6896/16620] CXX obj/third_party/webrtc/p2p/rtc_p2p/pseudotcp.o
[6897/16620] CXX obj/third_party/webrtc/p2p/rtc_p2p/portallocator.o
[6898/16620] CXX obj/third_party/webrtc/p2p/rtc_p2p/dtlstransport.o
building of '/nix/store/3kd7fwwh5jbqajjir6q7zc1ra1c03qvy-qtwebengine-5.11.1.drv' timed out after 3600 seconds
cannot build derivation '/nix/store/s97r7fq8p8in3blhz0vqi6iy8k7rgxkj-python3.6-PyQt-5.10.1.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/v8rydvyg812zr59symkm23biskfyqqfz-cadence.drv': 1 dependencies couldn't be built
error: build of '/nix/store/v8rydvyg812zr59symkm23biskfyqqfz-cadence.drv' failed
```
