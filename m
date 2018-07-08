From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mate.mate-applets: 1.20.2 -> 1.21.0
Date: Sun, 08 Jul 2018 05:25:17 +0000
Message-ID: <43176.c403263528@nixpkgs.nixlore.dev>
In-Reply-To: <43176@nixpkgs.nixlore.dev>
References: <43176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43176#issuecomment-403263528
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43176&attempt_id=349e49b8-878d-4785-b244-518b644db190)

Attempted: mate.mate-applets

Partial log (click to expand)
```
shrinking /nix/store/5dsb61f05hk5hc3l4mmffpx8vgr96n82-mate-applets-1.21.0/libexec/.mate-netspeed-applet-wrapped
shrinking /nix/store/5dsb61f05hk5hc3l4mmffpx8vgr96n82-mate-applets-1.21.0/libexec/.battstat-applet-wrapped
shrinking /nix/store/5dsb61f05hk5hc3l4mmffpx8vgr96n82-mate-applets-1.21.0/libexec/.accessx-status-applet-wrapped
shrinking /nix/store/5dsb61f05hk5hc3l4mmffpx8vgr96n82-mate-applets-1.21.0/bin/.mate-cpufreq-selector-wrapped
gzipping man pages under /nix/store/5dsb61f05hk5hc3l4mmffpx8vgr96n82-mate-applets-1.21.0/share/man/
strip is /nix/store/4qvrxzxa535y8304mk195x50b6p9607d-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/5dsb61f05hk5hc3l4mmffpx8vgr96n82-mate-applets-1.21.0/libexec  /nix/store/5dsb61f05hk5hc3l4mmffpx8vgr96n82-mate-applets-1.21.0/bin
patching script interpreter paths in /nix/store/5dsb61f05hk5hc3l4mmffpx8vgr96n82-mate-applets-1.21.0
checking for references to /build in /nix/store/5dsb61f05hk5hc3l4mmffpx8vgr96n82-mate-applets-1.21.0...
/nix/store/5dsb61f05hk5hc3l4mmffpx8vgr96n82-mate-applets-1.21.0
```
