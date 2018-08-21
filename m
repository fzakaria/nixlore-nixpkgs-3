From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libmbim: 1.16.0 -> 1.16.2
Date: Tue, 21 Aug 2018 17:49:42 +0000
Message-ID: <45201.c414762914@nixpkgs.nixlore.dev>
In-Reply-To: <45201@nixpkgs.nixlore.dev>
References: <45201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45201#issuecomment-414762914
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45201&attempt_id=28e27cfa-9987-44b7-aad4-4d009d77934e)

Attempted: modemmanager

Partial log (click to expand)
```
shrinking /nix/store/sy8bgds66vlkscapij3l9m6i0ihbx0pk-modem-manager-1.7.990/lib/ModemManager/libmm-plugin-generic.so
shrinking /nix/store/sy8bgds66vlkscapij3l9m6i0ihbx0pk-modem-manager-1.7.990/lib/libmm-glib.so.0.3.0
shrinking /nix/store/sy8bgds66vlkscapij3l9m6i0ihbx0pk-modem-manager-1.7.990/bin/mmcli
gzipping man pages under /nix/store/sy8bgds66vlkscapij3l9m6i0ihbx0pk-modem-manager-1.7.990/share/man/
/nix/store/8wl4dykwswy42wxj671b6k7vk2ydxg86-binutils-2.30/bin/strip is /nix/store/8wl4dykwswy42wxj671b6k7vk2ydxg86-binutils-2.30/bin/strip
stripping (with command /nix/store/8wl4dykwswy42wxj671b6k7vk2ydxg86-binutils-2.30/bin/strip and flags -S) in /nix/store/sy8bgds66vlkscapij3l9m6i0ihbx0pk-modem-manager-1.7.990/lib  /nix/store/sy8bgds66vlkscapij3l9m6i0ihbx0pk-modem-manager-1.7.990/bin  /nix/store/sy8bgds66vlkscapij3l9m6i0ihbx0pk-modem-manager-1.7.990/sbin
patching script interpreter paths in /nix/store/sy8bgds66vlkscapij3l9m6i0ihbx0pk-modem-manager-1.7.990
checking for references to /build in /nix/store/sy8bgds66vlkscapij3l9m6i0ihbx0pk-modem-manager-1.7.990...
moving /nix/store/sy8bgds66vlkscapij3l9m6i0ihbx0pk-modem-manager-1.7.990/sbin/* to /nix/store/sy8bgds66vlkscapij3l9m6i0ihbx0pk-modem-manager-1.7.990/bin
/nix/store/sy8bgds66vlkscapij3l9m6i0ihbx0pk-modem-manager-1.7.990
```
