From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eudev: 3.2.5 -> 3.2.6
Date: Thu, 20 Sep 2018 22:32:18 +0000
Message-ID: <47069.c423355534@nixpkgs.nixlore.dev>
In-Reply-To: <47069@nixpkgs.nixlore.dev>
References: <47069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47069#issuecomment-423355534
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47069&attempt_id=b4c582a3-1964-4c79-8af6-82115ad0e430)

Attempted: eudev

Partial log (click to expand)
```
shrinking /nix/store/4lc3yycfjz4zjc92cfqbbb12853fslb1-eudev-3.2.6/lib/udev/mtd_probe
shrinking /nix/store/4lc3yycfjz4zjc92cfqbbb12853fslb1-eudev-3.2.6/lib/udev/v4l_id
shrinking /nix/store/4lc3yycfjz4zjc92cfqbbb12853fslb1-eudev-3.2.6/lib/udev/cdrom_id
shrinking /nix/store/4lc3yycfjz4zjc92cfqbbb12853fslb1-eudev-3.2.6/sbin/udevd
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/4lc3yycfjz4zjc92cfqbbb12853fslb1-eudev-3.2.6/lib  /nix/store/4lc3yycfjz4zjc92cfqbbb12853fslb1-eudev-3.2.6/bin  /nix/store/4lc3yycfjz4zjc92cfqbbb12853fslb1-eudev-3.2.6/sbin
/nix/store/4lc3yycfjz4zjc92cfqbbb12853fslb1-eudev-3.2.6
patching script interpreter paths in /nix/store/4lc3yycfjz4zjc92cfqbbb12853fslb1-eudev-3.2.6
checking for references to /build in /nix/store/4lc3yycfjz4zjc92cfqbbb12853fslb1-eudev-3.2.6...
moving /nix/store/4lc3yycfjz4zjc92cfqbbb12853fslb1-eudev-3.2.6/sbin/* to /nix/store/4lc3yycfjz4zjc92cfqbbb12853fslb1-eudev-3.2.6/bin
```
