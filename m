From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] darwin cf-private fixes
Date: Wed, 07 Nov 2018 23:01:57 +0000
Message-ID: <49880.c436809762@nixpkgs.nixlore.dev>
In-Reply-To: <49880@nixpkgs.nixlore.dev>
References: <49880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49880#issuecomment-436809762
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49880&attempt_id=8ab8bc73-b5d5-45b4-9af8-528c949571ee)

Attempted: alacritty, emacs25, fltk, glfw, keybase, libui, noti, opencv

The following builds were skipped because they don't evaluate on x86_64-linux: darwin.trash, emacsMacport

Partial log (click to expand)
```
patching script interpreter paths in /nix/store/vv6rdp1p0lgza7487ymcjarisiv6snq5-libui-3.1a
checking for references to /build in /nix/store/vv6rdp1p0lgza7487ymcjarisiv6snq5-libui-3.1a...
/nix/store/q812836bwhcyd0535pfn1zxha80b5qbq-alacritty-unstable-0.2.1
/nix/store/hdgnlingc5gan8g3cicj7nh5z0sv6cfy-emacs-25.3
/nix/store/7izivhw2rv6xy1874v2iz5v3ikzf7yxb-fltk-1.3.4
/nix/store/zjjagvh7vf51j9v8rgkas391wlfy5sp7-glfw-3.2.1
/nix/store/hh1hifq24b07gvhynn17cf72rrk55d4w-keybase-2.7.3-bin
/nix/store/vv6rdp1p0lgza7487ymcjarisiv6snq5-libui-3.1a
/nix/store/k56h1dl024cvzmhm47g6m9jyl8ph28nm-noti-3.1.0-bin
/nix/store/fxdm1pllhbhrc7z358ykcx6v7m9gy8cz-opencv-2.4.13
```
