From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libcec_platform: 2.0.1 -> 2.1.0.1
Date: Wed, 21 Mar 2018 08:15:03 +0000
Message-ID: <37539.c374860816@nixpkgs.nixlore.dev>
In-Reply-To: <37539@nixpkgs.nixlore.dev>
References: <37539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37539#issuecomment-374860816
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37539&attempt_id=285071a7-96e2-49d2-b67b-f6ed8a592f8a)

Attempted: libcec_platform

Partial log (click to expand)
```
-- Installing: /nix/store/klb1bvsf1az785f2jzvsg5g0sxs8g4l3-p8-platform-2.1.0.1/include/p8-platform/util/util.h
-- Installing: /nix/store/klb1bvsf1az785f2jzvsg5g0sxs8g4l3-p8-platform-2.1.0.1/lib/pkgconfig/p8-platform.pc
-- Installing: /nix/store/klb1bvsf1az785f2jzvsg5g0sxs8g4l3-p8-platform-2.1.0.1/lib/p8-platform/p8-platform-config.cmake
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/klb1bvsf1az785f2jzvsg5g0sxs8g4l3-p8-platform-2.1.0.1
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/klb1bvsf1az785f2jzvsg5g0sxs8g4l3-p8-platform-2.1.0.1/lib
patching script interpreter paths in /nix/store/klb1bvsf1az785f2jzvsg5g0sxs8g4l3-p8-platform-2.1.0.1
checking for references to /build in /nix/store/klb1bvsf1az785f2jzvsg5g0sxs8g4l3-p8-platform-2.1.0.1...
/nix/store/klb1bvsf1az785f2jzvsg5g0sxs8g4l3-p8-platform-2.1.0.1
```
