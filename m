From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] misc pkgs: Fewer cross attrs
Date: Thu, 10 May 2018 17:12:40 +0000
Message-ID: <40291.c388120129@nixpkgs.nixlore.dev>
In-Reply-To: <40291@nixpkgs.nixlore.dev>
References: <40291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40291#issuecomment-388120129
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40291&attempt_id=442c66a4-6b5b-46d2-ac01-4b10cec910c6)

Attempted: SDL, SDL2, freetype, libdrm

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/mcyyvjj9zjaf7r55g5xs39q41sdhzf17-SDL2-2.0.8-dev
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/mcyyvjj9zjaf7r55g5xs39q41sdhzf17-SDL2-2.0.8-dev/lib  /nix/store/mcyyvjj9zjaf7r55g5xs39q41sdhzf17-SDL2-2.0.8-dev/bin
patching script interpreter paths in /nix/store/mcyyvjj9zjaf7r55g5xs39q41sdhzf17-SDL2-2.0.8-dev
/nix/store/mcyyvjj9zjaf7r55g5xs39q41sdhzf17-SDL2-2.0.8-dev/bin/sdl2-config: interpreter directive changed from "/bin/sh" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/mcyyvjj9zjaf7r55g5xs39q41sdhzf17-SDL2-2.0.8-dev...
/nix/store/8hr6xww9cjrc7lm0k4x0cl44x6qzvvcn-SDL-1.2.15
/nix/store/25crnb1gvf03sf40c51hd83ssiv1aa11-SDL2-2.0.8
/nix/store/3192bm9pzlzj1f4nqf16zvaqr73k2fhc-freetype-2.9
/nix/store/y7xyva8ra4r1frpkz42i7xxacnicyxc8-libdrm-2.4.91
```
