From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aravis: init at 0.5.13
Date: Tue, 25 Sep 2018 04:15:29 +0000
Message-ID: <45274.c424201931@nixpkgs.nixlore.dev>
In-Reply-To: <45274@nixpkgs.nixlore.dev>
References: <45274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45274#issuecomment-424201931
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45274&attempt_id=bf8f074c-8a87-456d-bfcc-1158d2f83092)

Attempted: aravis

Partial log (click to expand)
```
patching script interpreter paths in /nix/store/4y20r6ssrqciqamzbgjigywky81sakir-aravis-0.5.13
checking for references to /build in /nix/store/4y20r6ssrqciqamzbgjigywky81sakir-aravis-0.5.13...
shrinking RPATHs of ELF executables and libraries in /nix/store/bb0dyshvd2mxhsc4gsr21aagbyki0zqw-aravis-0.5.13-lib
shrinking /nix/store/bb0dyshvd2mxhsc4gsr21aagbyki0zqw-aravis-0.5.13-lib/lib/gstreamer-1.0/libgstaravis-0.6.so
shrinking /nix/store/bb0dyshvd2mxhsc4gsr21aagbyki0zqw-aravis-0.5.13-lib/lib/libaravis-0.6.so.0.0.0
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/bb0dyshvd2mxhsc4gsr21aagbyki0zqw-aravis-0.5.13-lib/lib
patching script interpreter paths in /nix/store/bb0dyshvd2mxhsc4gsr21aagbyki0zqw-aravis-0.5.13-lib
checking for references to /build in /nix/store/bb0dyshvd2mxhsc4gsr21aagbyki0zqw-aravis-0.5.13-lib...
/nix/store/xas1bfs4g71jadnc9rdkv21jqdif09b3-aravis-0.5.13-bin
```
