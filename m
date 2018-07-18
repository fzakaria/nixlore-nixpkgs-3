From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mate.mate-control-center: 1.20.3 -> 1.21.0
Date: Wed, 18 Jul 2018 17:11:28 +0000
Message-ID: <43748.c406006391@nixpkgs.nixlore.dev>
In-Reply-To: <43748@nixpkgs.nixlore.dev>
References: <43748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43748#issuecomment-406006391
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43748&attempt_id=104b40df-24f9-41dd-b605-3878c73db3e2)

Attempted: mate.mate-control-center

Partial log (click to expand)
```
shrinking /nix/store/dwf20jwhsdcv61fi2ff697d10c5v178w-mate-control-center-1.21.0/lib/window-manager-settings/libmarco.so
shrinking /nix/store/dwf20jwhsdcv61fi2ff697d10c5v178w-mate-control-center-1.21.0/lib/libmate-slab.so.0.0.0
shrinking /nix/store/dwf20jwhsdcv61fi2ff697d10c5v178w-mate-control-center-1.21.0/lib/libmate-window-settings.so.1.0.0
shrinking /nix/store/dwf20jwhsdcv61fi2ff697d10c5v178w-mate-control-center-1.21.0/sbin/mate-display-properties-install-systemwide
gzipping man pages under /nix/store/dwf20jwhsdcv61fi2ff697d10c5v178w-mate-control-center-1.21.0/share/man/
strip is /nix/store/90vmpr41dzsx350k5argycaf693hnl1l-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/dwf20jwhsdcv61fi2ff697d10c5v178w-mate-control-center-1.21.0/lib  /nix/store/dwf20jwhsdcv61fi2ff697d10c5v178w-mate-control-center-1.21.0/bin  /nix/store/dwf20jwhsdcv61fi2ff697d10c5v178w-mate-control-center-1.21.0/sbin
patching script interpreter paths in /nix/store/dwf20jwhsdcv61fi2ff697d10c5v178w-mate-control-center-1.21.0
checking for references to /build in /nix/store/dwf20jwhsdcv61fi2ff697d10c5v178w-mate-control-center-1.21.0...
moving /nix/store/dwf20jwhsdcv61fi2ff697d10c5v178w-mate-control-center-1.21.0/sbin/* to /nix/store/dwf20jwhsdcv61fi2ff697d10c5v178w-mate-control-center-1.21.0/bin
```
