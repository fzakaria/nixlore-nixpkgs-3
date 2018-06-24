From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mate.mate-sensors-applet: 1.20.1 -> 1.20.2
Date: Sun, 24 Jun 2018 04:49:59 +0000
Message-ID: <42488.c399728980@nixpkgs.nixlore.dev>
In-Reply-To: <42488@nixpkgs.nixlore.dev>
References: <42488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42488#issuecomment-399728980
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42488&attempt_id=5faf0015-25f2-48a7-862b-475d1cad05dc)

Attempted: mate.mate-sensors-applet

Partial log (click to expand)
```
shrinking /nix/store/57vzc483bg7wbf8kx7xacsfyd2pa7d81-mate-sensors-applet-1.20.2/lib/mate-sensors-applet/plugins/libsmu-sys.so
shrinking /nix/store/57vzc483bg7wbf8kx7xacsfyd2pa7d81-mate-sensors-applet-1.20.2/lib/mate-sensors-applet/plugins/liblibsensors.so
shrinking /nix/store/57vzc483bg7wbf8kx7xacsfyd2pa7d81-mate-sensors-applet-1.20.2/lib/mate-sensors-applet/plugins/libomnibook.so
shrinking /nix/store/57vzc483bg7wbf8kx7xacsfyd2pa7d81-mate-sensors-applet-1.20.2/lib/mate-sensors-applet/plugins/libpmu-sys.so
shrinking /nix/store/57vzc483bg7wbf8kx7xacsfyd2pa7d81-mate-sensors-applet-1.20.2/lib/mate-sensors-applet/plugins/libi8k.so
strip is /nix/store/4qvrxzxa535y8304mk195x50b6p9607d-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/57vzc483bg7wbf8kx7xacsfyd2pa7d81-mate-sensors-applet-1.20.2/lib  /nix/store/57vzc483bg7wbf8kx7xacsfyd2pa7d81-mate-sensors-applet-1.20.2/libexec
patching script interpreter paths in /nix/store/57vzc483bg7wbf8kx7xacsfyd2pa7d81-mate-sensors-applet-1.20.2
checking for references to /build in /nix/store/57vzc483bg7wbf8kx7xacsfyd2pa7d81-mate-sensors-applet-1.20.2...
/nix/store/57vzc483bg7wbf8kx7xacsfyd2pa7d81-mate-sensors-applet-1.20.2
```
