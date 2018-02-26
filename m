From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dlib: 19.8 -> 19.9
Date: Mon, 26 Feb 2018 06:01:23 +0000
Message-ID: <35617.c368399021@nixpkgs.nixlore.dev>
In-Reply-To: <35617@nixpkgs.nixlore.dev>
References: <35617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35617#issuecomment-368399021
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35617&attempt_id=047f41e4-b9ed-4cdb-95cb-0ba68197b6ae)

Partial log (click to expand)
```
-- Installing: /nix/store/m3l0f18i7mw50wbn51v817g2icaaprkd-dlib-19.9/lib/cmake/dlib/dlibConfig.cmake
-- Installing: /nix/store/m3l0f18i7mw50wbn51v817g2icaaprkd-dlib-19.9/lib/cmake/dlib/dlibConfigVersion.cmake
-- Installing: /nix/store/m3l0f18i7mw50wbn51v817g2icaaprkd-dlib-19.9/lib/pkgconfig/dlib-1.pc
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/m3l0f18i7mw50wbn51v817g2icaaprkd-dlib-19.9
shrinking /nix/store/m3l0f18i7mw50wbn51v817g2icaaprkd-dlib-19.9/lib/libdlib.so.19.9.0
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/m3l0f18i7mw50wbn51v817g2icaaprkd-dlib-19.9/lib 
patching script interpreter paths in /nix/store/m3l0f18i7mw50wbn51v817g2icaaprkd-dlib-19.9
checking for references to /tmp/nix-build-dlib-19.9.drv-0 in /nix/store/m3l0f18i7mw50wbn51v817g2icaaprkd-dlib-19.9...
```
