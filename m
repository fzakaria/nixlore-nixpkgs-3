From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] connman: fix build with upstream patch
Date: Fri, 23 Feb 2018 04:12:50 +0000
Message-ID: <35333.c367904767@nixpkgs.nixlore.dev>
In-Reply-To: <35333@nixpkgs.nixlore.dev>
References: <35333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35333#issuecomment-367904767
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35333&attempt_id=9f103251-5020-47eb-8ecb-6676b2d2a0a4)

Partial log (click to expand)
```
shrinking /nix/store/l0wkqxirgxgnf9d2xnva4p4qb6p7mapx-connman-1.35/lib/connman/scripts/openvpn-script
shrinking /nix/store/l0wkqxirgxgnf9d2xnva4p4qb6p7mapx-connman-1.35/lib/connman/scripts/libppp-plugin.so
shrinking /nix/store/l0wkqxirgxgnf9d2xnva4p4qb6p7mapx-connman-1.35/lib/connman/scripts/openconnect-script
gzipping man pages under /nix/store/l0wkqxirgxgnf9d2xnva4p4qb6p7mapx-connman-1.35/share/man/
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/l0wkqxirgxgnf9d2xnva4p4qb6p7mapx-connman-1.35/lib  /nix/store/l0wkqxirgxgnf9d2xnva4p4qb6p7mapx-connman-1.35/bin  /nix/store/l0wkqxirgxgnf9d2xnva4p4qb6p7mapx-connman-1.35/sbin 
patching script interpreter paths in /nix/store/l0wkqxirgxgnf9d2xnva4p4qb6p7mapx-connman-1.35
checking for references to /tmp/nix-build-connman-1.35.drv-0 in /nix/store/l0wkqxirgxgnf9d2xnva4p4qb6p7mapx-connman-1.35...
moving /nix/store/l0wkqxirgxgnf9d2xnva4p4qb6p7mapx-connman-1.35/sbin/* to /nix/store/l0wkqxirgxgnf9d2xnva4p4qb6p7mapx-connman-1.35/bin
/nix/store/l0wkqxirgxgnf9d2xnva4p4qb6p7mapx-connman-1.35
```
