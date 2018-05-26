From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] imagemagick7: 7.0.7-32 -> 7.0.7-35
Date: Sat, 26 May 2018 21:40:40 +0000
Message-ID: <41116.c392289791@nixpkgs.nixlore.dev>
In-Reply-To: <41116@nixpkgs.nixlore.dev>
References: <41116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41116#issuecomment-392289791
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41116&attempt_id=bcaf5060-4810-4cbe-bcea-f87e04fa5cde)

Attempted: imagemagick7

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/as41kd1fvns7f1b56q2g8k76bkh4a8qj-imagemagick-7.0.7-35-dev/lib  /nix/store/as41kd1fvns7f1b56q2g8k76bkh4a8qj-imagemagick-7.0.7-35-dev/bin
patching script interpreter paths in /nix/store/as41kd1fvns7f1b56q2g8k76bkh4a8qj-imagemagick-7.0.7-35-dev
/nix/store/as41kd1fvns7f1b56q2g8k76bkh4a8qj-imagemagick-7.0.7-35-dev/bin/Magick++-config: interpreter directive changed from "/bin/sh" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/sh"
/nix/store/as41kd1fvns7f1b56q2g8k76bkh4a8qj-imagemagick-7.0.7-35-dev/bin/MagickWand-config: interpreter directive changed from "/bin/sh" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/sh"
/nix/store/as41kd1fvns7f1b56q2g8k76bkh4a8qj-imagemagick-7.0.7-35-dev/bin/MagickCore-config: interpreter directive changed from "/bin/sh" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/as41kd1fvns7f1b56q2g8k76bkh4a8qj-imagemagick-7.0.7-35-dev...
shrinking RPATHs of ELF executables and libraries in /nix/store/4iab0zk98w1y0lqjw20bhdawb53kac6d-imagemagick-7.0.7-35-doc
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/4iab0zk98w1y0lqjw20bhdawb53kac6d-imagemagick-7.0.7-35-doc
checking for references to /build in /nix/store/4iab0zk98w1y0lqjw20bhdawb53kac6d-imagemagick-7.0.7-35-doc...
```
