From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kubernetes: 1.11.3 -> 1.12.0
Date: Sun, 30 Sep 2018 16:55:39 +0000
Message-ID: <47560.c425734805@nixpkgs.nixlore.dev>
In-Reply-To: <47560@nixpkgs.nixlore.dev>
References: <47560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47560#issuecomment-425734805
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47560&attempt_id=1e331f71-d611-4972-a30a-ae25828ece89)

Attempted: kubernetes

Partial log (click to expand)
```
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/v4j3dj2x2bln0qrgvip6vyxg7aw1047v-kubernetes-1.12.0-man
checking for references to /build in /nix/store/v4j3dj2x2bln0qrgvip6vyxg7aw1047v-kubernetes-1.12.0-man...
shrinking RPATHs of ELF executables and libraries in /nix/store/96hd5zhzd4r1sfnmlw763bkff84mn0dk-kubernetes-1.12.0-pause
shrinking /nix/store/96hd5zhzd4r1sfnmlw763bkff84mn0dk-kubernetes-1.12.0-pause/bin/pause
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/96hd5zhzd4r1sfnmlw763bkff84mn0dk-kubernetes-1.12.0-pause/bin
patching script interpreter paths in /nix/store/96hd5zhzd4r1sfnmlw763bkff84mn0dk-kubernetes-1.12.0-pause
checking for references to /build in /nix/store/96hd5zhzd4r1sfnmlw763bkff84mn0dk-kubernetes-1.12.0-pause...
/nix/store/q2zim1ysf53kdcpdl5f1f2x86bdasw8m-kubernetes-1.12.0
```
