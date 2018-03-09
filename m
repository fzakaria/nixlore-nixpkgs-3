From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] yate: patch shebangs in configure
Date: Fri, 09 Mar 2018 14:27:25 +0000
Message-ID: <36651.c371826806@nixpkgs.nixlore.dev>
In-Reply-To: <36651@nixpkgs.nixlore.dev>
References: <36651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36651#issuecomment-371826806
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36651&attempt_id=bffe07e3-2fff-4418-aad7-8d615907fcaa)

Partial log (click to expand)
```
./typedefs.h:104:2: error: #error Please add support for your architecture in typedefs.h
 #error Please add support for your architecture in typedefs.h
  ^~~~~
make[2]: *** [Makefile:260: audio/common/resampler/resampler.o] Error 1
make[2]: Leaving directory '/build/yate/libs/miniwebrtc'
make[1]: *** [Makefile:425: ../libs/miniwebrtc/libminiwebrtc.a] Error 2
make[1]: Leaving directory '/build/yate/modules'
make: *** [Makefile:185: modules] Error 2
builder for '/nix/store/ayqkwmba8nmk7128q3pdkkg0kncv5gn1-yate-5.4.2-1.drv' failed with exit code 2
[31;1merror:[0m build of '/nix/store/ayqkwmba8nmk7128q3pdkkg0kncv5gn1-yate-5.4.2-1.drv' failed
```
