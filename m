From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nghttp2: 1.34.0 -> 1.35.0
Date: Sat, 24 Nov 2018 02:09:39 +0000
Message-ID: <50978.c441337473@nixpkgs.nixlore.dev>
In-Reply-To: <50978@nixpkgs.nixlore.dev>
References: <50978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50978#issuecomment-441337473
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50978&attempt_id=3faa634a-80e9-4fd5-ae43-fdb53cf3201c)

Attempted: nghttp2

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/kbc7wx4m6kipjkywq7890p3dnrfvvdvj-nghttp2-1.35.0-dev/lib
patching script interpreter paths in /nix/store/kbc7wx4m6kipjkywq7890p3dnrfvvdvj-nghttp2-1.35.0-dev
checking for references to /build/ in /nix/store/kbc7wx4m6kipjkywq7890p3dnrfvvdvj-nghttp2-1.35.0-dev...
shrinking RPATHs of ELF executables and libraries in /nix/store/6gc463lgqp95hy2pnyydkpr3imazs269-nghttp2-1.35.0-lib
shrinking /nix/store/6gc463lgqp95hy2pnyydkpr3imazs269-nghttp2-1.35.0-lib/lib/libnghttp2.so.14.17.1
strip is /nix/store/yyx28sl7a9n4xs9f82v0llpvrmryanan-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/6gc463lgqp95hy2pnyydkpr3imazs269-nghttp2-1.35.0-lib/lib
patching script interpreter paths in /nix/store/6gc463lgqp95hy2pnyydkpr3imazs269-nghttp2-1.35.0-lib
checking for references to /build/ in /nix/store/6gc463lgqp95hy2pnyydkpr3imazs269-nghttp2-1.35.0-lib...
/nix/store/vifbwfz78j0825b1xbpk2aixzgba9dn3-nghttp2-1.35.0-bin
```
