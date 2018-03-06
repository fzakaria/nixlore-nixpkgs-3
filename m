From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] tree-wide: fix pulseaudio references; fix SDL expressions
Date: Tue, 06 Mar 2018 15:35:54 +0000
Message-ID: <36377.c370821541@nixpkgs.nixlore.dev>
In-Reply-To: <36377@nixpkgs.nixlore.dev>
References: <36377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36377#issuecomment-370821541
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36377&attempt_id=7f3e329a-6d43-4c5d-b42b-b3fc7e5c7de6)

Partial log (click to expand)
```
/nix/store/zl1mx0778n26ysar0l1gaynvc1dghbsy-SDL2-2.0.7/lib/libSDL2-2.0.0.dylib: fixing dylib
/nix/store/zl1mx0778n26ysar0l1gaynvc1dghbsy-SDL2-2.0.7/lib/libSDL2-2.0.0.dylib: fixing dylib
/nix/store/zl1mx0778n26ysar0l1gaynvc1dghbsy-SDL2-2.0.7/lib/libSDL2-2.0.0.dylib: fixing dylib
/nix/store/zl1mx0778n26ysar0l1gaynvc1dghbsy-SDL2-2.0.7/lib/libSDL2-2.0.0.dylib: fixing dylib
/nix/store/zl1mx0778n26ysar0l1gaynvc1dghbsy-SDL2-2.0.7/lib/libSDL2-2.0.0.dylib: fixing dylib
strip is /nix/store/4sdh09gmvl15cy0zb6i7mbvxh5syz206-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/2jxc218p6vscq1ibrap2m7j43idil2gc-SDL2-2.0.7-dev/lib  /nix/store/2jxc218p6vscq1ibrap2m7j43idil2gc-SDL2-2.0.7-dev/bin
patching script interpreter paths in /nix/store/2jxc218p6vscq1ibrap2m7j43idil2gc-SDL2-2.0.7-dev
/nix/store/2jxc218p6vscq1ibrap2m7j43idil2gc-SDL2-2.0.7-dev/bin/sdl2-config: interpreter directive changed from "/bin/sh" to "/nix/store/pkjmwq7sqrvjg7cjiph6hq0khsmfl6p8-bash-4.4-p12/bin/sh"
/nix/store/zl1mx0778n26ysar0l1gaynvc1dghbsy-SDL2-2.0.7
```
