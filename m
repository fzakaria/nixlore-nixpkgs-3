From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] misc pkgs: Fewer cross attrs
Date: Thu, 10 May 2018 16:56:15 +0000
Message-ID: <40291.c388115213@nixpkgs.nixlore.dev>
In-Reply-To: <40291@nixpkgs.nixlore.dev>
References: <40291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40291#issuecomment-388115213
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40291&attempt_id=a14a6a25-592e-4c2b-9623-fffb4bf240dd)

Attempted: SDL, SDL2, freetype

The following builds were skipped because they don't evaluate on x86_64-darwin: libdrm

Partial log (click to expand)
```
/nix/store/4v2y8wgf6dhdwbi9p6kjnipxkbjbj4cm-SDL2-2.0.8/lib/libSDL2-2.0.0.dylib: fixing dylib
/nix/store/4v2y8wgf6dhdwbi9p6kjnipxkbjbj4cm-SDL2-2.0.8/lib/libSDL2-2.0.0.dylib: fixing dylib
/nix/store/4v2y8wgf6dhdwbi9p6kjnipxkbjbj4cm-SDL2-2.0.8/lib/libSDL2-2.0.0.dylib: fixing dylib
strip is /nix/store/kdff2gim6417493yha769kh00n63lnrw-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/864wsjyy02wy04pzi86qjmm5ngac9v6g-SDL2-2.0.8-dev/lib  /nix/store/864wsjyy02wy04pzi86qjmm5ngac9v6g-SDL2-2.0.8-dev/bin
patching script interpreter paths in /nix/store/864wsjyy02wy04pzi86qjmm5ngac9v6g-SDL2-2.0.8-dev
/nix/store/864wsjyy02wy04pzi86qjmm5ngac9v6g-SDL2-2.0.8-dev/bin/sdl2-config: interpreter directive changed from "/bin/sh" to "/nix/store/r8bx3qf1bpncb14i9gzma4vr089pc3pv-bash-4.4-p19/bin/sh"
/nix/store/8r9y5p25gvr0hpplf1ql8ckmb9zdxij5-SDL-1.2.15
/nix/store/4v2y8wgf6dhdwbi9p6kjnipxkbjbj4cm-SDL2-2.0.8
/nix/store/7xzr0r22z42c931ax7nqg2vvmclyl6ji-freetype-2.9
```
