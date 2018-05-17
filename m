From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] imagemagick7: 7.0.7-29 -> 7.0.7-32
Date: Thu, 17 May 2018 13:43:09 +0000
Message-ID: <40669.c389870613@nixpkgs.nixlore.dev>
In-Reply-To: <40669@nixpkgs.nixlore.dev>
References: <40669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40669#issuecomment-389870613
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40669&attempt_id=4e10777c-c82d-4ba1-a0fc-20a968825502)

Attempted: imagemagick7

Partial log (click to expand)
```
/nix/store/q94a3hl8hgv17wk2pw6302ynvn3039xx-imagemagick-7.0.7-32/lib/libMagickCore-7.Q16HDRI.6.dylib: fixing dylib
/nix/store/q94a3hl8hgv17wk2pw6302ynvn3039xx-imagemagick-7.0.7-32/lib/libMagickWand-7.Q16HDRI.6.dylib: fixing dylib
strip is /nix/store/kdff2gim6417493yha769kh00n63lnrw-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/wcrv9836p8qrf6skwzaqbggr9b6kig87-imagemagick-7.0.7-32-dev/lib  /nix/store/wcrv9836p8qrf6skwzaqbggr9b6kig87-imagemagick-7.0.7-32-dev/bin
patching script interpreter paths in /nix/store/wcrv9836p8qrf6skwzaqbggr9b6kig87-imagemagick-7.0.7-32-dev
/nix/store/wcrv9836p8qrf6skwzaqbggr9b6kig87-imagemagick-7.0.7-32-dev/bin/Magick++-config: interpreter directive changed from "/bin/sh" to "/nix/store/r8bx3qf1bpncb14i9gzma4vr089pc3pv-bash-4.4-p19/bin/sh"
/nix/store/wcrv9836p8qrf6skwzaqbggr9b6kig87-imagemagick-7.0.7-32-dev/bin/MagickCore-config: interpreter directive changed from "/bin/sh" to "/nix/store/r8bx3qf1bpncb14i9gzma4vr089pc3pv-bash-4.4-p19/bin/sh"
/nix/store/wcrv9836p8qrf6skwzaqbggr9b6kig87-imagemagick-7.0.7-32-dev/bin/MagickWand-config: interpreter directive changed from "/bin/sh" to "/nix/store/r8bx3qf1bpncb14i9gzma4vr089pc3pv-bash-4.4-p19/bin/sh"
strip is /nix/store/kdff2gim6417493yha769kh00n63lnrw-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/dhy0w1llwng2ddiia7l9l8lys66w23ss-imagemagick-7.0.7-32-doc
```
