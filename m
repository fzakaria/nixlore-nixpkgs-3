From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dragonfly-reverb: 0.9.4 -> 1.0.0
Date: Tue, 27 Nov 2018 21:49:20 +0000
Message-ID: <51128.c442230204@nixpkgs.nixlore.dev>
In-Reply-To: <51128@nixpkgs.nixlore.dev>
References: <51128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51128#issuecomment-442230204
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.51128&attempt_id=3082a5f5-df7c-4d80-85cf-28139564d916)

Attempted: dragonfly-reverb

Partial log (click to expand)
```
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/21rv5dgb32s0ljjhcj8cip89jh5v6r9y-dragonfly-reverb-1.0.0
shrinking /nix/store/21rv5dgb32s0ljjhcj8cip89jh5v6r9y-dragonfly-reverb-1.0.0/lib/lv2/DragonflyReverb.lv2/DragonflyReverb_dsp.so
shrinking /nix/store/21rv5dgb32s0ljjhcj8cip89jh5v6r9y-dragonfly-reverb-1.0.0/lib/lv2/DragonflyReverb.lv2/DragonflyReverb_ui.so
strip is /nix/store/n4hb93w6j076xcjw5pm09rdmc09s075b-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/21rv5dgb32s0ljjhcj8cip89jh5v6r9y-dragonfly-reverb-1.0.0/lib
patching script interpreter paths in /nix/store/21rv5dgb32s0ljjhcj8cip89jh5v6r9y-dragonfly-reverb-1.0.0
checking for references to /build in /nix/store/21rv5dgb32s0ljjhcj8cip89jh5v6r9y-dragonfly-reverb-1.0.0...
/nix/store/21rv5dgb32s0ljjhcj8cip89jh5v6r9y-dragonfly-reverb-1.0.0
```
