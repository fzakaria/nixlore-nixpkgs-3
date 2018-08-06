From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/64] Staging next
Date: Mon, 06 Aug 2018 11:47:21 +0000
Message-ID: <44447.c410681612@nixpkgs.nixlore.dev>
In-Reply-To: <44447@nixpkgs.nixlore.dev>
References: <44447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44447#issuecomment-410681612
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44447&attempt_id=aa727d17-b7a0-45e2-b7cd-c2f3524221f6)

Attempted: file, glib, hydra, libuv, mesa_drivers, paprefs, pulseaudio, wxGTK30

The following builds were skipped because they don't evaluate on x86_64-linux: darwin.objc4

Partial log (click to expand)
```
cannot build derivation '/nix/store/4pih80jw4r0d3wgwkrnkl7lnxjdx2bhj-gtk+-2.24.32.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/pg2xvzfqwcqjqilmyrk44vdcifs9c31r-gtk+3-3.22.30.drv': 10 dependencies couldn't be built
cannot build derivation '/nix/store/yc81z3hv0kdibhblzlxaplpy9rv2s51r-libgsf-1.14.42.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/fsswfhh8qwkqizn4lvq9s5vndf6qlm6k-gtkmm-3.22.2.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/83dwy53vwwzily94fphfv4jwvlvklskn-librsvg-2.42.4.drv': 8 dependencies couldn't be built
cannot build derivation '/nix/store/47q6cscj8d91cl9ngshwgrhlbnzz4sg9-pulseaudio-12.2.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/b0l6jirfdjj9p7vgy35m56qs0sivmcsb-wxwidgets-3.0.4.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/h67jcbqxbil7pwpmikkqnss4libhjzqm-hook.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/smpr1c7lv8pm13w8n6sxkag27q9ixm6a-paprefs-1.0.drv': 3 dependencies couldn't be built
error: build of '/nix/store/3fcisyb7q7gbkyi5mndvwjg94nb33ljd-mesa-noglu-18.1.5.drv', '/nix/store/b0l6jirfdjj9p7vgy35m56qs0sivmcsb-wxwidgets-3.0.4.drv', '/nix/store/lhrn41ri6psv4bc7rcqin488bp2wpd7l-hydra-2017-11-21.drv', '/nix/store/rlxfg55alabcylvkawwv8kl71swqln2p-pulseaudio-12.2.drv', '/nix/store/smpr1c7lv8pm13w8n6sxkag27q9ixm6a-paprefs-1.0.drv' failed
```
