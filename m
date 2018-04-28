From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] quassel: 0.12.4 -> 0.12.5 (fixes RCE & remote crash)
Date: Sat, 28 Apr 2018 10:02:50 +0000
Message-ID: <39643.c385162020@nixpkgs.nixlore.dev>
In-Reply-To: <39643@nixpkgs.nixlore.dev>
References: <39643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39643#issuecomment-385162020
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39643&attempt_id=00d00995-251e-43e9-aca5-f166c7271500)

Attempted: quassel

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/l8hnhm0hj5xzma7m3dxnpc46syi9rlbb-quassel-kf5-0.12.5
shrinking /nix/store/l8hnhm0hj5xzma7m3dxnpc46syi9rlbb-quassel-kf5-0.12.5/bin/.quassel-wrapped
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/l8hnhm0hj5xzma7m3dxnpc46syi9rlbb-quassel-kf5-0.12.5/bin
patching script interpreter paths in /nix/store/l8hnhm0hj5xzma7m3dxnpc46syi9rlbb-quassel-kf5-0.12.5
/nix/store/l8hnhm0hj5xzma7m3dxnpc46syi9rlbb-quassel-kf5-0.12.5/share/quassel/scripts/inxi: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/bash"
checking for references to /build in /nix/store/l8hnhm0hj5xzma7m3dxnpc46syi9rlbb-quassel-kf5-0.12.5...
postPatchMkspecs
/nix/store/l8hnhm0hj5xzma7m3dxnpc46syi9rlbb-quassel-kf5-0.12.5
```
