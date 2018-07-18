From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] esptool-ck: 0.4.11 -> 0.4.13
Date: Wed, 18 Jul 2018 22:28:04 +0000
Message-ID: <43772.c406093973@nixpkgs.nixlore.dev>
In-Reply-To: <43772@nixpkgs.nixlore.dev>
References: <43772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43772#issuecomment-406093973
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43772&attempt_id=786932e8-54a9-4cd3-8b15-1ea0ff1c4138)

Attempted: esptool-ck

Partial log (click to expand)
```
|| -strip esptool
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/giwb1lx8nb7lyqh41ax1z92r2fdn4hcs-esptool-ck-0.4.13
shrinking /nix/store/giwb1lx8nb7lyqh41ax1z92r2fdn4hcs-esptool-ck-0.4.13/bin/esptool
strip is /nix/store/90vmpr41dzsx350k5argycaf693hnl1l-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/giwb1lx8nb7lyqh41ax1z92r2fdn4hcs-esptool-ck-0.4.13/bin
patching script interpreter paths in /nix/store/giwb1lx8nb7lyqh41ax1z92r2fdn4hcs-esptool-ck-0.4.13
checking for references to /build in /nix/store/giwb1lx8nb7lyqh41ax1z92r2fdn4hcs-esptool-ck-0.4.13...
/nix/store/giwb1lx8nb7lyqh41ax1z92r2fdn4hcs-esptool-ck-0.4.13
```
