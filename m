From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] imagemagick7: 7.0.7-29 -> 7.0.7-32
Date: Thu, 17 May 2018 13:51:01 +0000
Message-ID: <40669.c389873316@nixpkgs.nixlore.dev>
In-Reply-To: <40669@nixpkgs.nixlore.dev>
References: <40669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40669#issuecomment-389873316
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40669&attempt_id=157828e5-8222-40ce-a3e9-5eb78e7be134)

Attempted: imagemagick7

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/vj2bm0ks7gzdyfjs61m8ahbm701nixrc-imagemagick-7.0.7-32-dev/lib  /nix/store/vj2bm0ks7gzdyfjs61m8ahbm701nixrc-imagemagick-7.0.7-32-dev/bin
patching script interpreter paths in /nix/store/vj2bm0ks7gzdyfjs61m8ahbm701nixrc-imagemagick-7.0.7-32-dev
/nix/store/vj2bm0ks7gzdyfjs61m8ahbm701nixrc-imagemagick-7.0.7-32-dev/bin/Magick++-config: interpreter directive changed from "/bin/sh" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/sh"
/nix/store/vj2bm0ks7gzdyfjs61m8ahbm701nixrc-imagemagick-7.0.7-32-dev/bin/MagickWand-config: interpreter directive changed from "/bin/sh" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/sh"
/nix/store/vj2bm0ks7gzdyfjs61m8ahbm701nixrc-imagemagick-7.0.7-32-dev/bin/MagickCore-config: interpreter directive changed from "/bin/sh" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/vj2bm0ks7gzdyfjs61m8ahbm701nixrc-imagemagick-7.0.7-32-dev...
shrinking RPATHs of ELF executables and libraries in /nix/store/mmslgwj47j87fz2x7418dqfv6hbk20jw-imagemagick-7.0.7-32-doc
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/mmslgwj47j87fz2x7418dqfv6hbk20jw-imagemagick-7.0.7-32-doc
checking for references to /build in /nix/store/mmslgwj47j87fz2x7418dqfv6hbk20jw-imagemagick-7.0.7-32-doc...
```
