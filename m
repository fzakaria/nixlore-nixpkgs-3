From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] misc packages: Fewer crossAttrs
Date: Thu, 10 May 2018 20:39:22 +0000
Message-ID: <40294.c388178478@nixpkgs.nixlore.dev>
In-Reply-To: <40294@nixpkgs.nixlore.dev>
References: <40294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40294#issuecomment-388178478
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40294&attempt_id=07ed5382-e699-406d-b1ab-70e0871e81f3)

Attempted: gcc, groff, libmsgpack, libpcap, librsync, libvpx, tcpdump

Partial log (click to expand)
```
checking for references to /build in /nix/store/iacbkznm6bikgqqpg2zalrfxa2ja47x2-libarchive-3.3.2-lib...
shrinking RPATHs of ELF executables and libraries in /nix/store/fw1dhr8sfxvw8fml03afhwi56c46gbi4-libarchive-3.3.2-dev
strip is /nix/store/w5sr51ad8kkm1smf8pxz5nfca271vzkw-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/fw1dhr8sfxvw8fml03afhwi56c46gbi4-libarchive-3.3.2-dev/lib
patching script interpreter paths in /nix/store/fw1dhr8sfxvw8fml03afhwi56c46gbi4-libarchive-3.3.2-dev
checking for references to /build in /nix/store/fw1dhr8sfxvw8fml03afhwi56c46gbi4-libarchive-3.3.2-dev...
cannot build derivation '/nix/store/16iznyc7bzrrv5irxk9bx1q573s246d3-cmake-3.10.2.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/glgapwmn88b0is2mcv4qm6079hgakxfl-libmsgpack-2.1.5.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/jjjzq3fddw46iq2srbkqk5pdwxz0i1b9-librsync-2.0.2.drv': 1 dependencies couldn't be built
error: build of '/nix/store/glgapwmn88b0is2mcv4qm6079hgakxfl-libmsgpack-2.1.5.drv', '/nix/store/jjjzq3fddw46iq2srbkqk5pdwxz0i1b9-librsync-2.0.2.drv' failed
```
