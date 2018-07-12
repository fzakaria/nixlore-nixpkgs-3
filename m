From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] seafile-client: 6.2.1 -> 6.2.2
Date: Thu, 12 Jul 2018 11:05:52 +0000
Message-ID: <43407.c404475854@nixpkgs.nixlore.dev>
In-Reply-To: <43407@nixpkgs.nixlore.dev>
References: <43407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43407#issuecomment-404475854
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43407&attempt_id=6426079f-02e1-4838-bc9e-f1fdddbc935e)

Attempted: seafile-client, seafile-shared

Partial log (click to expand)
```
[7299/16620] CXX obj/skia/skia/SkSwizzle.o
[7300/16620] CXX obj/skia/skia/SkStream.o
[7301/16620] CXX obj/third_party/webrtc/pc/peerconnection/webrtcsessiondescriptionfactory.o
[7302/16620] CXX obj/third_party/webrtc/rtc_base/rtc_base_generic/ifaddrs_converter.o
[7303/16620] CXX obj/skia/skia/SkTime.o
[7304/16620] CXX obj/skia/skia/SkVertState.o
[7305/16620] CXX obj/skia/skia/SkTypeface.o
building of '/nix/store/9xhc0p79i75c1qbaf4mi9wz78b3x209c-qtwebengine-5.11.1.drv' timed out after 3600 seconds
cannot build derivation '/nix/store/1rscc9z22cbwgmcgid1fhxax01iiv9jn-seafile-client-6.2.2.drv': 1 dependencies couldn't be built
error: build of '/nix/store/1rscc9z22cbwgmcgid1fhxax01iiv9jn-seafile-client-6.2.2.drv' failed
```
