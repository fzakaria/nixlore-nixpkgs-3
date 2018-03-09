From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libav: remove /bin/sh dependencies
Date: Fri, 09 Mar 2018 00:03:31 +0000
Message-ID: <36583.c371667720@nixpkgs.nixlore.dev>
In-Reply-To: <36583@nixpkgs.nixlore.dev>
References: <36583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36583#issuecomment-371667720
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36583&attempt_id=a1957ff2-c1eb-4c1c-b5fa-cd2dfef7d29e)

Partial log (click to expand)
```
shrinking /nix/store/zixsmp9lx5v8pdc385q7mkpc1qng0hk4-libav-11.12/lib/libavresample.so.2.1.0
shrinking /nix/store/zixsmp9lx5v8pdc385q7mkpc1qng0hk4-libav-11.12/lib/libavcodec.so.56.1.0
shrinking /nix/store/zixsmp9lx5v8pdc385q7mkpc1qng0hk4-libav-11.12/lib/libavformat.so.56.1.0
shrinking /nix/store/zixsmp9lx5v8pdc385q7mkpc1qng0hk4-libav-11.12/lib/libavfilter.so.5.0.0
shrinking /nix/store/zixsmp9lx5v8pdc385q7mkpc1qng0hk4-libav-11.12/lib/libavdevice.so.55.0.0
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/zixsmp9lx5v8pdc385q7mkpc1qng0hk4-libav-11.12/lib
patching script interpreter paths in /nix/store/zixsmp9lx5v8pdc385q7mkpc1qng0hk4-libav-11.12
checking for references to /build in /nix/store/zixsmp9lx5v8pdc385q7mkpc1qng0hk4-libav-11.12...
/nix/store/f3q2skh16nhvbarv4d0pw96hzm7vyh97-libav-11.12-bin
```
