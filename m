From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libqmi: 1.20.0 -> 1.20.2
Date: Tue, 21 Aug 2018 17:48:17 +0000
Message-ID: <45206.c414762458@nixpkgs.nixlore.dev>
In-Reply-To: <45206@nixpkgs.nixlore.dev>
References: <45206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45206#issuecomment-414762458
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45206&attempt_id=d9b0e2fc-c18a-4997-b997-4ac9fb770bed)

Attempted: modemmanager

Partial log (click to expand)
```
shrinking /nix/store/svylwnlcskav78d5d7lfbiszl237vwb5-modem-manager-1.7.990/lib/ModemManager/libmm-plugin-generic.so
shrinking /nix/store/svylwnlcskav78d5d7lfbiszl237vwb5-modem-manager-1.7.990/lib/libmm-glib.so.0.3.0
shrinking /nix/store/svylwnlcskav78d5d7lfbiszl237vwb5-modem-manager-1.7.990/bin/mmcli
gzipping man pages under /nix/store/svylwnlcskav78d5d7lfbiszl237vwb5-modem-manager-1.7.990/share/man/
/nix/store/8wl4dykwswy42wxj671b6k7vk2ydxg86-binutils-2.30/bin/strip is /nix/store/8wl4dykwswy42wxj671b6k7vk2ydxg86-binutils-2.30/bin/strip
stripping (with command /nix/store/8wl4dykwswy42wxj671b6k7vk2ydxg86-binutils-2.30/bin/strip and flags -S) in /nix/store/svylwnlcskav78d5d7lfbiszl237vwb5-modem-manager-1.7.990/lib  /nix/store/svylwnlcskav78d5d7lfbiszl237vwb5-modem-manager-1.7.990/bin  /nix/store/svylwnlcskav78d5d7lfbiszl237vwb5-modem-manager-1.7.990/sbin
patching script interpreter paths in /nix/store/svylwnlcskav78d5d7lfbiszl237vwb5-modem-manager-1.7.990
checking for references to /build in /nix/store/svylwnlcskav78d5d7lfbiszl237vwb5-modem-manager-1.7.990...
moving /nix/store/svylwnlcskav78d5d7lfbiszl237vwb5-modem-manager-1.7.990/sbin/* to /nix/store/svylwnlcskav78d5d7lfbiszl237vwb5-modem-manager-1.7.990/bin
/nix/store/svylwnlcskav78d5d7lfbiszl237vwb5-modem-manager-1.7.990
```
