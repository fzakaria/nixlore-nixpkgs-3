From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nanomsg: 1.0.0 -> 1.1.2
Date: Wed, 28 Feb 2018 07:24:53 +0000
Message-ID: <35915.c369145439@nixpkgs.nixlore.dev>
In-Reply-To: <35915@nixpkgs.nixlore.dev>
References: <35915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35915#issuecomment-369145439
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35915&attempt_id=2a83dbcb-fa54-4aea-b13a-0b1261f7c169)

Partial log (click to expand)
```
-- Set runtime path of "/nix/store/rmxhbhc51xk3wg9n939s8kh8ybhxr5qq-nanomsg-1.1.2/lib/libnanomsg.so.5.1.0" to "/nix/store/rmxhbhc51xk3wg9n939s8kh8ybhxr5qq-nanomsg-1.1.2//nix/store/rmxhbhc51xk3wg9n939s8kh8ybhxr5qq-nanomsg-1.1.2/lib"
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/rmxhbhc51xk3wg9n939s8kh8ybhxr5qq-nanomsg-1.1.2
shrinking /nix/store/rmxhbhc51xk3wg9n939s8kh8ybhxr5qq-nanomsg-1.1.2/lib/libnanomsg.so.5.1.0
shrinking /nix/store/rmxhbhc51xk3wg9n939s8kh8ybhxr5qq-nanomsg-1.1.2/bin/nanocat
strip is /nix/store/viv0il4zpdqj4p7yamwbmn2k9pb8dcnv-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/rmxhbhc51xk3wg9n939s8kh8ybhxr5qq-nanomsg-1.1.2/lib  /nix/store/rmxhbhc51xk3wg9n939s8kh8ybhxr5qq-nanomsg-1.1.2/bin
patching script interpreter paths in /nix/store/rmxhbhc51xk3wg9n939s8kh8ybhxr5qq-nanomsg-1.1.2
checking for references to /build in /nix/store/rmxhbhc51xk3wg9n939s8kh8ybhxr5qq-nanomsg-1.1.2...
/nix/store/rmxhbhc51xk3wg9n939s8kh8ybhxr5qq-nanomsg-1.1.2
```
