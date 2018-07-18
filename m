From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pciutils: 3.6.0 -> 3.6.1
Date: Wed, 18 Jul 2018 16:02:23 +0000
Message-ID: <43741.c405984475@nixpkgs.nixlore.dev>
In-Reply-To: <43741@nixpkgs.nixlore.dev>
References: <43741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43741#issuecomment-405984475
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43741&attempt_id=a163afd0-2b8f-494a-87fa-517e95a7f329)

Attempted: pciutils

Partial log (click to expand)
```
shrinking /nix/store/098cfbpllfxz3f2s7dy43y0wqlzd987x-pciutils-3.6.1/sbin/setpci
shrinking /nix/store/098cfbpllfxz3f2s7dy43y0wqlzd987x-pciutils-3.6.1/sbin/lspci
shrinking /nix/store/098cfbpllfxz3f2s7dy43y0wqlzd987x-pciutils-3.6.1/lib/libpci.so.3.6.1
gzipping man pages under /nix/store/098cfbpllfxz3f2s7dy43y0wqlzd987x-pciutils-3.6.1/share/man/
strip is /nix/store/7iyn7gn33i7xxjgmwf25k20246y6nd9d-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/098cfbpllfxz3f2s7dy43y0wqlzd987x-pciutils-3.6.1/lib  /nix/store/098cfbpllfxz3f2s7dy43y0wqlzd987x-pciutils-3.6.1/sbin
patching script interpreter paths in /nix/store/098cfbpllfxz3f2s7dy43y0wqlzd987x-pciutils-3.6.1
checking for references to /build in /nix/store/098cfbpllfxz3f2s7dy43y0wqlzd987x-pciutils-3.6.1...
moving /nix/store/098cfbpllfxz3f2s7dy43y0wqlzd987x-pciutils-3.6.1/sbin/* to /nix/store/098cfbpllfxz3f2s7dy43y0wqlzd987x-pciutils-3.6.1/bin
/nix/store/098cfbpllfxz3f2s7dy43y0wqlzd987x-pciutils-3.6.1
```
