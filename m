From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] imagemagick7: 7.0.8-12 -> 7.0.8-14
Date: Sat, 27 Oct 2018 18:25:18 +0000
Message-ID: <49298.c433644070@nixpkgs.nixlore.dev>
In-Reply-To: <49298@nixpkgs.nixlore.dev>
References: <49298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49298#issuecomment-433644070
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49298&attempt_id=75976d21-1398-4532-ac32-bd7fd9d3265f)

Attempted: imagemagick7

Partial log (click to expand)
```
/nix/store/hn2bkp61s6fwcwjnghidibvfkv1444r3-imagemagick-7.0.8-14/lib/libMagickCore-7.Q16HDRI.6.dylib: fixing dylib
/nix/store/hn2bkp61s6fwcwjnghidibvfkv1444r3-imagemagick-7.0.8-14/lib/libMagickWand-7.Q16HDRI.6.dylib: fixing dylib
strip is /nix/store/g5r4apl0za012ffs6ladinwa5w0m1l3k-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/q1yy9qqvyd9cx6q1p0f0nygr9scn1jlh-imagemagick-7.0.8-14-dev/lib  /nix/store/q1yy9qqvyd9cx6q1p0f0nygr9scn1jlh-imagemagick-7.0.8-14-dev/bin
patching script interpreter paths in /nix/store/q1yy9qqvyd9cx6q1p0f0nygr9scn1jlh-imagemagick-7.0.8-14-dev
/nix/store/q1yy9qqvyd9cx6q1p0f0nygr9scn1jlh-imagemagick-7.0.8-14-dev/bin/Magick++-config: interpreter directive changed from "/bin/sh" to "/nix/store/n9hba031gjky8hpjgx9fnlaxhidyzxbz-bash-4.4-p23/bin/sh"
/nix/store/q1yy9qqvyd9cx6q1p0f0nygr9scn1jlh-imagemagick-7.0.8-14-dev/bin/MagickCore-config: interpreter directive changed from "/bin/sh" to "/nix/store/n9hba031gjky8hpjgx9fnlaxhidyzxbz-bash-4.4-p23/bin/sh"
/nix/store/q1yy9qqvyd9cx6q1p0f0nygr9scn1jlh-imagemagick-7.0.8-14-dev/bin/MagickWand-config: interpreter directive changed from "/bin/sh" to "/nix/store/n9hba031gjky8hpjgx9fnlaxhidyzxbz-bash-4.4-p23/bin/sh"
strip is /nix/store/g5r4apl0za012ffs6ladinwa5w0m1l3k-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/zqcb7m7y2n7mfsjq2xdzd26akxx91yz1-imagemagick-7.0.8-14-doc
```
