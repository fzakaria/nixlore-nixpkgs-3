From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libf2c: 20100903 -> 20130927
Date: Fri, 09 Mar 2018 06:09:46 +0000
Message-ID: <36607.c371722908@nixpkgs.nixlore.dev>
In-Reply-To: <36607@nixpkgs.nixlore.dev>
References: <36607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36607#issuecomment-371722908
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36607&attempt_id=c7e752fc-ed8d-44f5-9ec2-bde14151effb)

Partial log (click to expand)
```
ar: creating libf2c.a
ranlib libf2c.a
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/x6vp01qr6ris8w8i3rfw1fwdhj2jy0sq-libf2c-20130927
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/x6vp01qr6ris8w8i3rfw1fwdhj2jy0sq-libf2c-20130927/lib
patching script interpreter paths in /nix/store/x6vp01qr6ris8w8i3rfw1fwdhj2jy0sq-libf2c-20130927
checking for references to /build in /nix/store/x6vp01qr6ris8w8i3rfw1fwdhj2jy0sq-libf2c-20130927...
/nix/store/x6vp01qr6ris8w8i3rfw1fwdhj2jy0sq-libf2c-20130927
```
