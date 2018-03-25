From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ptlib: fix build
Date: Sun, 25 Mar 2018 16:17:34 +0000
Message-ID: <37772.c375982491@nixpkgs.nixlore.dev>
In-Reply-To: <37772@nixpkgs.nixlore.dev>
References: <37772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37772#issuecomment-375982491
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37772&attempt_id=f28c8911-44ef-46c0-a53e-50de0a46fef3)

Attempted: ptlib

Partial log (click to expand)
```
shrinking /nix/store/5xcrx7xrszcg95fxlas5cm78g13ri5gf-ptlib-2.10.11/lib/ptlib-2.10.11/devices/videoinput/v4l2_pwplugin.so
shrinking /nix/store/5xcrx7xrszcg95fxlas5cm78g13ri5gf-ptlib-2.10.11/lib/ptlib-2.10.11/devices/sound/pulse_pwplugin.so
shrinking /nix/store/5xcrx7xrszcg95fxlas5cm78g13ri5gf-ptlib-2.10.11/lib/ptlib-2.10.11/devices/sound/alsa_pwplugin.so
shrinking /nix/store/5xcrx7xrszcg95fxlas5cm78g13ri5gf-ptlib-2.10.11/lib/libpt.so.2.10.11
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/5xcrx7xrszcg95fxlas5cm78g13ri5gf-ptlib-2.10.11/lib  /nix/store/5xcrx7xrszcg95fxlas5cm78g13ri5gf-ptlib-2.10.11/bin
patching script interpreter paths in /nix/store/5xcrx7xrszcg95fxlas5cm78g13ri5gf-ptlib-2.10.11
/nix/store/5xcrx7xrszcg95fxlas5cm78g13ri5gf-ptlib-2.10.11/share/ptlib/make/ptlib-config: interpreter directive changed from "/bin/sh" to "/nix/store/3gg2p6n4kv2f0lsxd41f5iz1ivkbzyzr-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/5xcrx7xrszcg95fxlas5cm78g13ri5gf-ptlib-2.10.11...
/nix/store/5xcrx7xrszcg95fxlas5cm78g13ri5gf-ptlib-2.10.11
```
