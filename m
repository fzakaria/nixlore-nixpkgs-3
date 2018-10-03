From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pjsip: 2.7.2 -> 2.8
Date: Wed, 03 Oct 2018 11:38:33 +0000
Message-ID: <47735.c426604964@nixpkgs.nixlore.dev>
In-Reply-To: <47735@nixpkgs.nixlore.dev>
References: <47735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47735#issuecomment-426604964
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47735&attempt_id=9fa7370b-7df9-4473-bd6f-9a7be6f9222c)

Attempted: pjsip

Partial log (click to expand)
```
compilation terminated.
make[3]: *** [/build/pjproject-2.8/build/rules.mak:163: output/libwebrtc-aarch64-unknown-linux-gnu/modules/audio_processing/aec/aec_core_sse2.o] Error 1
make[3]: Leaving directory '/build/pjproject-2.8/third_party/build/webrtc'
make[2]: *** [Makefile:89: libwebrtc-aarch64-unknown-linux-gnu.a] Error 2
make[2]: Leaving directory '/build/pjproject-2.8/third_party/build/webrtc'
make[1]: *** [Makefile:7: all] Error 1
make[1]: Leaving directory '/build/pjproject-2.8/third_party/build'
make: *** [Makefile:14: all] Error 1
builder for '/nix/store/5brj282vy29pnaqp6lv8y9jhgqvnck9v-pjsip-2.8.drv' failed with exit code 2
error: build of '/nix/store/5brj282vy29pnaqp6lv8y9jhgqvnck9v-pjsip-2.8.drv' failed
```
