From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [RDY] networkmanager: enrich dispatcher PATH
Date: Tue, 07 Aug 2018 10:06:43 +0000
Message-ID: <39142.c411005349@nixpkgs.nixlore.dev>
In-Reply-To: <39142@nixpkgs.nixlore.dev>
References: <39142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39142#issuecomment-411005349
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39142&attempt_id=53037b2a-3186-41bb-8cb7-98b04106d4f3)

Attempted: networkmanager

Partial log (click to expand)
```
       instance = g_object_ref (gdk_window_new (NULL, &attributes, 0));
                ^
  CCLD     notify
  CC       no-gtk-init.o
building of '/nix/store/7452ni8m8kzi698sq8xx5176rn7yx30g-gtk+3-3.22.30.drv' timed out after 3600 seconds
cannot build derivation '/nix/store/jnq02lq3vwblghv3la5pqpf2xiwbh029-stoken-0.92.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/q39hg34kmqrg548kwvsm8lfml33pxrka-openconnect-7.08.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/bqa90vsvzcvrlrw585xic149r9g4984h-fix-paths.patch.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/s7xl8x7r9ynxi92fsklg0wdj003i8xwz-network-manager-1.12.2.drv': 1 dependencies couldn't be built
error: build of '/nix/store/s7xl8x7r9ynxi92fsklg0wdj003i8xwz-network-manager-1.12.2.drv' failed
```
