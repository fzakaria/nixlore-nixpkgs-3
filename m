From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpd_clientlib: 2.15 -> 2.16
Date: Sun, 14 Oct 2018 14:44:31 +0000
Message-ID: <48412.c429632119@nixpkgs.nixlore.dev>
In-Reply-To: <48412@nixpkgs.nixlore.dev>
References: <48412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48412#issuecomment-429632119
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48412&attempt_id=895ead1d-ebd4-4aa7-add0-0dbf3860c0f0)

Attempted: mpd_clientlib

Partial log (click to expand)
```
Installing /build/source/vapi/libmpdclient.vapi to /nix/store/f2inyx23jpqkngwvqabcpv2s258x8zlz-libmpdclient-2.16/share/vala/vapi
Installing /build/source/build/meson-private/libmpdclient.pc to /nix/store/f2inyx23jpqkngwvqabcpv2s258x8zlz-libmpdclient-2.16/lib/pkgconfig
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/f2inyx23jpqkngwvqabcpv2s258x8zlz-libmpdclient-2.16
shrinking /nix/store/f2inyx23jpqkngwvqabcpv2s258x8zlz-libmpdclient-2.16/lib/libmpdclient.so.2.16
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/f2inyx23jpqkngwvqabcpv2s258x8zlz-libmpdclient-2.16/lib
patching script interpreter paths in /nix/store/f2inyx23jpqkngwvqabcpv2s258x8zlz-libmpdclient-2.16
checking for references to /build in /nix/store/f2inyx23jpqkngwvqabcpv2s258x8zlz-libmpdclient-2.16...
/nix/store/f2inyx23jpqkngwvqabcpv2s258x8zlz-libmpdclient-2.16
```
