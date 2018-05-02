From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] imagemagick7: 7.0.7-27 -> 7.0.7-29
Date: Wed, 02 May 2018 21:58:09 +0000
Message-ID: <39888.c386134504@nixpkgs.nixlore.dev>
In-Reply-To: <39888@nixpkgs.nixlore.dev>
References: <39888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39888#issuecomment-386134504
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39888&attempt_id=6865a5cb-aefc-4c4f-bbe9-c0b589b4ac1b)

Attempted: imagemagick7

Partial log (click to expand)
```
/nix/store/p0c9v6ljhv2fwgi6r7np3c237zc24d7a-imagemagick-7.0.7-29/lib/libMagickCore-7.Q16HDRI.6.dylib: fixing dylib
/nix/store/p0c9v6ljhv2fwgi6r7np3c237zc24d7a-imagemagick-7.0.7-29/lib/libMagickWand-7.Q16HDRI.6.dylib: fixing dylib
strip is /nix/store/kdff2gim6417493yha769kh00n63lnrw-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/784qvff9gdzip3zmvmghlzll45svkpr4-imagemagick-7.0.7-29-dev/lib  /nix/store/784qvff9gdzip3zmvmghlzll45svkpr4-imagemagick-7.0.7-29-dev/bin
patching script interpreter paths in /nix/store/784qvff9gdzip3zmvmghlzll45svkpr4-imagemagick-7.0.7-29-dev
/nix/store/784qvff9gdzip3zmvmghlzll45svkpr4-imagemagick-7.0.7-29-dev/bin/Magick++-config: interpreter directive changed from "/bin/sh" to "/nix/store/r8bx3qf1bpncb14i9gzma4vr089pc3pv-bash-4.4-p19/bin/sh"
/nix/store/784qvff9gdzip3zmvmghlzll45svkpr4-imagemagick-7.0.7-29-dev/bin/MagickCore-config: interpreter directive changed from "/bin/sh" to "/nix/store/r8bx3qf1bpncb14i9gzma4vr089pc3pv-bash-4.4-p19/bin/sh"
/nix/store/784qvff9gdzip3zmvmghlzll45svkpr4-imagemagick-7.0.7-29-dev/bin/MagickWand-config: interpreter directive changed from "/bin/sh" to "/nix/store/r8bx3qf1bpncb14i9gzma4vr089pc3pv-bash-4.4-p19/bin/sh"
strip is /nix/store/kdff2gim6417493yha769kh00n63lnrw-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/psm2qry43kigvksxbsjm32006z931v0p-imagemagick-7.0.7-29-doc
```
