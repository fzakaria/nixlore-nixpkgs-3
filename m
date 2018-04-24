From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clementine: each output should hav a wrapped `GST_PLUGIN_SYSTEM_PATH_1_0`
Date: Tue, 24 Apr 2018 21:50:02 +0000
Message-ID: <39439.c384091446@nixpkgs.nixlore.dev>
In-Reply-To: <39439@nixpkgs.nixlore.dev>
References: <39439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39439#issuecomment-384091446
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39439&attempt_id=7f39973b-4c0d-4bc9-997e-330071cb9eb5)

Attempted: clementine

Partial log (click to expand)
```
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/qlb354dc8jzq44ih45d3h9d1n4ih7fal-clementine-free-1.3.1
shrinking /nix/store/qlb354dc8jzq44ih45d3h9d1n4ih7fal-clementine-free-1.3.1/bin/clementine-tagreader
shrinking /nix/store/qlb354dc8jzq44ih45d3h9d1n4ih7fal-clementine-free-1.3.1/bin/.clementine-wrapped
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/qlb354dc8jzq44ih45d3h9d1n4ih7fal-clementine-free-1.3.1/bin
patching script interpreter paths in /nix/store/qlb354dc8jzq44ih45d3h9d1n4ih7fal-clementine-free-1.3.1
checking for references to /build in /nix/store/qlb354dc8jzq44ih45d3h9d1n4ih7fal-clementine-free-1.3.1...
/nix/store/qlb354dc8jzq44ih45d3h9d1n4ih7fal-clementine-free-1.3.1
```
