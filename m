From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tribler: 7.0.0rc3 -> 7.0.1
Date: Wed, 28 Feb 2018 22:31:52 +0000
Message-ID: <36124.c369406722@nixpkgs.nixlore.dev>
In-Reply-To: <36124@nixpkgs.nixlore.dev>
References: <36124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36124#issuecomment-369406722
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36124&attempt_id=bc858eaf-c8ea-4925-b7a9-35fb752dee93)

Partial log (click to expand)
```
[5067/17378] CXX obj/third_party/libyuv/libyuv_neon/rotate_neon.o
[5068/17378] CXX obj/third_party/libyuv/libyuv_internal/planar_functions.o
[5069/17378] CXX obj/third_party/libyuv/libyuv_internal/rotate_common.o
[5070/17378] CXX obj/third_party/libyuv/libyuv_internal/cpu_id.o
[5071/17378] CXX obj/third_party/libyuv/libyuv_neon/scale_neon64.o
[5072/17378] CXX obj/third_party/libyuv/libyuv_neon/rotate_neon64.o
building of '/nix/store/pwq8dpxp76ka2jri87bdhn2hclq3l5q7-qtwebengine-5.10.1.drv' timed out after 3600 seconds
cannot build derivation '/nix/store/41ydmq7dpjjdkzli60ba95bly8nyydg6-python2.7-PyQt-5.10.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/4irscbn0s4sgivjg8pi2cnpc7j6jm10k-tribler-7.0.1.drv': 2 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/4irscbn0s4sgivjg8pi2cnpc7j6jm10k-tribler-7.0.1.drv' failed
```
