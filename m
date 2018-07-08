From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mate.mate-sensors-applet: 1.20.2 -> 1.21.0
Date: Sun, 08 Jul 2018 06:21:16 +0000
Message-ID: <43185.c403265569@nixpkgs.nixlore.dev>
In-Reply-To: <43185@nixpkgs.nixlore.dev>
References: <43185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43185#issuecomment-403265569
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43185&attempt_id=5947e140-9261-447f-9061-6661080346bb)

Attempted: mate.mate-sensors-applet

Partial log (click to expand)
```
shrinking /nix/store/ahx69hyrkv51vqk5lrbkhi5zj1lmzy6f-mate-sensors-applet-1.21.0/lib/mate-sensors-applet/plugins/libacpi.so
shrinking /nix/store/ahx69hyrkv51vqk5lrbkhi5zj1lmzy6f-mate-sensors-applet-1.21.0/lib/mate-sensors-applet/plugins/libhddtemp.so
shrinking /nix/store/ahx69hyrkv51vqk5lrbkhi5zj1lmzy6f-mate-sensors-applet-1.21.0/lib/mate-sensors-applet/plugins/libsmu-sys.so
shrinking /nix/store/ahx69hyrkv51vqk5lrbkhi5zj1lmzy6f-mate-sensors-applet-1.21.0/lib/mate-sensors-applet/plugins/libsonypi.so
shrinking /nix/store/ahx69hyrkv51vqk5lrbkhi5zj1lmzy6f-mate-sensors-applet-1.21.0/libexec/.mate-sensors-applet-wrapped
strip is /nix/store/4qvrxzxa535y8304mk195x50b6p9607d-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/ahx69hyrkv51vqk5lrbkhi5zj1lmzy6f-mate-sensors-applet-1.21.0/lib  /nix/store/ahx69hyrkv51vqk5lrbkhi5zj1lmzy6f-mate-sensors-applet-1.21.0/libexec
patching script interpreter paths in /nix/store/ahx69hyrkv51vqk5lrbkhi5zj1lmzy6f-mate-sensors-applet-1.21.0
checking for references to /build in /nix/store/ahx69hyrkv51vqk5lrbkhi5zj1lmzy6f-mate-sensors-applet-1.21.0...
/nix/store/ahx69hyrkv51vqk5lrbkhi5zj1lmzy6f-mate-sensors-applet-1.21.0
```
