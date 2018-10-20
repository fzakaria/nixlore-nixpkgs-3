From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Merge staging-next into master
Date: Sat, 20 Oct 2018 07:53:00 +0000
Message-ID: <48739.c431558500@nixpkgs.nixlore.dev>
In-Reply-To: <48739@nixpkgs.nixlore.dev>
References: <48739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48739#issuecomment-431558500
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48739&attempt_id=0b908bb3-ace2-4f92-849a-09d8c4376dc4)

Attempted: freetype, libxml2, python, shared-mime-info

The following builds were skipped because they don't evaluate on x86_64-darwin: poezio

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/vnbwgv7fwfb4irvf1yapk0jz2ga27brk-freetype-2.9/lib
patching script interpreter paths in /nix/store/vnbwgv7fwfb4irvf1yapk0jz2ga27brk-freetype-2.9
strip is /nix/store/g5r4apl0za012ffs6ladinwa5w0m1l3k-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/211pbdy3v8yqkh79nykvjblz4njyxl0p-freetype-2.9-dev/lib  /nix/store/211pbdy3v8yqkh79nykvjblz4njyxl0p-freetype-2.9-dev/bin
patching script interpreter paths in /nix/store/211pbdy3v8yqkh79nykvjblz4njyxl0p-freetype-2.9-dev
/nix/store/211pbdy3v8yqkh79nykvjblz4njyxl0p-freetype-2.9-dev/bin/.freetype-config-wrapped: interpreter directive changed from " /bin/sh" to "/nix/store/n9hba031gjky8hpjgx9fnlaxhidyzxbz-bash-4.4-p23/bin/sh"
/nix/store/vnbwgv7fwfb4irvf1yapk0jz2ga27brk-freetype-2.9
/nix/store/fy1lmal54cgkr714fv1iy3m5wprjks2h-libxml2-2.9.8-bin
/nix/store/c6mnc84yva1wa85nzjfha6mxfsk6qbg7-python-2.7.15
/nix/store/yr0r4v8cj6m2886ngvar282r2npmpndk-shared-mime-info-1.10
```
