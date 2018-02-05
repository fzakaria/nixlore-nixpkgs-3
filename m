From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] darktable: Removed unneeded dependencies, update Lua to 5.3
Date: Mon, 05 Feb 2018 08:41:30 +0000
Message-ID: <25133.c363016045@nixpkgs.nixlore.dev>
In-Reply-To: <25133@nixpkgs.nixlore.dev>
References: <25133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25133#issuecomment-363016045
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.gsc.io/?key=nixos/nixpkgs.25133&attempt_id=4c575566-58fc-4834-822e-835943c992a7)

Partial log (click to expand)
```
shrinking /nix/store/zrxspsi99frpizj0pd9py36d14f2fgrg-darktable-2.4.1/lib/darktable/plugins/libwatermark.so
shrinking /nix/store/zrxspsi99frpizj0pd9py36d14f2fgrg-darktable-2.4.1/lib/darktable/plugins/libgamma.so
shrinking /nix/store/zrxspsi99frpizj0pd9py36d14f2fgrg-darktable-2.4.1/lib/darktable/plugins/librawdenoise.so
shrinking /nix/store/zrxspsi99frpizj0pd9py36d14f2fgrg-darktable-2.4.1/lib/darktable/plugins/libtonemap.so
gzipping man pages under /nix/store/zrxspsi99frpizj0pd9py36d14f2fgrg-darktable-2.4.1/share/man/
strip is /nix/store/5qj61lcvzlap87rf6blvf8p577d482bv-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/zrxspsi99frpizj0pd9py36d14f2fgrg-darktable-2.4.1/lib  /nix/store/zrxspsi99frpizj0pd9py36d14f2fgrg-darktable-2.4.1/bin 
patching script interpreter paths in /nix/store/zrxspsi99frpizj0pd9py36d14f2fgrg-darktable-2.4.1
checking for references to /tmp/nix-build-darktable-2.4.1.drv-0 in /nix/store/zrxspsi99frpizj0pd9py36d14f2fgrg-darktable-2.4.1...
/nix/store/zrxspsi99frpizj0pd9py36d14f2fgrg-darktable-2.4.1
```
