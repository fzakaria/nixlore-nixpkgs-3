From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencolorio: use system lcms2 on aarch64
Date: Mon, 27 Aug 2018 20:25:35 +0000
Message-ID: <45682.c416356767@nixpkgs.nixlore.dev>
In-Reply-To: <45682@nixpkgs.nixlore.dev>
References: <45682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45682#issuecomment-416356767
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45682&attempt_id=3eb8d0ff-a6f7-4842-95f9-afa31b741e6c)

Attempted: opencolorio

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/hpxl4342n760c9gwkrs7pd77vh6xlc5c-opencolorio-1.1.0/lib
patching script interpreter paths in /nix/store/hpxl4342n760c9gwkrs7pd77vh6xlc5c-opencolorio-1.1.0
/nix/store/hpxl4342n760c9gwkrs7pd77vh6xlc5c-opencolorio-1.1.0/share/ocio/setup_ocio.sh: interpreter directive changed from "/bin/sh" to "/nix/store/fqm2x6kiay1q4vg7pqp4wp17bdijlyc3-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/hpxl4342n760c9gwkrs7pd77vh6xlc5c-opencolorio-1.1.0...
shrinking RPATHs of ELF executables and libraries in /nix/store/3jhyx7mzas2m5bs44bim64xay3w5zfgc-opencolorio-1.1.0-dev
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/3jhyx7mzas2m5bs44bim64xay3w5zfgc-opencolorio-1.1.0-dev/lib
patching script interpreter paths in /nix/store/3jhyx7mzas2m5bs44bim64xay3w5zfgc-opencolorio-1.1.0-dev
checking for references to /build in /nix/store/3jhyx7mzas2m5bs44bim64xay3w5zfgc-opencolorio-1.1.0-dev...
/nix/store/vl6bn978bsafjw4klzfd9c4ij5xyfix6-opencolorio-1.1.0-bin
```
