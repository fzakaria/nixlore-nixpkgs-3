From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mate.mate-sensors-applet: 1.20.1 -> 1.20.2
Date: Sun, 24 Jun 2018 04:52:01 +0000
Message-ID: <42488.c399729123@nixpkgs.nixlore.dev>
In-Reply-To: <42488@nixpkgs.nixlore.dev>
References: <42488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42488#issuecomment-399729123
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42488&attempt_id=8e820419-5e8b-4373-bd1d-e712bacffec4)

Attempted: mate.mate-sensors-applet

Partial log (click to expand)
```
shrinking /nix/store/8s72n87c8syp1mywgczyfnk15hswzf6x-mate-sensors-applet-1.20.2/lib/mate-sensors-applet/plugins/libi8k.so
shrinking /nix/store/8s72n87c8syp1mywgczyfnk15hswzf6x-mate-sensors-applet-1.20.2/lib/mate-sensors-applet/plugins/libhddtemp.so
shrinking /nix/store/8s72n87c8syp1mywgczyfnk15hswzf6x-mate-sensors-applet-1.20.2/lib/mate-sensors-applet/plugins/libacpi.so
shrinking /nix/store/8s72n87c8syp1mywgczyfnk15hswzf6x-mate-sensors-applet-1.20.2/lib/libmate-sensors-applet-plugin.so.0.0.0
shrinking /nix/store/8s72n87c8syp1mywgczyfnk15hswzf6x-mate-sensors-applet-1.20.2/libexec/.mate-sensors-applet-wrapped
strip is /nix/store/0pjsgkxz0rp5baycq5sp2s72lrr5q9sg-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/8s72n87c8syp1mywgczyfnk15hswzf6x-mate-sensors-applet-1.20.2/lib  /nix/store/8s72n87c8syp1mywgczyfnk15hswzf6x-mate-sensors-applet-1.20.2/libexec
patching script interpreter paths in /nix/store/8s72n87c8syp1mywgczyfnk15hswzf6x-mate-sensors-applet-1.20.2
checking for references to /build in /nix/store/8s72n87c8syp1mywgczyfnk15hswzf6x-mate-sensors-applet-1.20.2...
/nix/store/8s72n87c8syp1mywgczyfnk15hswzf6x-mate-sensors-applet-1.20.2
```
