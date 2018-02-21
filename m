From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libva, libva-utils and vaapiIntel: 2.0.0 -> 2.1.0 (VA-API: 1.0.0 -> 1.1.0)
Date: Wed, 21 Feb 2018 03:48:30 +0000
Message-ID: <35259.c367204980@nixpkgs.nixlore.dev>
In-Reply-To: <35259@nixpkgs.nixlore.dev>
References: <35259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35259#issuecomment-367204980
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35259&attempt_id=ced5d7d1-5731-4806-b9fd-0330089ec1e3)

Partial log (click to expand)
```
patching script interpreter paths in /nix/store/xjcwwahwf46jy84vk6z6nihk1f7czk2w-libva-2.1.0-dev
checking for references to /build in /nix/store/xjcwwahwf46jy84vk6z6nihk1f7czk2w-libva-2.1.0-dev...
shrinking RPATHs of ELF executables and libraries in /nix/store/wk9xyihr27h8p8ai8vji9by9g01bwgdy-libva-2.1.0
shrinking /nix/store/wk9xyihr27h8p8ai8vji9by9g01bwgdy-libva-2.1.0/lib/libva-drm.so.2.100.0
shrinking /nix/store/wk9xyihr27h8p8ai8vji9by9g01bwgdy-libva-2.1.0/lib/libva.so.2.100.0
strip is /nix/store/skd6ix5ipkyhxzq7naylj4digawakl4j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/wk9xyihr27h8p8ai8vji9by9g01bwgdy-libva-2.1.0/lib
patching script interpreter paths in /nix/store/wk9xyihr27h8p8ai8vji9by9g01bwgdy-libva-2.1.0
checking for references to /build in /nix/store/wk9xyihr27h8p8ai8vji9by9g01bwgdy-libva-2.1.0...
/nix/store/xjcwwahwf46jy84vk6z6nihk1f7czk2w-libva-2.1.0-dev
```
