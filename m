From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] can-isotp: init at 20180629
Date: Tue, 25 Sep 2018 04:43:52 +0000
Message-ID: <45767.c424205532@nixpkgs.nixlore.dev>
In-Reply-To: <45767@nixpkgs.nixlore.dev>
References: <45767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45767#issuecomment-424205532
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45767&attempt_id=24278128-98cd-4a8b-8130-c2c95692bc57)

Attempted: linuxPackages.can-isotp

Partial log (click to expand)
```
  INSTALL /build/source/net/can/can-isotp.ko
  DEPMOD  4.14.71
make[1]: Leaving directory '/nix/store/2qa673gq8hdfc4wv68zdkpdkxqjmn4x5-linux-4.14.71-dev/lib/modules/4.14.71/build'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/pi6b460zjhqblz38pdi65aj4i235p41z-can-isotp-20180629
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/pi6b460zjhqblz38pdi65aj4i235p41z-can-isotp-20180629/lib
patching script interpreter paths in /nix/store/pi6b460zjhqblz38pdi65aj4i235p41z-can-isotp-20180629
checking for references to /build in /nix/store/pi6b460zjhqblz38pdi65aj4i235p41z-can-isotp-20180629...
/nix/store/pi6b460zjhqblz38pdi65aj4i235p41z-can-isotp-20180629
```
