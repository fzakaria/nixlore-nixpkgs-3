From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] tree-wide: fix pulseaudio references; fix SDL expressions
Date: Tue, 06 Mar 2018 15:52:06 +0000
Message-ID: <36377.c370827381@nixpkgs.nixlore.dev>
In-Reply-To: <36377@nixpkgs.nixlore.dev>
References: <36377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36377#issuecomment-370827381
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36377&attempt_id=b787280d-a9e1-40c6-9780-12b31716c408)

Partial log (click to expand)
```
/nix/store/hsfqx8hya62w5yqfp4kraa8h6dagqbhb-SDL-1.2.15/lib/libSDL-1.2.0.dylib: fixing dylib
/nix/store/hsfqx8hya62w5yqfp4kraa8h6dagqbhb-SDL-1.2.15/lib/libSDL-1.2.0.dylib: fixing dylib
/nix/store/hsfqx8hya62w5yqfp4kraa8h6dagqbhb-SDL-1.2.15/lib/libSDL-1.2.0.dylib: fixing dylib
/nix/store/hsfqx8hya62w5yqfp4kraa8h6dagqbhb-SDL-1.2.15/lib/libSDL-1.2.0.dylib: fixing dylib
gzipping man pages under /nix/store/jvk38504xm7x67kpsya6h6gwcmw8z3l0-SDL-1.2.15-dev/share/man/
strip is /nix/store/4sdh09gmvl15cy0zb6i7mbvxh5syz206-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/jvk38504xm7x67kpsya6h6gwcmw8z3l0-SDL-1.2.15-dev/lib  /nix/store/jvk38504xm7x67kpsya6h6gwcmw8z3l0-SDL-1.2.15-dev/bin
patching script interpreter paths in /nix/store/jvk38504xm7x67kpsya6h6gwcmw8z3l0-SDL-1.2.15-dev
/nix/store/jvk38504xm7x67kpsya6h6gwcmw8z3l0-SDL-1.2.15-dev/bin/sdl-config: interpreter directive changed from "/bin/sh" to "/nix/store/pkjmwq7sqrvjg7cjiph6hq0khsmfl6p8-bash-4.4-p12/bin/sh"
/nix/store/hsfqx8hya62w5yqfp4kraa8h6dagqbhb-SDL-1.2.15
```
