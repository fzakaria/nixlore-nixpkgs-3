From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] librealsense: 2.11.0 -> 2.11.1
Date: Mon, 21 May 2018 00:10:19 +0000
Message-ID: <40851.c390523601@nixpkgs.nixlore.dev>
In-Reply-To: <40851@nixpkgs.nixlore.dev>
References: <40851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40851#issuecomment-390523601
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40851&attempt_id=a2408822-0e51-40a4-ad22-133113bbe1a8)

Attempted: librealsense

Partial log (click to expand)
```
ldconfig: Can't create temporary cache file /nix/store/27x7pinqdsl9f3rpbm8bsszd9fhwq266-glibc-2.27/etc/ld.so.cache~: Permission denied
-- Installing: /nix/store/qyy6s8nbpifg33h0hvnpf3fizwdycpvz-librealsense-2.11.1/lib/librealsense-file.a
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/qyy6s8nbpifg33h0hvnpf3fizwdycpvz-librealsense-2.11.1
shrinking /nix/store/qyy6s8nbpifg33h0hvnpf3fizwdycpvz-librealsense-2.11.1/lib/librealsense2.so.2.11.1
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/qyy6s8nbpifg33h0hvnpf3fizwdycpvz-librealsense-2.11.1/lib
patching script interpreter paths in /nix/store/qyy6s8nbpifg33h0hvnpf3fizwdycpvz-librealsense-2.11.1
checking for references to /build in /nix/store/qyy6s8nbpifg33h0hvnpf3fizwdycpvz-librealsense-2.11.1...
/nix/store/qyy6s8nbpifg33h0hvnpf3fizwdycpvz-librealsense-2.11.1
```
