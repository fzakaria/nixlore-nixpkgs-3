From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mate.mate-sensors-applet: 1.20.2 -> 1.21.0
Date: Sun, 08 Jul 2018 06:22:07 +0000
Message-ID: <43185.c403265596@nixpkgs.nixlore.dev>
In-Reply-To: <43185@nixpkgs.nixlore.dev>
References: <43185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43185#issuecomment-403265596
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43185&attempt_id=b08b81c3-fcd6-49d8-b325-ffb5500415d4)

Attempted: mate.mate-sensors-applet

Partial log (click to expand)
```
shrinking /nix/store/cm2n455q1g4mvcl0alna7l9r8p1dbvz6-mate-sensors-applet-1.21.0/lib/mate-sensors-applet/plugins/libi8k.so
shrinking /nix/store/cm2n455q1g4mvcl0alna7l9r8p1dbvz6-mate-sensors-applet-1.21.0/lib/mate-sensors-applet/plugins/libhddtemp.so
shrinking /nix/store/cm2n455q1g4mvcl0alna7l9r8p1dbvz6-mate-sensors-applet-1.21.0/lib/mate-sensors-applet/plugins/libacpi.so
shrinking /nix/store/cm2n455q1g4mvcl0alna7l9r8p1dbvz6-mate-sensors-applet-1.21.0/lib/libmate-sensors-applet-plugin.so.0.0.0
shrinking /nix/store/cm2n455q1g4mvcl0alna7l9r8p1dbvz6-mate-sensors-applet-1.21.0/libexec/.mate-sensors-applet-wrapped
strip is /nix/store/0pjsgkxz0rp5baycq5sp2s72lrr5q9sg-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/cm2n455q1g4mvcl0alna7l9r8p1dbvz6-mate-sensors-applet-1.21.0/lib  /nix/store/cm2n455q1g4mvcl0alna7l9r8p1dbvz6-mate-sensors-applet-1.21.0/libexec
patching script interpreter paths in /nix/store/cm2n455q1g4mvcl0alna7l9r8p1dbvz6-mate-sensors-applet-1.21.0
checking for references to /build in /nix/store/cm2n455q1g4mvcl0alna7l9r8p1dbvz6-mate-sensors-applet-1.21.0...
/nix/store/cm2n455q1g4mvcl0alna7l9r8p1dbvz6-mate-sensors-applet-1.21.0
```
