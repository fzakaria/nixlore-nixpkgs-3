From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openjdk: Clean up platform conditionals
Date: Tue, 27 Feb 2018 04:02:25 +0000
Message-ID: <35450.c368740188@nixpkgs.nixlore.dev>
In-Reply-To: <35450@nixpkgs.nixlore.dev>
References: <35450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35450#issuecomment-368740188
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35450&attempt_id=2b48c4e8-e4b9-41fe-a3b4-aff8b4ad60ac)

Partial log (click to expand)
```
cannot build derivation ‘/nix/store/rc7klscg5683ddxmk5qwsqk067qz8rh3-texlive-core-big.bin-2017.drv’: 19 dependencies couldn't be built
cannot build derivation ‘/nix/store/s41wvpg8ff742zfqfr3di4ammmdmd4d6-gtk+-2.24.32.drv’: 18 dependencies couldn't be built
cannot build derivation ‘/nix/store/1s2rz0d1zzc0q1mmha8rvvil4ixxiwx5-texlive-combined-2017.drv’: 7 dependencies couldn't be built
cannot build derivation ‘/nix/store/2wkffm4vjpj35xkcmjgc7yahhxzc8bvb-dblatex-0.3.10.drv’: 5 dependencies couldn't be built
cannot build derivation ‘/nix/store/2ahkwnvs908b8s5ihhkcfiwj07nw8pai-gtk-doc-1.25.drv’: 15 dependencies couldn't be built
cannot build derivation ‘/nix/store/wlqfr23hqql3jb8v7nazn0mbnlshqjbv-polkit-0.113.drv’: 15 dependencies couldn't be built
cannot build derivation ‘/nix/store/4kgv0dhiw8p9aqw9jhpkghsfwz1m4y6d-gconf-2.32.4.drv’: 10 dependencies couldn't be built
cannot build derivation ‘/nix/store/jk9783wn8rfs0p3fmbjviypf91n988zv-gnome-vfs-2.24.4.drv’: 15 dependencies couldn't be built
cannot build derivation ‘/nix/store/bbjy65pgxf06g75pyj5f92pyjyzlkvap-openjdk-8u172b02.drv’: 32 dependencies couldn't be built
error: build of ‘/nix/store/bbjy65pgxf06g75pyj5f92pyjyzlkvap-openjdk-8u172b02.drv’ failed
```
