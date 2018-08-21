From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libmbim: 1.16.0 -> 1.16.2
Date: Tue, 21 Aug 2018 17:57:04 +0000
Message-ID: <45201.c414765330@nixpkgs.nixlore.dev>
In-Reply-To: <45201@nixpkgs.nixlore.dev>
References: <45201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45201#issuecomment-414765330
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45201&attempt_id=7af1d19c-22a2-4cd1-acaa-bdb60d2c7b30)

Attempted: modemmanager

Partial log (click to expand)
```
shrinking /nix/store/cwafb4cb8qx3x2a464mdgfylv561c1h8-modem-manager-1.7.990/lib/ModemManager/libmm-plugin-ericsson-mbm.so
shrinking /nix/store/cwafb4cb8qx3x2a464mdgfylv561c1h8-modem-manager-1.7.990/lib/ModemManager/libmm-plugin-telit.so
shrinking /nix/store/cwafb4cb8qx3x2a464mdgfylv561c1h8-modem-manager-1.7.990/lib/ModemManager/libmm-plugin-haier.so
shrinking /nix/store/cwafb4cb8qx3x2a464mdgfylv561c1h8-modem-manager-1.7.990/sbin/ModemManager
gzipping man pages under /nix/store/cwafb4cb8qx3x2a464mdgfylv561c1h8-modem-manager-1.7.990/share/man/
/nix/store/vp40my263xk32f07788srrgl59rycsna-binutils-2.30/bin/strip is /nix/store/vp40my263xk32f07788srrgl59rycsna-binutils-2.30/bin/strip
stripping (with command /nix/store/vp40my263xk32f07788srrgl59rycsna-binutils-2.30/bin/strip and flags -S) in /nix/store/cwafb4cb8qx3x2a464mdgfylv561c1h8-modem-manager-1.7.990/lib  /nix/store/cwafb4cb8qx3x2a464mdgfylv561c1h8-modem-manager-1.7.990/bin  /nix/store/cwafb4cb8qx3x2a464mdgfylv561c1h8-modem-manager-1.7.990/sbin
patching script interpreter paths in /nix/store/cwafb4cb8qx3x2a464mdgfylv561c1h8-modem-manager-1.7.990
checking for references to /build in /nix/store/cwafb4cb8qx3x2a464mdgfylv561c1h8-modem-manager-1.7.990...
moving /nix/store/cwafb4cb8qx3x2a464mdgfylv561c1h8-modem-manager-1.7.990/sbin/* to /nix/store/cwafb4cb8qx3x2a464mdgfylv561c1h8-modem-manager-1.7.990/bin
```
