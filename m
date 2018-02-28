From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pjsip: 2.7.1 -> 2.7.2
Date: Wed, 28 Feb 2018 12:39:16 +0000
Message-ID: <35968.c369227003@nixpkgs.nixlore.dev>
In-Reply-To: <35968@nixpkgs.nixlore.dev>
References: <35968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35968#issuecomment-369227003
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35968&attempt_id=2b230672-7a39-44a8-a51f-de104a3d272d)

Partial log (click to expand)
```
compilation terminated.
make[3]: *** [/build/pjproject-2.7.2/build/rules.mak:163: output/libwebrtc-aarch64-unknown-linux-gnu/modules/audio_processing/aec/aec_core_sse2.o] Error 1
make[3]: Leaving directory '/build/pjproject-2.7.2/third_party/build/webrtc'
make[2]: *** [Makefile:89: libwebrtc-aarch64-unknown-linux-gnu.a] Error 2
make[2]: Leaving directory '/build/pjproject-2.7.2/third_party/build/webrtc'
make[1]: *** [Makefile:7: all] Error 1
make[1]: Leaving directory '/build/pjproject-2.7.2/third_party/build'
make: *** [Makefile:14: all] Error 1
builder for '/nix/store/r23sm12dz1zw6ikq27ijy76j6mj12s63-pjsip-2.7.2.drv' failed with exit code 2
[31;1merror:[0m build of '/nix/store/r23sm12dz1zw6ikq27ijy76j6mj12s63-pjsip-2.7.2.drv' failed
```
